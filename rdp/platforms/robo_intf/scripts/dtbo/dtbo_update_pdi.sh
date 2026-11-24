#!/bin/bash
# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# dtbo_update_pdi.sh <overlay.dtbo | contents.mem> <image-dir> <out-prefix>
#
# Puts a device-tree overlay into the DTBO ROM of a built image, without a rebuild.
# <image-dir> is the build's xsa_carrier_robo_intf/ directory: it must hold *_wrapper.mmi,
# *_wrapper.rcdo, *_wrapper.bif, *_wrapper.pdi, and plm.elf, which scripts/post_impl.tcl writes.
# Writes <out-prefix>.pdi and <out-prefix>.mem, .rcdo, .bif, .control.log, .updatemem.log, .bootgen.log,
# and .dtbo.md5. The USERCODE does not change with the overlay; .dtbo.md5 records which one the PDI holds.
#
# Steps: dtbo2mem.py (a .dtbo is packed into 8192 little-endian words) -> updatemem with the
# u_dtbo_rom InstPath from the MMI -> bootgen with the build's .bif. bootgen can report success
# after writing an empty CDO, so the build's own .rcdo is re-packed first and must reproduce the
# build's PDI byte for byte, and the CDO dumped back out of the new PDI must not be empty.
# Tools: GP_UPDATEMEM and GP_BOOTGEN, else $XILINX_VIVADO/bin/updatemem and $XILINX_VIVADO/bin/bootgen.
set -uo pipefail
if [ $# -ne 3 ]; then echo "usage: $0 <overlay.dtbo|contents.mem> <image-dir> <out-prefix>" >&2; exit 2; fi
IN=$1; DIR=$2; OUT=$3
HERE=$(cd "$(dirname "$0")" && pwd)
VIV=${XILINX_VIVADO:?set XILINX_VIVADO to a Vivado 2026.1 install}
UM=${GP_UPDATEMEM:-$VIV/bin/updatemem}
BG=${GP_BOOTGEN:-$VIV/bin/bootgen}
for t in "$UM" "$BG"; do [ -x "$t" ] || { echo "FATAL: tool not found: $t (set GP_UPDATEMEM / GP_BOOTGEN)" >&2; exit 3; }; done

MMI=$(ls "$DIR"/*_wrapper.mmi 2>/dev/null | head -1)
RCDO=$(ls "$DIR"/*_wrapper.rcdo 2>/dev/null | head -1)
BIF=$(ls "$DIR"/*_wrapper.bif 2>/dev/null | head -1)
PDI=$(ls "$DIR"/*_wrapper.pdi 2>/dev/null | head -1)
PLM="$DIR/plm.elf"
for f in "$MMI" "$RCDO" "$BIF" "$PDI" "$PLM"; do [ -s "$f" ] || { echo "FATAL: $DIR lacks one of *_wrapper.mmi/.rcdo/.bif/.pdi, plm.elf" >&2; exit 3; }; done
# Absolute paths: updatemem and bootgen run in a private directory, because updatemem writes its
# journal and log to the working directory and <image-dir> may be read-only.
MMI=$(realpath "$MMI"); RCDO=$(realpath "$RCDO"); BIF=$(realpath "$BIF"); PDI=$(realpath "$PDI"); PLM=$(realpath "$PLM")
[ -d "$(dirname "$OUT")" ] || { echo "FATAL: output directory $(dirname "$OUT") does not exist" >&2; exit 3; }
OUT="$(cd "$(dirname "$OUT")" && pwd)/$(basename "$OUT")"
T=$(mktemp -d "$OUT.work.XXXXXX") || exit 3
trap 'rm -rf "$T"' EXIT

# The build's .bif with a given .rcdo and the archived PLM: bif <rcdo> <out.bif>
bif() {
    sed -e "s|^\( *file = \).*\.rcdo|\1$1|" -e "s|^\( *file = \).*plm\.elf|\1$PLM|" "$BIF" > "$2"
    grep -q "$1" "$2" && grep -q "$PLM" "$2" || { echo "FATAL: could not retarget $BIF" >&2; exit 3; }
}

bif "$RCDO" "$T/control.bif"
(cd "$T" && "$BG" -arch spartanuplus -image control.bif -w -o control.pdi) > "$OUT.control.log" 2>&1
cmp -s "$T/control.pdi" "$PDI" || { echo "FATAL: re-packing the build's own .rcdo does not reproduce $PDI; see $OUT.control.log" >&2; exit 1; }
echo "OK  control: re-pack of the build's .rcdo is byte-identical to $(basename "$PDI")"

case "$IN" in
    *.mem) cp "$IN" "$OUT.mem" ;;
    *)     python3 "$HERE/dtbo2mem.py" "$IN" "$OUT.mem" || exit 3 ;;
esac
md5sum "$IN" | tee "$OUT.dtbo.md5"

PROC=$(python3 - "$MMI" <<'PY'
import re, sys
paths = re.findall(r'InstPath="([^"]+)"', open(sys.argv[1]).read())
pick = [p for p in paths if "u_dtbo_rom" in p]
if len(pick) != 1:
    sys.exit("expected exactly one u_dtbo_rom InstPath in %s, found %s" % (sys.argv[1], paths))
print(pick[0])
PY
) || exit 3
echo "proc=$PROC"

(cd "$T" && "$UM" -force -meminfo "$MMI" -data "$OUT.mem" -bit "$RCDO" -proc "$PROC" -out "$OUT.rcdo") > "$OUT.updatemem.log" 2>&1
if grep -q "update_mem failed" "$OUT.updatemem.log" || ! grep -q "update_mem completed successfully" "$OUT.updatemem.log"; then
    echo "FATAL: updatemem did not complete; see $OUT.updatemem.log" >&2; exit 1
fi

bif "$OUT.rcdo" "$OUT.bif"
(cd "$T" && "$BG" -arch spartanuplus -image "$OUT.bif" -w -o "$OUT.pdi") > "$OUT.bootgen.log" 2>&1
grep -q "Bootimage generated successfully" "$OUT.bootgen.log" || { echo "FATAL: bootgen failed; see $OUT.bootgen.log" >&2; exit 1; }
mkdir "$T/rt" && cp "$OUT.pdi" "$T/rt/new.pdi" && (cd "$T/rt" && "$BG" -arch spartanuplus -dump new.pdi boot_files > /dev/null 2>&1)
[ -s "$T/rt/pmc_cdo.bin" ] || { echo "FATAL: the CDO in $OUT.pdi is empty" >&2; rm -f "$OUT.pdi"; exit 1; }
echo "OK  round trip: the new PDI carries a CDO of $(stat -c %s "$T/rt/pmc_cdo.bin") bytes"
md5sum "$OUT.pdi"
echo "UserID: $(grep -aio 'userid=[0-9a-f]*' "$OUT.pdi" | sort -u | head -1)  (unchanged by the overlay)"

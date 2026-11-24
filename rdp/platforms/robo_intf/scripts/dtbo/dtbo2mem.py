#!/usr/bin/env python3
# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
"""Pack a DTBO (or any binary) into an UpdateMEM .mem file.

Eight uppercase hex words per line, no 0x prefix, after an @00000000
address record. UpdateMEM rejects a bare $readmemh list (UG898).

Byte order is little-endian inside each word. The first byte of the
file is bits [7:0] of word 0, which is the byte a host sees at the
lowest address of the word. axi_bram_ctrl drives BRAM dout[7:0] onto
the low byte lane of a 32-bit AXI read, so a little-endian host read
of BAR1 returns these bytes in file order.

The file is padded with zero words out to --words (default 8192, the
32 KB DTBO ROM) so UpdateMEM rewrites the whole block
rather than leaving the synthesis placeholder in the tail.
"""

import argparse
import sys


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("binary", help="DTBO or other binary image")
    ap.add_argument("mem", help="output .mem path")
    ap.add_argument("--words", type=int, default=8192,
                    help="words in the BRAM (default 8192 = 32 KB)")
    args = ap.parse_args()

    data = open(args.binary, "rb").read()
    if len(data) > args.words * 4:
        sys.exit(f"{args.binary} is {len(data)} bytes, "
                 f"the BRAM holds {args.words * 4}")
    if len(data) % 4:
        data += b"\x00" * (4 - (len(data) % 4))

    words = [int.from_bytes(data[i:i + 4], "little")
             for i in range(0, len(data), 4)]
    words.extend([0] * (args.words - len(words)))

    # UpdateMEM (UG898) requires an @ byte-address record. A bare $readmemh
    # list is rejected: "Check the address specifier '@' exists".
    with open(args.mem, "w") as fh:
        fh.write("@00000000\n")
        for i in range(0, len(words), 8):
            fh.write(" ".join(f"{w:08X}" for w in words[i:i + 8]) + "\n")
    print(f"wrote {args.mem}: {len(data)} image bytes, {args.words} words")


if __name__ == "__main__":
    main()

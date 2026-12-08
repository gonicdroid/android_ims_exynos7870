#!/usr/bin/env python3
"""
patch_ril.py - Reproducibly patch stock libsec-ril.so / libsec-ril-dsds.so
to allow LineageOS Audio HAL and com.sec.imsservice in OemClientReceiver::Accept.
"""

import os
import struct
import sys

from elf_utils import alloc_in_ro_segment_tail

AUDIO_PREFIX = b"/vendor/bin/hw/android.hardware.audio"
AUDIO_STR = AUDIO_PREFIX + b"@"
IMSSVC_STR = b"com.sec.imsservice\x00"


def patch_ril(input_file, output_file):
    with open(input_file, "rb") as f:
        buf = bytearray(f.read())

    # 1. Strip '@' suffix from Audio HAL path so versioned HAL binaries match.
    audio_idx = buf.find(AUDIO_STR)
    if audio_idx == -1:
        raise RuntimeError(f"Audio HAL string not found in {input_file}")
    at_offset = audio_idx + len(AUDIO_PREFIX)
    buf[at_offset] = 0

    # 2. Place com.sec.imsservice in verified zero-padding tail of RO PT_LOAD.
    addrs = alloc_in_ro_segment_tail(buf, [IMSSVC_STR])
    imssvc_vaddr = addrs[IMSSVC_STR]

    # 3. Locate allowedProcess[6] table via pointer to AUDIO_STR.
    ptr_off = buf.find(struct.pack("<I", audio_idx))
    if ptr_off == -1:
        raise RuntimeError(f"Pointer to Audio HAL string ({audio_idx:#x}) not found")
    table_entry0 = ptr_off - 8

    # Set allowedProcess[0].uid = 0xFFFFFFFF (-1) to match any Audio HAL UID.
    struct.pack_into("<I", buf, table_entry0, 0xFFFFFFFF)

    # Repoint allowedProcess[5].proc_path (originally /vendor/bin/cass) to com.sec.imsservice.
    entry5_ptr_off = table_entry0 + 5 * 12 + 8
    old_ptr, = struct.unpack_from("<I", buf, entry5_ptr_off)
    old_str = buf[old_ptr : old_ptr + 32].split(b"\x00")[0]
    if old_str != b"/vendor/bin/cass":
        raise RuntimeError(f"Unexpected allowedProcess[5] string: {old_str!r}")
    struct.pack_into("<I", buf, entry5_ptr_off, imssvc_vaddr)

    os.makedirs(os.path.dirname(os.path.abspath(output_file)), exist_ok=True)
    with open(output_file, "wb") as f:
        f.write(buf)

    print(
        f"[OK] {os.path.basename(input_file)} -> {output_file}: "
        f"audio@{at_offset:#x} table@{table_entry0:#x} imssvc@{imssvc_vaddr:#x}"
    )


def main():
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <input.so> <output.so>", file=sys.stderr)
        sys.exit(1)
    patch_ril(sys.argv[1], sys.argv[2])


if __name__ == "__main__":
    main()

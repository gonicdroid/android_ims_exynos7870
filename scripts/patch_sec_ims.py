#!/usr/bin/env python3
"""
patch_sec_ims.py - Reproducibly patch stock libsec-ims.so:
  1. Stub OemIPCHandler::ImsEngineSet to return 0 immediately (Shannon 315
     rejects IPC_IMS_ENGINE 0x8003).
  2. Redirect Connect_RILD / Connect_RILD_Second socket names from
     Multiclient / Multiclient2 to VND_Multiclient / VND_Multiclient2.
"""

import os
import struct
import sys

from elf_utils import alloc_in_ro_segment_tail, get_dynsym_symbols

SYM_IMS_ENGINE_SET = "_ZN13OemIPCHandler12ImsEngineSetEiii"
SYM_CONNECT_RILD = "Connect_RILD"
SYM_CONNECT_RILD_2 = "Connect_RILD_Second"

THUMB_RET0 = b"\x00\x20\x70\x47"  # movs r0, #0; bx lr
VND_MC = b"VND_Multiclient\x00"
VND_MC2 = b"VND_Multiclient2\x00"


def repoint_thumb_pcrel_string(buf, func_start, func_size, old_str_bytes, new_vaddr):
    """
    Scan a Thumb function for `ldr rX, [pc, #imm8]` (0x4800..0x4fff) followed
    within 6 halfwords by `add rX, pc` (0x4478 | rX) whose literal pool resolves
    to `old_str_bytes`, and update the literal pool delta to `new_vaddr`.
    """
    end = func_start + func_size
    hits = 0
    for pc in range(func_start, end - 2, 2):
        insn, = struct.unpack_from("<H", buf, pc)
        if (insn & 0xF800) != 0x4800:
            continue
        reg = (insn >> 8) & 7
        imm8 = (insn & 0xFF) << 2
        pool_off = ((pc + 4) & ~3) + imm8
        if pool_off + 4 > len(buf):
            continue

        target_add = 0x4478 | reg
        add_pc = None
        for probe in range(pc + 2, min(pc + 16, end), 2):
            probe_insn, = struct.unpack_from("<H", buf, probe)
            if probe_insn == target_add:
                add_pc = probe
                break
        if add_pc is None:
            continue

        rel, = struct.unpack_from("<i", buf, pool_off)
        str_off = (add_pc + 4) + rel
        if 0 <= str_off < len(buf) - len(old_str_bytes):
            if buf[str_off : str_off + len(old_str_bytes)] == old_str_bytes:
                new_rel = new_vaddr - (add_pc + 4)
                struct.pack_into("<i", buf, pool_off, new_rel)
                hits += 1
    return hits


def patch_sec_ims(input_file, output_file):
    syms = get_dynsym_symbols(
        input_file, [SYM_IMS_ENGINE_SET, SYM_CONNECT_RILD, SYM_CONNECT_RILD_2]
    )
    for req in (SYM_IMS_ENGINE_SET, SYM_CONNECT_RILD, SYM_CONNECT_RILD_2):
        if req not in syms:
            raise RuntimeError(f"Required symbol {req} not found in {input_file}")

    with open(input_file, "rb") as f:
        buf = bytearray(f.read())

    # 1. Stub OemIPCHandler::ImsEngineSet (Thumb bit cleared).
    eng_off = syms[SYM_IMS_ENGINE_SET][0] & ~1
    buf[eng_off : eng_off + len(THUMB_RET0)] = THUMB_RET0

    # 2. Inject VND_Multiclient and VND_Multiclient2 in RO PT_LOAD tail padding.
    addrs = alloc_in_ro_segment_tail(buf, [VND_MC, VND_MC2])

    # 3. Repoint PC-relative loads in Connect_RILD and Connect_RILD_Second.
    c1_off, c1_sz = syms[SYM_CONNECT_RILD][0] & ~1, syms[SYM_CONNECT_RILD][1]
    c2_off, c2_sz = syms[SYM_CONNECT_RILD_2][0] & ~1, syms[SYM_CONNECT_RILD_2][1]

    hits1 = repoint_thumb_pcrel_string(buf, c1_off, c1_sz, b"Multiclient\x00", addrs[VND_MC])
    hits2 = repoint_thumb_pcrel_string(buf, c2_off, c2_sz, b"Multiclient2\x00", addrs[VND_MC2])
    if hits1 != 1 or hits2 != 1:
        raise RuntimeError(f"Expected 1 hit per Connect_RILD*, got hits1={hits1}, hits2={hits2}")

    os.makedirs(os.path.dirname(os.path.abspath(output_file)), exist_ok=True)
    with open(output_file, "wb") as f:
        f.write(buf)

    print(
        f"[OK] {os.path.basename(input_file)} -> {output_file}: "
        f"ImsEngineSet@{eng_off:#x} VND_MC@{addrs[VND_MC]:#x} VND_MC2@{addrs[VND_MC2]:#x}"
    )


def main():
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <input.so> <output.so>", file=sys.stderr)
        sys.exit(1)
    patch_sec_ims(sys.argv[1], sys.argv[2])


if __name__ == "__main__":
    main()

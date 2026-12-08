#!/usr/bin/env python3
"""Minimal ELF32 (ARM little-endian) helpers for reproducible binary patching."""

import struct
import subprocess

PT_LOAD = 1


def parse_phdrs(buf):
    """Return list of (phoff, p_type, p_offset, p_vaddr, p_paddr, p_filesz, p_memsz, p_flags, p_align)."""
    e_phoff, = struct.unpack_from("<I", buf, 28)
    e_phentsize, e_phnum = struct.unpack_from("<HH", buf, 42)
    phdrs = []
    for i in range(e_phnum):
        off = e_phoff + i * e_phentsize
        fields = struct.unpack_from("<IIIIIIII", buf, off)
        phdrs.append((off, *fields))
    return phdrs


def alloc_in_ro_segment_tail(buf, strings):
    """
    Append NUL-terminated byte strings into the zero alignment padding at the
    end of the first R PT_LOAD segment (before the next PT_LOAD segment) and
    extend its p_filesz / p_memsz to cover them.

    Returns dict {string_bytes: vaddr}.
    """
    phdrs = parse_phdrs(buf)
    loads = [p for p in phdrs if p[1] == PT_LOAD]
    loads.sort(key=lambda p: p[2])
    if len(loads) < 2:
        raise RuntimeError("Expected at least 2 PT_LOAD segments")

    ro_off, _, p_offset, p_vaddr, _, p_filesz, p_memsz, _, _ = loads[0]
    next_p_offset = loads[1][2]
    if p_offset != 0 or p_vaddr != 0:
        raise RuntimeError(f"Unexpected first PT_LOAD base: off={p_offset:#x} vaddr={p_vaddr:#x}")

    cursor = (p_filesz + 15) & ~15
    total_len = sum((len(s) + 3) & ~3 for s in strings)
    if cursor + total_len > next_p_offset:
        raise RuntimeError(
            f"Not enough padding between PT_LOAD[0] ({p_filesz:#x}) and PT_LOAD[1] ({next_p_offset:#x})"
        )

    if any(b != 0 for b in buf[p_filesz : cursor + total_len]):
        raise RuntimeError(f"Non-zero bytes in padding region {p_filesz:#x}..{cursor + total_len:#x}")

    addrs = {}
    for s in strings:
        if not s.endswith(b"\x00"):
            raise ValueError(f"String must be NUL-terminated: {s!r}")
        buf[cursor : cursor + len(s)] = s
        addrs[s] = cursor
        cursor = (cursor + len(s) + 3) & ~3

    new_sz = cursor
    struct.pack_into("<II", buf, ro_off + 16, new_sz, new_sz)
    return addrs


def get_dynsym_symbols(elf_path, names):
    """Resolve symbol (st_value, st_size) via readelf -Ws."""
    out = subprocess.check_output(["readelf", "-Ws", elf_path], text=True)
    wanted = set(names)
    found = {}
    for line in out.splitlines():
        parts = line.split()
        if len(parts) >= 8 and parts[-1] in wanted:
            val = int(parts[1], 16)
            size = int(parts[2], 0)
            found[parts[-1]] = (val, size)
    return found

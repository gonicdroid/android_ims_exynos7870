#!/usr/bin/env python3
"""
patch_imsmanager.py - Reproducibly patch stock imsmanager.jar:
  1. Replace Landroid/os/SemSystemProperties; with Landroid/os/SystemProperties;.
  2. Bundle minimal in-jar shims for SemFloatingFeature, SemCscFeature,
     SemEmergencyManager, and SemEmergencyConstants so both imsmanager.jar
     and imsservice.apk resolve them on AOSP/LineageOS.
"""

import glob
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile


def patch_imsmanager(input_jar, output_jar):
    script_dir = os.path.dirname(os.path.abspath(__file__))
    shims_dir = os.path.join(script_dir, "imsmanager_smali")
    if not os.path.isdir(shims_dir):
        raise RuntimeError(f"Missing shims directory: {shims_dir}")

    with tempfile.TemporaryDirectory() as tmpdir:
        smali_dir = os.path.join(tmpdir, "smali")
        new_dex = os.path.join(tmpdir, "classes.dex")

        subprocess.check_call(["baksmali", "d", "-o", smali_dir, input_jar])

        replaced = 0
        for p in glob.glob(os.path.join(smali_dir, "**", "*.smali"), recursive=True):
            with open(p, "r", encoding="utf-8") as f:
                s = f.read()
            if "Landroid/os/SemSystemProperties;" in s:
                with open(p, "w", encoding="utf-8") as f:
                    f.write(s.replace("Landroid/os/SemSystemProperties;", "Landroid/os/SystemProperties;"))
                replaced += 1

        shutil.copytree(shims_dir, smali_dir, dirs_exist_ok=True)
        subprocess.check_call(["smali", "a", "-a", "29", "-o", new_dex, smali_dir])

        os.makedirs(os.path.dirname(os.path.abspath(output_jar)), exist_ok=True)
        with zipfile.ZipFile(input_jar, "r") as zin, zipfile.ZipFile(output_jar, "w") as zout:
            for item in zin.infolist():
                if item.filename == "classes.dex":
                    continue
                if item.filename.startswith("META-INF/") and item.filename.endswith((".SF", ".RSA", ".DSA")):
                    continue
                zout.writestr(item, zin.read(item.filename))
            zout.write(new_dex, "classes.dex", compress_type=zipfile.ZIP_STORED)

    print(f"[OK] {os.path.basename(input_jar)} -> {output_jar} (SemSystemProperties replaced in {replaced} files)")


def main():
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <input.jar> <output.jar>", file=sys.stderr)
        sys.exit(1)
    patch_imsmanager(sys.argv[1], sys.argv[2])


if __name__ == "__main__":
    main()

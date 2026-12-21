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
            changed = False
            if "Landroid/os/SemSystemProperties;" in s:
                s = s.replace("Landroid/os/SemSystemProperties;", "Landroid/os/SystemProperties;")
                replaced += 1
                changed = True
            if p.endswith("TelephonyManagerExt.smali"):
                target_block = (
                    '    const-class v0, Landroid/telephony/TelephonyManager;\n\n'
                    '    .line 83\n'
                    '    const-string v1, "ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED"\n\n'
                    '    invoke-static {v1, v0}, Lcom/sec/ims/extensions/ReflectionUtils;->getValueOf(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;\n\n'
                    '    move-result-object v0\n\n'
                    '    check-cast v0, Ljava/lang/String;\n\n'
                    '    sput-object v0, Lcom/sec/ims/extensions/TelephonyManagerExt;->ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED:Ljava/lang/String;'
                )
                repl_block = (
                    '    const-string v0, "android.intent.action.PRECISE_DATA_CONNECTION_STATE_CHANGED"\n\n'
                    '    sput-object v0, Lcom/sec/ims/extensions/TelephonyManagerExt;->ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED:Ljava/lang/String;'
                )
                if target_block not in s:
                    raise RuntimeError("Could not find ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED lookup in TelephonyManagerExt.smali")
                s = s.replace(target_block, repl_block, 1)
                changed = True
            if p.endswith("Extensions$SubscriptionManager.smali"):
                target_block = (
                    '.method public static getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I\n'
                    '    .registers 5\n'
                    '    .param p0, "sm"    # Landroid/telephony/SubscriptionManager;\n\n'
                    '    .line 46\n'
                    '    :try_start_0\n'
                    '    const-class v0, Landroid/telephony/SubscriptionManager;\n\n'
                    '    const-string v1, "getDefaultDataPhoneId"\n\n'
                    '    const/4 v2, 0x0\n\n'
                    '    new-array v3, v2, [Ljava/lang/Class;\n\n'
                    '    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;\n\n'
                    '    move-result-object v0\n\n'
                    '    .line 48\n'
                    '    .local v0, "method":Ljava/lang/reflect/Method;\n'
                    '    new-array v1, v2, [Ljava/lang/Object;\n\n'
                    '    invoke-static {v0, p0, v1}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;\n\n'
                    '    move-result-object v1\n\n'
                    '    check-cast v1, Ljava/lang/Integer;\n\n'
                    '    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I\n\n'
                    '    move-result v1\n'
                    '    :try_end_17\n'
                    '    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_17} :catch_18\n\n'
                    '    return v1\n\n'
                    '    .line 49\n'
                    '    .end local v0    # "method":Ljava/lang/reflect/Method;\n'
                    '    :catch_18\n'
                    '    move-exception v0\n\n'
                    '    .line 50\n'
                    '    .local v0, "e":Ljava/lang/NoSuchMethodException;\n'
                    '    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V\n\n'
                    '    .line 53\n'
                    '    .end local v0    # "e":Ljava/lang/NoSuchMethodException;\n'
                    '    const/4 v0, -0x1\n\n'
                    '    return v0\n'
                    '.end method'
                )
                repl_block = (
                    '.method public static getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I\n'
                    '    .registers 2\n'
                    '    .param p0, "sm"    # Landroid/telephony/SubscriptionManager;\n\n'
                    '    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I\n\n'
                    '    move-result v0\n\n'
                    '    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I\n\n'
                    '    move-result v0\n\n'
                    '    return v0\n'
                    '.end method'
                )
                if target_block not in s:
                    raise RuntimeError("Could not find getDefaultDataPhoneId in Extensions$SubscriptionManager.smali")
                s = s.replace(target_block, repl_block, 1)
                changed = True
            if changed:
                with open(p, "w", encoding="utf-8") as f:
                    f.write(s)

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

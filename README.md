# Exynos 7870 (Shannon 315) Reproducible VoLTE / IMS Bring-up

Traceable, zero-AOSP-patch VoLTE / IMS integration for Samsung Exynos 7870 devices (`j7xelte`, `universal7870-common`) running LineageOS 17.1 (Android 10, SDK 29).

## Design Principles

- **Zero AOSP source modifications:** All Android telephony compatibility (`android.telephony.ims.compat.ImsService`) lives inside `SecCompatImsService` (`bridge/com/google/ims/SecCompatImsService.java`), compiled directly into `imsservice.apk` and registered in `imsservice/AndroidManifest.xml`.
- **Virgin stock base (`SHA256SUMS.base`):** Every proprietary input comes strictly from unmodified `SM-M105M` Android 10 Q (`M105MUBUACWC2`, `armeabi-v7a`, API 29) system/vendor dumps.
- **100% reproducible & auditable:**
  - Native ELF patches (`libsec-ril.so`, `libsec-ril-dsds.so`, `libsec-ims.so`) are scripted in `scripts/patch_ril.py` and `scripts/patch_sec_ims.py` using dynamic `PT_LOAD[0]` zero-padding allocation (`scripts/elf_utils.py`).
  - Framework JAR shims (`imsmanager.jar`) are scripted in `scripts/patch_imsmanager.py`.
  - Every `imsservice.apk` smali, manifest, resource, and JSON edit is tracked as an atomic commit in this repository (`git log`).

## Verified Capabilities (Live on `j7xelte` / `SM-J710MN`, Claro AR `722310`)

- Automatic IMS registration over LTE (`rat=13`) without OMC/CSC (`voicecall_type=0` preserved, `nohitsetting` VoLTE enabled in `globalsettings.json`).
- 3GPP TS 33.203 IPsec ESP transport-mode encryption via `/system/bin/imsd` (`4` XFRM SAs active).
- Full ISIM AKA authentication (`SIP REGISTER` -> `401` -> `200 OK`, `SUBSCRIBE reg` / `NOTIFY reginfo`).
- AOSP `ImsPhone` (`mImsRegistered = true`, `MmTel Capabilities [Voice: true]`).
- Active VoLTE calls (`ImsPhoneCall FG state: ACTIVE`, `tech: 14`, `ImsCallSession state: ESTABLISHED`, QCI 1 dedicated bearer, `GsmCdmaPhone mState=IDLE` / 0% CSFB) with `audio_hw_voice` PCM audio routing.
- Clean **SELinux Enforcing** boot and live calls with zero functional denials (`sepolicy/`).

## Reproducing All Artifacts From Virgin Dumps

Prerequisites on host: `python3`, `apktool`, `smali`, `baksmali`, `apksigner`, `zipalign`, and a LineageOS 17.1 tree at `/home/gonic/lineage_17` (for prebuilt `jdk8`, `jdk9`, `r8-master.jar`, and `framework`/`ims-common` stub jars).

```bash
chmod +x reproduce.sh
./reproduce.sh --dump-root /home/gonic/lineage_17 \
  --sync-vendor /home/gonic/lineage_17/vendor/samsung/universal7870-common
```

Outputs are staged in `build/out/` with checksums in `build/out/SHA256SUMS.out`:

- `vendor/lib/libsec-ril.so`, `vendor/lib/libsec-ril-dsds.so` (patched)
- `system/lib/libsec-ims.so` (patched) + 7 stock media/SIP deps
- `system/bin/imsd`, `system/etc/init/imsd.rc`
- `system/framework/imsmanager.jar` (patched) + 4 stock Samsung IMS framework JARs
- `system/etc/permissions/*` (6 XML files)
- `system/priv-app/imsservice/imsservice.apk` (rebuilt & signed with `SecCompatImsService`)

## Forward-Porting Notes (LineageOS 18.1 / Android 11+)

1. LineageOS 18.1 (R) splits AOSP IMS config keys (`config_ims_mmtel_package` instead of `config_ims_package`).
2. `ims-common` / `framework` stub jars used by `scripts/build_bridge.sh` should point to the target Android version's `MMTelFeature` / `ImsService` APIs.
3. Re-verify `sepolicy/private/` against target AOSP `neverallow` rules and audit `dmesg` in Enforcing mode.

#!/usr/bin/env python3
"""
patch_ims_json.py - Reproducibly patch imsservice/res/raw/globalsettings.json:
  1. Ensure "ims_enabled": true in "nohitsetting" and "defaultsetting" so
     RegistrationManagerBase loads IMS profiles even when OMC/CSC is absent.
  2. Set "voice_domain_pref_eutran": 3 (IMS PS Voice preferred, CS secondary)
     in "nohitsetting" so unlisted operators also default to VoLTE.
"""

import json
import re
import sys


def patch_globalsettings(path):
    with open(path, "r", encoding="utf-8") as f:
        text = f.read()

    # Validate JSON structure first.
    data = json.loads(text)
    for key in ("defaultsetting", "nohitsetting"):
        if key not in data:
            raise RuntimeError(f"Missing {key!r} in {path}")

    # Surgically patch only the "nohitsetting" / "defaultsetting" blocks to keep git diffs tiny.
    def set_field_in_block(src, block_name, field_name, value_pattern, new_value):
        pattern = re.compile(
            rf'("{block_name}"\s*:\s*\{{.*?"{field_name}"\s*:\s*)({value_pattern})',
            re.DOTALL,
        )
        m = pattern.search(src)
        if not m:
            raise RuntimeError(f"Could not locate {field_name} inside {block_name}")
        return src[: m.start(2)] + new_value + src[m.end(2) :]

    new_text = set_field_in_block(text, "defaultsetting", "ims_enabled", "false|true", "true")
    new_text = set_field_in_block(new_text, "nohitsetting", "ims_enabled", "false|true", "true")
    new_text = set_field_in_block(
        new_text, "nohitsetting", "voice_domain_pref_eutran", r"-?\d+", "3"
    )

    # Re-validate patched JSON.
    patched = json.loads(new_text)
    assert patched["defaultsetting"]["ims_enabled"] is True
    assert patched["nohitsetting"]["ims_enabled"] is True
    assert patched["nohitsetting"]["voice_domain_pref_eutran"] == 3

    with open(path, "w", encoding="utf-8") as f:
        f.write(new_text)
    print(
        f"[OK] Patched {path} (defaultsetting/nohitsetting ims_enabled=true, "
        "nohitsetting.voice_domain_pref_eutran=3)"
    )


def main():
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <globalsettings.json>", file=sys.stderr)
        sys.exit(1)
    patch_globalsettings(sys.argv[1])


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""
patch_ims_json.py - Reproducibly patch imsservice/res/raw/globalsettings.json:
  Ensure "ims_enabled": true in "nohitsetting" and "defaultsetting" so
  RegistrationManagerBase loads IMS profiles even when OMC/CSC is absent
  (mnoname == DEFAULT).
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
    def enable_ims_in_block(src, block_name):
        pattern = re.compile(
            rf'("{block_name}"\s*:\s*\{{.*?"ims_enabled"\s*:\s*)(false|true)',
            re.DOTALL,
        )
        m = pattern.search(src)
        if not m:
            raise RuntimeError(f"Could not locate ims_enabled inside {block_name}")
        return src[: m.start(2)] + "true" + src[m.end(2) :]

    new_text = enable_ims_in_block(text, "defaultsetting")
    new_text = enable_ims_in_block(new_text, "nohitsetting")

    # Re-validate patched JSON.
    patched = json.loads(new_text)
    assert patched["defaultsetting"]["ims_enabled"] is True
    assert patched["nohitsetting"]["ims_enabled"] is True

    with open(path, "w", encoding="utf-8") as f:
        f.write(new_text)
    print(f"[OK] Patched {path} (defaultsetting/nohitsetting ims_enabled=true)")


def main():
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <globalsettings.json>", file=sys.stderr)
        sys.exit(1)
    patch_globalsettings(sys.argv[1])


if __name__ == "__main__":
    main()

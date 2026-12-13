#!/usr/bin/env python3
"""
build_ims_apns.py - Generate an extended, deduplicated IMS APN override list
compatible with LineageOS CUSTOM_APNS_FILE (vendor/lineage/tools/custom_apns.py).

Sources:
  1. Samsung stock apns-conf XMLs (/home/gonic/lineage_17/APNS/*.xml)
  2. Priority Samsung OMC customer.xml trees (e.g. S23 Ultra optics/optics1/optics2)
  3. Fallback Samsung OMC customer.xml files (Klaxosaur OMC CSC archive)
  Filtered against vendor/lineage base apns-conf.xml to avoid duplicates.
"""

import argparse
import glob
import os
import re
import sys
import xml.etree.ElementTree as ET
from xml.sax.saxutils import escape

DEFAULT_LINEAGE_APNS = "/home/gonic/lineage_17/vendor/lineage/prebuilt/common/etc/apns-conf.xml"
DEFAULT_SAMSUNG_DIR = "/home/gonic/lineage_17/APNS"
DEFAULT_OMC_DIR = "/home/gonic/Escritorio/sdcard_bak/7870/KlaxoProRC1/KlaxosaurPro-RC1/gonic/csc/omc"

ALLOWED_ATTRS = (
    "mcc",
    "mnc",
    "apn",
    "type",
    "protocol",
    "roaming_protocol",
    "authtype",
    "user",
    "password",
    "server",
    "bearer_bitmask",
    "mvno_type",
    "mvno_match_data",
    "mtu",
    "modem_cognitive",
    "profile_id",
    "max_conns",
    "max_conns_time",
    "user_visible",
    "user_editable",
    "carrier_enabled",
)

IP_MAP = {
    "ipv4": "IP",
    "ip": "IP",
    "ipv6": "IPV6",
    "ipv4v6": "IPV4V6",
}

AUTH_MAP = {
    "none": "0",
    "normal": "1",
    "secure": "2",
    "pap": "1",
    "chap": "2",
}


def has_ims_type(type_str):
    if not type_str:
        return False
    tokens = [t.strip().lower() for t in type_str.split(",") if t.strip()]
    return "ims" in tokens


def norm_key(mcc, mnc, apn, mvno_type="", mvno_match=""):
    return (
        mcc.strip(),
        mnc.strip(),
        apn.strip().lower(),
        (mvno_type or "").strip().lower(),
        (mvno_match or "").strip().lower(),
    )


def load_lineage_base(path):
    existing_keys = set()
    with open(path, "r", encoding="utf-8") as f:
        raw_text = f.read()
    root = ET.fromstring(raw_text)
    for el in root.findall("apn"):
        if has_ims_type(el.get("type", "")):
            existing_keys.add(
                norm_key(
                    el.get("mcc", ""),
                    el.get("mnc", ""),
                    el.get("apn", ""),
                    el.get("mvno_type", ""),
                    el.get("mvno_match_data", ""),
                )
            )
    return existing_keys, raw_text


def _append_apn_element(el, seen, entries, key_to_idx, strip_tag=False):
    if not has_ims_type(el.get("type", "")):
        return False
    mcc = el.get("mcc", "").strip()
    mnc = el.get("mnc", "").strip()
    apn = el.get("apn", "").strip()
    if not (mcc and mnc and apn):
        return False
    mvno_type = el.get("mvno_type", "")
    mvno_match = el.get("mvno_match_data", "")
    key = norm_key(mcc, mnc, apn, mvno_type, mvno_match)
    if key in seen:
        return False
    seen.add(key)
    attrs = {}
    for k in ALLOWED_ATTRS:
        val = el.get(k)
        if val is None or val == "":
            continue
        if k == "user_visible":
            val = "false" if val in ("0", "false", "False") else "true"
        elif k in ("protocol", "roaming_protocol"):
            val = IP_MAP.get(val.strip().lower(), val.strip().upper())
        attrs[k] = val
    if "protocol" not in attrs:
        attrs["protocol"] = "IPV4V6"
    if "roaming_protocol" not in attrs:
        attrs["roaming_protocol"] = attrs["protocol"]
    base_name = (el.get("carrier") or "IMS").strip()
    if strip_tag:
        base_name = re.sub(r"\s*\[SEC-IMS-[^\]]+\]\s*$", "", base_name).strip() or "IMS"
    entries.append((base_name, attrs))
    if not (mvno_type or "").strip() and not (mvno_match or "").strip():
        key_to_idx[key] = len(entries) - 1
    return True


def collect_seed_apns(seed_path, seen, entries, key_to_idx):
    if not seed_path:
        return 0
    if not os.path.isfile(seed_path):
        print(f"[WARN] Seed APNs file not found: {seed_path}", file=sys.stderr)
        return 0
    with open(seed_path, "r", encoding="utf-8") as f:
        raw = f.read()
    root = ET.fromstring(f"<apns>{raw}</apns>")
    added = 0
    for el in root.findall("apn"):
        if _append_apn_element(el, seen, entries, key_to_idx, strip_tag=True):
            added += 1
    return added


def collect_samsung_apns(apns_dir, seen, entries, key_to_idx):
    if not apns_dir or not os.path.isdir(apns_dir):
        return 0
    added = 0
    for xml_path in sorted(glob.glob(os.path.join(apns_dir, "*.xml"))):
        root = ET.parse(xml_path).getroot()
        for el in root.findall("apn"):
            if _append_apn_element(el, seen, entries, key_to_idx, strip_tag=False):
                added += 1
    return added


def collect_omc_apns(omc_dir, seen, entries, key_to_idx, priority_seen=None, update_existing=False):
    if not os.path.isdir(omc_dir):
        print(f"[WARN] OMC dir not found: {omc_dir}", file=sys.stderr)
        return (0, 0)
    added = 0
    updated = 0
    cust_paths = []
    for rd, _, files in os.walk(omc_dir):
        if "customer.xml" in files:
            cust_paths.append(os.path.join(rd, "customer.xml"))
    for cust_path in sorted(cust_paths):
        try:
            root = ET.parse(cust_path).getroot()
        except ET.ParseError as e:
            print(f"[WARN] Skipping malformed {cust_path}: {e}", file=sys.stderr)
            continue

        net_map = {}
        all_mccmnc = set()
        for ni in root.findall(".//GeneralInfo/NetworkInfo"):
            mccmnc = (ni.findtext("MCCMNC") or "").strip()
            netname = (ni.findtext("NetworkName") or "").strip()
            if len(mccmnc) >= 5 and mccmnc.isdigit() and netname:
                net_map.setdefault(netname, []).append(mccmnc)
                all_mccmnc.add((netname, mccmnc))

        ims_profiles = set()
        for ph in root.findall(".//Connections/ProfileHandle"):
            netname = (ph.findtext("NetworkName") or "").strip()
            prof_ims = (ph.findtext("ProfIMS") or "").strip()
            if netname and prof_ims:
                ims_profiles.add((netname, prof_ims))

        for prof in root.findall(".//Connections/Profile"):
            netname = (prof.findtext("NetworkName") or "").strip()
            profname = (prof.findtext("ProfileName") or "").strip()
            apn = (prof.findtext("PSparam/APN") or "").strip()
            if not (netname and apn):
                continue
            is_ims = (netname, profname) in ims_profiles or "ims" in profname.lower() or apn.lower() == "ims"
            if not is_ims:
                continue

            ip_ver = IP_MAP.get((prof.findtext("IpVersion") or "").strip().lower(), "IPV4V6")
            roam_ver = IP_MAP.get((prof.findtext("RoamingIpVersion") or "").strip().lower(), ip_ver)
            auth = AUTH_MAP.get((prof.findtext("Auth") or "").strip().lower(), "")
            user = (prof.findtext("PSparam/UserId") or "").strip()
            pwd = (prof.findtext("PSparam/Password") or "").strip()

            for mccmnc in net_map.get(netname, []):
                # Skip 5-digit truncated form when 6-digit + "0" exists for the same carrier.
                if len(mccmnc) == 5 and (netname, mccmnc + "0") in all_mccmnc:
                    continue
                mcc, mnc = mccmnc[:3], mccmnc[3:]
                key = norm_key(mcc, mnc, apn)
                if update_existing and key in key_to_idx:
                    if priority_seen is not None and key in priority_seen:
                        continue
                    attrs = entries[key_to_idx[key]][1]
                    changed = (
                        attrs.get("protocol") != ip_ver
                        or attrs.get("roaming_protocol") != roam_ver
                    )
                    attrs["protocol"] = ip_ver
                    attrs["roaming_protocol"] = roam_ver
                    if auth:
                        attrs["authtype"] = auth
                    if user:
                        attrs["user"] = user
                    if pwd:
                        attrs["password"] = pwd
                    if priority_seen is not None:
                        priority_seen.add(key)
                    if changed:
                        updated += 1
                    continue
                if key in seen:
                    continue
                seen.add(key)
                attrs = {
                    "mcc": mcc,
                    "mnc": mnc,
                    "apn": apn,
                    "type": "ims",
                    "protocol": ip_ver,
                    "roaming_protocol": roam_ver,
                    "user_visible": "false",
                }
                if auth:
                    attrs["authtype"] = auth
                if user:
                    attrs["user"] = user
                if pwd:
                    attrs["password"] = pwd
                entries.append((f"{netname} {profname}".strip(), attrs))
                key_to_idx[key] = len(entries) - 1
                if priority_seen is not None:
                    priority_seen.add(key)
                added += 1
    return (added, updated)


def write_custom_apns(out_paths, raw_base, entries):
    lines = []
    used_carriers = set()
    for idx, (base_name, attrs) in enumerate(entries, 1):
        # Clean whitespace/control chars in carrier name and append unique non-colliding tag
        # so vendor/lineage/tools/custom_apns.py never matches an unrelated base APN line.
        clean_name = " ".join(base_name.replace('"', "").replace("<", "").replace(">", "").split())
        if not clean_name:
            clean_name = "IMS"
        tag = f"[SEC-IMS-{attrs['mcc']}{attrs['mnc']}-{idx}]"
        carrier = f"{clean_name} {tag}"
        if carrier in raw_base or carrier in used_carriers:
            raise RuntimeError(f"Carrier name collision: {carrier}")
        used_carriers.add(carrier)

        parts = [f'carrier="{escape(carrier)}"']
        for k in ALLOWED_ATTRS:
            if k in attrs:
                parts.append(f'{k}="{escape(attrs[k])}"')
        line = "  <apn " + " ".join(parts) + " />\n"
        # Verify single-line XML parses cleanly via minidom (as custom_apns.py does)
        ET.fromstring(line)
        lines.append(line)

    content = "".join(lines)
    for out_path in out_paths:
        os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
        with open(out_path, "w", encoding="utf-8") as f:
            f.write(content)
        print(f"[OK] Wrote {len(lines)} IMS APNs -> {out_path}")


def main():
    parser = argparse.ArgumentParser(description="Build extended IMS APN list for CUSTOM_APNS_FILE")
    parser.add_argument("--lineage-apns", default=DEFAULT_LINEAGE_APNS)
    parser.add_argument("--seed-apns", default=None)
    parser.add_argument("--samsung-dir", default=DEFAULT_SAMSUNG_DIR)
    parser.add_argument("--priority-omc-dir", nargs="*", default=[])
    parser.add_argument("--omc-dir", nargs="+", default=[DEFAULT_OMC_DIR])
    parser.add_argument("--out", nargs="+", required=True)
    args = parser.parse_args()

    seen, raw_base = load_lineage_base(args.lineage_apns)
    base_count = len(seen)
    entries = []
    key_to_idx = {}
    seed_count = collect_seed_apns(args.seed_apns, seen, entries, key_to_idx)
    samsung_count = collect_samsung_apns(args.samsung_dir, seen, entries, key_to_idx)

    priority_seen = set()
    prio_added = 0
    prio_updated = 0
    for d in args.priority_omc_dir:
        a, u = collect_omc_apns(d, seen, entries, key_to_idx, priority_seen, update_existing=True)
        prio_added += a
        prio_updated += u

    omc_added = 0
    for d in args.omc_dir:
        a, _ = collect_omc_apns(d, seen, entries, key_to_idx, update_existing=False)
        omc_added += a

    print(
        f"[INFO] Base Lineage IMS keys={base_count}, "
        f"+Seed={seed_count}, +Samsung={samsung_count}, "
        f"+PriorityOMC={prio_added} (updated={prio_updated}), "
        f"+FallbackOMC={omc_added}, total added={len(entries)}"
    )
    write_custom_apns(args.out, raw_base, entries)


if __name__ == "__main__":
    main()

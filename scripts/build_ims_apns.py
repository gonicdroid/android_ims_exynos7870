#!/usr/bin/env python3
"""
build_ims_apns.py - Generate an extended, deduplicated IMS APN override list
compatible with LineageOS CUSTOM_APNS_FILE (vendor/lineage/tools/custom_apns.py).

Sources:
  1. Samsung stock apns-conf XMLs (/home/gonic/lineage_17/APNS/*.xml)
  2. Samsung OMC customer.xml files (Klaxosaur OMC CSC archive)
  Filtered against vendor/lineage base apns-conf.xml to avoid duplicates.
"""

import argparse
import glob
import os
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


def collect_samsung_apns(apns_dir, seen, entries):
    for xml_path in sorted(glob.glob(os.path.join(apns_dir, "*.xml"))):
        root = ET.parse(xml_path).getroot()
        for el in root.findall("apn"):
            if not has_ims_type(el.get("type", "")):
                continue
            mcc = el.get("mcc", "").strip()
            mnc = el.get("mnc", "").strip()
            apn = el.get("apn", "").strip()
            if not (mcc and mnc and apn):
                continue
            key = norm_key(mcc, mnc, apn, el.get("mvno_type", ""), el.get("mvno_match_data", ""))
            if key in seen:
                continue
            seen.add(key)
            attrs = {}
            for k in ALLOWED_ATTRS:
                val = el.get(k)
                if val is None or val == "":
                    continue
                if k == "user_visible":
                    val = "false" if val in ("0", "false", "False") else "true"
                elif k == "protocol" or k == "roaming_protocol":
                    val = val.upper()
                attrs[k] = val
            if "protocol" not in attrs:
                attrs["protocol"] = "IPV4V6"
            if "roaming_protocol" not in attrs:
                attrs["roaming_protocol"] = attrs["protocol"]
            base_name = (el.get("carrier") or "IMS").strip()
            entries.append((base_name, attrs))


def collect_omc_apns(omc_dir, seen, entries):
    if not os.path.isdir(omc_dir):
        print(f"[WARN] OMC dir not found: {omc_dir}", file=sys.stderr)
        return
    for cust_path in sorted(glob.glob(os.path.join(omc_dir, "*", "conf", "customer.xml"))):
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
    parser.add_argument("--samsung-dir", default=DEFAULT_SAMSUNG_DIR)
    parser.add_argument("--omc-dir", default=DEFAULT_OMC_DIR)
    parser.add_argument("--out", nargs="+", required=True)
    args = parser.parse_args()

    seen, raw_base = load_lineage_base(args.lineage_apns)
    base_count = len(seen)
    entries = []
    collect_samsung_apns(args.samsung_dir, seen, entries)
    samsung_count = len(entries)
    collect_omc_apns(args.omc_dir, seen, entries)
    omc_count = len(entries) - samsung_count

    print(
        f"[INFO] Base Lineage IMS keys={base_count}, "
        f"+Samsung={samsung_count}, +OMC={omc_count}, total added={len(entries)}"
    )
    write_custom_apns(args.out, raw_base, entries)


if __name__ == "__main__":
    main()

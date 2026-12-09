#!/usr/bin/env python3
"""Công cụ kiểm tra, tra cứu, xuất CSV đối chiếu và đóng gói lại vi_VN.zip.

Cách dùng:
  python3 tools/review.py check                  # Kiểm tra hợp lệ XML, placeholder, thiếu dịch
  python3 tools/review.py search "Sales Order"   # Tìm chuỗi Anh hoặc Việt trong 74 file XML
  python3 tools/review.py export review.csv      # Xuất toàn bộ bảng đối chiếu EN-VI mở bằng Excel/Numbers
  python3 tools/review.py pack                   # Kiểm tra và đóng gói lại vi_VN.zip sau khi sửa XML
"""
import csv, glob, os, re, sys, zipfile
import xml.etree.ElementTree as ET

XML_DIR = "data/vi_VN"
ZIP_OUT = "vi_VN.zip"
PH = re.compile(r"\{\d+[^}]*\}|@[#$]?[A-Za-z_][A-Za-z0-9_.#$:]*@|%[sdf]|\$\{[^}]*\}|</?[A-Za-z][^<>]*>|\\n")
COL_LIMITS = {
    "Name": 60, "PrintName": 60, "PO_Name": 60, "PO_PrintName": 60,
    "RegionName": 60, "Title": 60, "DomainLabel": 60, "RangeLabel": 60,
    "PrintNameSuffix": 60, "Greeting": 60,
    "Description": 255, "PO_Description": 255, "Placeholder": 255,
    "Placeholder2": 255, "Meta_Keywords": 255,
    "CurSymbol": 10, "UOMSymbol": 10, "TaxIndicator": 10,
}


def iter_rows():
    for path in sorted(glob.glob(os.path.join(XML_DIR, "*.xml"))):
        root = ET.parse(path).getroot()
        table = root.get("table")
        for row in root.findall("row"):
            rid = row.get("id") or row.get("uuid") or ""
            for v in row.findall("value"):
                en = v.get("original") or ""
                vi = v.text or ""
                if en.strip():
                    yield os.path.basename(path), table, rid, v.get("column"), en, vi


def cmd_check():
    files = sorted(glob.glob(os.path.join(XML_DIR, "*.xml")))
    bad_xml = bad_ph = empty_vi = too_long = total = 0
    for path in files:
        try:
            root = ET.parse(path).getroot()
        except Exception as e:  # noqa
            print(f"[XML LỖI] {os.path.basename(path)}: {e}")
            bad_xml += 1
            continue
        for row in root.findall("row"):
            for v in row.findall("value"):
                en, vi = v.get("original") or "", v.text or ""
                if not en.strip():
                    continue
                total += 1
                col = v.get("column")
                lim = COL_LIMITS.get(col, 2000)
                if not vi.strip():
                    empty_vi += 1
                elif sorted(PH.findall(en)) != sorted(PH.findall(vi)):
                    bad_ph += 1
                    print(f"[PLACEHOLDER] {os.path.basename(path)} id={row.get('id')} {col}: {en[:60]} -> {vi[:60]}")
                elif len(vi) > lim:
                    too_long += 1
                    print(f"[QUÁ DÀI] {os.path.basename(path)} id={row.get('id')} {col}: {len(vi)} > {lim}")
    print(f"Đã kiểm tra {len(files)} file ({total} giá trị): XML lỗi={bad_xml}, rỗng={empty_vi}, lệch placeholder={bad_ph}, quá dài={too_long}")
    return 0 if (bad_xml == 0 and empty_vi == 0 and bad_ph == 0 and too_long == 0) else 1


def cmd_search(kw):
    kw_l = kw.lower()
    hits = 0
    for fname, table, rid, col, en, vi in iter_rows():
        if kw_l in en.lower() or kw_l in vi.lower():
            hits += 1
            if hits <= 50:
                print(f"[{table}.{col} #{rid}] {en}  ==>  {vi}")
    print(f"Tổng kết quả: {hits}" + (" (chỉ hiện 50 dòng đầu)" if hits > 50 else ""))


def cmd_export(out_csv):
    with open(out_csv, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f)
        w.writerow(["File", "Table", "RowID", "Column", "English", "Vietnamese"])
        n = 0
        for rec in iter_rows():
            w.writerow(rec)
            n += 1
    print(f"Đã xuất {n} dòng đối chiếu vào {out_csv} (UTF-8 BOM, mở trực tiếp bằng Excel/Numbers)")


def cmd_pack():
    if cmd_check() != 0:
        print("Dừng đóng gói vì có lỗi.")
        sys.exit(1)
    files = sorted(glob.glob(os.path.join(XML_DIR, "*.xml")))
    with zipfile.ZipFile(ZIP_OUT, "w", zipfile.ZIP_DEFLATED) as zf:
        for p in files:
            zf.write(p, os.path.basename(p))
    print(f"Đã đóng gói {len(files)} file vào {ZIP_OUT}")


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "check"
    if cmd == "check":
        sys.exit(cmd_check())
    elif cmd == "search" and len(sys.argv) > 2:
        cmd_search(sys.argv[2])
    elif cmd == "export":
        cmd_export(sys.argv[2] if len(sys.argv) > 2 else "review_vi_VN.csv")
    elif cmd == "pack":
        cmd_pack()
    else:
        print(__doc__)

#!/usr/bin/env python3
"""Gán danh sách triệu chứng do con người soạn cho các chất mới còn thiếu.

    python tools/add_symptoms.py

Luật: chỉ chép lại câu chữ có sẵn trong phần mô tả của Google Doc, không bổ sung
thông tin y khoa mới. Chỉ viết vào tools/raw/*.txt (doc-driven) — không sửa assets/.
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "tools" / "raw"
DOC = ROOT / "tools" / "raw" / "_google_doc.txt"

SYMTYPES = {
    # id -> (early, severe)
    "phan-hoa": (
        ["ngứa mũi, hắt hơi, chảy nước mũi", "khó thở, khò khè, khởi phát cơn hen"],
        ["sưng lưỡi, sưng họng, khàn tiếng, khó nuốt", "choáng, ngất, tím tái, khó thở nặng"],
    ),
    "benzen": (
        ["chóng mặt, đau đầu, buồn ngủ, buồn nôn"],
        ["rối loạn nhịp tim, co giật, mất ý thức, ức chế thần kinh trung ương"],
    ),
    "nam-moc": (
        ["nghẹt mũi, hắt hơi, ho, khò khè, kích ứng mắt, phát ban"],
        ["khó thở nặng, tím tái, đau ngực, rối loạn ý thức, bệnh nhiễm nấm ở người suy giảm miễn dịch"],
    ),
    "ozone-mat-dat": (
        ["ho, đau rát họng, tức ngực, khó thở, khò khè"],
        ["khó thở nhiều, tím tái, đau ngực, lú lẫn, giảm ý thức"],
    ),
    "bui-min": (
        ["ho, khó thở, khò khè, tức ngực"],
        ["khó thở tăng dần, đau ngực, tím tái, lú lẫn, ngất"],
    ),
    "hat-cherry": (
        ["buồn nôn, nôn, đau bụng, tiêu chảy, chóng mặt, vã mồ hôi, yếu người, lú lẫn"],
        ["khó thở, co giật, bất tỉnh, tụt huyết áp"],
    ),
    "van-nien-thanh": (
        ["đau rát miệng, sưng môi/lưỡi, tăng tiết nước bọt, khàn tiếng, khó nuốt"],
        ["sưng lưỡi/họng, khó thở, không nuốt được nước bọt, tím tái, phù đường thở"],
    ),
    "manchineel": (
        ["đỏ da, ngứa, phát ban, phồng rộp", "viêm kết mạc, đau mắt", "đau bụng, buồn nôn, nôn"],
        ["khó thở, khàn tiếng, sưng họng, choáng, bất tỉnh, mất nước, rối loạn điện giải"],
    ),
    "methylisothiazolinone": (
        ["đỏ da, ngứa, phát ban, sưng mí mắt"],
        ["khó thở, sưng môi/lưỡi, choáng, ngất"],
    ),
    "chuoi-ngoc-bi": (
        ["đau bụng, buồn nôn, nôn, tiêu chảy, buồn ngủ bất thường"],
        ["lú lẫn, bất tỉnh, co giật, nôn nhiều, tiêu chảy nặng"],
    ),
    "van-tue": (
        ["đau bụng, buồn nôn, nôn, tiêu chảy, chóng mặt, yếu người"],
        ["vàng da, rối loạn ý thức, co giật, tổn thương gan"],
    ),
    "hat-dieu-tho": (
        ["đau rát miệng họng, nôn ói, đau bụng, phồng rộp da, tổn thương mắt"],
        ["sưng môi, khàn tiếng, khó thở, choáng (phản vệ)"],
    ),
    "hoa-tien-ong": (
        ["buồn nôn, nôn, đau bụng, tiêu chảy, phát ban", "sốt", "chảy máu mũi"],
        ["nôn có máu, phân đen, lơ mơ, khó thở"],
    ),
    "nhua-xoai": (
        ["ngứa, đỏ, sưng, nổi ban, phồng rộp vùng tiếp xúc"],
        ["sưng môi/lưỡi, khó thở, choáng, ngất (phản vệ toàn thân)"],
    ),
    "white-snakeroot": (
        ["mệt mỏi, chán ăn, yếu cơ, đau bụng, buồn nôn, nôn, táo bón"],
        ["yếu cơ tiến triển, run nhiều, lú lẫn, ngất, rối loạn ý thức"],
    ),
}


def blocks(text):
    """Chia text thành head + danh sách (title, body lines)."""
    head, out, cur = [], [], None
    for ln in text.splitlines(keepends=True):
        if ln.startswith("### ") or ln.startswith("## "):
            if cur:
                out.append(cur)
            cur = [ln, []]
        elif cur is None:
            head.append(ln)
        else:
            cur[1].append(ln)
    if cur:
        out.append(cur)
    return head, out


def has(body, key):
    for ln in body:
        if re.match(rf"^- {key}:", ln):
            return True
    return False


def setf(body, key, val):
    out, done = [], False
    for ln in body:
        if re.match(rf"^- {key}:", ln) and not done:
            out.append(f"- {key}: {val}\n")
            done = True
        else:
            out.append(ln)
    if not done:
        out.append(f"- {key}: {val}\n")
    return out


def main() -> int:
    """Chèn early/severe vào tools/raw/*.txt (sau split_doc, trước sync_wiki)."""
    total = len(SYMTYPES)
    applied, skipped = [], []
    files = sorted(f for f in RAW.glob("*.txt") if not f.name.startswith("_"))
    texts = {f: f.read_text(encoding="utf-8") for f in files}

    for tid in sorted(SYMTYPES):
        early, severe = SYMTYPES[tid]
        hit = False
        for f, txt in texts.items():
            head, bs = blocks(txt)
            touched = False
            for _title, body in bs:
                joined = "".join(body)
                if not re.search(rf"- id:\s*{re.escape(tid)}", joined):
                    continue
                hit = True
                if re.search(r"- earlySymptoms:", joined) or re.search(r"- severeSymptoms:", joined):
                    skipped.append(tid)
                    break
                ins = [f"- earlySymptoms: {', '.join(early)}\n",
                       f"- severeSymptoms: {', '.join(severe)}\n"]
                out, done = [], False
                for ln in body:
                    if re.match(r"- symptoms:", ln):
                        out.extend(ins)
                        done = True
                    elif not done and re.match(r"- severity:", ln):
                        out.append(ln)
                        out.extend(ins)
                        done = True
                    else:
                        out.append(ln)
                if not done:
                    out.extend(ins)
                body[:] = out
                touched = True
                break
            if touched:
                texts[f] = "".join(head) + "".join(t + "".join(b) for t, b in bs)
                applied.append(tid)
                break
        if not hit:
            skipped.append(tid + " (không thấy trong raw)")

    for f, txt in texts.items():
        f.write_text(txt, encoding="utf-8")

    print(f"[ok] chèn triệu chứng {len(applied)}/{total}")
    if skipped:
        print("[skip]", skipped)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

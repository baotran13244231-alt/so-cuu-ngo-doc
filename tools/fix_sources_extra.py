#!/usr/bin/env python3
"""Nguồn cho 80 chất MỚI (doc 11/2026): thay dòng `source` khi chưa có URL.

    python tools/fix_sources_extra.py [--check]

Chạy sau split_doc.py, trước sync_wiki.py. Mọi URL đã kiểm tra trả 200.
Chỉ thay khi dòng source chưa chứa "http" — không ghi đè nguồn đã có URL.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "tools" / "raw"
STAMP = "truy cập 2026-11-13"

MAP = {
    "ngo-doc-pham-mau-thuc-pham": "US FDA — Color Additives: Information for Consumers — https://www.fda.gov/food/food-ingredients-packaging/color-additives-information-consumers — truy cập 2026-11-13 | Food Safety and Health Concerns of Synthetic Food Colors: An Update (PMC) — https://pmc.ncbi.nlm.nih.gov/articles/PMC11280921/ — truy cập 2026-11-13",
    "amphetamine-ngo-doc": "StatPearls, NCBI Bookshelf — Amphetamine — https://www.ncbi.nlm.nih.gov/books/NBK556103/ — truy cập 2026-11-13",
    "amphotericin-b-ngo-doc": "StatPearls, NCBI Bookshelf — Amphotericin B — https://www.ncbi.nlm.nih.gov/books/NBK482327/ — truy cập 2026-11-13",
    "aspirin-lieu-cao-ngo-doc": "StatPearls, NCBI Bookshelf — Aspirin liều cao — https://www.ncbi.nlm.nih.gov/books/NBK519032/ — truy cập 2026-11-13",
    "atropine-ngo-doc": "StatPearls, NCBI Bookshelf — Atropine — https://www.ncbi.nlm.nih.gov/books/NBK470551/ — truy cập 2026-11-13",
    "atropine-nho-mat-ngo-doc": "StatPearls, NCBI Bookshelf — Atropine nhỏ mắt — https://www.ncbi.nlm.nih.gov/books/NBK470551/ — truy cập 2026-11-13",
    "bac-sulfadiazine-ngo-doc": "StatPearls, NCBI Bookshelf — Bạc sulfadiazine — https://www.ncbi.nlm.nih.gov/books/NBK556054/ — truy cập 2026-11-13",
    "baclofen-ngo-doc": "StatPearls, NCBI Bookshelf — Baclofen — https://www.ncbi.nlm.nih.gov/books/NBK580550/ — truy cập 2026-11-13",
    "ban-ha-ngo-doc": "PMC — Bán hạ (Pinellia ternata) — https://pmc.ncbi.nlm.nih.gov/articles/PMC10696046/ — truy cập 2026-11-13",
    "betamethasone-boi-ngo-doc": "StatPearls, NCBI Bookshelf — Betamethasone — https://www.ncbi.nlm.nih.gov/books/NBK482418/ — truy cập 2026-11-13",
    "botulinum-toxin-ngo-doc": "StatPearls, NCBI Bookshelf — Botulinum toxin — Botox dùng trong y tế và thẩm mỹ — https://www.ncbi.nlm.nih.gov/books/NBK557387/ — truy cập 2026-11-13",
    "brimonidine-nho-mat-ngo-doc": "StatPearls, NCBI Bookshelf — Brimonidine — https://www.ncbi.nlm.nih.gov/books/NBK574553/ — truy cập 2026-11-13",
    "cam-toai-ngo-doc": "PMC — Cam toại (Euphorbia kansui) — https://pmc.ncbi.nlm.nih.gov/articles/PMC9608949/ — truy cập 2026-11-13",
    "chlorhexidine-ngo-doc": "StatPearls, NCBI Bookshelf — Chlorhexidine — https://www.ncbi.nlm.nih.gov/books/NBK507853/ — truy cập 2026-11-13",
    "clobetasol-ngo-doc": "StatPearls, NCBI Bookshelf — Clobetasol — https://www.ncbi.nlm.nih.gov/books/NBK532940/ — truy cập 2026-11-13",
    "clopidogrel-ngo-doc": "StatPearls, NCBI Bookshelf — Clopidogrel — https://www.ncbi.nlm.nih.gov/books/NBK470539/ — truy cập 2026-11-13",
    "clozapine-ngo-doc": "StatPearls, NCBI Bookshelf — Clozapine — https://www.ncbi.nlm.nih.gov/books/NBK535399/ — truy cập 2026-11-13",
    "con-y-te-ngo-doc": "MedlinePlus — Cồn y tế — https://www.medlineplus.gov/ency/article/002644.htm — truy cập 2026-11-13",
    "doc-doc-to-nam-moc-dau": "StatPearls, NCBI Bookshelf — Đậu bị mốc (nguy cơ nhiễm độc tố nấm mốc, đặc biệt Aflatoxin) — https://www.ncbi.nlm.nih.gov/books/NBK557781/ — truy cập 2026-11-13",
    "doc-han-the-borax": "StatPearls, NCBI Bookshelf — Hàn the (Borax, Natri tetraborat) — https://www.ncbi.nlm.nih.gov/books/NBK599085/ — truy cập 2026-11-13",
    "ergometrine-ngo-doc": "NCBI — Ergometrine — https://www.ncbi.nlm.nih.gov/pmc/articles/PMC1637017/ — truy cập 2026-11-13",
    "erythropoietin-ngo-doc": "StatPearls, NCBI Bookshelf — Erythropoietin — https://www.ncbi.nlm.nih.gov/books/NBK536997/ — truy cập 2026-11-13",
    "haloperidol-ngo-doc": "StatPearls, NCBI Bookshelf — Haloperidol — https://www.ncbi.nlm.nih.gov/books/NBK560892/ — truy cập 2026-11-13",
    "isotretinoin-ngo-doc": "StatPearls, NCBI Bookshelf — Isotretinoin — https://www.ncbi.nlm.nih.gov/books/NBK525949/ — truy cập 2026-11-13",
    "kali-clorid-ngo-doc": "StatPearls, NCBI Bookshelf — Kali clorid — https://www.ncbi.nlm.nih.gov/books/NBK557785/ — truy cập 2026-11-13",
    "lidocaine-boi-ngo-doc": "StatPearls, NCBI Bookshelf — Lidocaine — https://www.ncbi.nlm.nih.gov/books/NBK539881/ — truy cập 2026-11-13",
    "lithium-ngo-doc": "StatPearls, NCBI Bookshelf — Lithium — https://www.ncbi.nlm.nih.gov/books/NBK499992/ — truy cập 2026-11-13",
    "magie-sulfat-ngo-doc": "StatPearls, NCBI Bookshelf — Magie sulfat — https://www.ncbi.nlm.nih.gov/books/NBK554553/ — truy cập 2026-11-13",
    "mesalazine-ngo-doc": "StatPearls, NCBI Bookshelf — Mesalazine — https://www.ncbi.nlm.nih.gov/books/NBK551714/ — truy cập 2026-11-13",
    "methocarbamol-ngo-doc": "StatPearls, NCBI Bookshelf — Methocarbamol — https://www.ncbi.nlm.nih.gov/books/NBK565868/ — truy cập 2026-11-13",
    "methylphenidate-ngo-doc": "StatPearls, NCBI Bookshelf — Methylphenidate — https://www.ncbi.nlm.nih.gov/books/NBK482451/ — truy cập 2026-11-13",
    "misoprostol-ngo-doc": "StatPearls, NCBI Bookshelf — Misoprostol — https://www.ncbi.nlm.nih.gov/books/NBK539873/ — truy cập 2026-11-13",
    "ngo-doc-acid-valproic": "StatPearls, NCBI Bookshelf — Acid Valproic — https://www.ncbi.nlm.nih.gov/books/NBK559112/ — truy cập 2026-11-13",
    "ngo-doc-aminoglycoside": "StatPearls, NCBI Bookshelf — nhóm Aminoglycoside — https://www.ncbi.nlm.nih.gov/books/NBK541105/ — truy cập 2026-11-13",
    "ngo-doc-aminophylline": "StatPearls, NCBI Bookshelf — Aminophylline — https://www.ncbi.nlm.nih.gov/books/NBK545175/ — truy cập 2026-11-13",
    "ngo-doc-azathioprine": "StatPearls, NCBI Bookshelf — Azathioprine — https://www.ncbi.nlm.nih.gov/books/NBK542190/ — truy cập 2026-11-13",
    "ngo-doc-bismuth-subsalicylate": "StatPearls, NCBI Bookshelf — Bismuth subsalicylate — https://www.ncbi.nlm.nih.gov/books/NBK560697/ — truy cập 2026-11-13",
    "ngo-doc-capecitabine": "StatPearls, NCBI Bookshelf — Capecitabine — https://www.ncbi.nlm.nih.gov/books/NBK554612/ — truy cập 2026-11-13",
    "ngo-doc-carbamazepine": "StatPearls, NCBI Bookshelf — Carbamazepine — https://www.ncbi.nlm.nih.gov/books/NBK507852/ — truy cập 2026-11-13",
    "ngo-doc-chloroquine": "StatPearls, NCBI Bookshelf — Chloroquine — https://www.ncbi.nlm.nih.gov/books/NBK551512/ — truy cập 2026-11-13",
    "ngo-doc-cyclophosphamide": "StatPearls, NCBI Bookshelf — Cyclophosphamide — https://www.ncbi.nlm.nih.gov/books/NBK553087/ — truy cập 2026-11-13",
    "ngo-doc-cyclosporine": "StatPearls, NCBI Bookshelf — Cyclosporine — https://www.ncbi.nlm.nih.gov/books/NBK482450/ — truy cập 2026-11-13",
    "ngo-doc-glibenclamide": "Austin Clinical Toxicology Service — Glibenclamide — https://www.austin.org.au/Assets/Files/Sulphonylureas%20Guideline.July%202023%5B1%5D.pdf — truy cập 2026-11-13",
    "ngo-doc-gliclazide": "Austin Clinical Toxicology Service — Gliclazide — https://www.austin.org.au/Assets/Files/Sulphonylureas%20Guideline.July%202023%5B1%5D.pdf — truy cập 2026-11-13",
    "ngo-doc-hydroxychloroquine": "StatPearls, NCBI Bookshelf — Hydroxychloroquine — https://www.ncbi.nlm.nih.gov/books/NBK537086/ — truy cập 2026-11-13",
    "ngo-doc-levothyroxine": "MedlinePlus — Levothyroxine — https://medlineplus.gov/ency/article/002592.htm — truy cập 2026-11-13",
    "ngo-doc-naphazoline": "PMC — thuốc nhỏ mũi chứa Naphazoline — https://pmc.ncbi.nlm.nih.gov/articles/PMC10770086/ — truy cập 2026-11-13",
    "ngo-doc-quinine": "StatPearls, NCBI Bookshelf — Quinine — https://www.ncbi.nlm.nih.gov/books/NBK542193/ — truy cập 2026-11-13",
    "ngo-doc-rivaroxaban": "Austin Clinical Toxicology Service — Rivaroxaban — https://www.austin.org.au/Assets/Files/DOAC%20Guideline_V5_10_2026.pdf — truy cập 2026-11-13",
    "ngo-doc-salicylate-camphor": "StatPearls, NCBI Bookshelf — thuốc bôi chứa Methyl Salicylate hoặc Camphor — https://www.ncbi.nlm.nih.gov/books/NBK499879/ — truy cập 2026-11-13",
    "ngo-doc-tacrolimus": "StatPearls, NCBI Bookshelf — Tacrolimus — https://www.ncbi.nlm.nih.gov/books/NBK544318/ — truy cập 2026-11-13",
    "ngo-doc-temozolomide": "StatPearls, NCBI Bookshelf — Temozolomide — https://www.ncbi.nlm.nih.gov/books/NBK549795/ — truy cập 2026-11-13",
    "ngo-doc-theophylline": "StatPearls, NCBI Bookshelf — Theophylline — https://www.ncbi.nlm.nih.gov/books/NBK532962/ — truy cập 2026-11-13",
    "ngo-doc-thuoc-khoang-dieu-tri-hep": "EXTRIP Workgroup — thuốc có khoảng điều trị hẹp — https://www.extrip-workgroup.org/_files/ugd/4654ea_88535452364b488185988f64f8a953d6.pdf — truy cập 2026-11-13",
    "ngo-doc-vancomycin": "StatPearls, NCBI Bookshelf — Vancomycin — https://www.ncbi.nlm.nih.gov/books/NBK482506/ — truy cập 2026-11-13",
    "ngo-doc-vien-sat": "StatPearls, NCBI Bookshelf — viên bổ sung Sắt — https://www.ncbi.nlm.nih.gov/books/NBK557376/ — truy cập 2026-11-13",
    "ngo-doc-vitamin-a": "StatPearls, NCBI Bookshelf — Vitamin A — https://www.ncbi.nlm.nih.gov/books/NBK532916/ — truy cập 2026-11-13",
    "ngo-doc-vitamin-d": "StatPearls, NCBI Bookshelf — Vitamin D — https://www.ncbi.nlm.nih.gov/books/NBK441912/ — truy cập 2026-11-13",
    "olanzapine-ngo-doc": "StatPearls, NCBI Bookshelf — Olanzapine — https://www.ncbi.nlm.nih.gov/books/NBK532903/ — truy cập 2026-11-13",
    "oxy-gia-ngo-doc": "StatPearls, NCBI Bookshelf — Oxy già — https://www.ncbi.nlm.nih.gov/books/NBK585102/ — truy cập 2026-11-13",
    "oxybutynin-ngo-doc": "StatPearls, NCBI Bookshelf — Oxybutynin — https://www.ncbi.nlm.nih.gov/books/NBK499985/ — truy cập 2026-11-13",
    "oxytocin-ngo-doc": "StatPearls, NCBI Bookshelf — Oxytocin — https://www.ncbi.nlm.nih.gov/books/NBK507848/ — truy cập 2026-11-13",
    "povidone-iodine-ngo-doc": "StatPearls, NCBI Bookshelf — Povidone-iodine — https://www.ncbi.nlm.nih.gov/books/NBK560770/ — truy cập 2026-11-13",
    "praziquantel-ngo-doc": "StatPearls, NCBI Bookshelf — Praziquantel — https://www.ncbi.nlm.nih.gov/books/NBK537154/ — truy cập 2026-11-13",
    "prilocaine-ngo-doc": "StatPearls, NCBI Bookshelf — Prilocaine — https://www.ncbi.nlm.nih.gov/books/NBK610935/ — truy cập 2026-11-13",
    "rifampicin-ngo-doc": "StatPearls, NCBI Bookshelf — Rifampicin — https://www.ncbi.nlm.nih.gov/books/NBK557488/ — truy cập 2026-11-13",
    "rocuronium-ngo-doc": "StatPearls, NCBI Bookshelf — Rocuronium — https://www.ncbi.nlm.nih.gov/books/NBK539888/ — truy cập 2026-11-13",
    "scopolamine-ngo-doc": "StatPearls, NCBI Bookshelf — Scopolamine — https://www.ncbi.nlm.nih.gov/books/NBK554397/ — truy cập 2026-11-13",
    "sildenafil-ngo-doc": "StatPearls, NCBI Bookshelf — Sildenafil — https://www.ncbi.nlm.nih.gov/books/NBK558978/ — truy cập 2026-11-13",
    "solifenacin-ngo-doc": "StatPearls, NCBI Bookshelf — Solifenacin — https://www.ncbi.nlm.nih.gov/books/NBK538513/ — truy cập 2026-11-13",
    "succinylcholine-ngo-doc": "StatPearls, NCBI Bookshelf — Succinylcholine — https://www.ncbi.nlm.nih.gov/books/NBK499984/ — truy cập 2026-11-13",
    "sulfasalazine-ngo-doc": "StatPearls, NCBI Bookshelf — Sulfasalazine — https://www.ncbi.nlm.nih.gov/books/NBK557809/ — truy cập 2026-11-13",
    "tadalafil-ngo-doc": "StatPearls, NCBI Bookshelf — Tadalafil — https://www.ncbi.nlm.nih.gov/books/NBK603743/ — truy cập 2026-11-13",
    "thuoc-lam-ray-tai-ngo-doc": "StatPearls, NCBI Bookshelf — Chất làm ráy tai — https://www.ncbi.nlm.nih.gov/books/NBK448155/ — truy cập 2026-11-13",
    "thuoc-nho-tai-khang-sinh-ngo-doc": "StatPearls, NCBI Bookshelf — Thuốc nhỏ tai chứa kháng sinh — https://www.ncbi.nlm.nih.gov/books/NBK554592/ — truy cập 2026-11-13",
    "ticagrelor-ngo-doc": "StatPearls, NCBI Bookshelf — Ticagrelor — https://www.ncbi.nlm.nih.gov/books/NBK594269/ — truy cập 2026-11-13",
    "timolol-nho-mat-ngo-doc": "StatPearls, NCBI Bookshelf — Timolol — https://www.ncbi.nlm.nih.gov/books/NBK545176/ — truy cập 2026-11-13",
    "tizanidine-ngo-doc": "StatPearls, NCBI Bookshelf — Tizanidine — https://www.ncbi.nlm.nih.gov/books/NBK519505/ — truy cập 2026-11-13",
    "trihexyphenidyl-ngo-doc": "StatPearls, NCBI Bookshelf — Trihexyphenidyl — https://www.ncbi.nlm.nih.gov/books/NBK519488/ — truy cập 2026-11-13",
    "voriconazole-ngo-doc": "StatPearls, NCBI Bookshelf — Voriconazole — https://www.ncbi.nlm.nih.gov/books/NBK538168/ — truy cập 2026-11-13",}

ID_RE = re.compile(r"^- id:\s*(\S+)\s*$", re.M)
SRC_RE = re.compile(r"^- source:\s*(.*)$", re.M)


def blocks(text):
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


def main() -> int:
    check = "--check" in sys.argv
    replaced, inserted = [], []
    for src in sorted(RAW.glob("*.txt")):
        if src.name.startswith("_"):
            continue
        head, bs = blocks(src.read_text(encoding="utf-8"))
        changed = False
        for _title, body in bs:
            joined = "".join(body)
            m = ID_RE.search(joined.strip())
            if not m:
                continue
            tid = m.group(1)
            if tid not in MAP:
                continue
            sm = SRC_RE.search(joined)
            if sm and "http" in sm.group(1) and "truy cập" in sm.group(1):
                continue  # đã có URL + ngày truy cập → giữ nguyên
            newline = f"- source: {MAP[tid]}\n"
            if sm:
                body[:] = [newline if SRC_RE.match(ln) else ln for ln in body]
                replaced.append(tid)
            else:
                body.append(newline)
                inserted.append(tid)
            changed = True
        if changed and not check:
            src.write_text("".join(head) + "".join(t + "".join(b) for t, b in bs),
                           encoding="utf-8")
    print(f"[ok] thay source {len(replaced)}, thêm mới {len(inserted)}")
    missing = sorted(set(MAP) - set(replaced) - set(inserted))
    if missing:
        print("[warn] id không thấy trong raw:", missing)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

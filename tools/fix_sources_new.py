#!/usr/bin/env python3
"""Nguồn cho 22 chất MỚI (doc 11/2026) + dọn URL dính dấu phẩy.

Chạy sau split_doc.py, trước sync_wiki.py:
    python tools/fix_sources_new.py [--check]

Mọi URL dưới đây đã kiểm tra trả 200 (curl -L, 2026-11-13).
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "tools" / "raw"
STAMP = "truy cập 2026-11-13"

MAP = {
    "cloramin": (
        "US EPA — Drinking Water Health Criteria Document: Chloramines — "
        "https://www.epa.gov/dwreginfo/drinking-water-health-criteria-document-chloramines — " + STAMP +
        " | US EPA — Chloramines in Drinking Water — "
        "https://www.epa.gov/dwreginfo/chloramines-drinking-water — " + STAMP),
    "dau-hoa": (
        "UK Health Security Agency — Kerosene: General Information — "
        "https://www.gov.uk/government/publications/kerosene-properties-incident-management-and-toxicology/"
        "kerosene-general-information — " + STAMP +
        " | MedlinePlus — Kerosene Poisoning — "
        "https://medlineplus.gov/ency/article/002807.htm — " + STAMP),
    "methylisothiazolinone": (
        "DermNet NZ — Methylisothiazolinone Allergy — "
        "https://dermnetnz.org/topics/methylisothiazolinone-allergy — " + STAMP +
        " | DermNet NZ — Isothiazolinone Mix Allergy — "
        "https://dermnetnz.org/topics/isothiazolinone-mix-allergy — " + STAMP),
    "metformin": (
        "StatPearls, NCBI Bookshelf — Metformin-Associated Lactic Acidosis (MALA) — "
        "https://www.ncbi.nlm.nih.gov/books/NBK580485/ — " + STAMP +
        " | Austin Clinical Toxicology Service — Metformin Guideline, 07/2024 — "
        "https://www.austin.org.au/Assets/Files/Metformin%20Guideline_July%202024.pdf — " + STAMP +
        " | California Poison Control System — Metformin-Associated Lactic Acidosis — "
        "https://calpoison.org/content/mala-metformin-associated-lactic-acidosis — " + STAMP),
    "chloramphenicol": (
        "Medicines.org.uk — Chloramphenicol Summary of Product Characteristics — "
        "https://www.medicines.org.uk/emc/product/14433/smpc — " + STAMP +
        " | New Zealand Medsafe — Chloramphenicol Data Sheet — "
        "https://www.medsafe.govt.nz/profs/datasheet/c/ChloramphenicolLink.pdf — " + STAMP),
    "phenobarbital": (
        "MedlinePlus — Phenobarbital Overdose — "
        "https://medlineplus.gov/ency/article/002530.htm — " + STAMP +
        " | MedlinePlus — Phenobarbital Drug Information — "
        "https://medlineplus.gov/druginfo/meds/a682007.html — " + STAMP),
    "epinephrine": (
        "DailyMed — Epinephrine Injection, Prescribing Information — "
        "https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=ef18a92f-ba83-4bb0-808b-d09d736f6a81 — "
        + STAMP),
    "hat-dieu-tho": (
        "PMC — Cashew Nut Shell Liquid induced contact dermatitis (case report) — "
        "https://pmc.ncbi.nlm.nih.gov/articles/PMC4759998/ — " + STAMP +
        " | PubChem — Anacardic Acid — "
        "https://pubchem.ncbi.nlm.nih.gov/compound/Anacardic-acid — " + STAMP),
    "nhua-xoai": (
        "DermNet NZ — Mango (Mangifera indica) Allergy and Contact Dermatitis — "
        "https://dermnetnz.org/topics/mango — " + STAMP),
    "hat-cherry": (
        "Poison Control — I Swallowed a Cherry Pit — "
        "https://www.poison.org/articles/i-swallowed-a-cherry-pit-184 — " + STAMP),
    "ozone-mat-dat": (
        "US EPA — Health Effects of Ozone Pollution — "
        "https://www.epa.gov/ground-level-ozone-pollution/health-effects-ozone-pollution — " + STAMP +
        " | US EPA — Ground-level Ozone Basics — "
        "https://www.epa.gov/ground-level-ozone-pollution/ground-level-ozone-basics — " + STAMP),
    "bui-min": (
        "US EPA — Health and Environmental Effects of Particulate Matter (PM) — "
        "https://www.epa.gov/pm-pollution/health-and-environmental-effects-particulate-matter-pm — " + STAMP),
    "benzen": (
        "ATSDR — Benzene ToxFAQs — "
        "https://wwwn.cdc.gov/TSP/ToxFAQs/ToxFAQsDetails.aspx?faqid=38&toxid=14 — " + STAMP +
        " | ATSDR — Toxicological Profile for Benzene — "
        "https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=40&tid=14 — " + STAMP),
    "phan-hoa": (
        "healthdirect Australia — Pollen Allergy — "
        "https://www.healthdirect.gov.au/conditions/allergies/pollen-allergy — " + STAMP),
    "nam-moc": (
        "US EPA — Mold and Health — https://www.epa.gov/mold/mold-and-health — " + STAMP +
        " | US EPA — Can Mold Cause Health Problems? — "
        "https://www.epa.gov/mold/can-mold-cause-health-problems — " + STAMP),
    "o-dau-aconitum": (
        "StatPearls, NCBI Bookshelf — Aconite Poisoning — "
        "https://www.ncbi.nlm.nih.gov/books/NBK430866/ — " + STAMP),
    "van-nien-thanh": (
        "MedlinePlus — Dieffenbachia Poisoning — "
        "https://medlineplus.gov/ency/article/002866.htm — " + STAMP +
        " | ASPCA Animal Poison Control — Aglaonema — "
        "https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants/aglaonema — " + STAMP),
    "hoa-tien-ong": (
        "ASPCA Animal Poison Control — Hyacinth (Hyacinthus orientalis) — "
        "https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants/hyacinth — " + STAMP +
        " | NC State Extension Plant Toolbox — Hyacinthus orientalis — "
        "https://plants.ces.ncsu.edu/plants/hyacinthus-orientalis/ — " + STAMP),
    "chuoi-ngoc-bi": (
        "NC State Extension Plant Toolbox — Duranta erecta — "
        "https://plants.ces.ncsu.edu/plants/duranta-erecta/ — " + STAMP),
    "van-tue": (
        "NC State Extension Plant Toolbox — Cycas revoluta — "
        "https://plants.ces.ncsu.edu/plants/cycas-revoluta/ — " + STAMP),
    "manchineel": (
        "PubMed — Severity of manchineel fruit poisoning: retrospective case series of 97 patients — "
        "https://pubmed.ncbi.nlm.nih.gov/30826471/ — " + STAMP +
        " | PubMed — Beware the Manchineel: A Case of Irritant Contact Dermatitis — "
        "https://pubmed.ncbi.nlm.nih.gov/39621560/ — " + STAMP),
    "white-snakeroot": (
        "USDA Agricultural Research Service — Tremetone and structurally related compounds in "
        "white snakeroot — https://www.ars.usda.gov/research/publications/publication/?seqNo115=239741"
        " — " + STAMP),
}

ID_RE = re.compile(r"^- id:\s*(\S+)\s*$")
SRC_RE = re.compile(r"^- source:\s*(.*)$")
URL_COMMA_RE = re.compile(r"(https?://\S+?),(?=\s|$)")
CITE_RE = re.compile(r"\s*<Cite[^>]*/?>")


def clean_source(v: str) -> str:
    """Bỏ dấu phẩy dính sau URL và thẻ <Cite .../> lẫn trong nội dung."""
    v = CITE_RE.sub("", v)
    v = URL_COMMA_RE.sub(r"\1", v)
    return " ".join(v.split())


def main() -> int:
    check = "--check" in sys.argv
    replaced, cleaned = [], []
    for src in sorted(RAW.glob("*.txt")):
        if src.name.startswith("_"):
            continue
        lines = src.read_text(encoding="utf-8").splitlines(keepends=True)
        cur_id, out, changed = None, [], False
        for line in lines:
            m = ID_RE.match(line.strip())
            if m:
                cur_id = m.group(1)
            mm = SRC_RE.match(line.strip())
            if mm:
                val = mm.group(1) or ""
                if cur_id in MAP:
                    line = "- source: %s\n" % MAP[cur_id]
                    replaced.append(cur_id)
                    changed = True
                else:
                    new_val = clean_source(val)
                    if new_val != val:
                        line = "- source: %s\n" % new_val
                        cleaned.append(cur_id)
                        changed = True
            out.append(line)
        if changed and not check:
            src.write_text("".join(out), encoding="utf-8")
    print("[ok] %d dòng source mới thay, %d dòng rác đã dọn" % (len(replaced), len(cleaned)))
    missing = sorted(set(MAP) - set(replaced))
    if missing:
        print("[warn] id không thấy trong raw: %s" % missing)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

#!/usr/bin/env python3
"""Thay 41 nguồn nội bộ chung bằng nguồn truy xuất được (báo cáo rà soát mục 5.2).

Chạy 1 lần: python tools/fix_sources.py [--check]
Sửa tools/raw/*.txt theo id, không đụng nội dung khác.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / 'tools' / 'raw'
STAMP = 'truy cập 2026-11-13'

SP = 'StatPearls, NCBI Bookshelf'  # tên loạt sách


def stat(nbk: str, title: str) -> str:
    return f'{SP} {nbk} — {title} — https://www.ncbi.nlm.nih.gov/books/{nbk}/ — {STAMP}'


MAP = {
    'barbiturat': stat('NBK499875', 'Barbiturate Toxicity'),
    'benzodiazepin': stat('NBK482238', 'Benzodiazepine Toxicity'),
    'rotundin': ('Nguyen DD và cs — Clinical characteristics and predictors of severe toxicity '
                 'following acute rotundine poisoning: retrospective study of 37 patients in Vietnam '
                 '— Toxicology Reports 2026;17:102312 — https://pubmed.ncbi.nlm.nih.gov/42519822/ — ' + STAMP),
    'dioxin': ('ATSDR — Toxicological Profile for Chlorinated Dibenzo-p-Dioxins (CDDs), ToxFAQs '
               '— https://www.atsdr.cdc.gov/toxfaqs/tfacts104.pdf — ' + STAMP +
               ' | WHO — Dioxins and their effects on human health — '
               'https://www.who.int/news-room/fact-sheets/detail/dioxins-and-their-effects-on-human-health — ' + STAMP),
    'paracetamol': stat('NBK441917', 'Acetaminophen Toxicity'),
    'nam-doc': (stat('NBK537111', 'Mushroom Toxicity') + ' | ' + stat('NBK431052', 'Amatoxin Mushroom Toxicity')),
    'la-ngon': ('PMC5434100 — Gelsemium elegans Poisoning: A Case with 8 Months of Follow-up '
                '— https://pmc.ncbi.nlm.nih.gov/articles/PMC5434100/ — ' + STAMP +
                ' | PMC13372272 — Epidemiological and clinical analysis of Gelsemium poisoning in Guangxi '
                '— https://pmc.ncbi.nlm.nih.gov/articles/PMC13372272/ — ' + STAMP),
    'khoai-tay-moc-mam': ('EFSA — Risk assessment of glycoalkaloids in feed and food, in particular in potatoes '
                          '— https://pmc.ncbi.nlm.nih.gov/articles/PMC7417869/ — ' + STAMP +
                          ' | Mensinga TT và cs — Potato glycoalkaloids and adverse effects in humans: '
                          'an ascending dose study — https://pubmed.ncbi.nlm.nih.gov/15649828/ — ' + STAMP),
    'di-ung-dua': (stat('NBK482187', 'Food Allergies') + ' | ' + stat('NBK482124', 'Anaphylaxis')),
    'ran-doc-can': (stat('NBK553151', 'Evaluation and Treatment of Snake Envenomations') + ' | '
                    + stat('NBK557565', 'Snake Toxicity')),
    'ong-dot': (stat('NBK482124', 'Anaphylaxis') +
                ' | ANZCOR — Guideline 9.4.3 Envenomation from tick bites and bee, wasp and ant stings '
                '— https://www.anzcor.org/home/first-aid/guideline-9-4-3-envenomation-from-tick-bites-and-bee-wasp-and-ant-stings/ — ' + STAMP),
    'mat-ca-tram-ca-troi': ('PMC3942750 — Food Poisonings by Ingestion of Cyprinid Fish '
                            '— https://pmc.ncbi.nlm.nih.gov/articles/PMC3942750/ — ' + STAMP),
    'xu-tri-chung': ('PMC6996652 — Initial Management of Poisoned Patient '
                     '— https://pmc.ncbi.nlm.nih.gov/articles/PMC6996652/ — ' + STAMP +
                     ' | Poison Control — First aid for poisonings '
                     '— https://www.poison.org/first-aid-for-poisonings — ' + STAMP),
    'khu-nhiem': ('PMC10564369 — Management of Poisonings and Intoxications '
                  '— https://pmc.ncbi.nlm.nih.gov/articles/PMC10564369/ — ' + STAMP +
                  ' | PMC7315350 — Emergency Management of Poisoning '
                  '— https://pmc.ncbi.nlm.nih.gov/articles/PMC7315350/ — ' + STAMP),
    'thuoc-giai-thuong-gap': ('PMC7315350 — Emergency Management of Poisoning '
                              '— https://pmc.ncbi.nlm.nih.gov/articles/PMC7315350/ — ' + STAMP +
                              ' | Poison Control — First aid for poisonings '
                              '— https://www.poison.org/first-aid-for-poisonings — ' + STAMP),
    'ca-noc-tetrodotoxin': stat('NBK507714', 'Tetrodotoxin Toxicity'),
    'noc-coc': ('PMC1769273 — Toad venom poisoning: resemblance to digoxin toxicity and therapeutic implications '
                '— https://pmc.ncbi.nlm.nih.gov/articles/PMC1769273/ — ' + STAMP),
    'clo-huu-co': ('US EPA — Recognition and Management of Pesticide Poisonings, 6th ed., Chapter 7 Organochlorines '
                   '— https://www.epa.gov/sites/default/files/documents/rmpp_6thed_ch7_organochlorines.pdf — ' + STAMP),
    'phospho-huu-co': ('US EPA — Recognition and Management of Pesticide Poisonings, 6th ed., Chapter 5 Organophosphates '
                       '— https://www.epa.gov/sites/default/files/documents/rmpp_6thed_ch5_organophosphates.pdf — ' + STAMP +
                       ' | ' + stat('NBK470430', 'Organophosphate Toxicity')),
    'carbamat': ('US EPA — Recognition and Management of Pesticide Poisonings, 6th ed., Chapter 6 Carbamates '
                 '— https://www.epa.gov/sites/default/files/documents/rmpp_6thed_ch6_carbamates.pdf — ' + STAMP +
                 ' | ' + stat('NBK482183', 'Carbamate Toxicity')),
    'nereistoxin': ('PMC3271561 — Cartap poisoning: A rare case report '
                    '— https://pmc.ncbi.nlm.nih.gov/articles/PMC3271561/ — ' + STAMP),
    'phosphua-nhom-kem': ('PMC3162709 — Managing aluminum phosphide poisonings '
                          '— https://pmc.ncbi.nlm.nih.gov/articles/PMC3162709/ — ' + STAMP),
    'natri-fluoroacetate': ('PMC12767865 — Human fluoroacetate poisoning: a case series of 36 patients in Vietnam '
                            '— https://pmc.ncbi.nlm.nih.gov/articles/PMC12767865/ — ' + STAMP +
                            ' | PubMed 17288493 — Sodium fluoroacetate poisoning '
                            '— https://pubmed.ncbi.nlm.nih.gov/17288493/ — ' + STAMP),
    'strychnin': stat('NBK459306', 'Strychnine Toxicity'),
    'khang-vitamin-k': (stat('NBK431112', 'Warfarin Toxicity') + ' | ' + stat('NBK554428', 'Rodenticide Toxicity')),
    'paraquat': ('Austin Clinical Toxicology Service — Paraquat guideline, Oct 2023 '
                 '— https://www.austin.org.au/Assets/Files/Paraquat%20guideline.Oct%202023%5B1%5D.pdf — ' + STAMP),
    '24-d': ('National Pesticide Information Center — 2,4-D Technical Fact Sheet '
             '— http://npic.orst.edu/factsheets/24Dgen.pdf — ' + STAMP),
    'dnoc': ('FAO/UNEP Rotterdam Convention — Decision Guidance Document DNOC '
             '— http://www.pic.int/portals/5/dgds/dgd_dnoc_en.pdf — ' + STAMP),
    'cyanid': stat('NBK507796', 'Cyanide Toxicity'),
    'ethanol': stat('NBK557381', 'Ethanol Toxicity'),
    'methanol': stat('NBK482121', 'Methanol Toxicity'),
    'opioid': stat('NBK470415', 'Opioid Toxicity'),
    'cocain-amphetamin': (stat('NBK430976', 'Cocaine Toxicity') + ' | ' + stat('NBK470276', 'Amphetamine Toxicity')),
    'atropin': stat('NBK534798', 'Anticholinergic Toxicity'),
    'aconitin': ('PMC8314510 — The toxicology and detoxification of Aconitum: traditional and modern views '
                 '— https://pmc.ncbi.nlm.nih.gov/articles/PMC8314510/ — ' + STAMP),
    'co': stat('NBK557888', 'Carboxyhemoglobin Toxicity'),
    'nox': ('ATSDR — Medical Management Guidelines for Nitrogen Oxides '
            '— https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=394&toxid=69 — ' + STAMP),
    'methemoglobin': stat('NBK537317', 'Methemoglobinemia'),
    'chi': stat('NBK541097', 'Lead Toxicity'),
    'arsen': stat('NBAKORIG').replace('NBAKORIG', '') if False else stat('NBK541125', 'Arsenic Toxicity'),
    'thuy-ngan': stat('NBK499935', 'Mercury Toxicity'),
    'acid-vo-co': stat('NBK557442', 'Caustic Ingestions'),
    'kiem-an-mon': stat('NBK557442', 'Caustic Ingestions'),
}

ID_RE = re.compile(r'^- id:\s*(\S+)\s*$')
SRC_RE = re.compile(r'^- source:\s*.*$')


def main() -> int:
    check = '--check' in sys.argv
    changed, missing = [], set(MAP)
    for src in sorted(RAW.glob('*.txt')):
        if src.name.startswith('_'):
            continue
        lines = src.read_text(encoding='utf-8').splitlines(keepends=True)
        cur_id = None
        out = []
        for line in lines:
            m = ID_RE.match(line.strip())
            if m:
                cur_id = m.group(1)
            if cur_id in MAP and SRC_RE.match(line.strip()):
                new = f'- source: {MAP[cur_id]}\n'
                if line != new:
                    changed.append((src.name, cur_id))
                    line = new
                missing.discard(cur_id)
            out.append(line)
        if not check and changed:
            src.write_text(''.join(out), encoding='utf-8')
    print(f'[ok] {len(changed)} dòng source đã thay')
    if missing:
        print(f'[warn] id không tìm thấy trong raw: {sorted(missing)}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())

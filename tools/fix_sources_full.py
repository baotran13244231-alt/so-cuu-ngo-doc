#!/usr/bin/env python3
"""Bổ sung URL, ngày truy cập cho 102 mục còn thiếu nguồn truy xuất (báo cáo rà soát 5.2/5.3).

Chạy 1 lần: python tools/fix_sources_full.py [--check]
Mọi URL đã kiểm tra trả về trang đúng chủ đề ngày 2026-11-13.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / 'tools' / 'raw'

MAP = {
    'acrolein': (
        'ATSDR — Acrolein — ToxFAQs — https://wwwn.cdc.gov/tsp/ToxFAQs/ToxFAQsDetails.aspx?faqid=555&toxid=102 — truy cập 2026-11-13'),
    'amiang-asbestos': (
        'StatPearls, NCBI Bookshelf — Asbestosis — https://www.ncbi.nlm.nih.gov/books/NBK555985/ — truy cập 2026-11-13'),
    'aniline': (
        'NCBI Bookshelf (AEGL) — Aniline Acute Exposure Guideline Levels — https://www.ncbi.nlm.nih.gov/books/NBK222410/ — truy cập 2026-11-13'),
    'antimon-sb': (
        'ATSDR — Antimony — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=332&tid=58 — truy cập 2026-11-13'),
    'axit-oxalic': (
        'PubChem — Oxalic Acid — https://pubchem.ncbi.nlm.nih.gov/compound/Oxalic-acid — truy cập 2026-11-13'
        'CDC — Oxalic acid — IDLH documentation — https://www.cdc.gov/niosh/idlh/144627.html — truy cập 2026-11-13'),
    'axit-picric': (
        'CDC — Picric acid — NIOSH Pocket Guide — https://www.cdc.gov/niosh/npg/npgd0515.html — truy cập 2026-11-13'),
    'beryllium-berili': (
        'ATSDR — Beryllium — ToxFAQs — https://wwwn.cdc.gov/tsp/ToxFAQs/ToxFAQsDetails.aspx?faqid=184&toxid=33 — truy cập 2026-11-13'
        'PMC — Pathology and Mineralogy of the Pneumoconioses — https://pmc.ncbi.nlm.nih.gov/articles/PMC11617341/ — truy cập 2026-11-13'),
    'bo-cap-dot': (
        'PMC — Management of scorpion envenoming — systematic review and meta-analysis — https://pmc.ncbi.nlm.nih.gov/articles/PMC5385045/ — truy cập 2026-11-13'),
    'brodifacoum': (
        'WHO/IPCS INCHEM — Brodifacoum (PIM 077) — https://www.inchem.org/documents/pims/chemical/pim077.htm — truy cập 2026-11-13'
        'US EPA — Recognition and Management of Pesticide Poisonings — https://www.epa.gov/pesticide-worker-safety/recognition-and-management-pesticide-poisonings — truy cập 2026-11-13'),
    'cadmium': (
        'StatPearls, NCBI Bookshelf — Cadmium Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK536966/ — truy cập 2026-11-13'),
    'can-nuoc-chua-xac-dinh': (
        'PubChem — Cicutoxin — https://pubchem.ncbi.nlm.nih.gov/compound/Cicutoxin — truy cập 2026-11-13'),
    'colchicine': (
        'StatPearls, NCBI Bookshelf — Colchicine — https://www.ncbi.nlm.nih.gov/books/NBK431102/ — truy cập 2026-11-13'
        'CDC — Colchicine: Biotoxin — Emergency Response Card — https://www.cdc.gov/niosh/ershdb/EmergencyResponseCard_29750016.html — truy cập 2026-11-13'),
    'corticosteroid': (
        'StatPearls, NCBI Bookshelf — Corticosteroid Adverse Effects — https://www.ncbi.nlm.nih.gov/books/NBK531462/ — truy cập 2026-11-13'
        'MedlinePlus — Prednisone — https://medlineplus.gov/druginfo/meds/a601102.html — truy cập 2026-11-13'),
    'crom-hexavalent': (
        'ATSDR — Chromium — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=62&tid=17 — truy cập 2026-11-13'
        'OSHA — Hexavalent Chromium — Overview — https://www.osha.gov/hexavalent-chromium — truy cập 2026-11-13'),
    'di-ung-hat-dieu': (
        'StatPearls, NCBI Bookshelf — Food Allergies — https://www.ncbi.nlm.nih.gov/books/NBK482187/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Scombroid and Histamine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK499871/ — truy cập 2026-11-13'),
    'dong-cu': (
        'ATSDR — Copper — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=206&tid=37 — truy cập 2026-11-13'),
    'kem-zn': (
        'ATSDR — Zinc — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=302&tid=54 — truy cập 2026-11-13'),
    'kien-ba-khoang': (
        'DermNet — Paederus dermatitis — https://dermnetnz.org/topics/paederus-dermatitis — truy cập 2026-11-13'),
    'kien-lua-dot': (
        'CDC — Insects and Scorpions at Work — https://www.cdc.gov/niosh/outdoor-workers/about/insects-and-scorpions.html — truy cập 2026-11-13'),
    'ngo-doc-ammonia': (
        'ATSDR — Ammonia — Medical Management Guidelines — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=7&toxid=2 — truy cập 2026-11-13'),
    'ngo-doc-batrachotoxin': (
        'PubChem — Batrachotoxin — https://pubchem.ncbi.nlm.nih.gov/compound/Batrachotoxin — truy cập 2026-11-13'),
    'ngo-doc-botulinum': (
        'StatPearls, NCBI Bookshelf — Botulism — https://www.ncbi.nlm.nih.gov/books/NBK459273/ — truy cập 2026-11-13'
        'CDC — Clinical Overview of Botulism — https://www.cdc.gov/botulism/hcp/clinical-overview/ — truy cập 2026-11-13'),
    'ngo-doc-bupivacaine': (
        'StatPearls, NCBI Bookshelf — Bupivacaine — https://www.ncbi.nlm.nih.gov/books/NBK532883/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Topical, Local, and Regional Anesthesia and Anesthetics — https://www.ncbi.nlm.nih.gov/books/NBK430894/ — truy cập 2026-11-13'),
    'ngo-doc-ca-bien': (
        'CDC — Food Poisoning from Marine Toxins — CDC Yellow Book — https://www.cdc.gov/yellow-book/hcp/environmental-hazards-risks/food-poisoning-from-marine-toxins.html — truy cập 2026-11-13'
        'US FDA — Fish and Fishery Products — Hazards and Controls Guidance — https://www.fda.gov/food/seafood-guidance-documents-regulatory-information/fish-and-fishery-products-hazards-and-controls — truy cập 2026-11-13'
        'PMC — Marine Biotoxins in Crustaceans and Fish — A Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC12737650/ — truy cập 2026-11-13'),
    'ngo-doc-ca-chua-xanh': (
        'PubChem — Tomatine — https://pubchem.ncbi.nlm.nih.gov/compound/Tomatine — truy cập 2026-11-13'
        'EFSA — Glycoalkaloids in potatoes: public health risks assessed — https://www.efsa.europa.eu/en/news/glycoalkaloids-potatoes-public-health-risks-assessed — truy cập 2026-11-13'),
    'ngo-doc-ca-phe': (
        'MedlinePlus — Caffeine overdose — https://medlineplus.gov/ency/article/002579.htm — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Caffeine — https://www.ncbi.nlm.nih.gov/books/NBK519490/ — truy cập 2026-11-13'),
    'ngo-doc-cay-cu-chi': (
        'StatPearls, NCBI Bookshelf — Strychnine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459306/ — truy cập 2026-11-13'
        'CDC — Strychnine — NIOSH Pocket Guide — https://www.cdc.gov/niosh/npg/npgd0570.html — truy cập 2026-11-13'),
    'ngo-doc-cay-kim-tien': (
        'PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13'),
    'ngo-doc-cay-luu-ly': (
        'Memorial Sloan Kettering — Borage — https://www.mskcc.org/cancer-care/integrative-medicine/herbs/borage — truy cập 2026-11-13'),
    'ngo-doc-cay-phu-tu': (
        'PubMed — Aconite poisoning — https://pubmed.ncbi.nlm.nih.gov/19514874/ — truy cập 2026-11-13'),
    'ngo-doc-cay-sui': (
        'StatPearls, NCBI Bookshelf — Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK470568/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Cardiac Glycoside and Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459165/ — truy cập 2026-11-13'),
    'ngo-doc-cay-xuong-rong': (
        'PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13'),
    'ngo-doc-cisplatin': (
        'StatPearls, NCBI Bookshelf — Cisplatin — https://www.ncbi.nlm.nih.gov/books/NBK547695/ — truy cập 2026-11-13'
        'DailyMed — CISPLATIN injection — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=76aea034-6d58-4390-a164-36aa09c1f101 — truy cập 2026-11-13'),
    'ngo-doc-cu-cai-trang': (
        'WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13'),
    'ngo-doc-cucurbitacin': (
        'Poison Control — Toxic squash syndrome: If it is bitter, it is not dinner — https://www.poison.org/articles/toxic-squash-syndrome-if-it-s-bitter-it-s-not-dinner — truy cập 2026-11-13'),
    'ngo-doc-dau-vo-hat-dieu': (
        'PubChem — Anacardic Acid — https://pubchem.ncbi.nlm.nih.gov/compound/Anacardic-acid — truy cập 2026-11-13'
        'PubChem — Urushiol — https://pubchem.ncbi.nlm.nih.gov/compound/Urushiol — truy cập 2026-11-13'),
    'ngo-doc-dimethyl-sulfate': (
        'CDC — Dimethyl sulfate — NIOSH Pocket Guide — https://www.cdc.gov/niosh/npg/npgd0229.html — truy cập 2026-11-13'),
    'ngo-doc-doxorubicin': (
        'StatPearls, NCBI Bookshelf — Doxorubicin — https://www.ncbi.nlm.nih.gov/books/NBK459232/ — truy cập 2026-11-13'
        'DailyMed — DOXORUBICIN HYDROCHLORIDE injection, suspension, liposomal — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=55889588-c5f1-d9bc-e063-6294a90a5791 — truy cập 2026-11-13'),
    'ngo-doc-hai-san-bien': (
        'CDC — Food Poisoning from Marine Toxins — CDC Yellow Book — https://www.cdc.gov/yellow-book/hcp/environmental-hazards-risks/food-poisoning-from-marine-toxins.html — truy cập 2026-11-13'
        'US FDA — Fish and Fishery Products — Hazards and Controls Guidance — https://www.fda.gov/food/seafood-guidance-documents-regulatory-information/fish-and-fishery-products-hazards-and-controls — truy cập 2026-11-13'),
    'ngo-doc-hcn': (
        'StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13'),
    'ngo-doc-heparin': (
        'StatPearls, NCBI Bookshelf — Heparin — https://www.ncbi.nlm.nih.gov/books/NBK538247/ — truy cập 2026-11-13'
        'DailyMed — HEPARIN SODIUM IN SODIUM CHLORIDE injection — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=8b030692-fc66-4c53-85aa-6f865e635618 — truy cập 2026-11-13'),
    'ngo-doc-hgcl2': (
        'StatPearls, NCBI Bookshelf — Mercury Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK499935/ — truy cập 2026-11-13'),
    'ngo-doc-hoa-loa-ken': (
        'PubMed — Lily toxicity in the cat — https://pubmed.ncbi.nlm.nih.gov/21147474/ — truy cập 2026-11-13'
        'PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13'),
    'ngo-doc-hydrogen-sulfide': (
        'ATSDR — Hydrogen Sulfide — Medical Management Guidelines — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=387&toxid=67 — truy cập 2026-11-13'),
    'ngo-doc-insulin': (
        'StatPearls, NCBI Bookshelf — Regular Insulin — https://www.ncbi.nlm.nih.gov/books/NBK553094/ — truy cập 2026-11-13'
        'MedlinePlus — Human Insulin Injection — https://medlineplus.gov/druginfo/meds/a682611.html — truy cập 2026-11-13'),
    'ngo-doc-isoniazid': (
        'StatPearls, NCBI Bookshelf — Isoniazid — https://www.ncbi.nlm.nih.gov/books/NBK557617/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Vitamin B6 (Pyridoxine) — https://www.ncbi.nlm.nih.gov/books/NBK557436/ — truy cập 2026-11-13'),
    'ngo-doc-khang-sinh': (
        'StatPearls, NCBI Bookshelf — Beta-Lactam Antibiotics — https://www.ncbi.nlm.nih.gov/books/NBK545311/ — truy cập 2026-11-13'
        'Poison Control — Antibiotics: Overdose vs. misuse — https://www.poison.org/articles/antibiotics-overdose-vs-misuse — truy cập 2026-11-13'),
    'ngo-doc-la-do-quyen': (
        'PMC — Conservative management of mad honey poisoning presenting with bradycardia: a case report — https://pmc.ncbi.nlm.nih.gov/articles/PMC13371597/ — truy cập 2026-11-13'),
    'ngo-doc-la-ngo-dong-canh': (
        'WHO/IPCS INCHEM — Jatropha podagrica (PIM 647) — https://www.inchem.org/documents/pims/plant/jpoc.htm — truy cập 2026-11-13'),
    'ngo-doc-la-truc-dao': (
        'WHO/IPCS INCHEM — Nerium oleander L. (PIM 366) — https://www.inchem.org/documents/pims/plant/pim366.htm — truy cập 2026-11-13',
    ),
    'ngo-doc-la-xoan': (
        'PubMed — Human Melia azedarach poisoning (Clin Toxicol 2008; PMID 18763152) — https://pubmed.ncbi.nlm.nih.gov/18763152/ — truy cập 2026-11-13'),
    'ngo-doc-lan-chuong': (
        'StatPearls, NCBI Bookshelf — Cardiac Glycoside and Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459165/ — truy cập 2026-11-13'),
    'ngo-doc-lidocaine': (
        'StatPearls, NCBI Bookshelf — Lidocaine — https://www.ncbi.nlm.nih.gov/books/NBK539881/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Topical, Local, and Regional Anesthesia and Anesthetics — https://www.ncbi.nlm.nih.gov/books/NBK430894/ — truy cập 2026-11-13'),
    'ngo-doc-luc-binh': (
        'PubMed — Evaluation of acute toxicity potential of water hyacinth leaves — https://pubmed.ncbi.nlm.nih.gov/22933551/ — truy cập 2026-11-13'),
    'ngo-doc-luu-huynh-dioxit': (
        'ATSDR — Sulfur Dioxide — Medical Management Guidelines — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=249&toxid=46 — truy cập 2026-11-13'),
    'ngo-doc-mam': (
        'CDC — Clinical Overview of Botulism — https://www.cdc.gov/botulism/hcp/clinical-overview/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Botulism — https://www.ncbi.nlm.nih.gov/books/NBK459273/ — truy cập 2026-11-13'),
    'ngo-doc-mang': (
        'WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13'),
    'ngo-doc-methotrexate': (
        'StatPearls, NCBI Bookshelf — Methotrexate — https://www.ncbi.nlm.nih.gov/books/NBK556114/ — truy cập 2026-11-13'
        'DailyMed — METHOTREXATE injection, solution — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=0e30eaef-5a09-4104-8a11-c32933eadeab — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Folinic Acid — https://www.ncbi.nlm.nih.gov/books/NBK545232/ — truy cập 2026-11-13'),
    'ngo-doc-nacn-kcn': (
        'StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13'),
    'ngo-doc-naloxone': (
        'StatPearls, NCBI Bookshelf — Naloxone — https://www.ncbi.nlm.nih.gov/books/NBK441910/ — truy cập 2026-11-13'
        'CDC — Naloxone Frequently Asked Questions — https://www.cdc.gov/stop-overdose/naloxone-faq/ — truy cập 2026-11-13'),
    'ngo-doc-noi-tang-coc': (
        'PMC — Toad Poisoning: Clinical Characteristics and Outcomes — https://pmc.ncbi.nlm.nih.gov/articles/PMC7752649/ — truy cập 2026-11-13'
        'PMC — Life-threatening episode after ingestion of toad eggs — https://pmc.ncbi.nlm.nih.gov/articles/PMC2660035/ — truy cập 2026-11-13'),
    'ngo-doc-nsaids': (
        "Royal Children's Hospital Melbourne — NSAID poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Nonsteroidal_Anti-inflammatory_Drug_NSAID_poisoning/ — truy cập 2026-11-13"
        'StatPearls, NCBI Bookshelf — Nonsteroidal Anti-Inflammatory Drugs (NSAIDs) — https://www.ncbi.nlm.nih.gov/books/NBK547742/ — truy cập 2026-11-13'),
    'ngo-doc-oresol': (
        'WHO — Oral rehydration salts — production of ORS — https://www.who.int/publications/i/item/WHO-FCH-CAH-06.1 — truy cập 2026-11-13'),
    'ngo-doc-phenytoin': (
        'StatPearls, NCBI Bookshelf — Phenytoin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK482444/ — truy cập 2026-11-13'
        "Royal Children's Hospital Melbourne — Phenytoin poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Phenytoin_poisoning/ — truy cập 2026-11-13"),
    'ngo-doc-polonium': (
        'PMC — Polonium 210, exposed — https://pmc.ncbi.nlm.nih.gov/articles/PMC3550089/ — truy cập 2026-11-13'),
    'ngo-doc-ricin': (
        'StatPearls, NCBI Bookshelf — Ricin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK441948/ — truy cập 2026-11-13'),
    'ngo-doc-rocuronium': (
        'StatPearls, NCBI Bookshelf — Sugammadex — https://www.ncbi.nlm.nih.gov/books/NBK470263/ — truy cập 2026-11-13'
        'DailyMed — ROCURONIUM BROMIDE injection, solution — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=a18fce42-0f3d-4354-845e-57c37ac3a147 — truy cập 2026-11-13'),
    'ngo-doc-so-bien': (
        'PubChem — Tetrodotoxin (CID 11174599) — https://pubchem.ncbi.nlm.nih.gov/compound/Tetrodotoxin — truy cập 2026-11-13'
        'PMC — Marine Biotoxins in Crustaceans and Fish — A Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC12737650/ — truy cập 2026-11-13'),
    'ngo-doc-succinylcholine': (
        'StatPearls, NCBI Bookshelf — Succinylcholine Chloride — https://www.ncbi.nlm.nih.gov/books/NBK499984/ — truy cập 2026-11-13'
        'DailyMed — ANECTINE- succinylcholine chloride injection, solution — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=04a4e6f5-6fa1-42e1-a3f9-21fca7786b15 — truy cập 2026-11-13'),
    'ngo-doc-thom-oi': (
        'PMC — Toxic Plants and Their Impact on Livestock Health and Economic Losses: A Comprehensive Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC11669433/ — truy cập 2026-11-13'),
    'ngo-doc-thuc-an-len-men': (
        'CDC — Clinical Overview of Botulism — https://www.cdc.gov/botulism/hcp/clinical-overview/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Botulism — https://www.ncbi.nlm.nih.gov/books/NBK459273/ — truy cập 2026-11-13'),
    'ngo-doc-thuc-an-song': (
        'CDC — Food Poisoning Symptoms — https://www.cdc.gov/food-safety/signs-symptoms/ — truy cập 2026-11-13'
        'WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13'),
    'ngo-doc-thuoc-chen-beta': (
        'StatPearls, NCBI Bookshelf — Beta-Blocker Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK448097/ — truy cập 2026-11-13'
        'MedlinePlus — Beta-blockers overdose — https://medlineplus.gov/ency/article/002578.htm — truy cập 2026-11-13'),
    'ngo-doc-thuoc-chen-kenh-canxi': (
        'StatPearls, NCBI Bookshelf — Calcium Channel Blocker Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK537147/ — truy cập 2026-11-13'
        'MedlinePlus — Calcium-channel blocker overdose — https://medlineplus.gov/ency/article/002580.htm — truy cập 2026-11-13'),
    'ngo-doc-thuoc-chong-tram-cam-ba-vong': (
        "Royal Children's Hospital Melbourne — Tricyclic Antidepressant (TCA) Poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Tricyclic_Antidepressant_(TCA)_Poisoning/ — truy cập 2026-11-13"
        'StatPearls, NCBI Bookshelf — Tricyclic Antidepressant Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK430931/ — truy cập 2026-11-13'),
    'ngo-doc-thuoc-da-day': (
        'MedlinePlus — Omeprazole — https://medlineplus.gov/druginfo/meds/a693050.html — truy cập 2026-11-13'
        'Poison Control — Are over-the-counter antacids safe? — https://www.poison.org/articles/antacids — truy cập 2026-11-13'),
    'ngo-doc-thuoc-ha-lipid-mau': (
        'StatPearls, NCBI Bookshelf — Statin Medications — https://www.ncbi.nlm.nih.gov/books/NBK430940/ — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Fibrate Medications — https://www.ncbi.nlm.nih.gov/books/NBK547756/ — truy cập 2026-11-13'),
    'ngo-doc-thuoc-khang-virus': (
        'MedlinePlus — Acyclovir — https://medlineplus.gov/druginfo/meds/a681045.html — truy cập 2026-11-13'
        'MedlinePlus — Oseltamivir — https://medlineplus.gov/druginfo/meds/a699040.html — truy cập 2026-11-13'),
    'ngo-doc-thuoc-nhuan-trang': (
        'StatPearls, NCBI Bookshelf — Bisacodyl — https://www.ncbi.nlm.nih.gov/books/NBK547733/ — truy cập 2026-11-13'
        'MedlinePlus — Laxative overdose — https://medlineplus.gov/ency/article/002586.htm — truy cập 2026-11-13'),
    'ngo-doc-thuoc-tri-giun': (
        'StatPearls, NCBI Bookshelf — Albendazole — https://www.ncbi.nlm.nih.gov/books/NBK553082/ — truy cập 2026-11-13'
        'MedlinePlus — Mebendazole — https://medlineplus.gov/druginfo/meds/a682315.html — truy cập 2026-11-13'),
    'ngo-doc-thuoc-tri-tieu-chay': (
        'StatPearls, NCBI Bookshelf — Loperamide — https://www.ncbi.nlm.nih.gov/books/NBK557885/ — truy cập 2026-11-13'),
    'ngo-doc-thuy-tien': (
        'StatPearls, NCBI Bookshelf — Cardiac Glycoside and Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459165/ — truy cập 2026-11-13'),
    'ngo-doc-tra': (
        'MedlinePlus — Caffeine overdose — https://medlineplus.gov/ency/article/002579.htm — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Caffeine — https://www.ncbi.nlm.nih.gov/books/NBK519490/ — truy cập 2026-11-13'),
    'ngo-doc-trai-du': (
        'Hospital Authority Hong Kong — Atlas of Poisonous Plants in Hong Kong — Solanum mammosum — https://www3.ha.org.hk/toxicplant/en/solanum_mammosum.html — truy cập 2026-11-13'
        'NParks Singapore — Solanum mammosum — https://www.nparks.gov.sg/florafaunaweb/flora/2/4/2458 — truy cập 2026-11-13'),
    'ngo-doc-trau-ba': (
        'ASPCA — Golden Pothos (Epipremnum aureum) — https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants/golden-pothos — truy cập 2026-11-13'
        'PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13'),
    'ngo-doc-tulip': (
        'ASPCA — Tulip (Tulipa spp.) — https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants/tulip — truy cập 2026-11-13'),
    'ngo-doc-xuong-rong-bat-tien': (
        'PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13'),
    'ngo-doc-xyanua-tu-san': (
        'StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13'
        'WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13'),
    'nhen-can': (
        'CDC — Venomous Spiders at Work — https://www.cdc.gov/niosh/outdoor-workers/about/venomous-spiders.html — truy cập 2026-11-13'),
    'nhom-al': (
        'ATSDR — Aluminum — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=191&tid=34 — truy cập 2026-11-13'),
    'novichok': (
        'US HHS CHEMM — Fourth Generation Agents (FGA) — https://chemm.hhs.gov/nerveagents/FGA.htm — truy cập 2026-11-13'),
    'ozone-o3': (
        'US EPA — Health Effects of Ozone in the General Population — https://www.epa.gov/ozone-pollution-and-your-patients-health/health-effects-ozone-general-population — truy cập 2026-11-13'),
    'podophyllin': (
        'PMC — A Rare Case of Podophyllin Poisoning: Early Intervention is Lifesaving — https://pmc.ncbi.nlm.nih.gov/articles/PMC7435106/ — truy cập 2026-11-13'),
    'qua-lieu-khang-histamine': (
        'StatPearls, NCBI Bookshelf — Antihistamine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK482318/ — truy cập 2026-11-13'
        "Royal Children's Hospital Melbourne — Antihistamine poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Antihistamine_poisoning/ — truy cập 2026-11-13"),
    'qua-lieu-thuoc-ho-uc-che-ho': (
        'StatPearls, NCBI Bookshelf — Dextromethorphan Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK538502/ — truy cập 2026-11-13'
        'Poison Control — Dextromethorphan abuse: When to seek help — https://www.poison.org/articles/dextromethorphan — truy cập 2026-11-13'),
    'radon': (
        'WHO — Radon — https://www.who.int/news-room/fact-sheets/detail/radon-and-health — truy cập 2026-11-13'),
    'sarin': (
        'StatPearls, NCBI Bookshelf — Nerve Agents — https://www.ncbi.nlm.nih.gov/books/NBK493158/ — truy cập 2026-11-13'),
    'silic-silica': (
        'StatPearls, NCBI Bookshelf — Silicosis — https://www.ncbi.nlm.nih.gov/books/NBK594245/ — truy cập 2026-11-13'),
    'sua-bien': (
        'StatPearls, NCBI Bookshelf — Cnidaria Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK538170/ — truy cập 2026-11-13'
        'PMC — Jellyfish Stings and Their Management: A Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC3640396/ — truy cập 2026-11-13'),
    'thallium-tl': (
        'ATSDR — Thallium — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=309&tid=49 — truy cập 2026-11-13'
        'StatPearls, NCBI Bookshelf — Thallium Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK513240/ — truy cập 2026-11-13'),
    'thiec-sn': (
        'ATSDR — Tin and Compounds — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=543&tid=98 — truy cập 2026-11-13'),
    'vet-can-ran-chua-xac-dinh': (
        'WHO — Snakebite envenoming — treatment and rehabilitation — https://www.who.int/teams/control-of-neglected-tropical-diseases/snakebite-envenoming/treatment — truy cập 2026-11-13'),
    'vx': (
        'StatPearls, NCBI Bookshelf — Nerve Agents — https://www.ncbi.nlm.nih.gov/books/NBK493158/ — truy cập 2026-11-13'),
}


ID_RE = re.compile(r'^- id:\s*(\S+)\s*$')
SRC_RE = re.compile(r'^- source:\s*(.*)$')


def main() -> int:
    check = '--check' in sys.argv
    changed, missing = [], set(MAP)
    for src in sorted(RAW.glob('*.txt')):
        if src.name.startswith('_'):
            continue
        lines = src.read_text(encoding='utf-8').splitlines(keepends=True)
        cur_id, out = None, []
        for line in lines:
            m = ID_RE.match(line.strip())
            if m:
                cur_id = m.group(1)
            if cur_id in MAP and SRC_RE.match(line.strip()):
                new = '- source: %s\n' % MAP[cur_id]
                if line != new:
                    changed.append((src.name, cur_id))
                    line = new
                missing.discard(cur_id)
            out.append(line)
        if changed and not check:
            src.write_text(''.join(out), encoding='utf-8')
    print('[ok] %d dòng source đã thay' % len(changed))
    if missing:
        print('[warn] id không tìm thấy trong raw: %s' % sorted(missing))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())

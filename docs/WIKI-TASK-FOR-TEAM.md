# Phiếu giao việc cho đội wiki — PoisonHelp

Ngày: 08/11/2026 · Người nhận: đội biên soạn nội dung · Người duyệt: phụ trách app

## Bức tranh một câu

App có **147 chất độc**. Trong đó **66 chất chưa ghi triệu chứng** (app không thể gợi ý khi người dùng khai triệu chứng), và **61 chất nặng/nguy hiểm chưa ghi thuốc giải độc**. Đội wiki cần bổ sung hai phần này.

---

## Việc 1 — Bổ sung triệu chứng cho 66 chất đang trống

Mỗi chất thiếu cần điền ít nhất 1 dòng vào trường `earlySymptoms` (triệu chứng sớm) và tốt nhất thêm `severeSymptoms` (triệu chứng nặng).

### Cách làm trên Google Docs

Tìm đến tên chất trong doc, thêm các dòng dưới heading `### Tên chất`:

```
- earlySymptoms: buồn nôn, nôn, đau bụng, chóng mặt
- severeSymptoms: hôn mê, co giật, suy hô hấp
```

Quy tắc viết (bắt buộc, nếu sai là script từ chối toàn bộ):

| Quy tắc | Đúng | Sai |
|---|---|---|
| Mỗi dấu phẩy = một mục riêng | `buồn nôn, nôn, đau bụng` | `buồn nôn, nôn và đau bụng` (biến "nôn và đau bụng" thành 1 mục) |
| Không viết hoa đầu mỗi mục | `khó thở, tím tái` | `Khó thở, Tím tái` |
| Dùng từ tiếng Việt phổ thông, không viết tắt y khoa | `suy thận cấp, vô niệu` | `ARF, anuria` |
| Nếu thực sự không có triệu chứng nào | Ghi `- symptoms: chưa ghi nhận trong y văn mở` | Để trống hoàn toàn |

### Danh sách 66 chất cần bổ sung (chia theo nhóm để dễ chia việc)

#### Nhóm A — Độc tố sinh học & phóng xạ (4 chất) — ưu tiên cao nhất
1. Ngộ độc Botulinum toxin — mức nguy hiểm
2. Ngộ độc Ricin — mức nguy hiểm
3. Ngộ độc Batrachotoxin (BTX) — mức nguy hiểm
4. Ngộ độc Polonium-210 — mức nguy hiểm

#### Nhóm B — Chất độc thần kinh & khí độc chiến tranh (5 chất)
5. Sarin — mức nguy hiểm
6. VX (Chất độc thần kinh) — mức nguy hiểm
7. Novichok (thế hệ mới) — mức nguy hiểm
8. Aniline — mức nguy hiểm
9. Axit Picric — mức nguy hiểm

#### Nhóm C — Kim loại nặng & bụi công nghiệp (7 chất)
10. Cadmium — mức nguy hiểm
11. Beryllium (Berili) — mức nguy hiểm
12. Thủy ngân(II) clorid (HgCl2) — mức nguy hiểm
13. Bụi Amiăng (Asbestos) — mức nguy hiểm
14. Bụi Silic (Silica) — mức nguy hiểm
15. Hơi Radon — mức nguy hiểm
16. Ozone (O₃ nồng độ cao) — mức nặng

#### Nhóm D — Hóa chất công nghiệp & cyanide (6 chất)
17. Hydrogen cyanide (HCN) — mức nguy hiểm
18. Natri cyanide và Kali cyanide (NaCN/KCN) — mức nguy hiểm
19. Dimethyl sulfate (Me₂SO₄) — mức nguy hiểm
20. Acrolein — mức nặng
21. Bupivacaine — mức nguy hiểm
22. Lidocaine — mức nguy hiểm

#### Nhóm E — Thực vật độc (20 chất)
23. Cây phụ tử (Aconitum spp.) — mức nguy hiểm
24. Lá trúc đào (Nerium oleander) — mức nguy hiểm
25. Lan chuông (Convallaria majalis) — mức nguy hiểm
26. Cây củ chi / mã tiền (Strychnos nux-vomica) — mức nguy hiểm
27. Cây sui (Antiaris toxicaria) — mức nguy hiểm
28. Lá xoan (Melia azedarach) — mức nguy hiểm
29. Lá đỗ quyên (Rhododendron spp.) — mức nguy hiểm
30. Podophyllin (nhựa cây chân vịt) — mức nguy hiểm
31. Nội tạng cóc — mức nguy hiểm
32. Trái dư (Solanum mammosum) — mức nguy hiểm
33. Ngộ độc cà chua xanh (α-tomatine) — mức nhẹ
34. Cucurbitacin (dưa đắng) — mức nặng
35. Cây kim tiền (Zamioculcas zamiifolia) — mức nặng
36. Trầu bà (Epipremnum aureum) — mức nặng
37. Xương rồng bát tiên (Euphorbia milii) — mức nặng
38. Thủy tiên (Narcissus spp.) — mức nặng
39. Thơm ổi (Lantana camara) — mức nặng
40. Lưu ly (Borago officinalis) — mức nặng
41. Lá ngô đồng cảnh (Jatropha podagrica) — mức nặng
42. Hoa loa kèn (Lilium spp.) — mức nhẹ

#### Nhóm F — Động vật có nọc & hải sản (5 chất)
43. Vết cắn do rắn chưa xác định loài — mức nguy hiểm
44. Sứa biển — mức nguy hiểm
45. So biển (Carcinoscorpius rotundicauda) — mức nguy hiểm
46. Ngộ độc cá biển — mức nguy hiểm
47. Ngộ độc hải sản biển — mức nguy hiểm

#### Nhóm G — Thuốc điều trị (12 chất)
48. Colchicine — mức nguy hiểm
49. Ngộ độc Cisplatin — mức nguy hiểm
50. Ngộ độc Doxorubicin — mức nguy hiểm
51. Ngộ độc Methotrexate — mức nguy hiểm
52. Ngộ độc Phenytoin — mức nguy hiểm
53. Ngộ độc Rocuronium — mức nguy hiểm
54. Ngộ độc Succinylcholine — mức nguy hiểm
55. Ngộ độc Insulin — mức nguy hiểm
56. Ngộ độc Heparin — mức nguy hiểm
57. Naloxone (quá liều) — mức nặng
58. Axit Oxalic (kết tủa oxalat) — mức nguy hiểm
59. Brodifacoum (diệt chuột chống đông) — mức nguy hiểm

#### Nhóm H — Nguyên tắc chung (3 trang nền tảng)
60. Xử trí chung khi nghi ngộ độc — mức nặng
61. Khử nhiễm theo đường tiếp xúc — mức nặng
62. Thuốc giải độc thường gặp — mức nguy hiểm (đã có antidote, chỉ cần triệu chứng)
63–66. *(các trang còn lại trong nhóm "Nguyên tắc chung")*

---

## Việc 2 — Bổ sung thuốc giải độc cho 61 chất nặng/nguy hiểm

Với mỗi chất severity `nang` hoặc `nguyhip`, thêm dòng:

```
- antidote: Atropin + Pralidoxim (do bác sĩ chỉ định tại bệnh viện)
```

Nếu thực sự không có thuốc giải đặc hiệu, ghi rõ:

```
- antidote: Chưa có thuốc giải đặc hiệu — điều trị hỗ trợ và hồi sức chức năng sống
```

**Không được để trống.** App sẽ hiện ô "Thuốc giải độc: …" trên màn chi tiết; nếu trống, bác sĩ mở ra thấy chỗ trống → mất uy tín.

Ưu tiên những chất có thuốc giải nổi tiếng trong y văn:

| Chất | Thuốc giải cần ghi |
|---|---|
| Sarin, VX, Novichok, OP | Atropin + Pralidoxim |
| Cyanide (HCN, NaCN, KCN) | Hydroxocobalamin hoặc Natri thiosulfat |
| Paracetamol | N-acetylcystein (NAC) |
| Opioid | Naloxone |
| Benzodiazepin | Flumazenil |
| Methanol / Ethylene glycol | Fomepizole (hoặc ethanol), lọc máu |
| Warfarin / Brodifacoum | Vitamin K1, truyền huyết tương tươi đông lạnh |
| Organophosphate | Atropin + Pralidoxim |
| Oleander / Lan chuông | Digoxin-specific antibody fragments (Digibind) |
| Botulinum | Antitoxin botulinum (huyết thanh) |
| Rắn độc cắn | Huyết thanh kháng nọc phù hợp loài |
| Cá nóc (tetrodotoxin) | Chưa có thuốc giải đặc hiệu — hồi sức hô hấp |
| Iron (sắt) | Deferoxamine |
| Chì | CaNa₂EDTA + Dimercaprol |
| Thủy ngân | DMPS hoặc DMSA |
| Methotrexate | Acid folinic (leucovorin) |
| Insulin quá liều | Glucose ưu trương truyền tĩnh mạch |

---

## Việc 3 — Kiểm tra trước khi gửi bài

Sau khi sửa xong trên Google Docs, chạy nhanh checklist:

- [ ] Mỗi chất có đủ 3 trường bắt buộc: `name` (heading `###`), `source`, `firstAid`
- [ ] `severity` đúng một trong ba giá trị: `nhe`, `nang`, `nguyhip` — không dấu, không hoa
- [ ] `routes` chỉ dùng: `da`, `mat`, `hohap`, `anuong`, `tiem`
- [ ] `source` có thật, ghi rõ tài liệu / tổ chức / năm
- [ ] `antidote` đã điền cho tất cả chất `nang`/`nguyhip`
- [ ] `earlySymptoms` hoặc `symptoms` đã điền cho 66 chất ở trên
- [ ] Không có dấu phẩy nằm bên trong một mục của danh sách

---

## Việc 4 — Phát hành (người build làm, không phải đội wiki)

Đội wiki chỉ cần sửa Google Docs rồi báo "xong". Người build chạy:

```bash
cd "/d/workspace Agent/poisonhelp"
bash tools/wiki_pipeline.sh --publish "D:/Applications/task/dist/site-deploy/wiki"
cd /d/Applications/task/dist/site-deploy && vercel deploy --prod --yes
```

App tự nhận bản mới qua mạng — không cần cài lại APK.

---

## Timeline đề xuất

| Tuần | Việc | Ai |
|---|---|---|
| Tuần 1 | Nhóm A + B (9 chất nguy hiểm nhất) | 1 người |
| Tuần 1 | Nhóm D (cyanide, hóa chất công nghiệp — 6 chất) | 1 người |
| Tuần 2 | Nhóm E (thực vật — 20 chất) | 2 người chia đôi |
| Tuần 2 | Nhóm F + G (động vật + thuốc — 17 chất) | 1 người |
| Tuần 3 | Nhóm C + H (kim loại + nguyên tắc — 10 chất) | 1 người |
| Tuần 3 | Đối chiếu antidote 61 chất | 1 người (review chéo) |
| Tuần 4 | Chạy pipeline, phát hành, kiểm tra app | Người build |

Tổng: khoảng **4 tuần** nếu 2–3 người làm song song.

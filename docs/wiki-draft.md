# PoisonHelp — nội dung wiki (bản chuẩn hoá)

Tài liệu này là NGUỒN CHÍNH của nội dung y tế trong app.
Sửa ở đây rồi làm theo `docs/WIKI-QUY-TRINH.md`.

Quy tắc nhanh:
- `## ` = tên danh mục hiển thị trong app. Không đổi tên danh mục nếu không cần.
- `### ` = tên một chất độc. Mỗi chất phải có `source` và `firstAid`.
- Mỗi trường là một dòng `- key: value`. Danh sách ngăn bằng dấu phẩy.
- `severity` chỉ nhận: nhe | nang | nguyhip
- `routes` chỉ nhận: da | mat | hohap | anuong | tiem
- Không xoá dòng `- id:` — id dùng để giữ lịch sử tra cứu trong app.

## Nguyên tắc chung

### Xử trí chung khi nghi ngộ độc
- id: xu-tri-chung
- aliases: sơ cứu ngộ độc, cấp cứu ngộ độc, nghi ngộ độc, ngộ độc cấp, xử trí ban đầu
- description: Khung xử trí ban đầu cho mọi ca nghi ngộ độc, áp dụng trước khi biết chính xác chất độc. Ưu tiên an toàn người cứu, ngừng phơi nhiễm, gọi 115 và hồi sức chức năng sống.
- routes: anuong, hohap, da, mat, tiem
- severity: nang
- source: PMC6996652 — Initial Management of Poisoned Patient — https://pmc.ncbi.nlm.nih.gov/articles/PMC6996652/ — truy cập 2026-11-13 | Poison Control — First aid for poisonings — https://www.poison.org/first-aid-for-poisonings — truy cập 2026-11-13
- earlySymptoms: nôn nhiều lần hoặc tiêu chảy nhiều, lừ đừ, lú lẫn, đau dữ dội, khó thở, tiểu ít
- severeSymptoms: mất ý thức, co giật, tím tái, ngừng thở, ngừng tim, sốc — cần cấp cứu 115 ngay
- firstAid: Bảo đảm an toàn hiện trường trước — không để người sơ cứu thành nạn nhân thứ hai, Ngừng phơi nhiễm — đưa nạn nhân ra khỏi nguồn độc đến nơi thoáng khí nếu làm được an toàn, Gọi 115 hoặc trung tâm chống độc — báo tên sản phẩm/hoạt chất/thời điểm/đường tiếp xúc/triệu chứng và bệnh nền nếu biết, Đánh giá ABC ngay — đường thở (A)/hô hấp (B)/tuần hoàn (C) — hỗ trợ oxy và thông khí nếu suy hô hấp, Đánh giá D và E — tri giác/đồng tử/co giật/đường huyết — tìm dấu vết phơi nhiễm và mùi và bao bì, Không trì hoãn can thiệp sống còn để hoàn tất hỏi bệnh hoặc chờ xét nghiệm, Giữ lại bao bì/nhãn/vỏ thuốc hoặc ảnh sản phẩm hoặc mẫu thức ăn/dịch nôn — không nếm hay ngửi mẫu, Khi đã có triệu chứng nặng thì ưu tiên hồi sức chức năng sống và thuốc giải độc cần thiết trước các biện pháp chống độc khác, Chỉ dùng thuốc giải độc đặc hiệu khi có chỉ định của nhân viên y tế, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự gây nôn, Tự rửa dạ dày, Dùng acid hoặc kiềm để trung hòa hóa chất đã nuốt, Tự cho than hoạt, Cho uống sữa hoặc dầu ăn, Cho uống rượu, Tự dùng thuốc giải độc, Cho người bất tỉnh uống bất cứ thứ gì, Chạm tay trần vào hóa chất hoặc chất nôn hoặc quần áo nhiễm độc, Vào khu vực khí độc hoặc hầm giếng hoặc phòng kín để cứu người khi không có bảo hộ và huấn luyện, Nếm hoặc ngửi mẫu để nhận diện chất độc

### Khử nhiễm theo đường tiếp xúc
- id: khu-nhiem
- aliases: khử nhiễm, khử độc, hạn chế hấp thu, tẩy độc, sơ cứu theo đường tiếp xúc
- description: Cách khử nhiễm và hạn chế hấp thu theo từng đường phơi nhiễm. Thủ thuật đường tiêu hóa chỉ do nhân viên y tế quyết định.
- routes: hohap, da, mat, anuong
- severity: nang
- source: PMC10564369 — Management of Poisonings and Intoxications — https://pmc.ncbi.nlm.nih.gov/articles/PMC10564369/ — truy cập 2026-11-13 | PMC7315350 — Emergency Management of Poisoning — https://pmc.ncbi.nlm.nih.gov/articles/PMC7315350/ — truy cập 2026-11-13
- earlySymptoms: kích ứng đỏ rát da hoặc mắt, ho, hắt hơi, chảy nước mắt sau khi tiếp xúc hóa chất
- severeSymptoms: phù phổi cấp, khó thở dữ dội, bỏng hóa học rộng, ngừng thở
- firstAid: Hô hấp — đưa nạn nhân khỏi vùng độc đến nơi thoáng khí và bảo đảm an toàn cho người cứu hộ, Hô hấp — hỗ trợ hô hấp và cho oxy theo tình trạng, Da — cởi bỏ quần áo nhiễm độc, Da — rửa da bằng nhiều nước và xà phòng phù hợp, Da — người cứu hộ tránh tiếp xúc thứ cấp và dùng quy trình khử nhiễm riêng với hóa chất đặc biệt, Mắt — rửa liên tục bằng nước hoặc nước muối sinh lý NaCl 0.9%, Mắt — sau khi rửa thì đánh giá chuyên khoa mắt, Tiêu hóa — không tự gây nôn thường quy — đặc biệt tránh khi giảm tri giác hoặc co giật hoặc nguy cơ sặc hoặc đã uống chất ăn mòn và hydrocarbon, Tiêu hóa — than hoạt chỉ dùng khi chất độc hấp phụ được và đường thở phù hợp — không hiệu quả với alcohol hoặc kim loại hoặc chất ăn mòn, Tiêu hóa — rửa dạ dày không phải thủ thuật thường quy — chỉ cân nhắc ở ca chọn lọc có nguy cơ nghiêm trọng và đường thở đã được bảo vệ, Tiêu hóa — không trung hòa acid-kiềm tại nhà — thủ thuật khử nhiễm do nhân viên y tế hoặc toxicologist quyết định
- avoid: Tự gây nôn thường quy, Tự rửa dạ dày tại nhà, Tự dùng than hoạt tại nhà, Trung hòa acid-kiềm tại nhà, Can thiệp gây sặc hoặc làm tổn thương thêm, Chạm tay trần vào chất nôn hoặc quần áo nhiễm độc

### Thuốc giải độc thường gặp
- id: thuoc-giai-thuong-gap
- aliases: thuốc giải độc, antidote, giải độc, bảng thuốc giải
- description: Bảng đối chiếu nhanh độc chất với thuốc hoặc biện pháp đặc hiệu. Không nêu liều, không tự dùng tại nhà.
- routes: anuong, hohap, tiem
- severity: nguyhip
- source: PMC7315350 — Emergency Management of Poisoning — https://pmc.ncbi.nlm.nih.gov/articles/PMC7315350/ — truy cập 2026-11-13 | Poison Control — First aid for poisonings — https://www.poison.org/first-aid-for-poisonings — truy cập 2026-11-13
- antidote: Thuốc giải độc không thay thế hồi sức hỗ trợ và chỉ dùng theo chỉ định của nhân viên y tế.
- firstAid: Paracetamol → N-acetylcysteine (NAC), Opioid → naloxone kèm hỗ trợ thông khí, Phospho hữu cơ → atropine (oxime theo chỉ định), Methanol → fomepizole hoặc ethanol (lọc máu khi cần), Cyanide → hydroxocobalamin hoặc phác đồ giải độc thích hợp — cấp cứu tức thì và không chờ xét nghiệm nếu nghi ngờ cao, CO → oxy 100% (cân nhắc oxy cao áp), Methemoglobin → methylene blue ở ca phù hợp (lưu ý G6PD), Rắn độc → huyết thanh kháng nọc đúng loại khi có chỉ định, Thuốc giải độc không thay thế hồi sức hỗ trợ — theo dõi tái phát độc tính và biến chứng, Không tự dùng thuốc giải độc tại nhà — chỉ dùng theo chỉ định của nhân viên y tế, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự mua hoặc tự dùng NAC thay cho cấp cứu, Tự pha hoặc dùng bộ thuốc giải cyanid tại nhà, Dùng ethanol để giải độc, Chờ xác nhận xét nghiệm mới xử trí khi nghi ngờ cyanide cao, Tự gây nôn hoặc móc họng

## Hóa chất gia dụng

### Cloramin B (chloramin B)
- id: cloramin
- aliases: chloramin B, tosylchloramide, cloramin T
- description: Chloramin B là hợp chất clo hữu cơ dạng bột, dùng khử khuẩn nước và bề mặt. Đây không phải nước tẩy gia dụng chứa sodium hypochlorite và không phải chloramine tạo ra khi trộn hypochlorite với ammonia. Nuốt phải gây kích ứng và bỏng ăn mòn miệng, thực quản, dạ dày; bột hoặc hơi gây kích ứng mắt và đường hô hấp.
- routes: anuong, da, mat, hohap
- severity: nang
- source: CDC — Medical Management Guidelines for Chlorine — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=202&toxid=35 — truy cập 2026-11-13 | Poison Control — Chlorine gas — https://www.poison.org/articles/chlorine-gas — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK557442 — Caustic Ingestions — https://www.ncbi.nlm.nih.gov/books/NBK557442/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: bỏng rát miệng, nôn, sặc, ho, chảy nước mắt
- severeSymptoms: khó thở, mất tiếng, ho ra máu, đau bụng dữ dội, hôn mê
- firstAid: Cởi bỏ quần áo nhiễm và rửa da bằng nhiều nước sạch, Rửa mắt liên tục bằng nước sạch ít nhất 15 phút rồi đi khám, Nếu hít phải thì đưa ra nơi thoáng khí, Gọi 115 hoặc trung tâm chống độc, Không gây nôn, Không tự cho uống nước sữa hoặc than hoạt khi chưa có hướng dẫn của nhân viên y tế, Không cho bất cứ thứ gì qua miệng nếu người bệnh lơ mơ co giật khó nuốt hoặc có nguy cơ sặc
- avoid: Gây nôn, Tự cho uống nước hoặc sữa để pha loãng, Tự cho than hoạt, Uống giấm hoặc chanh để trung hòa, Trộn với acid hoặc ammonia hoặc chất tẩy khác, Cho uống khi đang lơ mơ hoặc nôn nhiều

## Chất độc công nghiệp & vũ khí hóa học

### Sarin
- id: sarin
- aliases: khí Sarin, GB, chất độc thần kinh Sarin, khí độc thần kinh nhân tạo
- description: Sarin là chất độc thần kinh nhân tạo, ức chế enzym acetylcholinesterase làm acetylcholine tích tụ tại các synap thần kinh. Hậu quả là kích thích quá mức hệ thần kinh, gây tăng tiết dịch, co thắt phế quản, co giật cơ, yếu liệt cơ hô hấp, co giật toàn thân, suy hô hấp và có thể tử vong nếu không được cấp cứu kịp thời.
- routes: hohap, da, mat, anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Nerve Agents — https://www.ncbi.nlm.nih.gov/books/NBK493158/ — truy cập 2026-11-13
- antidote: Atropin và pralidoxime (2-PAM) do bác sĩ tại cơ sở y tế chỉ định
- earlySymptoms: chảy nhiều nước bọt, chảy nước mắt, vã mồ hôi, co đồng tử, ho, khó thở, nhịp tim chậm, nôn, tiêu chảy, giật bó cơ
- severeSymptoms: yếu cơ, liệt cơ hô hấp, tăng tiết phế quản nặng, co giật toàn thân, lú lẫn, hôn mê, ngừng thở
- firstAid: Không tiếp cận khu vực nghi có Sarin nếu không được huấn luyện và trang bị bảo hộ chuyên dụng — người cứu hộ có thể bị nhiễm độc thứ phát, Gọi 112 hoặc 115 ngay và thông báo rõ nghi ngờ có chất độc thần kinh Sarin, Đưa người bị nạn ra khỏi khu vực phơi nhiễm chỉ khi có thể thực hiện an toàn, Không chạm trực tiếp vào người hoặc quần áo có thể nhiễm độc khi chưa được hướng dẫn bảo hộ và khử nhiễm, Khi đã ở nơi an toàn và được hướng dẫn, cởi bỏ quần áo nhiễm bẩn và làm theo chỉ dẫn khử nhiễm của lực lượng ứng cứu, Nếu hóa chất dính vào mắt hoặc da thì thông báo ngay cho nhân viên cấp cứu và thực hiện khử nhiễm theo hướng dẫn chuyên môn, Theo dõi ý thức và nhịp thở từ vị trí an toàn, Nếu nạn nhân ngừng thở hoặc suy hô hấp thì cần nhân viên được huấn luyện hỗ trợ hô hấp bằng thiết bị bảo hộ phù hợp, Thuốc giải độc như atropine và pralidoxime chỉ do nhân viên y tế hoặc lực lượng được huấn luyện sử dụng, Chuyển đến cơ sở cấp cứu có khả năng hồi sức và xử trí ngộ độc chất độc thần kinh, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự ý vào vùng nghi nhiễm độc để cứu người, Không chạm tay trần vào nạn nhân hoặc quần áo và vật dụng nghi nhiễm độc, Không hô hấp nhân tạo trực tiếp miệng-miệng, Không tự ý dùng atropine hoặc pralidoxime, Không chờ xuất hiện triệu chứng nặng mới gọi cấp cứu, Không tự ý vận chuyển người còn nhiễm bẩn mà chưa được hướng dẫn khử nhiễm, Tự gây nôn hoặc móc họng

### VX (Chất độc thần kinh)
- id: vx
- aliases: VX, chất độc thần kinh VX, tác nhân thần kinh nhóm V
- description: VX là chất độc thần kinh nhân tạo có độc tính rất cao, tồn tại dưới dạng chất lỏng dạng dầu và có khả năng gây nhiễm độc qua da, mắt, đường hô hấp hoặc tiêu hóa. VX ức chế enzym acetylcholinesterase làm acetylcholine tích tụ quá mức tại các synap thần kinh, gây tăng tiết dịch, co thắt phế quản, co giật cơ, yếu liệt cơ hô hấp, co giật và suy hô hấp. Triệu chứng phụ thuộc lượng tiếp xúc và đường phơi nhiễm; tiếp xúc qua da có thể khởi phát chậm.
- routes: da, mat, hohap, anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Nerve Agents — https://www.ncbi.nlm.nih.gov/books/NBK493158/ — truy cập 2026-11-13
- antidote: Atropin và pralidoxime (2-PAM) do bác sĩ tại cơ sở y tế chỉ định
- earlySymptoms: chảy nhiều nước bọt, chảy nước mắt, vã mồ hôi, co đồng tử, ho, khó thở, nhịp tim chậm, nôn, tiêu chảy, giật bó cơ
- severeSymptoms: yếu cơ, liệt cơ hô hấp, co giật toàn thân, hôn mê, suy hô hấp, ngừng thở
- firstAid: Không tiếp cận khu vực nghi nhiễm VX nếu không có huấn luyện và trang bị bảo hộ chuyên dụng, Gọi 112 hoặc 115 và thông báo nghi ngờ có chất độc thần kinh VX, Đưa nạn nhân ra khỏi khu vực phơi nhiễm chỉ khi có thể thực hiện an toàn, Không chạm trực tiếp vào nạn nhân quần áo hoặc vật dụng nghi nhiễm độc, Chỉ thực hiện khử nhiễm khi ở khu vực an toàn và theo hướng dẫn của lực lượng ứng cứu, Nếu được hướng dẫn và có điều kiện an toàn thì loại bỏ quần áo nhiễm bẩn và làm sạch da bằng nước và xà phòng, Không để quần áo hoặc vật dụng nghi nhiễm tiếp xúc với người khác, Theo dõi ý thức và hô hấp từ vị trí an toàn, Nhân viên y tế đánh giá ABC và hỗ trợ hô hấp tuần hoàn khi cần, Thuốc giải độc đặc hiệu như atropine và pralidoxime chỉ được sử dụng bởi nhân viên y tế hoặc lực lượng được huấn luyện, Chuyển nạn nhân đến bệnh viện có khả năng hồi sức và theo dõi biến chứng, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự ý vào vùng nghi nhiễm độc, Không chạm tay trần vào chất lỏng hoặc nạn nhân hoặc quần áo nghi nhiễm, Không tự ý khử nhiễm khi chưa bảo đảm an toàn, Không hô hấp nhân tạo trực tiếp miệng-miệng, Không tự sử dụng atropine hoặc pralidoxime, Không gây nôn nếu nghi nuốt phải, Không trì hoãn gọi cấp cứu vì nạn nhân chưa xuất hiện triệu chứng

### Novichok (Nhóm chất độc thần kinh thế hệ mới)
- id: novichok
- aliases: Novichok, chất độc thần kinh thế hệ mới, tác nhân thần kinh nhóm A, FGA
- description: Novichok là tên gọi một nhóm tác nhân độc thần kinh nhân tạo. Các chất trong nhóm có thể gây ngộ độc nghiêm trọng thông qua phơi nhiễm qua da, mắt hoặc đường hô hấp. Cơ chế độc tính được biết đến chủ yếu liên quan đến ức chế acetylcholinesterase, làm acetylcholine tích tụ và gây rối loạn hoạt động của hệ thần kinh, cơ và cơ quan hô hấp. Mức độ biểu hiện và đáp ứng điều trị có thể khác nhau tùy từng tác nhân.
- routes: da, mat, hohap, anuong
- severity: nguyhip
- source: US HHS CHEMM — Fourth Generation Agents (FGA) — https://chemm.hhs.gov/nerveagents/FGA.htm — truy cập 2026-11-13
- antidote: Atropin và thuốc tái hoạt hóa cholinesterase (pralidoxime hoặc obidoxime) do bác sĩ tại cơ sở y tế chỉ định
- earlySymptoms: chảy nhiều nước bọt, chảy nước mắt, vã mồ hôi, co đồng tử, nôn, tiêu chảy, giật bó cơ, nhịp tim nhanh hoặc chậm, tăng huyết áp
- severeSymptoms: yếu cơ, liệt cơ hô hấp, co giật, lú lẫn, hôn mê, ngừng thở
- firstAid: Coi mọi nghi ngờ phơi nhiễm Novichok là tình trạng cấp cứu hóa chất nguy hiểm, Không tiếp cận khu vực nghi nhiễm nếu không có huấn luyện và bảo hộ chuyên dụng, Gọi 112 hoặc 115 và thông báo nghi ngờ có chất độc thần kinh thế hệ mới, Đưa nạn nhân ra khỏi khu vực nguy hiểm chỉ khi có thể thực hiện an toàn, Không chạm trực tiếp vào nạn nhân hoặc quần áo và vật dụng nghi nhiễm, Khử nhiễm phải được thực hiện tại khu vực an toàn bởi lực lượng được huấn luyện, Nếu được hướng dẫn và có điều kiện an toàn thì loại bỏ quần áo nhiễm bẩn và làm sạch da bằng nước và xà phòng, Theo dõi tri giác và hô hấp từ vị trí an toàn, Nhân viên y tế đánh giá ABC và hỗ trợ oxy thông khí tuần hoàn khi cần, Thuốc giải độc như atropine và thuốc tái hoạt hóa cholinesterase chỉ được nhân viên y tế sử dụng theo phác đồ chuyên môn, Thuốc chống co giật có thể được chỉ định khi xuất hiện co giật, Chuyển nạn nhân đến bệnh viện có khả năng hồi sức tích cực và theo dõi kéo dài, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự ý tiếp cận hoặc xử lý nguồn hóa chất, Không chạm tay trần vào nạn nhân hoặc vật dụng nghi nhiễm, Không tự ý khử nhiễm bằng hóa chất, Không hô hấp nhân tạo trực tiếp miệng-miệng, Không tự ý dùng thuốc giải độc, Không gây nôn nếu nghi nuốt phải, Không chờ xét nghiệm xác nhận mới gọi cấp cứu hoặc hồi sức

### Aniline
- id: aniline
- aliases: Anilin, aminobenzene, benzenamine, phenylamine, aniline oil
- description: Hóa chất công nghiệp được sử dụng trong sản xuất thuốc nhuộm và một số sản phẩm hóa học. Aniline có thể hấp thu qua da, đường hô hấp và đường tiêu hóa, gây methemoglobin máu và tan máu. Triệu chứng có thể xuất hiện chậm sau phơi nhiễm.
- routes: da, hohap, anuong, mat
- severity: nguyhip
- source: NCBI Bookshelf (AEGL) — Aniline Acute Exposure Guideline Levels — https://www.ncbi.nlm.nih.gov/books/NBK222410/ — truy cập 2026-11-13
- antidote: Xanh methylen (methylene blue) truyền tĩnh mạch do bác sĩ chỉ định
- earlySymptoms: nhức đầu, mệt mỏi, chóng mặt, tim đập nhanh, thở nhanh, xanh tím môi và móng
- severeSymptoms: lú lẫn, buồn ngủ, nhịp tim chậm, suy hô hấp, rối loạn nhịp tim, co giật, hôn mê, ngừng tim
- firstAid: Đảm bảo an toàn hiện trường, không chạm trực tiếp vào hóa chất hoặc quần áo nhiễm aniline, gọi 115 và thông báo nghi phơi nhiễm aniline, đưa nạn nhân đến nơi thoáng khí nếu có thể thực hiện an toàn, tránh để người cứu tiếp xúc với hóa chất hoặc hơi hóa chất, nếu hóa chất dính vào da hoặc mắt thì thực hiện rửa bằng nước sạch khi việc này an toàn và theo hướng dẫn của nhân viên cấp cứu, không tự xử lý quần áo hoặc vật dụng nhiễm hóa chất bằng tay trần, theo dõi tri giác và hô hấp trong khi chờ cấp cứu, không gây nôn nếu nghi nuốt phải, không tự cho uống thuốc hoặc thuốc giải độc, chuyển đến cơ sở y tế khẩn cấp ngay cả khi triệu chứng ban đầu còn nhẹ
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự dùng xanh methylen hoặc thuốc giải độc, Chạm tay trần vào aniline hoặc quần áo nhiễm hóa chất, Tự xử lý hoặc giặt quần áo nhiễm hóa chất, Cho người bất tỉnh uống bất cứ thứ gì, Chờ xuất hiện xanh tím mới đi cấp cứu

### Axit Picric
- id: axit-picric
- aliases: Picric acid, 2, 4, 6-trinitrophenol, trinitrophenol
- description: Hóa chất công nghiệp màu vàng, được sử dụng trong một số ứng dụng nhuộm và công nghiệp. Có thể xâm nhập cơ thể qua da, đường hô hấp, mắt và đường tiêu hóa. Ngộ độc có thể gây kích ứng da, viêm da dị ứng, rối loạn tiêu hóa, tổn thương gan và thận; da, tóc hoặc nước tiểu có thể chuyển màu vàng.
- routes: da, mat, hohap, anuong
- severity: nguyhip
- source: CDC — Picric acid — NIOSH Pocket Guide — https://www.cdc.gov/niosh/npg/npgd0515.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ và hồi sức
- earlySymptoms: bỏng rát da và mắt, ho, đau họng, buồn nôn, nôn, đau bụng, da và nước tiểu chuyển màu vàng
- severeSymptoms: kích động, sốt cao, khó thở, vã mồ hôi, tụt huyết áp, sốc, co giật, hôn mê, ngừng tim
- firstAid: Bảo đảm an toàn hiện trường — không chạm, di chuyển, mở hoặc tự thu gom hóa chất hay vật chứa nghi có axit picric, gọi 115 khi có người phơi nhiễm và thông báo rõ tên hóa chất nếu biết, nếu nghi có hóa chất dạng rắn hoặc vật chứa không rõ tình trạng thì tránh tiếp cận và báo lực lượng chuyên trách, đưa nạn nhân ra nơi thoáng khí nếu có thể thực hiện an toàn, nếu hóa chất dính vào da hoặc mắt thì rửa ngay bằng nhiều nước sạch khi bảo đảm an toàn và tránh làm lan hóa chất sang vùng da khác, cởi bỏ quần áo nhiễm hóa chất nếu có thể thực hiện an toàn và tránh tiếp xúc trực tiếp với phần nhiễm bẩn, nếu hít phải đưa nạn nhân đến nơi thoáng khí và theo dõi hô hấp, nếu nuốt phải không gây nôn và không tự cho uống thuốc hoặc than hoạt, gọi cấp cứu và chuyển đến bệnh viện để đánh giá tổn thương gan thận, không chờ xuất hiện vàng da hoặc rối loạn tiểu tiện mới đi khám
- avoid: Tự thu gom hoặc xử lý hóa chất, Chạm hoặc di chuyển vật chứa nghi có axit picric, Tự làm sạch khu vực có hóa chất không rõ tình trạng, Tự gây nôn, Tự rửa dạ dày, Tự dùng thuốc giải độc, Cho người bất tỉnh uống bất cứ thứ gì, Chạm tay trần vào hóa chất hoặc quần áo nhiễm bẩn, Trì hoãn cấp cứu khi đã tiếp xúc với hóa chất

### Cadmium
- id: cadmium
- aliases: Cadimi, Cadmium, Cd, kim loại nặng cadmium
- description: Kim loại nặng độc hại có thể phát tán từ hoạt động khai thác, luyện kim, sản xuất pin và chất thải công nghiệp. Con người có thể phơi nhiễm qua thực phẩm, nước uống, đường hô hấp và tiếp xúc với vật liệu nhiễm cadmium. Ngộ độc cấp có thể gây viêm dạ dày ruột hoặc tổn thương phổi cấp; phơi nhiễm kéo dài gây tích lũy trong cơ thể, đặc biệt ở thận và xương.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Cadmium Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK536966/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ, ngắt phơi nhiễm
- earlySymptoms: ho, sốt, ớn lạnh, khó thở (khi hít khói cadmium), buồn nôn, nôn, đau bụng
- severeSymptoms: phù phổi cấp và suy hô hấp, xuất huyết tiêu hóa, suy thận, đau nhức xương và gãy xương (thể mạn tính)
- firstAid: Đảm bảo an toàn hiện trường và tránh tiếp xúc trực tiếp với bụi hoặc hóa chất chứa cadmium, ngừng phơi nhiễm và đưa nạn nhân đến nơi thoáng khí nếu có thể thực hiện an toàn, gọi 115 khi nghi ngộ độc hoặc có triệu chứng, nếu hít phải bụi hoặc khói chứa cadmium thì nhanh chóng đến nơi có không khí sạch, nếu dính vào da hoặc mắt thì rửa bằng nhiều nước sạch khi bảo đảm an toàn, nếu nghi nuốt phải thực phẩm hoặc nước nhiễm cadmium thì ngừng sử dụng nguồn nghi nhiễm và đến cơ sở y tế, không tự gây nôn hoặc tự dùng thuốc giải độc, theo dõi hô hấp và tri giác trong khi chờ cấp cứu, cung cấp thông tin về nguồn phơi nhiễm và thời điểm tiếp xúc cho nhân viên y tế
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự dùng thuốc thải độc hoặc thuốc tạo phức, Tự sử dụng than hoạt, Tiếp tục sử dụng thực phẩm hoặc nguồn nước nghi nhiễm, Chạm tay trần vào bụi hoặc chất thải nghi chứa cadmium, Tự thu gom hoặc xử lý chất thải công nghiệp nhiễm cadmium, Chờ xuất hiện triệu chứng nặng mới đi khám

### Hydrogen cyanide (HCN)
- id: ngo-doc-hcn
- aliases: hydrogen cyanide, HCN, axit xyanhydric, hydro xyanua
- description: Hóa chất cyanide độc tính cao, gây ngộ độc toàn thân bằng cách ức chế quá trình tế bào sử dụng oxy, dẫn đến thiếu oxy mô, suy hô hấp, rối loạn tuần hoàn và có thể tử vong nhanh.
- routes: hohap, da, mat, anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13
- antidote: Hydroxocobalamin (Cyanokit) truyền tĩnh mạch do bác sĩ chỉ định
- earlySymptoms: nhức đầu, chóng mặt, lú lẫn, khó thở, thở nhanh, buồn nôn, nôn, đau quặn bụng
- severeSymptoms: co giật, tụt ý thức, tụt huyết áp, rối loạn nhịp thất, ngừng thở, ngừng tim
- firstAid: Gọi 115 ngay và thông báo nghi phơi nhiễm HCN, Không tự đi vào khu vực có khí độc để cứu người, Rời khỏi khu vực phơi nhiễm đến nơi an toàn nếu có thể thực hiện mà không gây nguy hiểm, Không chạm tay trần vào nạn nhân hoặc quần áo và chất nôn có thể nhiễm hóa chất, Không hô hấp nhân tạo trực tiếp bằng miệng, Chỉ nhân viên được huấn luyện và có phương tiện bảo hộ phù hợp mới thực hiện cứu hộ và khử nhiễm, Đánh giá và hỗ trợ đường thở hô hấp tuần hoàn bởi nhân viên y tế, Chuyển bệnh viện cấp cứu ngay cả khi triệu chứng ban đầu chưa rõ, Thuốc giải độc cyanide chỉ được sử dụng tại cơ sở y tế theo chỉ định của bác sĩ, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự tiếp cận khu vực có khí độc, Ngửi hóa chất để nhận diện, Chạm tay trần vào hóa chất hoặc chất nôn, Hô hấp nhân tạo trực tiếp bằng miệng, Tự dùng thuốc giải độc, Chờ xuất hiện triệu chứng nặng mới đi cấp cứu, Tự gây nôn hoặc móc họng

### Natri cyanide và Kali cyanide (NaCN/KCN)
- id: ngo-doc-nacn-kcn
- aliases: sodium cyanide, potassium cyanide, natri xyanua, kali xyanua, NaCN, KCN
- description: Các muối cyanide có độc tính toàn thân rất cao, gây rối loạn khả năng sử dụng oxy ở cấp độ tế bào. Phơi nhiễm có thể xảy ra qua đường tiêu hóa, hô hấp, da và mắt; tình trạng nặng có thể tiến triển nhanh.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13
- antidote: Hydroxocobalamin (Cyanokit) truyền tĩnh mạch do bác sĩ chỉ định
- earlySymptoms: nhức đầu, chóng mặt, lú lẫn, khó thở, thở nhanh, buồn nôn, nôn, đau quặn bụng
- severeSymptoms: co giật, tụt ý thức, sốc, rối loạn nhịp thất, ngừng thở, ngừng tim
- firstAid: Gọi 115 ngay và thông báo rõ nghi phơi nhiễm NaCN hoặc KCN, Không tự tiếp cận khu vực hóa chất rò rỉ hoặc nơi nghi có khí độc, Rời khỏi khu vực phơi nhiễm đến nơi an toàn nếu có thể thực hiện an toàn, Không chạm tay trần vào hóa chất hoặc quần áo và chất nôn nhiễm độc, Không hô hấp nhân tạo trực tiếp bằng miệng, Khử nhiễm da và mắt do nhân viên được huấn luyện thực hiện bằng phương tiện bảo hộ phù hợp, Đánh giá đường thở hô hấp tuần hoàn và hỗ trợ chức năng sống tại cơ sở y tế, Chuyển bệnh viện cấp cứu ngay không chờ kết quả xét nghiệm, Thuốc giải độc cyanide chỉ được nhân viên y tế sử dụng theo chỉ định, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự tiếp cận khu vực nhiễm độc, Tự xử lý hóa chất rò rỉ, Chạm tay trần vào hóa chất hoặc chất nôn, Hô hấp nhân tạo trực tiếp bằng miệng, Tự gây nôn, Tự cho than hoạt, Tự dùng thuốc giải độc, Chờ xét nghiệm mới cấp cứu

### Thủy ngân(II) clorid (HgCl2)
- id: ngo-doc-hgcl2
- aliases: mercuric chloride, mercury(II) chloride, thủy ngân clorid, thủy ngân hai clorid, HgCl2
- description: Muối thủy ngân vô cơ có độc tính cao và tính ăn mòn. Ngộ độc cấp thường gây tổn thương đường tiêu hóa, có thể dẫn đến sốc tuần hoàn và suy thận cấp; tiếp xúc qua da và mắt cũng có thể gây tổn thương tại chỗ.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Mercury Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK499935/ — truy cập 2026-11-13
- antidote: Dimercaprol (BAL) tiêm bắp thịt rồi chuyển sang succimer (DMSA) uống — do bác sĩ chỉ định
- earlySymptoms: vị kim loại trong miệng, chảy nhiều nước bọt, bỏng rát miệng và họng, đau bụng dữ dội, nôn ra máu, tiêu chảy
- severeSymptoms: xuất huyết tiêu hóa, họai tử ống thận cấp, vô niệu, sốc, hôn mê
- firstAid: Gọi 115 hoặc đưa người bệnh đến cơ sở y tế ngay khi nghi nuốt phải hoặc phơi nhiễm đáng kể, Ngừng tiếp xúc và rời khỏi khu vực nhiễm độc nếu an toàn, Không chạm trực tiếp vào hóa chất hoặc quần áo nhiễm bẩn, Nếu dính da cần loại bỏ quần áo nhiễm bẩn an toàn và rửa kỹ vùng da bằng nước sạch, Nếu bắn vào mắt rửa liên tục bằng nước sạch và đi khám khẩn cấp, Nếu nuốt phải súc miệng rồi nhổ bỏ và không tự gây nôn, Theo dõi dấu hiệu tổn thương tiêu hóa tuần hoàn và thận tại bệnh viện, Xét nghiệm chức năng thận và đánh giá thủy ngân theo chỉ định, Điều trị hỗ trợ và thuốc tạo phức chỉ được thực hiện theo chỉ định của bác sĩ
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự cho than hoạt, Chạm tay trần vào hóa chất, Tự dùng thuốc tạo phức hoặc thuốc giải độc, Trì hoãn cấp cứu khi chưa có triệu chứng

### Dimethyl sulfate (Me2SO4)
- id: ngo-doc-dimethyl-sulfate
- aliases: dimethyl sulfate, dimethyl sulphate, đimetyl sulfat, Me2SO4, DMS
- description: Hóa chất công nghiệp độc tính cao, gây kích ứng và ăn mòn mắt, da, đường hô hấp và tiêu hóa. Có thể hấp thu qua da và gây tổn thương hô hấp xuất hiện muộn; cần đánh giá y tế khẩn cấp sau phơi nhiễm nghi ngờ.
- routes: hohap, da, mat, anuong
- severity: nguyhip
- source: CDC — Dimethyl sulfate — NIOSH Pocket Guide — https://www.cdc.gov/niosh/npg/npgd0229.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — theo dõi y tế 24-48 giờ và điều trị hỗ trợ
- earlySymptoms: ho, đau rát họng, chảy nước mắt, bỏng rát mắt, khó thở, nhức đầu, chóng mặt, buồn nôn
- severeSymptoms: phù phổi cấp với khó thở dữ dội và tím tái — có thể xuất hiện chậm 12 đến 48 giờ, hôn mê
- firstAid: Gọi 115 và thông báo nghi phơi nhiễm dimethyl sulfate, Rời khỏi khu vực nhiễm hóa chất đến nơi an toàn nếu có thể thực hiện an toàn, Không tự vào khu vực rò rỉ để cứu người, Nếu dính da cần loại bỏ quần áo nhiễm bẩn an toàn và rửa kỹ vùng da bằng nhiều nước sạch, Nếu bắn vào mắt rửa liên tục bằng nước sạch ít nhất 15–20 phút và đến cơ sở y tế ngay, Nếu hít phải đưa nạn nhân đến nơi thoáng khí an toàn và gọi cấp cứu, Nếu nuốt phải không gây nôn và chuyển viện ngay, Theo dõi y tế ngay cả khi chưa xuất hiện triệu chứng vì tổn thương hô hấp có thể khởi phát muộn, Điều trị hỗ trợ hô hấp và tổn thương cơ quan tại bệnh viện
- avoid: Tự tiếp cận khu vực rò rỉ hóa chất, Chạm tay trần vào hóa chất hoặc quần áo nhiễm bẩn, Dụi mắt sau khi tiếp xúc, Tự gây nôn, Tự dùng thuốc giải độc, Tự ý trì hoãn theo dõi y tế khi chưa có triệu chứng

### Lidocaine
- id: ngo-doc-lidocaine
- aliases: ngộ độc lidocaine, lignocaine, thuốc gây tê lidocaine, LAST do lidocaine
- description: Lidocaine là thuốc gây tê tại chỗ thuộc nhóm amide, đồng thời có tác dụng chống loạn nhịp. Ngộ độc toàn thân xảy ra khi thuốc hấp thu quá mức hoặc đi vào tuần hoàn, gây độc thần kinh trung ương và tim mạch. Biểu hiện có thể từ tê quanh miệng, ù tai, chóng mặt đến co giật, rối loạn dẫn truyền tim, loạn nhịp và ngừng tim.
- routes: tiem, da, anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Lidocaine — https://www.ncbi.nlm.nih.gov/books/NBK539881/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Topical, Local, and Regional Anesthesia and Anesthetics — https://www.ncbi.nlm.nih.gov/books/NBK430894/ — truy cập 2026-11-13
- antidote: Nhũ tương lipid 20% truyền tĩnh mạch — thuốc giải độc đường đầu tiên do bác sĩ chỉ định
- earlySymptoms: tê quanh miệng, vị kim loại, ù tai, nói nhếu, chóng mặt, run tay, nhìn mờ
- severeSymptoms: co giật, lú lẫn, buồn ngủ, tụt ý thức, ngừng thở, tụt huyết áp, rối loạn nhịp tim, ngừng tim
- firstAid: Ngừng ngay tiêm hoặc truyền lidocaine khi nghi ngờ ngộ độc, Gọi cấp cứu và kích hoạt quy trình xử trí LAST, Đánh giá đường thở hô hấp tuần hoàn và tri giác, Hỗ trợ oxy và thông khí phù hợp để phòng thiếu oxy và toan máu, Theo dõi liên tục ECG SpO2 và huyết áp, Nhân viên y tế kiểm soát co giật bằng thuốc phù hợp theo phác đồ, Nhân viên y tế sử dụng nhũ tương lipid 20 phần trăm khi có chỉ định trong LAST nặng, Hồi sức tim phổi và hỗ trợ tuần hoàn theo phác đồ LAST nếu có suy tuần hoàn hoặc ngừng tim, Hội chẩn hồi sức tích cực và độc chất khi tình trạng không ổn định, Tiếp tục theo dõi sau khi triệu chứng cải thiện, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tiếp tục tiêm hoặc truyền lidocaine khi có dấu hiệu nghi ngộ độc, Tự dùng thuốc chống co giật hoặc thuốc tim mạch, Tự truyền nhũ tương lipid, Trì hoãn cấp cứu để chờ xét nghiệm, Tự ý sử dụng thêm thuốc gây tê khác, Tự gây nôn hoặc móc họng

### Bupivacaine
- id: ngo-doc-bupivacaine
- aliases: ngộ độc bupivacaine, thuốc gây tê bupivacaine, LAST do bupivacaine, ngộ độc thuốc tê nhóm amide
- description: Bupivacaine là thuốc gây tê tại chỗ tác dụng kéo dài thuộc nhóm amide. Ngộ độc toàn thân có thể gây độc thần kinh trung ương và đặc biệt nguy hiểm do độc tính tim mạch, gây rối loạn dẫn truyền, loạn nhịp thất, hạ huyết áp và ngừng tim. Một số trường hợp có thể xuất hiện biểu hiện tim mạch đột ngột mà không có triệu chứng thần kinh báo trước.
- routes: tiem, da, anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Bupivacaine — https://www.ncbi.nlm.nih.gov/books/NBK532883/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Topical, Local, and Regional Anesthesia and Anesthetics — https://www.ncbi.nlm.nih.gov/books/NBK430894/ — truy cập 2026-11-13
- antidote: Nhũ tương lipid 20% truyền tĩnh mạch — thuốc giải độc đường đầu tiên do bác sĩ chỉ định
- earlySymptoms: tê quanh miệng, lưỡi tê rần, vị kim loại, ù tai, nhìn mờ, bồn chồn, lo âu, nói nhếu, run và giật cơ
- severeSymptoms: co giật, hôn mê, suy hô hấp, tụt huyết áp, rối loạn nhịp tim nặng, ngừng tim (độc tính tim cao hơn lidocain)
- firstAid: Ngừng ngay tiêm hoặc truyền bupivacaine khi nghi ngờ ngộ độc, Gọi cấp cứu và kích hoạt quy trình xử trí LAST, Đánh giá đường thở hô hấp tuần hoàn và tri giác ngay, Hỗ trợ oxy và thông khí phù hợp để phòng thiếu oxy tăng CO2 và toan máu, Theo dõi liên tục ECG SpO2 và huyết áp, Nhân viên y tế xử trí co giật bằng thuốc phù hợp theo phác đồ, Nhân viên y tế sử dụng nhũ tương lipid 20 phần trăm sớm khi có chỉ định trong LAST nặng, Hồi sức tim phổi theo phác đồ LAST có điều chỉnh khi xuất hiện loạn nhịp hoặc ngừng tim, Hội chẩn hồi sức tích cực tim mạch và độc chất nếu suy tuần hoàn kéo dài, Cân nhắc hỗ trợ tuần hoàn nâng cao tại cơ sở chuyên sâu khi không đáp ứng điều trị, Tiếp tục theo dõi tim mạch và thần kinh sau ổn định, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tiếp tục tiêm hoặc truyền bupivacaine khi có dấu hiệu nghi ngộ độc, Tự dùng thuốc chống loạn nhịp hoặc thuốc chống co giật, Tự truyền nhũ tương lipid, Áp dụng máy móc phác đồ hồi sức ngừng tim thông thường mà không lưu ý đặc điểm LAST, Trì hoãn cấp cứu để chờ xét nghiệm, Tự ý sử dụng thêm thuốc gây tê khác, Tự gây nôn hoặc móc họng

## Thuốc

### Barbiturat
- id: barbiturat
- description: Thuốc an thần nhóm dẫn xuất acid barbituric; quá liều ức chế thần kinh trung ương gây hôn mê và suy hô hấp.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK499875 — Barbiturate Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK499875/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn ngủ tăng dần, giảm phản xạ, thở chậm và nông, hạ thân nhiệt, đồng tử giãn nhưng còn phản xạ ánh sáng
- severeSymptoms: mất phản xạ gân xương và giác mạc, giảm thông khí, hạ huyết áp, trụy tuần hoàn, hôn mê, suy thận cấp
- firstAid: Gọi 115 hoặc đưa ngay đến cơ sở y tế, Bảo đảm đường thở thông thoáng và theo dõi nhịp thở, Không tự gây nôn và không tự cho uống than hoạt, Mang theo vỏ thuốc cùng các thuốc đã dùng, Tại bệnh viện bác sĩ cân nhắc than hoạt hoặc lọc máu theo từng trường hợp
- avoid: Tự gây nôn, Tự cho uống than hoạt tại nhà, Uống thêm rượu hoặc thuốc an thần khác, Chờ triệu chứng nặng mới đi viện

### Benzodiazepin
- id: benzodiazepin
- description: Nhóm thuốc an thần gây ngủ gà và giảm tri giác; nguy cơ suy hô hấp tăng khi dùng chung rượu hoặc opioid.
- routes: anuong
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK482238 — Benzodiazepine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK482238/ — truy cập 2026-11-13
- antidote: Flumazenil (chỉ dùng trong trường hợp chọn lọc do nguy cơ co giật và loạn nhịp)
- earlySymptoms: buồn ngủ, ngủ gà, giảm tỉnh táo, lú lẫn, nói khó, nói líu, đi loạng choạng, mất phối hợp vận động
- severeSymptoms: hôn mê, suy giảm hô hấp, tụt huyết áp
- firstAid: Gọi 115 hoặc đưa người bệnh đến cơ sở y tế ngay, Nếu bất tỉnh nhưng còn thở bình thường thì đặt nằm nghiêng an toàn và theo dõi liên tục, Nếu không thở bình thường thì làm theo hướng dẫn của tổng đài cấp cứu và hồi sức nếu đã được huấn luyện, Không gây nôn và không cho ăn uống, Mang theo vỏ thuốc và các chất đã dùng kèm
- avoid: Tự gây nôn, Cho ăn uống khi đang lơ mơ, Tự dùng flumazenil, Để người bệnh một mình

### Rotundin
- id: rotundin
- description: Thuốc an thần; ngộ độc gây giảm tri giác và suy hô hấp, xử trí chủ yếu là hỗ trợ và theo dõi.
- routes: anuong
- severity: nang
- source: Nguyen DD và cs — Clinical characteristics and predictors of severe toxicity following acute rotundine poisoning: retrospective study of 37 patients in Vietnam — Toxicology Reports 2026;17:102312 — https://pubmed.ncbi.nlm.nih.gov/42519822/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn ngủ, chóng mặt, lơ mơ, giảm tỉnh táo
- severeSymptoms: giảm tri giác sâu, hôn mê, suy giảm hô hấp, bất thường điện tâm đồ - kéo dài khoảng QTc
- firstAid: Gọi 115 hoặc đến bệnh viện ngay nếu lơ mơ nhiều hoặc khó đánh thức, Nếu bất tỉnh nhưng còn thở bình thường thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Không gây nôn và không cho ăn uống, Không tự xử trí bằng thuốc tại nhà, Mang theo vỏ thuốc và tên chế phẩm đã dùng
- avoid: Tự gây nôn, Cho ăn uống khi đang lơ mơ, Uống thêm rượu hoặc thuốc an thần khác, Tự dùng thuốc giải độc tại nhà

### Ngộ độc thuốc NSAIDs
- id: ngo-doc-nsaids
- aliases: ngộ độc NSAID, ngộ độc thuốc kháng viêm không steroid, quá liều ibuprofen, quá liều diclofenac, quá liều naproxen, quá liều mefenamic acid, ngộ độc thuốc giảm đau kháng viêm
- description: Ngộ độc NSAID xảy ra khi sử dụng quá liều hoặc dùng sai cách các thuốc kháng viêm không steroid như ibuprofen, diclofenac, naproxen, meloxicam, indomethacin và mefenamic acid. Độc tính chủ yếu ảnh hưởng đến đường tiêu hóa, hệ thần kinh, thận và tuần hoàn. Trường hợp nặng có thể gây co giật, toan chuyển hóa, suy thận cấp, tụt huyết áp và hôn mê. Không bao gồm ngộ độc aspirin, cần được phân loại riêng.
- routes: anuong
- severity: nang
- source: Royal Children's Hospital Melbourne — NSAID poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Nonsteroidal_Anti-inflammatory_Drug_NSAID_poisoning/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Nonsteroidal Anti-Inflammatory Drugs (NSAIDs) — https://www.ncbi.nlm.nih.gov/books/NBK547742/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, đau vùng thượng vị, khó chịu đường tiêu hóa, tiêu chảy, chóng mặt, đau đầu, buồn ngủ, lơ mơ, ù tai, xuất huyết tiêu hóa, nôn ra máu, đi ngoài phân đen, tiểu ít, suy thận cấp, rối loạn điện giải, toan chuyển hóa, co giật, tụt huyết áp, hôn mê, suy tuần hoàn
- firstAid: Ngừng sử dụng NSAID nghi ngờ gây ngộ độc, Gọi 115 hoặc đưa người bệnh đến cơ sở y tế nếu uống nhầm hoặc nghi sử dụng quá liều — đặc biệt khi có triệu chứng, Ghi nhận tên thuốc — hàm lượng ghi trên bao bì — thời điểm sử dụng và số lượng ước tính, Giữ lại vỏ thuốc và bao bì để cung cấp cho nhân viên y tế, Theo dõi tri giác — nhịp thở — mạch và biểu hiện nôn hoặc đau bụng, Nếu người bệnh tỉnh táo và nuốt bình thường thì có thể cho uống từng ngụm nước khi cần nhưng không ép uống, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu người bệnh co giật — khó thở — nôn ra máu — đi ngoài phân đen — tiểu rất ít hoặc rối loạn ý thức thì gọi cấp cứu ngay, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì tiến hành hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế đánh giá chức năng thận — điện giải — tình trạng toan kiềm và xuất huyết tiêu hóa, Điều trị tại bệnh viện chủ yếu là hỗ trợ chức năng sống — bù dịch phù hợp — kiểm soát biến chứng và theo dõi chức năng thận, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn hoặc móc họng, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt, Không tự dùng thuốc khác để trung hòa hoặc giải độc, Không uống thêm NSAID hoặc aspirin, Không tự ý dùng thuốc lợi tiểu, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu khi có dấu hiệu xuất huyết tiêu hóa — co giật — lơ mơ hoặc tiểu ít

### Ngộ độc thuốc chống trầm cảm ba vòng (TCA)
- id: ngo-doc-thuoc-chong-tram-cam-ba-vong
- aliases: ngộ độc TCA, ngộ độc thuốc chống trầm cảm ba vòng, quá liều amitriptyline, quá liều imipramine, quá liều clomipramine, ngộ độc nortriptyline, ngộ độc doxepin
- description: Ngộ độc thuốc chống trầm cảm ba vòng là tình trạng nhiễm độc do sử dụng quá liều các thuốc như amitriptyline, imipramine, clomipramine, nortriptyline và doxepin. Thuốc gây ức chế thụ thể muscarinic và chẹn kênh natri ở cơ tim, dẫn đến hội chứng kháng cholinergic, rối loạn dẫn truyền tim, tụt huyết áp, co giật và hôn mê. Người bệnh có thể diễn tiến xấu nhanh ngay cả khi biểu hiện ban đầu chưa rõ rệt.
- routes: anuong
- severity: nguyhip
- source: Royal Children's Hospital Melbourne — Tricyclic Antidepressant (TCA) Poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Tricyclic_Antidepressant_(TCA)_Poisoning/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Tricyclic Antidepressant Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK430931/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Khô miệng, da khô nóng, đỏ da, giãn đồng tử, nhìn mờ, bí tiểu, giảm nhu động ruột, tim đập nhanh, kích động, lú lẫn, ảo giác, buồn ngủ, giảm tri giác, co giật, tụt huyết áp, rối loạn dẫn truyền tim, QRS giãn rộng trên điện tâm đồ, rối loạn nhịp thất, hôn mê, suy hô hấp
- firstAid: Gọi 115 ngay khi nghi ngờ người bệnh uống nhầm hoặc sử dụng quá liều thuốc TCA — không chờ xuất hiện triệu chứng, Ngừng sử dụng thuốc nghi ngờ gây ngộ độc, Giữ lại vỏ thuốc — toa thuốc và thông tin về thời điểm sử dụng để cung cấp cho nhân viên y tế, Đánh giá tri giác và hô hấp trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu người bệnh co giật thì bảo vệ khỏi va đập — không ghì giữ và không đưa vật vào miệng, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì tiến hành hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Chuyển người bệnh đến bệnh viện có khả năng theo dõi điện tim và hồi sức cấp cứu, Nhân viên y tế ưu tiên bảo đảm đường thở — oxy hóa — thông khí và ổn định tuần hoàn, Theo dõi điện tim liên tục và đánh giá điện tâm đồ nhiều lần theo diễn biến, Điều trị tại bệnh viện có thể cần sodium bicarbonate đường tĩnh mạch khi có giãn QRS — tụt huyết áp hoặc rối loạn nhịp thất theo chỉ định của bác sĩ, Điều trị co giật và các biến chứng tim mạch theo phác đồ hồi sức và tư vấn chuyên gia chống độc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự rửa dạ dày, Không tự cho uống than hoạt vì nguy cơ sặc khi giảm tri giác, Không tự ý dùng thuốc chống loạn nhịp hoặc thuốc an thần, Không tự sử dụng sodium bicarbonate tại nhà, Không cho người bệnh bất tỉnh uống nước hoặc thuốc, Không để người bệnh ở một mình hoặc tự đi lại khi đang lú lẫn hoặc chóng mặt, Không trì hoãn cấp cứu dù người bệnh ban đầu vẫn tỉnh táo

### Ngộ độc kháng sinh
- id: ngo-doc-khang-sinh
- aliases: ngộ độc thuốc kháng sinh, quá liều kháng sinh, uống nhầm kháng sinh, ngộ độc amoxicillin, ngộ độc cephalosporin, ngộ độc macrolide, ngộ độc fluoroquinolone, ngộ độc aminoglycoside
- description: Ngộ độc kháng sinh xảy ra khi sử dụng quá liều, dùng sai thuốc hoặc tích lũy thuốc do giảm chức năng thận hoặc gan. Độc tính khác nhau tùy nhóm kháng sinh. Phần lớn trường hợp uống nhầm một lượng nhỏ chỉ gây rối loạn tiêu hóa, tuy nhiên một số trường hợp có thể gây co giật — tổn thương thận — rối loạn điện giải — kéo dài khoảng QT hoặc phản ứng dị ứng nghiêm trọng. Cần xác định chính xác loại kháng sinh để đánh giá nguy cơ.
- routes: anuong, tiem
- severity: nang
- source: StatPearls, NCBI Bookshelf — Beta-Lactam Antibiotics — https://www.ncbi.nlm.nih.gov/books/NBK545311/ — truy cập 2026-11-13Poison Control — Antibiotics: Overdose vs. misuse — https://www.poison.org/articles/antibiotics-overdose-vs-misuse — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, tiêu chảy, chán ăn, phát ban, ngứa, nổi mề đay, phù môi hoặc mặt, khó thở, chóng mặt, đau đầu, lú lẫn, buồn ngủ, run cơ, co giật, giảm lượng nước tiểu, tổn thương thận, rối loạn điện giải, hồi hộp, ngất, rối loạn nhịp tim, kéo dài khoảng QT, phản vệ
- firstAid: Ngừng sử dụng liều kháng sinh tiếp theo cho đến khi được nhân viên y tế hoặc dược sĩ đánh giá, Gọi 115 nếu có khó thở — phù lưỡi hoặc họng — ngất — co giật — rối loạn ý thức hoặc dấu hiệu phản vệ, Liên hệ cơ sở y tế để được hướng dẫn khi uống nhầm hoặc sử dụng quá liều dù chưa có triệu chứng, Ghi nhận tên thuốc — nhóm kháng sinh nếu biết — hàm lượng — đường dùng và thời điểm sử dụng, Giữ lại vỏ thuốc — toa thuốc và các thuốc dùng kèm, Nếu người bệnh tỉnh táo và nuốt bình thường thì có thể súc miệng và uống một ít nước khi cần, không ép uống nhiều nước, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu có dấu hiệu phản vệ thì gọi cấp cứu ngay và sử dụng bút tiêm adrenaline đã được bác sĩ kê theo đúng hướng dẫn nếu có, Nhân viên y tế đánh giá chức năng thận — gan — điện giải và nguy cơ rối loạn nhịp tim theo loại kháng sinh, Theo dõi điện tâm đồ khi nghi độc tính trên tim, Điều trị hỗ trợ và xử trí biến chứng theo từng nhóm kháng sinh, Điều chỉnh hoặc thay đổi kháng sinh chỉ thực hiện theo chỉ định của bác sĩ, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự rửa dạ dày, Không tự ý uống than hoạt hoặc thuốc giải độc, Không tự dùng thuốc cầm tiêu chảy hoặc kháng sinh khác để xử trí, Không tự ý ngừng hoặc đổi phác đồ điều trị kéo dài nếu chưa được nhân viên y tế tư vấn, Không dùng thuốc của người khác hoặc dùng lại kháng sinh còn thừa, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu khi có khó thở — co giật — ngất hoặc rối loạn ý thức

### Dioxin
- id: dioxin
- aliases: TCDD, chất da cam, dioxin trong thuốc diệt cỏ
- description: Chất ô nhiễm hữu cơ bền, tan trong lipid và tích lũy trong chuỗi thức ăn. Phơi nhiễm cấp liều cao gây chloracne và thay đổi chức năng gan. Phơi nhiễm kéo dài liên quan đến ung thư, suy giảm miễn dịch, rối loạn nội tiết tuyến giáp, suy giảm sinh sản và ảnh hưởng phát triển thần kinh ở trẻ. TCDD là chất gây ung thư ở người nhưng không tác động trực tiếp lên vật liệu di truyền, nên không mô tả là gây đột biến.
- routes: da, anuong, hohap
- severity: nang
- source: ATSDR — Toxicological Profile for Chlorinated Dibenzo-p-Dioxins (CDDs), ToxFAQs — https://www.atsdr.cdc.gov/toxfaqs/tfacts104.pdf — truy cập 2026-11-13 | WHO — Dioxins and their effects on human health — https://www.who.int/news-room/fact-sheets/detail/dioxins-and-their-effects-on-human-health — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: chloracne ở mặt và cổ và lưng, sạm da, mệt mỏi, buồn nôn, đau đầu
- severeSymptoms: tổn thương gan tiến triển, tăng men gan, rối loạn chuyển hóa porphyrin, viêm da nặng lan rộng, suy nhược kéo dài
- firstAid: Cởi bỏ quần áo nhiễm bẩn, Rửa da và mắt bằng nhiều nước sạch, Tránh để người khác tiếp xúc thứ cấp với quần áo nhiễm, Không gây nôn nếu đã nuốt phải, Không tự rửa dạ dày hoặc cho than hoạt, Liên hệ cấp cứu hoặc trung tâm chống độc
- avoid: Gây nôn, Tự rửa dạ dày, Tự cho than hoạt

### Paracetamol
- id: paracetamol
- description: Thuốc giảm đau hạ sốt; quá liều gây tổn thương gan do chất chuyển hóa NAPQI. Không có triệu chứng sớm không có nghĩa là an toàn.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK441917 — Acetaminophen Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK441917/ — truy cập 2026-11-13
- antidote: N-acetylcysteine (NAC)
- earlySymptoms: có thể không có triệu chứng, buồn nôn, nôn, chán ăn, khó chịu vùng bụng
- severeSymptoms: đau vùng bụng trên bên phải, dấu hiệu tổn thương gan, suy gan cấp, rối loạn đông máu, hạ đường huyết, tổn thương thận, rối loạn ý thức
- firstAid: Nghi ngờ dùng quá liều thì đi cấp cứu ngay kể cả khi chưa có triệu chứng, Gọi 115 hoặc đến cơ sở y tế, Mang theo vỏ hộp hoặc ảnh nhãn thuốc, Không gây nôn và không tự uống thuốc giải độc, Không chờ theo dõi tại nhà, Tại bệnh viện bác sĩ định lượng paracetamol trong máu và xét nghiệm chức năng gan
- avoid: Tự gây nôn, Tự dùng N-acetylcysteine thay cho cấp cứu, Chờ có triệu chứng mới đi viện, Dùng trùng nhiều chế phẩm cùng chứa paracetamol

### Quá liều thuốc ho chứa chất ức chế ho
- id: qua-lieu-thuoc-ho-uc-che-ho
- aliases: dextromethorphan, thuốc ho DXM, thuốc ho ức chế ho, thuốc ho phối hợp
- description: Dextromethorphan có trong nhiều chế phẩm ho đơn thành phần hoặc phối hợp. Quá liều có thể gây rối loạn thần kinh trung ương; nguy cơ tăng khi phối hợp thuốc serotonergic, rượu hoặc thuốc an thần. Chế phẩm phối hợp có thể đồng thời chứa paracetamol, kháng histamine hoặc chất co mạch.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Dextromethorphan Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK538502/ — truy cập 2026-11-13Poison Control — Dextromethorphan abuse: When to seek help — https://www.poison.org/articles/dextromethorphan — truy cập 2026-11-13
- antidote: Không có thuốc giải độc đặc hiệu thường quy; xử trí hỗ trợ và điều trị biến chứng tại bệnh viện
- earlySymptoms: buồn nôn, nôn, chóng mặt, buồn ngủ, kích động, nhìn mờ, đi loạng choạng, tim nhanh
- severeSymptoms: ảo giác, lú lẫn, tăng phản xạ, rung giật cơ, co giật, tăng thân nhiệt, tăng huyết áp, loạn nhịp, hôn mê, suy hô hấp, hội chứng serotonin khi phối hợp thuốc nguy cơ
- firstAid: Ngừng dùng chế phẩm nghi ngờ và gọi 115 hoặc trung tâm chống độc nếu uống quá liều, Mang theo chai thuốc và ghi lại số lượng cùng thời điểm uống, Không gây nôn và không tự cho than hoạt, Nếu lơ mơ hoặc co giật thì không cho ăn uống, Đánh giá cấp cứu đặc biệt khi trẻ uống nhầm hoặc dùng chế phẩm phối hợp, Tại bệnh viện cần rà soát tất cả hoạt chất trong chế phẩm chứ không chỉ dextromethorphan
- avoid: Tự gây nôn, Tự dùng thuốc an thần để làm người bệnh ngủ, Dùng thêm thuốc ho/cảm cúm phối hợp, Cho trẻ dùng chế phẩm người lớn hoặc vượt liều trên nhãn

### Quá liều thuốc kháng histamine
- id: qua-lieu-khang-histamine
- aliases: antihistamine overdose, chlorpheniramine, diphenhydramine, promethazine, thuốc dị ứng, thuốc chống say xe
- description: Quá liều kháng histamine thế hệ một có thể gây hội chứng kháng cholinergic và độc tính tim mạch, thần kinh. Một số thuốc thế hệ hai cũng có thể gây độc khi dùng quá liều hoặc phối hợp thuốc khác.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Antihistamine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK482318/ — truy cập 2026-11-13Royal Children's Hospital Melbourne — Antihistamine poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Antihistamine_poisoning/ — truy cập 2026-11-13
- antidote: Physostigmine chỉ cân nhắc trong trường hợp chọn lọc tại bệnh viện; không tự sử dụng
- earlySymptoms: buồn ngủ hoặc kích động, khô miệng, đỏ da, giãn đồng tử, nhìn mờ, tim nhanh, bí tiểu
- severeSymptoms: mê sảng, ảo giác, co giật, tăng thân nhiệt, hôn mê, kéo dài QRS/QT hoặc loạn nhịp, tụt huyết áp, suy hô hấp
- firstAid: Gọi 115 hoặc đưa đến cơ sở y tế khi uống quá liều hoặc có rối loạn ý thức, Mang theo vỏ thuốc và các thuốc dùng kèm, Không gây nôn, Không cho ăn uống khi lơ mơ, Theo dõi đường thở và co giật trong khi chờ cấp cứu, Tại bệnh viện cần đánh giá điện tâm đồ và các hoạt chất phối hợp
- avoid: Tự gây nôn, Tự dùng physostigmine hoặc thuốc giải độc, Phối hợp với rượu hoặc thuốc an thần, Để người bệnh lơ mơ một mình

### Tác dụng bất lợi hoặc dùng quá mức corticosteroid
- id: corticosteroid
- aliases: corticoid, corticosteroid, glucocorticoid, prednisolone, prednisone, dexamethasone, methylprednisolone
- description: Corticosteroid là nhóm thuốc chống viêm/ức chế miễn dịch, không xếp chung với độc chất kim loại. Dùng liều cao hoặc kéo dài có thể gây tăng đường huyết, tăng huyết áp, giữ muối nước, loét hoặc xuất huyết tiêu hóa, nhiễm trùng, rối loạn tâm thần và hội chứng Cushing; ngừng đột ngột sau dùng kéo dài có thể gây suy thượng thận.
- routes: anuong, tiem
- severity: nang
- source: StatPearls, NCBI Bookshelf — Corticosteroid Adverse Effects — https://www.ncbi.nlm.nih.gov/books/NBK531462/ — truy cập 2026-11-13MedlinePlus — Prednisone — https://medlineplus.gov/druginfo/meds/a601102.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: tăng thèm ăn, mất ngủ, bồn chồn, khó tiêu, tăng đường huyết, phù hoặc tăng huyết áp
- severeSymptoms: nhiễm trùng nặng, xuất huyết tiêu hóa, rối loạn tâm thần, tăng đường huyết nặng, hạ kali máu, yếu cơ, suy thượng thận khi ngừng đột ngột sau điều trị kéo dài
- firstAid: Kiểm tra tên thuốc liều dùng thời gian dùng và thời điểm liều cuối, Không tự ý ngừng đột ngột corticosteroid nếu đã dùng kéo dài, Liên hệ bác sĩ để đánh giá khi dùng nhầm liều hoặc xuất hiện tác dụng bất lợi, Đến cấp cứu nếu nôn ra máu đi cầu phân đen đau bụng dữ dội rối loạn ý thức hoặc dấu hiệu nhiễm trùng nặng, Người dùng kéo dài cần được bác sĩ lập kế hoạch giảm liều và hướng dẫn khi mắc bệnh cấp tính, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự tăng liều hoặc dùng kéo dài không có chỉ định, Tự ngừng đột ngột sau điều trị kéo dài, Dùng chung nhiều chế phẩm corticoid mà không rà soát, Dùng corticoid để tự điều trị nhiễm trùng, Tự gây nôn hoặc móc họng

### Colchicine
- id: colchicine
- aliases: Colchicin, Colchicine poisoning, ngộ độc colchicin, quá liều colchicine
- description: Thuốc có nguồn gốc từ cây Colchicum autumnale, được sử dụng trong điều trị gout và một số bệnh viêm. Colchicine có khoảng an toàn điều trị hẹp. Quá liều gây rối loạn tiêu hóa, ức chế tủy xương, tổn thương gan thận, rối loạn tim mạch và suy đa cơ quan.
- routes: anuong, tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Colchicine — https://www.ncbi.nlm.nih.gov/books/NBK431102/ — truy cập 2026-11-13CDC — Colchicine: Biotoxin — Emergency Response Card — https://www.cdc.gov/niosh/ershdb/EmergencyResponseCard_29750016.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ tích cực, than hoạt và lọc máu
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau bụng — xuất hiện trong vòng 24 giờ, mất nước
- severeSymptoms: suy đa tạng và sốc sau 24 đến 72 giờ, giảm toàn thể huyết cầu, suy hô hấp, ngừng tim
- firstAid: Ngừng sử dụng colchicine và không dùng thêm liều thuốc, gọi 115 hoặc đưa người nghi quá liều đến bệnh viện ngay cả khi chưa có triệu chứng, cung cấp tên thuốc hàm lượng số lượng thuốc đã dùng nếu biết và thời điểm sử dụng, mang theo vỏ hộp hoặc đơn thuốc để nhân viên y tế xác định, không tự gây nôn, không tự rửa dạ dày, không tự cho uống than hoạt hoặc thuốc giải độc, không cho người bất tỉnh uống bất cứ thứ gì, theo dõi tri giác hô hấp và tuần hoàn trong khi chờ cấp cứu, báo cho nhân viên y tế về bệnh thận bệnh gan và các thuốc đang sử dụng
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự sử dụng than hoạt, Tự dùng thuốc giải độc, Tự điều trị tại nhà khi nghi quá liều, Chờ xuất hiện triệu chứng mới đi bệnh viện, Tự ý dùng thêm colchicine, Tự ý phối hợp thuốc khi chưa có chỉ định

### Ngộ độc thuốc chẹn kênh canxi
- id: ngo-doc-thuoc-chen-kenh-canxi
- aliases: ngộ độc chẹn kênh canxi, quá liều thuốc chẹn kênh canxi, ngộ độc amlodipine, ngộ độc nifedipine, ngộ độc verapamil, ngộ độc diltiazem
- description: Ngộ độc thuốc chẹn kênh canxi xảy ra khi sử dụng quá liều các thuốc như amlodipine, nifedipine, verapamil và diltiazem. Thuốc gây giãn mạch, giảm sức co bóp cơ tim và có thể làm chậm dẫn truyền nhĩ thất. Ngộ độc nặng có thể gây tụt huyết áp, nhịp tim chậm, rối loạn nhịp tim, sốc tim mạch và suy đa cơ quan.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Calcium Channel Blocker Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK537147/ — truy cập 2026-11-13MedlinePlus — Calcium-channel blocker overdose — https://medlineplus.gov/ency/article/002580.htm — truy cập 2026-11-13
- antidote: Canxi gluconat hoặc canxi clorid truyền tĩnh mạch, insulin liều cao, glucagon do bác sĩ chỉ định
- earlySymptoms: Chóng mặt, đau đầu, buồn nôn, nôn, mệt mỏi, yếu cơ, đỏ bừng mặt, tụt huyết áp, nhịp tim nhanh hoặc chậm, hồi hộp, ngất, lú lẫn, tăng đường huyết, rối loạn dẫn truyền nhĩ thất, phù phổi, sốc tim mạch, hôn mê, ngừng tuần hoàn
- firstAid: Ngừng sử dụng thuốc nghi ngờ gây ngộ độc, Gọi 115 hoặc đưa người bệnh đến bệnh viện ngay khi nghi uống quá liều — không chờ xuất hiện triệu chứng, Ghi nhận tên thuốc — hàm lượng — dạng giải phóng và thời điểm sử dụng, Giữ lại vỏ thuốc và đơn thuốc để cung cấp cho nhân viên y tế, Theo dõi tri giác — nhịp thở và mạch trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì tiến hành hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế ưu tiên bảo đảm đường thở — hô hấp và tuần hoàn, Theo dõi điện tim liên tục và đánh giá huyết động, Điều trị tại bệnh viện có thể bao gồm calcium đường tĩnh mạch — thuốc vận mạch và insulin liều cao kèm glucose theo chỉ định chuyên môn, Theo dõi đường huyết — kali và các điện giải trong quá trình điều trị, Chuyển đến cơ sở hồi sức tích cực khi có tụt huyết áp kéo dài — rối loạn nhịp hoặc sốc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn hoặc móc họng, Không tự rửa dạ dày, Không tự ý cho uống than hoạt, Không tự dùng thuốc làm tăng nhịp tim hoặc nâng huyết áp, Không tự ý dùng calcium hoặc insulin để giải độc, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu dù người bệnh chưa có triệu chứng, Không để người bệnh tự lái xe hoặc tự di chuyển khi chóng mặt hoặc tụt huyết áp

### Ngộ độc thuốc chẹn beta
- id: ngo-doc-thuoc-chen-beta
- aliases: ngộ độc beta blocker, ngộ độc thuốc chẹn beta, quá liều thuốc chẹn beta, ngộ độc propranolol, ngộ độc metoprolol, ngộ độc atenolol, ngộ độc bisoprolol, ngộ độc carvedilol, ngộ độc sotalol
- description: Ngộ độc thuốc chẹn beta xảy ra khi sử dụng quá liều các thuốc như propranolol, metoprolol, atenolol, bisoprolol, carvedilol và sotalol. Thuốc ức chế tác động của catecholamine lên thụ thể beta, làm giảm nhịp tim và sức co bóp cơ tim. Một số thuốc còn có thể gây rối loạn dẫn truyền tim, hạ đường huyết, co giật và rối loạn nhịp thất. Trường hợp nặng có thể gây sốc tim mạch và ngừng tuần hoàn.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Beta-Blocker Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK448097/ — truy cập 2026-11-13MedlinePlus — Beta-blockers overdose — https://medlineplus.gov/ency/article/002578.htm — truy cập 2026-11-13
- antidote: Glucagon liều cao truyền tĩnh mạch, kết hợp insulin liều cao đường tĩnh mạch do bác sĩ chỉ định
- earlySymptoms: Mệt mỏi, yếu cơ, chóng mặt, buồn nôn, nôn, nhịp tim chậm, tụt huyết áp, ngất, lú lẫn, buồn ngủ, hạ đường huyết, co thắt phế quản, khó thở, rối loạn dẫn truyền tim, kéo dài QRS ở một số thuốc, rối loạn nhịp thất, co giật, hôn mê, sốc tim mạch, ngừng tuần hoàn
- firstAid: Ngừng sử dụng thuốc nghi ngờ gây ngộ độc, Gọi 115 hoặc đưa người bệnh đến bệnh viện ngay khi nghi uống quá liều, Ghi nhận tên thuốc — hàm lượng — dạng giải phóng và thời điểm sử dụng, Giữ lại vỏ thuốc và đơn thuốc để cung cấp cho nhân viên y tế, Theo dõi tri giác — nhịp thở và mạch trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu người bệnh co giật thì bảo vệ khỏi va đập — không ghì giữ và không đưa vật vào miệng, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì tiến hành hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế ưu tiên bảo đảm đường thở — hô hấp và tuần hoàn, Theo dõi điện tim liên tục và đường huyết, Điều trị tại bệnh viện có thể bao gồm glucagon — thuốc vận mạch và insulin liều cao kèm glucose theo chỉ định chuyên môn, Theo dõi sát kali — glucose và các chỉ số huyết động trong quá trình điều trị, Chuyển đến cơ sở hồi sức tích cực khi có nhịp tim chậm nghiêm trọng — tụt huyết áp — co giật hoặc sốc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn hoặc móc họng, Không tự rửa dạ dày, Không tự ý cho uống than hoạt, Không tự dùng glucagon hoặc insulin để giải độc, Không tự ý dùng thuốc kích thích tim, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu khi người bệnh chóng mặt — ngất — nhịp tim chậm hoặc khó thở, Không tự ý ngừng hoặc thay đổi thuốc điều trị bệnh nền sau khi đã qua giai đoạn cấp cứu mà chưa được bác sĩ tư vấn

### Rối loạn điện giải do pha hoặc sử dụng Oresol sai cách
- id: ngo-doc-oresol
- aliases: ngộ độc oresol, uống oresol pha sai, pha oresol quá đặc, pha oresol quá loãng, quá liều dung dịch bù nước, rối loạn điện giải do oresol
- description: Oresol (ORS) là dung dịch bù nước và điện giải được sử dụng để phòng ngừa và điều trị mất nước do tiêu chảy. Oresol không phải chất độc khi được pha và sử dụng đúng hướng dẫn. Pha quá ít nước làm dung dịch quá đặc có thể gây tăng natri máu và rối loạn điện giải; pha quá nhiều nước làm giảm nồng độ điện giải và hiệu quả bù nước. Uống quá nhiều hoặc sử dụng không phù hợp ở người có bệnh lý tim — thận cũng có thể gây rối loạn cân bằng dịch và điện giải.
- routes: anuong
- severity: nang
- source: WHO — Oral rehydration salts — production of ORS — https://www.who.int/publications/i/item/WHO-FCH-CAH-06.1 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Khát nhiều, khô miệng, buồn nôn, nôn, đau bụng, mệt mỏi, yếu cơ, kích thích, bứt rứt, đau đầu, chóng mặt, tiểu ít, dấu hiệu mất nước, phù hoặc tăng cân nhanh khi thừa dịch, rối loạn tri giác, co giật trong trường hợp rối loạn natri máu nghiêm trọng
- firstAid: Ngừng sử dụng dung dịch oresol đã pha sai hoặc không rõ nồng độ, Giữ lại gói oresol và bao bì để nhân viên y tế kiểm tra, Ghi nhận thể tích nước dùng để pha — lượng dung dịch đã uống và thời điểm sử dụng, Liên hệ cơ sở y tế để được hướng dẫn nếu đã uống dung dịch pha sai nồng độ, Đưa người bệnh đến bệnh viện ngay nếu có nôn nhiều — yếu cơ — tiểu ít — phù — đau đầu dữ dội hoặc thay đổi tri giác, Gọi 115 nếu người bệnh co giật — bất tỉnh — khó thở hoặc có dấu hiệu rối loạn tuần hoàn, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Không tự ý điều chỉnh nồng độ natri hoặc cho uống thêm dung dịch điện giải khác, Nhân viên y tế đánh giá tình trạng dịch và điện giải — xét nghiệm natri máu và điều chỉnh rối loạn điện giải theo nguyên nhân, Theo dõi sát tri giác — lượng nước tiểu và điện giải trong quá trình điều trị, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không pha oresol bằng cách ước lượng lượng nước, Không chia gói bột nếu nhà sản xuất không hướng dẫn, Không tự ý thêm đường — muối — sữa hoặc nước trái cây vào dung dịch, Không pha đặc để tăng hiệu quả bù nước, Không pha loãng tùy ý làm thay đổi nồng độ điện giải, Không dùng dung dịch đã pha quá thời gian bảo quản ghi trên hướng dẫn, Không tự ý cho người bệnh uống lượng lớn dung dịch khi có bệnh tim hoặc thận, Không tự điều trị rối loạn natri máu tại nhà, Không cho người bất tỉnh hoặc khó nuốt uống oresol, Tự gây nôn hoặc móc họng

### Ngộ độc Isoniazid (INH)
- id: ngo-doc-isoniazid
- aliases: ngộ độc INH, ngộ độc isoniazid, quá liều thuốc lao, ngộ độc thuốc điều trị lao, ngộ độc hydrazide, quá liều isoniazid
- description: Ngộ độc isoniazid (INH) xảy ra khi sử dụng quá liều thuốc điều trị lao hoặc dùng thuốc không đúng chỉ định. INH làm rối loạn chuyển hóa pyridoxine (vitamin B6), gây giảm tổng hợp GABA trong hệ thần kinh trung ương. Ngộ độc cấp có thể gây co giật khó kiểm soát, toan chuyển hóa lactic, hôn mê và suy hô hấp. Sử dụng kéo dài hoặc không phù hợp cũng có thể gây viêm gan và bệnh lý thần kinh ngoại biên.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Isoniazid — https://www.ncbi.nlm.nih.gov/books/NBK557617/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Vitamin B6 (Pyridoxine) — https://www.ncbi.nlm.nih.gov/books/NBK557436/ — truy cập 2026-11-13
- antidote: Pyridoxin (vitamin B6) truyền tĩnh mạch liều gram-trên-gram isoniazid đã uống — thuốc giải đặc hiệu do bác sĩ chỉ định
- earlySymptoms: Buồn nôn, nôn, chóng mặt, đau đầu, nói khó, đi loạng choạng, kích thích, lú lẫn, run cơ, co giật, co giật kéo dài hoặc khó kiểm soát, giảm tri giác, hôn mê, thở nhanh, toan chuyển hóa lactic, tăng thân nhiệt, tiêu cơ vân, suy hô hấp, viêm gan, vàng da khi có tổn thương gan
- firstAid: Gọi 115 ngay khi nghi ngờ uống nhầm hoặc quá liều isoniazid — không chờ xuất hiện co giật, Ngừng sử dụng thuốc nghi ngờ gây ngộ độc và giữ lại vỏ thuốc — đơn thuốc để cung cấp cho nhân viên y tế, Ghi nhận thời điểm sử dụng và các thuốc điều trị lao dùng kèm, Theo dõi tri giác và hô hấp trong khi chờ cấp cứu, Nếu người bệnh co giật thì bảo vệ khỏi va đập — dọn vật cứng xung quanh — không ghì giữ và không đưa vật vào miệng, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì tiến hành hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Chuyển người bệnh đến bệnh viện có khả năng hồi sức và điều trị ngộ độc, Nhân viên y tế ưu tiên kiểm soát đường thở — hỗ trợ hô hấp và tuần hoàn, Điều trị đặc hiệu bằng pyridoxine (vitamin B6) theo chỉ định của bác sĩ và hướng dẫn của chuyên gia chống độc, Điều trị co giật và toan chuyển hóa theo phác đồ hồi sức, Theo dõi chức năng gan — thận — điện giải — lactate và các biến chứng trong quá trình điều trị, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn hoặc móc họng, Không tự rửa dạ dày, Không tự ý cho uống than hoạt, Không tự mua hoặc sử dụng pyridoxine liều cao để điều trị ngộ độc, Không tự dùng thuốc chống co giật, Không cho người đang co giật hoặc bất tỉnh uống nước hay thuốc, Không trì hoãn cấp cứu để chờ triệu chứng tự hết, Không tự ý ngừng hoặc thay đổi phác đồ điều trị lao kéo dài sau khi qua giai đoạn cấp cứu mà chưa được bác sĩ hướng dẫn

### Ngộ độc thuốc dạ dày
- id: ngo-doc-thuoc-da-day
- aliases: ngộ độc thuốc dạ dày, quá liều thuốc kháng acid, ngộ độc thuốc trung hòa acid, quá liều omeprazole, quá liều famotidine, ngộ độc thuốc điều trị viêm loét dạ dày
- description: Ngộ độc thuốc dạ dày xảy ra khi sử dụng quá liều hoặc dùng sai các thuốc điều trị tăng tiết acid và bệnh lý dạ dày như thuốc kháng acid chứa nhôm — magnesi — calci — natri bicarbonat, thuốc ức chế bơm proton (PPI) và thuốc kháng thụ thể H2. Biểu hiện phụ thuộc vào hoạt chất. Một số trường hợp có thể gây rối loạn tiêu hóa, rối loạn điện giải, kiềm chuyển hóa, rối loạn nhịp tim hoặc suy giảm tri giác.
- routes: anuong
- severity: nang
- source: MedlinePlus — Omeprazole — https://medlineplus.gov/druginfo/meds/a693050.html — truy cập 2026-11-13Poison Control — Are over-the-counter antacids safe? — https://www.poison.org/articles/antacids — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, tiêu chảy, táo bón, khô miệng, khát nước, yếu cơ, mệt mỏi, chóng mặt, lú lẫn, buồn ngủ, giảm phản xạ, rối loạn điện giải, kiềm chuyển hóa, tụt huyết áp, rối loạn nhịp tim, giảm tri giác
- firstAid: Ngừng sử dụng thêm liều thuốc nghi ngờ gây ngộ độc và liên hệ cơ sở y tế để được hướng dẫn, Gọi 115 nếu người bệnh khó thở — ngất — co giật — rối loạn ý thức hoặc có dấu hiệu tuần hoàn không ổn định, Ghi nhận tên thuốc — thành phần — hàm lượng — thời điểm sử dụng và số lượng ước tính, Giữ lại vỏ thuốc — toa thuốc và các thuốc dùng kèm để cung cấp cho nhân viên y tế, Theo dõi tri giác — nhịp thở — mạch và biểu hiện nôn hoặc đau bụng, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Không cho người bệnh bất tỉnh hoặc khó nuốt ăn uống bất cứ thứ gì, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì gọi cấp cứu và hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế đánh giá điện giải — chức năng thận — tình trạng toan kiềm và điện tim, Điều trị hỗ trợ và điều chỉnh rối loạn điện giải theo hoạt chất và mức độ ngộ độc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn hoặc móc họng, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt hoặc thuốc giải độc, Không uống thêm thuốc kháng acid để trung hòa thuốc đã dùng, Không tự dùng thuốc lợi tiểu hoặc thuốc điều chỉnh điện giải, Không cho người bất tỉnh uống nước hoặc sữa, Không trì hoãn cấp cứu khi có lú lẫn — ngất — co giật hoặc rối loạn nhịp tim

### Ngộ độc thuốc trị tiêu chảy
- id: ngo-doc-thuoc-tri-tieu-chay
- aliases: ngộ độc thuốc cầm tiêu chảy, quá liều loperamide, ngộ độc diphenoxylate, ngộ độc thuốc giảm nhu động ruột, quá liều thuốc tiêu chảy
- description: Ngộ độc thuốc trị tiêu chảy xảy ra khi sử dụng quá liều các thuốc làm giảm nhu động ruột như loperamide hoặc diphenoxylate phối hợp atropine. Quá liều có thể gây ức chế thần kinh trung ương, liệt ruột, bí tiểu và suy hô hấp. Riêng loperamide khi dùng quá mức có thể gây kéo dài khoảng QT — QRS và rối loạn nhịp thất nguy hiểm.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Loperamide — https://www.ncbi.nlm.nih.gov/books/NBK557885/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, táo bón, chướng bụng, bí tiểu, khô miệng, đỏ da, đồng tử thay đổi kích thước, chóng mặt, buồn ngủ, lú lẫn, kích động, ảo giác, co giật, nhịp tim bất thường, ngất, thở chậm hoặc nông, suy hô hấp, liệt ruột
- firstAid: Ngừng sử dụng thêm thuốc trị tiêu chảy nghi ngờ gây ngộ độc, Gọi 115 ngay nếu người bệnh ngất — co giật — khó thở — thở chậm — lú lẫn hoặc có biểu hiện tim đập bất thường, Liên hệ cơ sở y tế ngay cả khi chưa có triệu chứng rõ nếu nghi đã uống quá liều, Ghi nhận tên thuốc — hoạt chất — hàm lượng — thời điểm sử dụng và các thuốc dùng kèm, Giữ lại bao bì và toa thuốc để cung cấp cho nhân viên y tế, Theo dõi tri giác và nhịp thở trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Không cho người bệnh bất tỉnh hoặc khó nuốt uống nước hay thuốc, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì gọi cấp cứu và hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế theo dõi điện tâm đồ — hô hấp — điện giải và điều trị hỗ trợ theo biểu hiện ngộ độc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt, Không tự uống thêm thuốc cầm tiêu chảy, Không tự dùng thuốc chống loạn nhịp hoặc thuốc an thần, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu khi có ngất — co giật — thở chậm hoặc hồi hộp bất thường

### Ngộ độc thuốc nhuận tràng trị táo bón
- id: ngo-doc-thuoc-nhuan-trang
- aliases: ngộ độc thuốc trị táo bón, quá liều thuốc nhuận tràng, ngộ độc bisacodyl, ngộ độc senna, quá liều lactulose, ngộ độc thuốc xổ, ngộ độc thuốc làm mềm phân
- description: Ngộ độc thuốc nhuận tràng xảy ra khi sử dụng quá liều hoặc lạm dụng các thuốc điều trị táo bón như bisacodyl — senna — lactulose — thuốc chứa magnesi hoặc natri phosphat. Tác dụng không mong muốn thường gặp là đau quặn bụng và tiêu chảy. Trường hợp nặng có thể gây mất nước — rối loạn điện giải — suy thận và rối loạn nhịp tim, đặc biệt ở người có bệnh thận hoặc người cao tuổi.
- routes: anuong
- severity: nang
- source: StatPearls, NCBI Bookshelf — Bisacodyl — https://www.ncbi.nlm.nih.gov/books/NBK547733/ — truy cập 2026-11-13MedlinePlus — Laxative overdose — https://medlineplus.gov/ency/article/002586.htm — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Đau quặn bụng, buồn nôn, nôn, tiêu chảy nhiều lần, mót rặn, chướng bụng, khát nước, khô miệng, chóng mặt, mệt mỏi, yếu cơ, chuột rút, tiểu ít, tụt huyết áp, rối loạn natri — kali — magnesi — phosphat, rối loạn nhịp tim, giảm tri giác
- firstAid: Ngừng sử dụng thêm thuốc nhuận tràng nghi ngờ gây ngộ độc, Gọi 115 nếu người bệnh ngất — lú lẫn — co giật — yếu liệt rõ — khó thở hoặc có dấu hiệu sốc, Liên hệ cơ sở y tế nếu uống nhầm hoặc dùng quá liều kể cả khi triệu chứng còn nhẹ, Ghi nhận tên thuốc — thành phần — thời điểm và số lần sử dụng, Giữ lại bao bì thuốc và toa thuốc để cung cấp cho nhân viên y tế, Theo dõi số lần tiêu chảy — nôn — lượng nước tiểu và tri giác, Nếu người bệnh tỉnh táo và nuốt bình thường thì có thể bù nước bằng dung dịch phù hợp theo hướng dẫn y tế, Không cho người bệnh bất tỉnh hoặc khó nuốt uống bất cứ thứ gì, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nhân viên y tế đánh giá mất nước — điện giải — chức năng thận và điều trị bù dịch hoặc điều chỉnh điện giải theo kết quả xét nghiệm, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự rửa dạ dày, Không tiếp tục dùng thuốc xổ để cố làm sạch ruột, Không tự ý uống thuốc cầm tiêu chảy, Không tự pha dung dịch bù nước quá đặc hoặc quá loãng, Không tự bổ sung kali — magnesi hoặc các chất điện giải liều cao, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu khi có tiểu ít — ngất — yếu cơ nặng hoặc rối loạn ý thức

### Ngộ độc thuốc trị giun
- id: ngo-doc-thuoc-tri-giun
- aliases: ngộ độc thuốc tẩy giun, quá liều albendazole, quá liều mebendazole, ngộ độc ivermectin, ngộ độc thuốc chống giun sán, uống nhầm thuốc trị giun
- description: Ngộ độc thuốc trị giun xảy ra khi sử dụng quá liều hoặc dùng sai các thuốc chống ký sinh trùng như albendazole — mebendazole — ivermectin và các hoạt chất khác. Biểu hiện thường gặp là rối loạn tiêu hóa. Một số thuốc hoặc trường hợp dùng quá mức có thể gây chóng mặt — rối loạn thần kinh — tổn thương gan hoặc phản ứng dị ứng nghiêm trọng. Độc tính phụ thuộc vào hoạt chất và thời gian sử dụng.
- routes: anuong
- severity: nang
- source: StatPearls, NCBI Bookshelf — Albendazole — https://www.ncbi.nlm.nih.gov/books/NBK553082/ — truy cập 2026-11-13MedlinePlus — Mebendazole — https://medlineplus.gov/druginfo/meds/a682315.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, tiêu chảy, chán ăn, chóng mặt, đau đầu, mệt mỏi, phát ban, ngứa, nổi mề đay, phù mặt, rối loạn phối hợp vận động, yếu cơ, lú lẫn, co giật, khó thở, giảm tri giác, vàng da hoặc biểu hiện tổn thương gan trong một số trường hợp
- firstAid: Ngừng sử dụng thêm thuốc trị giun nghi ngờ gây ngộ độc, Liên hệ cơ sở y tế để được đánh giá khi uống nhầm hoặc dùng quá liều, Gọi 115 nếu người bệnh co giật — khó thở — ngất — lú lẫn nặng hoặc phù lưỡi và họng, Ghi nhận tên thuốc — hoạt chất — hàm lượng — thời điểm và số lần sử dụng, Giữ lại bao bì — toa thuốc và thông tin về nguồn gốc thuốc, Theo dõi tri giác — hô hấp — khả năng vận động và biểu hiện nôn hoặc tiêu chảy, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Không cho người bệnh bất tỉnh hoặc khó nuốt ăn uống bất cứ thứ gì, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì gọi cấp cứu và hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế đánh giá thần kinh — chức năng gan — thận và điều trị hỗ trợ theo hoạt chất, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt hoặc thuốc giải độc, Không dùng thêm thuốc trị giun để bù liều hoặc lặp lại liều, Không sử dụng thuốc thú y cho người, Không tự ý dùng thuốc chống co giật hoặc thuốc an thần, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu khi có co giật — khó thở hoặc rối loạn ý thức

### Ngộ độc thuốc kháng virus
- id: ngo-doc-thuoc-khang-virus
- aliases: quá liều thuốc kháng virus, ngộ độc thuốc kháng virus, quá liều acyclovir, ngộ độc oseltamivir, ngộ độc thuốc điều trị herpes, uống nhầm thuốc kháng virus
- description: Ngộ độc thuốc kháng virus xảy ra khi sử dụng quá liều hoặc dùng sai các thuốc điều trị nhiễm virus như acyclovir — valacyclovir — oseltamivir và các thuốc khác. Độc tính thay đổi theo hoạt chất. Một số thuốc có thể gây buồn nôn — nôn — đau đầu, trong khi acyclovir có thể gây độc tính thần kinh và tổn thương thận, đặc biệt khi chức năng thận suy giảm hoặc dùng đường tiêm không phù hợp.
- routes: anuong, tiem
- severity: nang
- source: MedlinePlus — Acyclovir — https://medlineplus.gov/druginfo/meds/a681045.html — truy cập 2026-11-13MedlinePlus — Oseltamivir — https://medlineplus.gov/druginfo/meds/a699040.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, tiêu chảy, đau đầu, chóng mặt, mệt mỏi, kích động, lú lẫn, buồn ngủ, run, rối loạn phối hợp vận động, co giật, giảm tri giác, tiểu ít, phù, tăng creatinine, tổn thương thận cấp, phản ứng dị ứng hoặc khó thở
- firstAid: Ngừng sử dụng thêm liều thuốc nghi ngờ gây ngộ độc và liên hệ cơ sở y tế để được hướng dẫn, Gọi 115 nếu người bệnh co giật — lú lẫn nặng — ngất — khó thở hoặc không thể đánh thức, Ghi nhận tên thuốc — hoạt chất — đường dùng — thời điểm và số lần sử dụng, Giữ lại vỏ thuốc — toa thuốc và thông tin về thuốc dùng kèm, Theo dõi tri giác — hô hấp và lượng nước tiểu trong khi chờ hỗ trợ y tế, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Không cho người bệnh bất tỉnh hoặc khó nuốt uống bất cứ thứ gì, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì gọi cấp cứu và hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế đánh giá chức năng thận — thần kinh — điện giải và điều trị hỗ trợ theo từng hoạt chất, Trường hợp tổn thương thận nặng do một số thuốc kháng virus có thể cần biện pháp điều trị chuyên sâu tại bệnh viện, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt hoặc thuốc giải độc, Không uống bù liều hoặc uống thêm thuốc kháng virus, Không tự ý thay đổi liều điều trị bệnh nền khi chưa được nhân viên y tế tư vấn, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn cấp cứu khi có co giật — lú lẫn — tiểu ít hoặc giảm tri giác

### Ngộ độc thuốc điều trị rối loạn lipid máu
- id: ngo-doc-thuoc-ha-lipid-mau
- aliases: ngộ độc thuốc hạ lipid máu, quá liều statin, ngộ độc atorvastatin, ngộ độc rosuvastatin, quá liều fibrate, ngộ độc fenofibrate, ngộ độc gemfibrozil, quá liều thuốc giảm cholesterol
- description: Ngộ độc thuốc điều trị rối loạn lipid máu xảy ra khi sử dụng quá liều hoặc dùng sai các thuốc như statin — fibrate — ezetimibe và những thuốc điều chỉnh lipid khác. Độc tính phụ thuộc vào hoạt chất và thuốc phối hợp. Statin và fibrate có thể gây tổn thương cơ, hiếm gặp tiêu cơ vân dẫn đến tổn thương thận cấp. Một số thuốc có thể gây rối loạn tiêu hóa hoặc tổn thương gan.
- routes: anuong
- severity: nang
- source: StatPearls, NCBI Bookshelf — Statin Medications — https://www.ncbi.nlm.nih.gov/books/NBK430940/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Fibrate Medications — https://www.ncbi.nlm.nih.gov/books/NBK547756/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, tiêu chảy, mệt mỏi, đau cơ, yếu cơ, chuột rút, đau cơ lan tỏa, yếu cơ tiến triển, nước tiểu sẫm màu, tiểu ít, vàng da, ngứa, tăng men gan, tiêu cơ vân, tổn thương thận cấp, rối loạn điện giải, rối loạn nhịp tim trong trường hợp biến chứng nặng
- firstAid: Ngừng sử dụng thêm liều thuốc nghi ngờ gây ngộ độc và liên hệ cơ sở y tế để được đánh giá, Gọi 115 nếu người bệnh yếu cơ nghiêm trọng — ngất — lú lẫn — khó thở hoặc có dấu hiệu tuần hoàn không ổn định, Đặc biệt cần đi khám ngay khi xuất hiện đau cơ nhiều kèm nước tiểu sẫm màu hoặc tiểu ít, Ghi nhận tên thuốc — hoạt chất — hàm lượng — thời điểm và số lần sử dụng, Giữ lại bao bì — toa thuốc và danh sách các thuốc dùng phối hợp, Theo dõi tri giác — hô hấp — lượng nước tiểu và mức độ đau cơ, Không tự ý uống thêm thuốc giảm đau hoặc thuốc khác để xử trí, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Nhân viên y tế đánh giá CK — chức năng thận — điện giải — chức năng gan và điều trị hỗ trợ theo mức độ tổn thương cơ, Điều chỉnh dịch truyền và rối loạn điện giải tại cơ sở y tế theo tình trạng người bệnh, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt hoặc thuốc giải độc, Không tự uống thêm thuốc hạ lipid máu để bù liều, Không tự bổ sung điện giải hoặc dùng thuốc lợi tiểu, Không tiếp tục tự dùng phối hợp statin và fibrate khi có dấu hiệu độc tính cơ, Không cho người bất tỉnh uống nước hoặc thuốc, Không trì hoãn khám khi có đau cơ nhiều — yếu cơ — nước tiểu sẫm màu hoặc tiểu ít

### Ngộ độc Heparin
- id: ngo-doc-heparin
- aliases: quá liều heparin, ngộ độc heparin, heparin overdose, ngộ độc heparin không phân đoạn, ngộ độc heparin trọng lượng phân tử thấp
- description: Tình trạng tác dụng chống đông của heparin quá mức do dùng quá liều, nhầm lẫn thuốc hoặc tích lũy thuốc, làm tăng nguy cơ xuất huyết. Có thể gây chảy máu ngoài da, niêm mạc, đường tiêu hóa, tiết niệu hoặc xuất huyết nội tạng, đe dọa tính mạng.
- routes: tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Heparin — https://www.ncbi.nlm.nih.gov/books/NBK538247/ — truy cập 2026-11-13DailyMed — HEPARIN SODIUM IN SODIUM CHLORIDE injection — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=8b030692-fc66-4c53-85aa-6f865e635618 — truy cập 2026-11-13
- antidote: Protamin sulfat truyền tĩnh mạch chậm do bác sĩ chỉ định
- earlySymptoms: chảy máu cam, chảy máu lợi, bầm tím, tiểu ra máu, tiêu hóa ra máu
- severeSymptoms: xuất huyết nội, tụt huyết áp, xuất huyết não, sốc, ngừng tim
- firstAid: Ngừng sử dụng thêm liều heparin và gọi 115 hoặc đến khoa cấp cứu ngay khi nghi dùng quá liều hoặc có dấu hiệu xuất huyết, Không tự ý dùng thêm thuốc chống đông hoặc thuốc có nguy cơ làm tăng chảy máu, Nếu có chảy máu ngoài da thì dùng gạc sạch ép trực tiếp nhẹ nhàng nếu vị trí cho phép, Không xoa bóp vùng bầm tím hoặc chảy máu, Không tự chọc kim hoặc thực hiện thủ thuật, Theo dõi tri giác nhịp thở mạch và dấu hiệu mất máu trong khi chờ cấp cứu, Giữ lại vỏ thuốc đơn thuốc và thông tin về thời điểm sử dụng để cung cấp cho nhân viên y tế, Chuyển viện để đánh giá đông máu công thức máu và điều trị cầm máu hoặc đảo ngược tác dụng chống đông khi có chỉ định
- avoid: Tự tiêm protamine hoặc thuốc cầm máu, Tự ý dùng vitamin hoặc thuốc khác để trung hòa heparin, Tự ngừng hoặc điều chỉnh phác đồ chống đông kéo dài mà không có hướng dẫn y tế, Chủ quan khi không thấy chảy máu ngoài da vì có thể xuất huyết nội

### Ngộ độc Insulin
- id: ngo-doc-insulin
- aliases: quá liều insulin, ngộ độc insulin, insulin overdose, hạ đường huyết do insulin, dùng nhầm insulin
- description: Tình trạng hạ đường huyết do sử dụng insulin quá mức so với nhu cầu cơ thể, dùng nhầm loại insulin hoặc sai sót trong quá trình điều trị. Hạ đường huyết có thể xuất hiện nhanh hoặc kéo dài, tái phát và gây co giật, hôn mê nếu không được xử trí kịp thời.
- routes: tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Regular Insulin — https://www.ncbi.nlm.nih.gov/books/NBK553094/ — truy cập 2026-11-13MedlinePlus — Human Insulin Injection — https://medlineplus.gov/druginfo/meds/a682611.html — truy cập 2026-11-13
- antidote: Glucose ưu trương truyền tĩnh mạch hoặc glucagon tiêm bắp do cấp cứu chỉ định
- earlySymptoms: tim đập nhanh, vã mồ hôi, run tay, đói cồn cào, chóng mặt, nhức đầu, mờ mắt, bồn chồn
- severeSymptoms: lú lẫn, nói nhếu, co giật, hôn mê do hạ đường huyết nặng, ngừng tim
- firstAid: Ngừng sử dụng thêm insulin trong tình huống nghi quá liều và gọi 115 hoặc đưa người bệnh đến cơ sở cấp cứu ngay, Kiểm tra đường huyết nếu có máy đo nhưng không trì hoãn cấp cứu để tìm thiết bị, Nếu người bệnh tỉnh táo hoàn toàn và nuốt an toàn thì có thể dùng nguồn đường hấp thu nhanh theo hướng dẫn xử trí hạ đường huyết đã được nhân viên y tế cung cấp, Nếu người bệnh lơ mơ co giật bất tỉnh hoặc khó nuốt thì tuyệt đối không cho ăn uống qua đường miệng, Đặt người bệnh nằm nghiêng an toàn nếu giảm ý thức nhưng còn thở bình thường, Theo dõi hô hấp và tri giác trong khi chờ cấp cứu, Người đã được kê glucagon và người chăm sóc đã được hướng dẫn có thể sử dụng theo đúng chỉ dẫn của chế phẩm trong lúc chờ cấp cứu, Giữ lại bút tiêm lọ insulin bao bì và thông tin về loại insulin thời điểm sử dụng để cung cấp cho nhân viên y tế, Chuyển viện để theo dõi đường huyết liên tục hoặc định kỳ và xử trí hạ đường huyết tái phát
- avoid: Tự tiêm thêm insulin, Tự điều chỉnh liều insulin để bù trừ, Cho người lơ mơ hoặc bất tỉnh ăn uống, Đổ thức ăn hoặc nước vào miệng người co giật, Để người bệnh ở một mình, Cho rằng đường huyết đã ổn định một lần thì không thể hạ lại

### Ngộ độc Rocuronium
- id: ngo-doc-rocuronium
- aliases: quá liều rocuronium, ngộ độc rocuronium, rocuronium overdose, liệt cơ do rocuronium, thuốc giãn cơ rocuronium
- description: Tình trạng phong bế dẫn truyền thần kinh - cơ quá mức hoặc kéo dài do rocuronium, một thuốc giãn cơ không khử cực sử dụng trong gây mê và hỗ trợ đặt nội khí quản. Biến chứng nguy hiểm nhất là liệt cơ hô hấp, ngừng thở và thiếu oxy. Thuốc không gây mất ý thức hoặc giảm đau.
- routes: tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Sugammadex — https://www.ncbi.nlm.nih.gov/books/NBK470263/ — truy cập 2026-11-13DailyMed — ROCURONIUM BROMIDE injection, solution — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=a18fce42-0f3d-4354-845e-57c37ac3a147 — truy cập 2026-11-13
- antidote: Sugammadex (hoặc neostigmin) do bác sĩ gây mê chỉ định
- earlySymptoms: yếu cơ, không cử động được, khó thở — tri giác vẫn hoàn toàn nguyên
- severeSymptoms: liệt cơ hô hấp, ngừng thở, ngừng tim nếu không thông khí kịp thời
- firstAid: Gọi 115 ngay khi nghi ngờ sử dụng nhầm hoặc quá liều rocuronium, Không tự ý tiêm hoặc sử dụng bất kỳ thuốc giải độc nào, Đảm bảo an toàn hiện trường và không để người bệnh ở một mình, Theo dõi ý thức và hô hấp trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh và không thở bình thường thực hiện hồi sinh tim phổi nếu đã được huấn luyện và làm theo hướng dẫn của tổng đài cấp cứu, Không cho người bệnh ăn uống, Cung cấp cho nhân viên y tế tên thuốc thời điểm phơi nhiễm và bao bì nếu có, Tại bệnh viện cần bảo đảm đường thở hỗ trợ thông khí và theo dõi chức năng thần kinh cơ cho đến khi hồi phục, Thuốc đảo ngược tác dụng như sugammadex hoặc thuốc kháng cholinesterase chỉ được cân nhắc và sử dụng bởi nhân viên y tế có chuyên môn
- avoid: Tự sử dụng sugammadex hoặc neostigmine, Tự tiêm thuốc hoặc thực hiện thủ thuật, Cho người bệnh ăn uống khi yếu cơ hoặc rối loạn ý thức, Cho rằng người bệnh không đau hoặc không tỉnh táo chỉ vì không thể cử động, Chờ tự hồi phục khi có dấu hiệu suy hô hấp

### Ngộ độc Succinylcholine
- id: ngo-doc-succinylcholine
- aliases: quá liều succinylcholine, ngộ độc succinylcholine, suxamethonium, succinylcholine overdose, liệt cơ do succinylcholine
- description: Tình trạng phong bế dẫn truyền thần kinh - cơ kéo dài hoặc xuất hiện biến chứng nghiêm trọng sau khi tiếp xúc với succinylcholine, một thuốc giãn cơ khử cực dùng trong gây mê và đặt nội khí quản. Có thể gây ngừng thở, tăng kali máu, rối loạn nhịp tim, ngừng tim hoặc tăng thân nhiệt ác tính. Thuốc không gây mất ý thức hoặc giảm đau.
- routes: tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Succinylcholine Chloride — https://www.ncbi.nlm.nih.gov/books/NBK499984/ — truy cập 2026-11-13DailyMed — ANECTINE- succinylcholine chloride injection, solution — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=04a4e6f5-6fa1-42e1-a3f9-21fca7786b15 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — thông khí hỗ trợ; dantrolene cho sốt ác tính
- earlySymptoms: giật bó cơ, co cứng cơ hàm, nhịp tim chậm, tăng kali máu, đau cơ
- severeSymptoms: liệt cơ hô hấp kéo dài và ngừng thở, sốt ác tính với co cứng cơ toàn thân, rối loạn nhịp thất, ngừng tim
- firstAid: Gọi 115 ngay khi nghi ngờ sử dụng nhầm hoặc quá liều succinylcholine, Không tự ý sử dụng thuốc hoặc tìm cách đảo ngược tác dụng tại nhà, Theo dõi ý thức và hô hấp trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh và không thở bình thường thực hiện hồi sinh tim phổi nếu đã được huấn luyện và làm theo hướng dẫn của tổng đài cấp cứu, Không cho người bệnh ăn uống, Cung cấp cho nhân viên y tế tên thuốc thời điểm phơi nhiễm và bao bì nếu có, Tại bệnh viện cần bảo đảm đường thở hỗ trợ thông khí và theo dõi điện tâm đồ cùng điện giải, Đánh giá tăng kali máu và các biến chứng tim mạch, Đánh giá tăng thân nhiệt ác tính và tiêu cơ vân khi có dấu hiệu nghi ngờ, Trường hợp liệt cơ kéo dài cần được bác sĩ đánh giá khả năng thiếu hụt men pseudocholinesterase và theo dõi hô hấp cho đến khi hồi phục
- avoid: Tự sử dụng thuốc giải độc hoặc thuốc điều trị tăng kali máu, Tự thực hiện thủ thuật, Cho người bệnh ăn uống khi yếu cơ hoặc rối loạn ý thức, Chủ quan khi người bệnh vẫn tỉnh nhưng không thể cử động, Chờ tự hồi phục khi có dấu hiệu ngừng thở hoặc rối loạn nhịp tim

### Ngộ độc Methotrexate
- id: ngo-doc-methotrexate
- aliases: quá liều methotrexate, ngộ độc methotrexate, methotrexate overdose, độc tính methotrexate, dùng nhầm methotrexate
- description: Tình trạng ngộ độc do sử dụng methotrexate quá liều, sai lịch, nhầm đường dùng hoặc thuốc bị thải trừ chậm. Thuốc ức chế chuyển hóa folate, ảnh hưởng đến các tế bào phân chia nhanh, có thể gây viêm loét niêm mạc, suy tủy, nhiễm trùng, xuất huyết và tổn thương thận. Độc tính có thể xuất hiện muộn.
- routes: anuong, tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Methotrexate — https://www.ncbi.nlm.nih.gov/books/NBK556114/ — truy cập 2026-11-13DailyMed — METHOTREXATE injection, solution — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=0e30eaef-5a09-4104-8a11-c32933eadeab — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Folinic Acid — https://www.ncbi.nlm.nih.gov/books/NBK545232/ — truy cập 2026-11-13
- antidote: Acid folinic (leucovorin) là thuốc giải đặc hiệu — glucarpidase trong ca nặng
- earlySymptoms: loét miệng, buồn nôn, nôn, chán ăn, mệt mỏi
- severeSymptoms: giảm toàn thể huyết cầu và nhiễm trùng, xuất huyết, suy thận, tổn thương gan, độc tính thần kinh
- firstAid: Ngừng sử dụng thêm liều methotrexate và liên hệ ngay bác sĩ điều trị ung thư hoặc đến khoa cấp cứu nếu nghi dùng quá liều hoặc sai lịch, Gọi 115 nếu có khó thở rối loạn ý thức sốt cao chảy máu hoặc tình trạng toàn thân xấu nhanh, Không tự dùng leucovorin hoặc thuốc giải độc và không tự điều chỉnh lịch hóa trị, Giữ lại vỏ thuốc đơn thuốc và ghi nhận thời điểm cùng đường dùng, Nếu thuốc dính vào da hoặc mắt cần báo nhân viên y tế và thực hiện quy trình xử trí phơi nhiễm thuốc độc tế bào tại cơ sở y tế, Tại bệnh viện đánh giá công thức máu chức năng thận chức năng gan điện giải và nồng độ methotrexate trong máu theo thời điểm sử dụng, Bác sĩ có thể chỉ định leucovorin hoặc levoleucovorin để giảm độc tính và glucarpidase trong một số trường hợp nồng độ methotrexate độc tính kèm thải trừ chậm do suy giảm chức năng thận, Theo dõi nguy cơ suy tủy nhiễm trùng xuất huyết tổn thương thận và viêm loét đường tiêu hóa, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự dùng leucovorin hoặc glucarpidase, Tự gây nôn hoặc rửa dạ dày, Tự uống thêm acid folic để thay thế điều trị giải độc, Tự tiếp tục liều kế tiếp khi nghi dùng sai liều, Chủ quan khi chưa có triệu chứng vì độc tính có thể xuất hiện muộn

### Ngộ độc Cisplatin
- id: ngo-doc-cisplatin
- aliases: quá liều cisplatin, ngộ độc cisplatin, cisplatin overdose, độc tính cisplatin, ngộ độc thuốc platinum
- description: Tình trạng độc tính nghiêm trọng do sử dụng cisplatin quá liều hoặc tích lũy trong quá trình hóa trị. Thuốc có thể gây tổn thương thận cấp, rối loạn điện giải, suy tủy, buồn nôn nôn ói nặng, giảm thính lực và bệnh lý thần kinh ngoại biên. Quá liều cấp có thể gây tổn thương nhiều cơ quan.
- routes: tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Cisplatin — https://www.ncbi.nlm.nih.gov/books/NBK547695/ — truy cập 2026-11-13DailyMed — CISPLATIN injection — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=76aea034-6d58-4390-a164-36aa09c1f101 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — truyền dịch đủ và chống nôn trước khi dùng
- earlySymptoms: buồn nôn và nôn dữ dội, tê kim ở tay chân, ù tai, giảm thính lực
- severeSymptoms: suy thận cấp, giảm cầu máu và nhiễm trùng, điếc, rối loạn điện giải
- firstAid: Báo ngay cho nhân viên y tế hoặc bác sĩ ung bướu nếu nghi truyền nhầm hoặc quá liều cisplatin, Nếu đang truyền tại cơ sở y tế báo nhân viên phụ trách ngay và không tự thao tác dây truyền hoặc đường truyền, Gọi 115 khi có khó thở rối loạn ý thức co giật đau ngực tiểu rất ít hoặc tình trạng xấu nhanh, Không tự uống thuốc lợi tiểu hoặc tự truyền dịch để giải độc, Giữ lại thông tin thuốc thời điểm truyền và hồ sơ hóa trị, Tại bệnh viện đánh giá chức năng thận lượng nước tiểu điện giải công thức máu chức năng gan thính lực và thần kinh khi phù hợp, Bác sĩ thực hiện điều trị hỗ trợ bảo vệ thận bù dịch và điều chỉnh điện giải theo tình trạng tuần hoàn cùng chức năng thận, Theo dõi suy tủy nhiễm trùng xuất huyết rối loạn nhịp tim và tổn thương thần kinh, Hội chẩn chuyên khoa chống độc và ung bướu trong trường hợp quá liều
- avoid: Tự truyền dịch hoặc tự dùng thuốc lợi tiểu, Tự dùng thuốc bổ sung điện giải khi chưa có xét nghiệm, Tự gây nôn hoặc dùng than hoạt, Tự tiếp tục hóa trị khi chưa được bác sĩ đánh giá, Cho rằng lọc máu thông thường có thể loại bỏ hiệu quả cisplatin

### Ngộ độc Doxorubicin
- id: ngo-doc-doxorubicin
- aliases: quá liều doxorubicin, ngộ độc doxorubicin, doxorubicin overdose, độc tính anthracycline, thoát mạch doxorubicin
- description: Tình trạng độc tính do sử dụng doxorubicin quá liều, tích lũy trong quá trình điều trị hoặc thuốc thoát khỏi lòng mạch khi truyền. Có thể gây suy tủy nặng, nhiễm trùng, xuất huyết, tổn thương cơ tim và suy tim. Thoát mạch có thể gây tổn thương mô tại chỗ nghiêm trọng.
- routes: tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Doxorubicin — https://www.ncbi.nlm.nih.gov/books/NBK459232/ — truy cập 2026-11-13DailyMed — DOXORUBICIN HYDROCHLORIDE injection, suspension, liposomal — https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=55889588-c5f1-d9bc-e063-6294a90a5791 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — dexrazoxane chỉ dùng prophylaxis/tràn thuốc ngoài mạch
- earlySymptoms: buồn nôn, nôn, tiểu có màu đỏ, rụng tóc, đau tại chỗ truyền
- severeSymptoms: suy tim sung huyết do độc tính cơ tim, giảm cầu máu và nhiễm trùng, loét miệng, hoại tử nếu thuốc tràn ra ngoài mạch
- firstAid: Báo ngay cho nhân viên y tế nếu nghi truyền nhầm quá liều hoặc thuốc thoát mạch, Nếu đang truyền và xuất hiện đau rát sưng đỏ hoặc bất thường tại vị trí truyền phải báo nhân viên y tế ngay để xử trí theo quy trình thoát mạch, Không tự tháo kim rút dây truyền hoặc xoa bóp vùng truyền, Gọi 115 nếu có đau ngực khó thở ngất hồi hộp dữ dội sốt kèm rét run chảy máu hoặc tình trạng xấu nhanh, Giữ lại thông tin thuốc thời điểm truyền và hồ sơ hóa trị, Tại bệnh viện đánh giá điện tâm đồ chức năng tim công thức máu chức năng gan và các cơ quan liên quan, Theo dõi suy tủy nhiễm trùng xuất huyết rối loạn nhịp tim và suy tim, Nếu xác định thoát mạch nhân viên y tế thực hiện quy trình xử trí chuyên biệt và bác sĩ cân nhắc dexrazoxane khi có chỉ định, Theo dõi tổn thương mô tại chỗ và chức năng tim trong thời gian tiếp theo
- avoid: Tự xử trí thoát mạch tại nhà, Xoa bóp hoặc chườm nóng vùng nghi thoát mạch, Tự tiêm dexrazoxane hoặc dùng thuốc giải độc, Tự tiếp tục truyền khi có đau rát hoặc sưng tại vị trí truyền, Chủ quan khi không có triệu chứng tim mạch ngay sau truyền vì độc tính tim có thể xuất hiện muộn

### Ngộ độc Phenytoin
- id: ngo-doc-phenytoin
- aliases: quá liều phenytoin, ngộ độc phenytoin, phenytoin toxicity, phenytoin overdose, ngộ độc Dilantin, độc tính phenytoin
- description: Tình trạng ngộ độc do nồng độ phenytoin trong cơ thể tăng cao, thường liên quan đến dùng quá liều, sai sót khi sử dụng, tương tác thuốc hoặc giảm chuyển hóa và thải trừ. Thuốc gây độc chủ yếu trên hệ thần kinh trung ương và tiểu não, biểu hiện bằng rung giật nhãn cầu, thất điều, nói khó, lú lẫn, ngủ gà và có thể hôn mê. Dạng tiêm có thể gây tụt huyết áp và rối loạn nhịp tim.
- routes: anuong, tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Phenytoin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK482444/ — truy cập 2026-11-13Royal Children's Hospital Melbourne — Phenytoin poisoning — Clinical Practice Guideline — https://www.rch.org.au/clinicalguide/guideline_index/Phenytoin_poisoning/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ, than hoạt
- earlySymptoms: run giật nhãn cầu, đi đứng lúng túng, nói nhếu, run tay, buồn nôn, nôn
- severeSymptoms: buồn ngủ, lú lẫn, co giật, hôn mê, ngừng thở
- firstAid: Ngừng sử dụng thêm phenytoin và gọi 115 hoặc đến cơ sở cấp cứu ngay khi nghi ngờ quá liều, Không tự gây nôn hoặc tự dùng than hoạt, Không tự ý dùng thuốc để giải độc hoặc điều chỉnh liều thuốc chống động kinh khác, Giữ người bệnh ở nơi an toàn và tránh đi lại nếu chóng mặt hoặc mất thăng bằng, Nếu người bệnh lơ mơ nhưng còn thở bình thường đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu người bệnh co giật không ghì giữ tay chân và không đặt vật vào miệng, Nếu bất tỉnh và không thở bình thường gọi cấp cứu và thực hiện hồi sinh tim phổi nếu đã được huấn luyện, Giữ lại vỏ thuốc đơn thuốc và thông tin về thời điểm sử dụng để cung cấp cho nhân viên y tế, Tại bệnh viện đánh giá đường thở hô hấp tuần hoàn tri giác đường huyết điện tâm đồ và nồng độ phenytoin trong máu, Theo dõi nồng độ thuốc lặp lại khi cần vì hấp thu có thể kéo dài và triệu chứng có thể xuất hiện muộn, Điều trị chủ yếu là hỗ trợ hô hấp tuần hoàn kiểm soát co giật và theo dõi thần kinh, Than hoạt chỉ được cân nhắc bởi nhân viên y tế trong trường hợp phù hợp và khi bảo đảm an toàn đường thở
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự uống than hoạt, Tự dùng thuốc giải độc, Tự tăng hoặc giảm liều thuốc chống động kinh khác, Tự lái xe hoặc đi lại khi chóng mặt và mất thăng bằng, Cho người lơ mơ hoặc bất tỉnh ăn uống, Chủ quan khi triệu chứng ban đầu còn nhẹ

### Naloxone
- id: ngo-doc-naloxone
- aliases: ngộ độc naloxone, quá liều naloxone, phản ứng bất lợi naloxone, hội chứng cai opioid do naloxone, naloxone hydrochloride
- description: Naloxone là thuốc đối kháng thụ thể opioid, thường được sử dụng để đảo ngược tình trạng ức chế hô hấp do opioid. Bản thân thuốc có độc tính tương đối thấp, nhưng sử dụng quá mức hoặc đảo ngược tác dụng opioid đột ngột ở người lệ thuộc opioid có thể gây hội chứng cai cấp. Các biến cố hiếm gặp gồm co giật, rối loạn nhịp tim và phù phổi không do tim. Cần phân biệt phản ứng bất lợi do naloxone với ngộ độc opioid chưa được đảo ngược hoàn toàn.
- routes: anuong, tiem
- severity: nang
- source: StatPearls, NCBI Bookshelf — Naloxone — https://www.ncbi.nlm.nih.gov/books/NBK441910/ — truy cập 2026-11-13CDC — Naloxone Frequently Asked Questions — https://www.cdc.gov/stop-overdose/naloxone-faq/ — truy cập 2026-11-13
- antidote: Không cần thuốc giải — tác dụng tự hồi phục, điều trị hỗ trợ
- earlySymptoms: kích động, bồn chồn, lo âu, buồn nôn, nôn, tiêu chảy, đau bụng, chảy nước mũi (hội chứng cai nghiện thuốc giảm đau)
- severeSymptoms: phù phổi cấp không do tim với ho đờm bọt hồng, tím tái, co giật, rối loạn nhịp tim (hiếm)
- firstAid: Ngừng sử dụng thêm naloxone khi nghi ngờ phản ứng bất lợi và liên hệ nhân viên y tế, Gọi 115 nếu có khó thở đau ngực co giật hoặc rối loạn ý thức, Đánh giá đường thở hô hấp tuần hoàn và tri giác, Hỗ trợ oxy và thông khí nếu có suy hô hấp theo hướng dẫn cấp cứu, Theo dõi huyết áp nhịp tim SpO2 và ECG khi có điều kiện, Đánh giá dấu hiệu hội chứng cai opioid cấp như kích động vã mồ hôi run nôn ói tiêu chảy và đau bụng, Nhân viên y tế điều trị hỗ trợ và kiểm soát triệu chứng cai opioid theo tình trạng người bệnh, Đánh giá và xử trí loạn nhịp hoặc biến chứng tim mạch nếu xuất hiện, Đánh giá phù phổi khi khó thở hoặc giảm oxy máu kéo dài, Tiếp tục theo dõi vì có thể còn ngộ độc opioid hoặc triệu chứng tái xuất hiện sau khi tác dụng naloxone hết, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự ý sử dụng thêm naloxone khi không có chỉ định, Tự dùng thuốc an thần hoặc thuốc điều trị tim mạch để xử trí phản ứng, Tự điều trị hội chứng cai opioid tại nhà, Bỏ qua triệu chứng khó thở đau ngực hoặc co giật, Cho người rối loạn ý thức uống bất cứ thứ gì, Tự kết luận đã hết nguy cơ chỉ vì người bệnh tỉnh lại, Tự gây nôn hoặc móc họng

## Thuốc BVTV & diệt chuột

### Clo hữu cơ (DDT / lindan / cyclodien)
- id: clo-huu-co
- aliases: DDT, lindan, cyclodien, thuốc trừ sâu clo hữu cơ
- description: Nhóm thuốc trừ sâu clo hữu cơ kích thích hệ thần kinh; một số chất bền trong môi trường và tích lũy trong mô mỡ.
- routes: da, hohap, anuong, mat
- severity: nang
- source: US EPA — Recognition and Management of Pesticide Poisonings, 6th ed., Chapter 7 Organochlorines — https://www.epa.gov/sites/default/files/documents/rmpp_6thed_ch7_organochlorines.pdf — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau đầu, kích động, run
- severeSymptoms: co giật, liệt thần kinh, suy hô hấp, trụy tuần hoàn, tổn thương gan thận, rối loạn huyết học
- firstAid: Ra khỏi vùng phơi nhiễm ngay, Cởi bỏ quần áo nhiễm bẩn và để riêng trong túi kín, Rửa da bằng nước và xà phòng khi làm được an toàn, Rửa mắt bằng nước sạch nếu bị bắn vào mắt, Gọi 115 hoặc đưa ngay tới cơ sở y tế, Mang nhãn sản phẩm theo nếu lấy được an toàn, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Dùng dầu sữa hoặc rượu để giải độc, Tự gây nôn, Chờ triệu chứng nặng mới đi viện

### Phospho hữu cơ (thuốc trừ sâu ức chế cholinesterase)
- id: phospho-huu-co
- aliases: lân hữu cơ, organophosphate, thuốc trừ sâu ức chế cholinesterase, hội chứng cholinergic
- description: Nhóm thuốc trừ sâu ức chế acetylcholinesterase gây hội chứng cholinergic; dấu hiệu đặc trưng là tăng tiết và co đồng tử.
- routes: da, hohap, anuong, mat
- severity: nguyhip
- source: US EPA — Recognition and Management of Pesticide Poisonings, 6th ed., Chapter 5 Organophosphates — https://www.epa.gov/sites/default/files/documents/rmpp_6thed_ch5_organophosphates.pdf — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK470430 — Organophosphate Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK470430/ — truy cập 2026-11-13
- antidote: Atropin theo đáp ứng lâm sàng và oxime (ví dụ pralidoxime) do bác sĩ tại cơ sở y tế quyết định
- earlySymptoms: tăng tiết nước bọt, chảy nước mắt, vã mồ hôi, tăng tiết dịch phế quản, co đồng tử (đồng tử co nhỏ), co thắt phế quản, nhịp tim chậm, nôn, tiêu chảy, giật bó cơ
- severeSymptoms: yếu cơ, liệt cơ hô hấp, tăng tiết phế quản nặng, lo âu, lú lẫn, co giật, hôn mê
- firstAid: Người cứu hộ mang phương tiện bảo hộ và tránh chạm thuốc hoặc dịch nôn, Đưa người bệnh ra khỏi vùng phun tới nơi thoáng khí, Cởi bỏ quần áo nhiễm bẩn và đóng gói riêng, Rửa da bằng nước và xà phòng khi làm được an toàn, Hút dịch tiết và hỗ trợ đường thở ngay khi có thể, Gọi 115 và nói rõ nghi ngộ độc phospho hữu cơ, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự tiêm atropin hoặc pralidoxime, Để người cứu hộ tiếp xúc trực tiếp thuốc và chất nôn, Chờ hết tăng tiết mới đưa đi viện, Tự gây nôn hoặc móc họng

### Carbamat
- id: carbamat
- aliases: carbofuran, carbamate, thuốc trừ sâu carbamat
- description: Nhóm thuốc trừ sâu ức chế cholinesterase gây hội chứng cholinergic; diễn tiến và vai trò oxime khác phospho hữu cơ nên phải đánh giá từng chất.
- routes: da, hohap, anuong
- severity: nang
- source: US EPA — Recognition and Management of Pesticide Poisonings, 6th ed., Chapter 6 Carbamates — https://www.epa.gov/sites/default/files/documents/rmpp_6thed_ch6_carbamates.pdf — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK482183 — Carbamate Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK482183/ — truy cập 2026-11-13
- antidote: Atropin khi có hội chứng muscarin rõ theo chỉ định bác sĩ; oxime cân nhắc tùy hoạt chất
- earlySymptoms: tăng tiết dịch, co đồng tử, co thắt phế quản, nôn, tiêu chảy, nhịp tim bất thường
- severeSymptoms: giật bó cơ, yếu cơ, rối loạn tri giác, suy hô hấp
- firstAid: Đưa người bệnh ra khỏi vùng phơi nhiễm, Khử nhiễm da bằng nước và xà phòng khi làm được an toàn, Cởi bỏ quần áo nhiễm và để riêng trong bao kín, Gọi 115 hoặc đưa ngay tới cơ sở y tế, Mang nhãn hoạt chất theo để bác sĩ xác định thuốc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự xử trí tại nhà, Tự gây nôn, Mặc định giống hệt phospho hữu cơ rồi chờ đợi

### Nereistoxin và dẫn xuất (cartap)
- id: nereistoxin
- aliases: cartap, nereistoxine, thuốc trừ sâu cartap
- description: Nhóm thuốc bảo vệ thực vật gây biểu hiện thần kinh – cơ; không mặc định gây hội chứng ức chế cholinesterase.
- routes: anuong, hohap, da, mat
- severity: nang
- source: PMC3271561 — Cartap poisoning: A rare case report — https://pmc.ncbi.nlm.nih.gov/articles/PMC3271561/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, đau đầu, chóng mặt, mệt, tê bì, yếu cơ, đi đứng không vững, kích ứng da mắt hoặc đường hô hấp
- severeSymptoms: co giật, rối loạn ý thức, suy hô hấp, rối loạn tuần hoàn
- firstAid: Đưa người bệnh ra nơi thoáng khí nếu việc này an toàn cho người sơ cứu, Tránh chạm trực tiếp hóa chất và quần áo nhiễm bẩn, Rửa vùng da hoặc mắt bằng nhiều nước sạch khi làm được an toàn, Cởi bỏ quần áo nhiễm và để riêng trong bao kín, Gọi 115 hoặc trung tâm chống độc ngay, Mang nhãn hoặc ảnh bao bì theo, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Gây nôn, Cho uống sữa rượu dầu hoặc thuốc, Coi đây là ngộ độc ức chế cholinesterase điển hình

### Phosphua nhôm / phosphua kẽm (kẽm phosphid)
- id: phosphua-nhom-kem
- aliases: kẽm phosphid, zinc phosphide, aluminium phosphide, phosphine, bả chuột viên
- description: Chế phẩm diệt sinh vật gây hại giải phóng khí phosphine khi gặp độ ẩm hoặc môi trường acid; gây độc tim mạch và nhiều cơ quan, nguy hiểm cả cho người cứu hộ.
- routes: anuong, hohap, da
- severity: nguyhip
- source: PMC3162709 — Managing aluminum phosphide poisonings — https://pmc.ncbi.nlm.nih.gov/articles/PMC3162709/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, ho, tức ngực, đau đầu, chóng mặt
- severeSymptoms: tụt huyết áp, nhịp tim bất thường, viêm cơ tim, suy tim, khó thở, phù phổi, suy hô hấp, lú lẫn, co giật, hôn mê, toan chuyển hóa, rối loạn điện giải, sốc, suy đa cơ quan
- firstAid: Không bước vào kho hoặc phòng kín nghi có khí phosphine, Gọi 115 và báo rõ nghi phosphua nhôm hoặc kẽm để chuẩn bị phương tiện bảo hộ, Chỉ đưa người bệnh ra khi lực lượng được huấn luyện xác nhận an toàn, Không nghiền làm ướt đốt hoặc mở bao chứa hóa chất, Không gây nôn và không cho ăn uống, Tránh để người thân chạm vào quần áo hoặc chất nôn
- avoid: Tự thu gom chất nôn trong không gian kín, Gây nôn, Cho uống nước hoặc sữa, Dựa vào mùi để loại trừ khí phosphine

### Natri fluoroacetate / fluoroacetamide
- id: natri-fluoroacetate
- aliases: fluoroacetamide, hợp chất fluor hữu cơ, bả chuột fluor
- description: Hợp chất fluor hữu cơ từng dùng trong một số chế phẩm diệt chuột; độc tính rất cao, gây rối loạn chuyển hóa năng lượng, co giật và loạn nhịp.
- routes: anuong, hohap, da
- severity: nguyhip
- source: PMC12767865 — Human fluoroacetate poisoning: a case series of 36 patients in Vietnam — https://pmc.ncbi.nlm.nih.gov/articles/PMC12767865/ — truy cập 2026-11-13 | PubMed 17288493 — Sodium fluoroacetate poisoning — https://pubmed.ncbi.nlm.nih.gov/17288493/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, bồn chồn, lú lẫn, kích động, hồi hộp
- severeSymptoms: co giật, hôn mê, nhịp tim bất thường, tụt huyết áp, suy tuần hoàn, khó thở, suy hô hấp, hạ đường huyết, rối loạn điện giải
- firstAid: Gọi 115 hoặc đưa tới bệnh viện ngay khi nghi nuốt phải, Không gây nôn và không cho uống sữa rượu dầu hoặc thuốc, Không tự rửa dạ dày hoặc dùng than hoạt, Nếu đang co giật hoặc lơ mơ thì không cho gì vào miệng, Bảo đảm khu vực xung quanh an toàn cho người bệnh, Giữ lại nhãn hoặc ảnh bao bì nếu lấy được an toàn
- avoid: Tự dùng chất được quảng cáo là giải độc, Chờ triệu chứng nặng mới cấp cứu, Cho ăn uống khi đang co giật hoặc rối loạn ý thức, Tự gây nôn hoặc móc họng

### Strychnin
- id: strychnin
- aliases: strychnine, mã tiền, thuốc diệt chuột strychnin
- description: Chất gây co cứng và co giật cơ toàn thân từng cơn; cơn dễ khởi phát khi bị kích thích bởi ánh sáng hoặc tiếng động.
- routes: anuong, hohap, da
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK459306 — Strychnine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459306/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: cứng hàm, co cứng cơ lưng và các chi, cơ thể ưỡn cong, vã mồ hôi, mạch nhanh, huyết áp tăng, dễ bị kích thích
- severeSymptoms: co giật từng cơn tái diễn, thở nông, tím tái, tăng thân nhiệt, tiêu cơ vân, suy thận cấp, suy hô hấp, hôn mê
- firstAid: Gọi 115 ngay khi nghi ngộ độc, Đưa người bệnh ra khỏi nguồn phơi nhiễm nếu làm được an toàn, Giữ môi trường yên tĩnh và hạn chế tiếng động ánh sáng mạnh và đụng chạm, Không ghì giữ người bệnh và không nhét vật vào miệng, Không cho ăn uống và không tự gây nôn hoặc rửa dạ dày, Theo dõi hô hấp và hồi sức nếu đã được huấn luyện
- avoid: Ghì giữ người bệnh, Nhét vật vào miệng, Gây nôn, Kích thích bằng ánh sáng hoặc tiếng động mạnh

### Chất kháng vitamin K (warfarin / bả chuột chống đông)
- id: khang-vitamin-k
- aliases: warfarin, thuốc chống đông, bả chuột chống đông, thuốc diệt chuột chống đông
- description: Nhóm thuốc diệt chuột chống đông gây rối loạn đông máu; triệu chứng thường xuất hiện muộn, có thể sau vài ngày.
- routes: anuong, da
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK431112 — Warfarin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK431112/ — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK554428 — Rodenticide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK554428/ — truy cập 2026-11-13
- antidote: Vitamin K và chế phẩm máu tùy mức độ chảy máu do bác sĩ tại bệnh viện quyết định
- earlySymptoms: dễ bầm tím, mảng xuất huyết dưới da, chảy máu cam, chảy máu chân răng, chảy máu kéo dài
- severeSymptoms: tiểu ra máu, phân đen hoặc có máu, rong kinh, đau đầu dữ dội, chóng mặt, yếu liệt, rối loạn ý thức, xuất huyết tiêu hóa, xuất huyết nội tạng, tụt huyết áp, sốc mất máu
- firstAid: Gọi 115 hoặc tới cơ sở y tế ngay khi nghi nuốt nhầm bả chuột chống đông, Không chờ xuất hiện triệu chứng mới đi khám, Ép gạc sạch trực tiếp lên vị trí chảy máu ngoài da, Không tự gây nôn, Không tự uống vitamin K hoặc thuốc cầm máu, Mang bao bì hoặc danh sách thuốc đang dùng
- avoid: Chờ chảy máu mới đi khám, Tự uống vitamin K, Tự gây nôn

### Paraquat
- id: paraquat
- aliases: gramoxone, thuốc diệt cỏ paraquat, chất diệt cỏ tiếp xúc
- description: Hoạt chất diệt cỏ độc tính cao; gây tổn thương phổi tiến triển và xơ hóa phổi cùng tổn thương nhiều cơ quan, tiên lượng nặng.
- routes: anuong, hohap, da
- severity: nguyhip
- source: Austin Clinical Toxicology Service — Paraquat guideline, Oct 2023 — https://www.austin.org.au/Assets/Files/Paraquat%20guideline.Oct%202023%5B1%5D.pdf — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: đau rát miệng họng, loét niêm mạc, buồn nôn, nôn, đau bụng, tiêu chảy, ho
- severeSymptoms: khó thở, giảm oxy máu, xơ hóa phổi, tiểu ít, suy thận, rối loạn chức năng gan, mệt lả, tụt huyết áp, suy đa cơ quan
- firstAid: Gọi 115 hoặc tới khoa cấp cứu ngay khi nghi tiếp xúc dù chưa có triệu chứng, Tránh tiếp xúc trực tiếp chế phẩm và chất nôn, Khử nhiễm da hoặc mắt bằng nhiều nước chỉ khi làm được an toàn, Không gây nôn và không cho uống bất cứ chất gì, Không tự dùng oxy than hoạt hoặc chất giải độc tại nhà, Mang nhãn hoặc ảnh sản phẩm tới bệnh viện
- avoid: Dựa vào việc chưa khó thở để loại trừ ngộ độc, Gây nôn, Cho uống nước hoặc sữa, Tự thở oxy nồng độ cao khi không có thiếu oxy

### 2,4-D / 2,4,5-T (thuốc diệt cỏ phenoxy)
- id: 24-d
- aliases: thuốc diệt cỏ phenoxy, trừ cỏ lá rộng, 24D
- description: Nhóm thuốc diệt cỏ phenoxy gồm 2,4-D và 2,4,5-T; gây kích ứng da, nuốt phải gây triệu chứng tiêu hóa và thần kinh.
- routes: da, mat, anuong, hohap
- severity: nang
- source: National Pesticide Information Center — 2,4-D Technical Fact Sheet — http://npic.orst.edu/factsheets/24Dgen.pdf — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: kích ứng da, nôn, đau bụng, tiêu chảy, mệt, buồn ngủ
- severeSymptoms: rối loạn cơ, rối loạn tim mạch, tổn thương gan thận, suy hô hấp
- firstAid: Cởi bỏ quần áo nhiễm bẩn, Rửa da và mắt bằng nhiều nước sạch, Tránh để người khác tiếp xúc thứ cấp với quần áo và chất nôn, Không gây nôn nếu đã nuốt phải, Không tự rửa dạ dày hoặc cho than hoạt, Liên hệ cấp cứu hoặc trung tâm chống độc
- avoid: Gây nôn, Tự rửa dạ dày, Tự cho than hoạt

### DNOC
- id: dnoc
- aliases: dinitro-ortho-cresol, thuốc diệt cỏ DNOC, thuốc diệt cỏ gây sốt
- description: Thuốc diệt cỏ gây vã mồ hôi, khát và tim yếu; trường hợp nặng có sốt cao, khó thở và rối loạn tri giác.
- routes: da, hohap, anuong
- severity: nang
- source: FAO/UNEP Rotterdam Convention — Decision Guidance Document DNOC — http://www.pic.int/portals/5/dgds/dgd_dnoc_en.pdf — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: vã mồ hôi, khát, mệt, tim yếu, tụt huyết áp
- severeSymptoms: sốt cao, khó thở, loạn nhịp, rối loạn tri giác
- firstAid: Cởi bỏ quần áo nhiễm bẩn, Rửa da và mắt bằng nhiều nước sạch, Tránh để người khác tiếp xúc thứ cấp với quần áo nhiễm, Không gây nôn nếu đã nuốt phải, Không tự rửa dạ dày hoặc cho than hoạt, Liên hệ cấp cứu hoặc trung tâm chống độc
- avoid: Gây nôn, Tự rửa dạ dày, Tự cho than hoạt

## Độc chất tự nhiên

### Trái dư (Solanum mammosum)
- id: ngo-doc-trai-du
- aliases: ngộ độc trái dư, ngộ độc cà vú, ngộ độc cà đầu bò, ngộ độc Solanum mammosum, nipple fruit poisoning
- description: Trái dư là quả của cây Solanum mammosum thuộc họ Cà (Solanaceae), thường được trồng làm cây cảnh và dùng trang trí. Quả có chứa các alkaloid steroid như solasonine, solamargine và solanine. Khi ăn phải, các chất này có thể gây kích ứng đường tiêu hóa và ảnh hưởng hệ thần kinh. Trường hợp nặng có thể gây rối loạn ý thức, yếu cơ và suy hô hấp.
- routes: anuong, da
- severity: nguyhip
- source: Hospital Authority Hong Kong — Atlas of Poisonous Plants in Hong Kong — Solanum mammosum — https://www3.ha.org.hk/toxicplant/en/solanum_mammosum.html — truy cập 2026-11-13NParks Singapore — Solanum mammosum — https://www.nparks.gov.sg/florafaunaweb/flora/2/4/2458 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: đắng miệng, buồn nôn, nôn, đau quặn bụng, tiêu chảy, chóng mặt
- severeSymptoms: lú lẫn, nói nhếu, mất điều hòa, run, rối loạn nhịp tim, suy hô hấp — khi ăn nhiều quả
- firstAid: Ngừng ăn ngay và loại bỏ phần quả còn trong miệng nếu có thể thực hiện an toàn, Gọi 115 hoặc liên hệ cơ sở y tế ngay khi xác định đã ăn phải trái dư — không chờ xuất hiện triệu chứng, Súc miệng bằng nước sạch rồi nhổ bỏ nước súc miệng, Không tự gây nôn và không tự rửa dạ dày, Không tự cho uống than hoạt hoặc thuốc điều trị, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Theo dõi tri giác và nhịp thở trong khi chờ hỗ trợ y tế, Nếu người bệnh bất tỉnh nhưng còn thở đặt nằm nghiêng an toàn nếu không nghi ngờ chấn thương, Nếu ngừng thở hoặc không thở bình thường gọi cấp cứu và thực hiện hồi sức tim phổi nếu đã được huấn luyện, Giữ lại ảnh cây hoặc quả để hỗ trợ nhận diện — không tiếp tục cầm nắm hoặc nếm thử, Nếu nhựa quả dính vào da rửa bằng nước sạch và xà phòng, Tại bệnh viện đánh giá ABC, theo dõi tri giác và hô hấp, đánh giá tim mạch và điện giải khi cần, điều trị hỗ trợ và xử trí biến chứng theo biểu hiện lâm sàng
- avoid: Ăn thử trái dư, Dùng trái dư để chế biến thức ăn hoặc nước uống, Cho rằng nấu chín sẽ loại bỏ hoàn toàn độc tố, Dùng quả làm thuốc uống theo kinh nghiệm dân gian, Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc thuốc giải độc, Chờ xuất hiện triệu chứng nặng mới đi khám

### Lá trúc đào (Nerium oleander)
- id: ngo-doc-la-truc-dao
- aliases: ngộ độc trúc đào, ngộ độc lá trúc đào, Nerium oleander poisoning, oleandrin poisoning, ngộ độc oleandrin
- description: Trúc đào là cây cảnh có độc ở tất cả các bộ phận, bao gồm lá, hoa, thân, nhựa và cành. Độc chất chính là các glycosid tim, đặc biệt oleandrin, có tác động tương tự digoxin, gây rối loạn hoạt động điện học của tim, rối loạn nhịp và có thể dẫn đến tụt huyết áp hoặc ngừng tuần hoàn. Nuốt phải cây là đường phơi nhiễm đáng lo ngại nhất; nhựa cây có thể gây kích ứng da và mắt.
- routes: anuong, da, mat, hohap
- severity: nguyhip
- source: WHO/IPCS INCHEM — Nerium oleander L. (PIM 366) — https://www.inchem.org/documents/pims/plant/pim366.htm — truy cập 2026-11-13
- antidote: Kháng thể kháng digoxin (Digoxin Fab) do bác sĩ chỉ định
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau quặn bụng, chóng mặt, nhìn mờ, mệt mỏi
- severeSymptoms: nhịp tim chậm, block nhĩ thất, ngoại tâm thu thất, rung thất, tăng kali máu, ngừng tim
- firstAid: Nghi ngờ nuốt phải bất kỳ bộ phận nào của cây trúc đào cần được đánh giá y tế khẩn cấp — gọi 115 hoặc đưa đến khoa cấp cứu ngay cả khi chưa có triệu chứng, Báo cho nhân viên y tế thời điểm tiếp xúc và bộ phận cây có thể đã nuốt phải, Không tự gây nôn và không tự cho uống than hoạt hoặc thuốc giải độc, Nếu còn mảnh lá trong miệng thì nhổ bỏ phần nhìn thấy được một cách an toàn và súc miệng bằng nước rồi nhổ ra, Không cho người lơ mơ hoặc bất tỉnh ăn uống bất cứ thứ gì, Nếu nhựa cây dính da thì tránh tiếp xúc trực tiếp và rửa vùng da bằng nhiều nước sạch cùng xà phòng, Nếu dính mắt thì rửa nhẹ nhàng bằng nước sạch liên tục và đi khám khẩn cấp, Nếu hít phải khói do đốt cây thì rời khỏi khu vực đến nơi thoáng khí nếu có thể làm an toàn và gọi cấp cứu khi khó thở hoặc có triệu chứng, Giữ lại ảnh cây hoặc mẫu cây được đặt trong vật chứa an toàn để hỗ trợ nhận diện — không tiếp tục cầm nắm hoặc ngửi cây, Tại bệnh viện ưu tiên đánh giá ABC, theo dõi điện tim liên tục, kiểm tra điện giải đặc biệt kali, chức năng thận và đường huyết, Điều trị chuyên sâu có thể gồm hồi sức hỗ trợ, xử trí rối loạn nhịp và dùng kháng thể đặc hiệu digoxin (digoxin immune Fab) khi có chỉ định của bác sĩ
- avoid: Ăn hoặc nhai lá và các bộ phận của cây, Dùng lá trúc đào để pha trà hoặc chế biến thức uống, Đốt cành lá trúc đào để tạo khói, Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc thuốc điều trị tim, Chờ xuất hiện triệu chứng mới đi khám, Chạm tay trần vào nhựa cây hoặc phần cây nghi nhiễm độc, Tự lái xe khi đang chóng mặt hoặc mệt lả

### Ngộ độc cá nóc (tetrodotoxin)
- id: ca-noc-tetrodotoxin
- aliases: cá nóc, tetrodotoxin, ngộ độc cá nóc, cá nóc mít
- description: Ăn cá nóc hoặc sản phẩm chế biến từ cá nóc có chứa tetrodotoxin. Độc tố chẹn kênh Na+ phụ thuộc điện thế gây dị cảm, yếu/liệt cơ và suy hô hấp; chế biến thông thường không phá hủy được độc tố.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK507714 — Tetrodotoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507714/ — truy cập 2026-11-13
- antidote: Không có thuốc giải độc đặc hiệu — điều trị hỗ trợ hô hấp và tuần hoàn tại bệnh viện
- earlySymptoms: tê quanh môi, tê lưỡi, tê đầu chi, cảm giác kiến bò, buồn nôn, nôn, đau bụng, chóng mặt
- severeSymptoms: yếu cơ, đi đứng khó, nói khó, nuốt khó, liệt cơ hô hấp, suy hô hấp, tụt huyết áp, rối loạn nhịp tim
- firstAid: Gọi 115 và đưa đến bệnh viện ngay khi nghi ngờ ăn cá nóc, Không để người bệnh tự đi lại, Theo dõi sát ý thức và hô hấp trong khi chờ trợ giúp, Không cho ăn uống nếu người bệnh tê lưỡi hoặc nuốt khó hoặc nôn hoặc lơ mơ, Không tự gây nôn, Gọi 115 ngay nếu người bệnh yếu cơ tăng nhanh hoặc thở yếu
- avoid: Để người bệnh tự đi lại, Cho ăn uống khi tê lưỡi hoặc nuốt khó, Tự gây nôn, Chờ hết tê mới đi viện, Tin rằng chế biến kỹ là loại bỏ được độc tố

### Nội tạng cóc
- id: ngo-doc-noi-tang-coc
- aliases: ngộ độc nội tạng cóc, ngộ độc gan cóc, ngộ độc trứng cóc, ngộ độc độc tố cóc, bufotoxin poisoning, bufadienolide poisoning
- description: Nội tạng và trứng cóc có thể chứa các độc tố tự nhiên, đặc biệt là bufadienolide và các hợp chất liên quan. Các độc tố này có tác động tương tự glycoside trợ tim, gây rối loạn hoạt động điện học của tim, rối loạn nhịp và tăng kali máu. Ngộ độc thường biểu hiện bằng buồn nôn, nôn, đau bụng, chóng mặt, rối loạn tri giác, nhịp tim chậm, block nhĩ thất, tụt huyết áp và có thể tiến triển đến ngừng tim. Độc tố có thể không bị phá hủy hoàn toàn khi nấu chín. Đây là tình trạng ngộ độc nguy hiểm cần được đánh giá và theo dõi cấp cứu tại bệnh viện.
- routes: anuong
- severity: nguyhip
- source: PMC — Toad Poisoning: Clinical Characteristics and Outcomes — https://pmc.ncbi.nlm.nih.gov/articles/PMC7752649/ — truy cập 2026-11-13PMC — Life-threatening episode after ingestion of toad eggs — https://pmc.ncbi.nlm.nih.gov/articles/PMC2660035/ — truy cập 2026-11-13
- antidote: Kháng thể kháng digoxin (Digoxin Fab) do bác sĩ chỉ định — KHÔNG dùng canxi cho tăng kali máu
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, tê và đắng miệng, chóng mặt — 30 phút đến vài giờ sau khi ăn
- severeSymptoms: nhịp tim chậm, block và loạn nhịp thất, tăng kali máu, tụt huyết áp, sốc, ngừng tim
- firstAid: Ngừng ăn ngay thực phẩm nghi có chứa nội tạng hoặc trứng cóc, Gọi 115 hoặc đưa người bệnh đến khoa cấp cứu ngay cả khi chưa xuất hiện triệu chứng, Thông báo rõ thời điểm ăn và bộ phận cóc đã ăn, Nếu người bệnh tỉnh táo cho súc miệng bằng nước sạch rồi nhổ bỏ, Không cố cho người bệnh uống nhiều nước hoặc bất kỳ chất nào để giải độc, Theo dõi tri giác hô hấp và tuần hoàn trong khi chờ cấp cứu, Nếu bất tỉnh nhưng còn thở đặt người bệnh nằm nghiêng an toàn và không cho ăn uống, Nếu không thở bình thường gọi cấp cứu và thực hiện hồi sức tim phổi theo hướng dẫn cấp cứu, Giữ lại hình ảnh hoặc thông tin về thức ăn để cung cấp cho nhân viên y tế, Không tự gây nôn hoặc tự rửa dạ dày, Không tự cho than hoạt hoặc thuốc điều trị, Tại bệnh viện đánh giá ABC và theo dõi ECG liên tục, Kiểm tra kali máu điện giải chức năng thận và các chỉ số liên quan, Điều trị tăng kali máu và rối loạn nhịp theo chỉ định của bác sĩ, Bác sĩ cân nhắc sử dụng kháng thể kháng digoxin trong trường hợp ngộ độc nặng phù hợp, Theo dõi tại bệnh viện vì rối loạn nhịp và điện giải có thể xuất hiện muộn hoặc tái diễn
- avoid: Ăn nội tạng hoặc trứng cóc, Cho rằng nấu chín có thể phá hủy hoàn toàn độc tố, Tiếp tục ăn khi phát hiện thức ăn có nguồn gốc từ cóc, Tự gây nôn, Tự rửa dạ dày, Tự sử dụng than hoạt hoặc thuốc giải độc, Cho người lơ mơ hoặc bất tỉnh ăn uống, Chờ xuất hiện rối loạn nhịp tim mới đi cấp cứu, Tự điều trị rối loạn nhịp hoặc tăng kali máu tại nhà

### Ngộ độc nọc cóc
- id: noc-coc
- aliases: nọc cóc, ăn thịt cóc, tuyến cóc, ngộ độc cóc
- description: Ăn thịt cóc hoặc bộ phận lẫn tuyến độc, hoặc tiếp xúc/nuốt phải chất tiết từ tuyến da và tuyến mang tai của cóc. Độc tố ảnh hưởng đến tim và hệ tiêu hóa; nguy cơ tăng khi chế biến không đúng cách.
- routes: anuong, da
- severity: nguyhip
- source: PMC1769273 — Toad venom poisoning: resemblance to digoxin toxicity and therapeutic implications — https://pmc.ncbi.nlm.nih.gov/articles/PMC1769273/ — truy cập 2026-11-13
- antidote: Kháng thể kháng digoxin (Digoxin Fab) do bác sĩ chỉ định — tuyệt đối không dùng canxi cho tăng kali máu
- earlySymptoms: buồn nôn, nôn, đau bụng, chóng mặt, mệt, rối loạn ý thức, hồi hộp, choáng
- severeSymptoms: rối loạn nhịp tim, tụt huyết áp, co giật, ngất, rối loạn dẫn truyền tim, ngừng tuần hoàn
- firstAid: Gọi 115 hoặc đến bệnh viện ngay khi nghi ngờ ăn phải độc tố cóc, Ngừng ăn và giữ lại thông tin về món ăn cùng phần còn lại nếu có, Không tự gây nôn và không dùng mẹo dân gian, Không tự dùng thuốc điều trị rối loạn nhịp, Nếu người bệnh ngất hoặc không thở bình thường thì gọi 115 và làm theo hướng dẫn của tổng đài, Người đã được huấn luyện có thể thực hiện hồi sức tim phổi
- avoid: Tự gây nôn, Dùng mẹo dân gian, Tự dùng thuốc chống loạn nhịp, Chế biến cóc làm thực phẩm khi không bảo đảm loại bỏ tuyến độc, Chờ triệu chứng nặng mới đi viện

### Vết cắn do rắn chưa xác định loài
- id: vet-can-ran-chua-xac-dinh
- aliases: nghi bị rắn độc cắn, rắn cắn chưa rõ loài, vết cắn do rắn, rắn tràu hoàng xà nghi ngờ, snakebite
- description: Tình trạng tổn thương do rắn cắn khi chưa xác định được loài. Một số loài rắn có nọc độc gây tổn thương tại chỗ, rối loạn đông máu, tổn thương thần kinh cơ, suy hô hấp hoặc tổn thương cơ quan. Không thể xác định rắn độc hay không độc chỉ dựa vào tên gọi dân gian hoặc hình dáng được mô tả không rõ ràng.
- routes: da
- severity: nguyhip
- source: WHO — Snakebite envenoming — treatment and rehabilitation — https://www.who.int/teams/control-of-neglected-tropical-diseases/snakebite-envenoming/treatment — truy cập 2026-11-13
- antidote: Huyết thanh kháng nọc rắn (antivenom) do bác sĩ chỉ định càng sớm càng tốt
- earlySymptoms: đau và sưng nóng đỏ tại vết cắn, bầm tím, chảy máu tại chỗ, buồn nôn, lo lắng
- severeSymptoms: sưng lan nhanh quá khớp, xuất huyết tự nhiên: tiểu ra máu, chảy máu lợi, bầm trợn không rõ nguyên nhân, máu không đông, mí mắt sụp, liệt cơ hô hấp, ngừng thở, suy thận cấp, hoại tử chi
- firstAid: Đưa người bị cắn ra xa khu vực có rắn, Gọi 115 hoặc đưa người bệnh đến cơ sở y tế ngay khi nghi bị rắn độc cắn, Giữ người bệnh nằm yên và hạn chế tối đa vận động, Cố định nhẹ nhàng chi bị cắn bằng nẹp nếu có thể thực hiện an toàn, Tháo nhẫn vòng tay đồng hồ và vật dụng bó chặt trước khi chi sưng, Ghi nhớ thời điểm bị cắn và diễn biến triệu chứng, Có thể chụp ảnh con vật từ khoảng cách an toàn nếu không làm chậm việc cấp cứu, Theo dõi ý thức hô hấp và tuần hoàn, Nếu người bệnh nôn hoặc giảm ý thức nhưng còn thở bình thường đặt nằm nghiêng an toàn, Nếu khó thở hoặc ngừng thở cần ưu tiên cấp cứu hô hấp tuần hoàn, Tại bệnh viện đánh giá mức độ nhiễm nọc và chỉ định huyết thanh kháng nọc phù hợp với loài rắn và biểu hiện lâm sàng khi cần
- avoid: Tự bắt hoặc giết rắn để nhận dạng, Chạm vào rắn kể cả rắn đã chết, Buộc garô hoặc thắt chặt chi bị cắn, Rạch vết thương, Hút nọc bằng miệng hoặc dụng cụ, Chườm đá hoặc đốt vết thương, Đắp lá hoặc thuốc dân gian, Tự tiêm huyết thanh kháng nọc, Chờ xuất hiện triệu chứng mới đến bệnh viện

### Cucurbitacin
- id: ngo-doc-cucurbitacin
- aliases: cucurbitacin, ngộ độc cucurbitacin, hội chứng ngộ độc bí đắng, toxic squash syndrome, ngộ độc bầu bí có vị đắng
- description: Cucurbitacin là nhóm hợp chất tự nhiên có vị đắng mạnh, có thể tích lũy ở hàm lượng cao trong một số quả thuộc họ Bầu bí (Cucurbitaceae), như bí đỏ, bí ngòi, bầu, mướp và dưa leo. Ngộ độc thường xảy ra khi ăn phải quả có vị đắng bất thường. Triệu chứng chủ yếu là buồn nôn, nôn, đau bụng và tiêu chảy; trường hợp nặng có thể gây xuất huyết tiêu hóa, mất nước, tụt huyết áp và sốc. Độc tố không bị phá hủy đáng tin cậy bằng cách nấu chín và hiện chưa có thuốc giải độc đặc hiệu.
- routes: anuong
- severity: nang
- source: Poison Control — Toxic squash syndrome: If it is bitter, it is not dinner — https://www.poison.org/articles/toxic-squash-syndrome-if-it-s-bitter-it-s-not-dinner — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — bù dịch và điều trị hỗ trợ
- earlySymptoms: vị đắng dữ dội, chảy nhiều nước bọt, buồn nôn, nôn, tiêu chảy, đau quặn bụng — vài phút đến 2 giờ
- severeSymptoms: mất nước, tụt huyết áp, tim đập nhanh, nhức đầu, chóng mặt, ngất, rụng tóc tạm thời vài ngày sau đó
- firstAid: Ngừng ăn ngay thực phẩm nghi chứa cucurbitacin, Nhổ bỏ phần thức ăn còn trong miệng và súc miệng bằng nước sạch, Báo cho người lớn và liên hệ cơ sở y tế để được hướng dẫn, Gọi 115 nếu nôn ói hoặc tiêu chảy nhiều đau bụng dữ dội xuất huyết tiêu hóa chóng mặt ngất hoặc rối loạn ý thức, Không tự gây nôn hoặc tự rửa dạ dày, Không tự sử dụng than hoạt hoặc thuốc điều trị tiêu chảy, Giữ lại thông tin và hình ảnh loại quả đã ăn để cung cấp cho nhân viên y tế, Đánh giá đường thở hô hấp tuần hoàn và tình trạng mất nước tại cơ sở y tế, Bù dịch đường uống hoặc truyền tĩnh mạch tùy tình trạng người bệnh và chỉ định y tế, Theo dõi huyết áp nhịp tim điện giải chức năng thận và dấu hiệu xuất huyết tiêu hóa, Điều trị triệu chứng và tổn thương tiêu hóa theo chỉ định của bác sĩ, Hồi sức tích cực nếu xuất hiện tụt huyết áp kéo dài hoặc sốc, Chưa có thuốc giải độc đặc hiệu nên điều trị chủ yếu là hỗ trợ và hồi sức
- avoid: Tiếp tục ăn quả có vị đắng bất thường, Cho rằng nấu chín có thể loại bỏ hoàn toàn cucurbitacin, Tự gây nôn, Tự rửa dạ dày, Tự sử dụng than hoạt, Tự dùng thuốc điều trị tiêu chảy hoặc thuốc giải độc, Cho người lơ mơ hoặc bất tỉnh uống nước hay thức ăn, Chờ triệu chứng tự hết khi có dấu hiệu mất nước hoặc xuất huyết tiêu hóa

## Dung môi, khí, kim loại

### Cyanid (HCN và các muối cyanid)
- id: cyanid
- aliases: cyanide, axit xyanhydric, xyanua, kali xyanua, natri xyanua
- description: Ức chế cytochrome c oxidase gây thiếu oxy tế bào và toan lactic nặng. Gặp trong mạ kim loại, luyện quặng, khói cháy vật liệu chứa nitơ và một số hạt thực vật có glycosid sinh cyanid.
- routes: hohap, anuong, da
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK507796 — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13
- antidote: Hydroxocobalamin hoặc phác đồ giải độc khác do nhân viên y tế quyết định
- earlySymptoms: đau đầu, chóng mặt, lo lắng, buồn nôn, nôn, thở nhanh
- severeSymptoms: rối loạn tri giác, co giật, tụt huyết áp, loạn nhịp, suy hô hấp, hôn mê, ngừng tuần hoàn, toan lactic nặng
- firstAid: Gọi 115 và báo nghi ngộ độc cyanid, Chỉ tiếp cận khi đã có phương tiện bảo hộ và đưa nạn nhân ra khỏi vùng nhiễm, Không chạm trực tiếp vào quần áo hoặc dịch tiết nhiễm độc, Cởi bỏ quần áo nhiễm và rửa da bằng nhiều nước sạch, Hỗ trợ đường thở và cho thở oxy nếu có, Đưa ngay cơ sở y tế để dùng thuốc giải độc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự pha hoặc dùng bộ thuốc giải độc cyanid tại nhà, Chạm trực tiếp vào dịch tiết của nạn nhân, Chờ triệu chứng nặng mới đi viện, Tự gây nôn hoặc móc họng

### Ethanol (ngộ độc rượu)
- id: ethanol
- aliases: rượu etylic, cồn, alcohol, ngộ độc rượu, rượu mạnh
- description: Ức chế thần kinh trung ương gây hạ đường huyết, hạ thân nhiệt và nguy cơ sặc. Nặng hơn khi phối hợp với opioid, barbiturat hoặc benzodiazepin.
- routes: anuong, hohap
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK557381 — Ethanol Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK557381/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: nói nhiều, mất ức chế, giảm phối hợp vận động, đi loạng choạng, rung giật nhãn cầu, buồn nôn, nôn
- severeSymptoms: ngủ gà, hôn mê, mất phản xạ bảo vệ đường thở, thở chậm, hạ thân nhiệt, hạ đường huyết, tụt huyết áp, suy hô hấp
- firstAid: Đặt nạn nhân ở tư thế an toàn nếu còn tỉnh và không có chấn thương, Gọi cấp cứu nếu lơ mơ hoặc bất tỉnh và tuyệt đối không cho uống, Không để người say một mình, Theo dõi đường thở và nhịp thở liên tục, Báo nhân viên y tế về lượng và thời điểm uống cùng chất uống kèm, Đưa đi viện để kiểm tra đường huyết và điện giải, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Để người say một mình, Cố làm tỉnh bằng cà phê, Tắm lạnh hoặc ép vận động, Cho ăn uống khi lơ mơ, Tự gây nôn hoặc móc họng

### Methanol (cồn công nghiệp)
- id: methanol
- aliases: methyl alcohol, cồn công nghiệp, rượu pha methanol, cồn tẩy
- description: Chuyển hóa thành formate gây toan chuyển hóa và tổn thương thị giác. Triệu chứng có thể xuất hiện muộn nên không được chờ biểu hiện ở mắt mới đi cấp cứu.
- routes: anuong, hohap, da
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK482121 — Methanol Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK482121/ — truy cập 2026-11-13
- antidote: Fomepizole hoặc ethanol theo phác đồ của bác sĩ, kèm bicarbonat và folinic acid khi có chỉ định
- earlySymptoms: đau đầu, chóng mặt, buồn nôn, nôn, đau bụng, buồn ngủ
- severeSymptoms: nhìn mờ, nhìn như có màn sương, giảm thị lực đến mù, thở nhanh sâu, rối loạn tri giác, co giật, hôn mê
- firstAid: Cấp cứu ngay cả khi chưa có triệu chứng rõ, Ghi nhớ nguồn rượu hoặc dung môi và thời gian đã uống, Mang theo chai rượu hoặc dung môi còn lại, Không tự gây nôn, Báo nhân viên y tế nghi ngộ độc methanol để xử trí kịp, Không chờ triệu chứng mắt xuất hiện
- avoid: Tự dùng ethanol để giải độc, Tự gây nôn, Chờ tự hết, Chờ đến khi nhìn mờ mới đi cấp cứu

### Thuốc phiện và opioid
- id: opioid
- aliases: thuốc phiện, heroin, morphin, ma túy, fentanyl, opioid tổng hợp
- description: Ức chế hô hấp là nguy cơ tử vong chính. Bộ ba gợi ý gồm giảm ý thức, thở chậm và đồng tử co nhỏ nhưng không phải lúc nào cũng đủ cả ba.
- routes: anuong, hohap, tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK470415 — Opioid Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK470415/ — truy cập 2026-11-13
- antidote: Naloxone do người được huấn luyện hoặc nhân viên y tế sử dụng theo hướng dẫn
- earlySymptoms: buồn ngủ, giảm ý thức, thở chậm, đồng tử co nhỏ
- severeSymptoms: hôn mê, suy hô hấp, ngừng thở, tụt huyết áp, hạ thân nhiệt, tím tái, phù phổi
- firstAid: Gọi 115 ngay, Hỗ trợ hô hấp và thông khí là ưu tiên, Cho dùng naloxone theo hướng dẫn nếu có sẵn, Không để nạn nhân một mình, Không cho ăn uống khi lơ mơ, Theo dõi sát vì tác dụng giải độc có thể ngắn hơn tác dụng của thuốc, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Để nạn nhân một mình, Cho ăn uống khi lơ mơ, Dùng thuốc hoặc chất không rõ nguồn gốc, Tự gây nôn hoặc móc họng

### Cocain và amphetamin / MDMA
- id: cocain-amphetamin
- aliases: cocain, amphetamin, MDMA, ecstasy, ma túy đá, chất kích thích
- description: Nhóm chất kích thích gây kích động, tăng thân nhiệt và biến chứng tim mạch, thần kinh. Sản phẩm bất hợp pháp thường không rõ thành phần.
- routes: hohap, anuong, tiem
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK430976 — Cocaine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK430976/ — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK470276 — Amphetamine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK470276/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: kích động, bồn chồn, mất ngủ, giãn đồng tử, vã mồ hôi, tim đập nhanh, tăng huyết áp
- severeSymptoms: tăng thân nhiệt, đau ngực, loạn nhịp, co giật, hoang tưởng, rối loạn tâm thần, đột quỵ, tiêu cơ vân
- firstAid: Gọi 115, Giảm ánh sáng và tiếng ồn quanh nạn nhân, Theo dõi thân nhiệt và nhịp tim, Làm mát cơ thể nếu thân nhiệt tăng cao, Không giữ chặt hoặc trói nạn nhân đang kích động, Đưa đi viện để xử trí co giật và biến chứng tim mạch, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự dùng thuốc an thần, Tự dùng thuốc tim mạch, Để nạn nhân một mình khi đang kích động, Ủ ấm hoặc để nơi nóng, Tự gây nôn hoặc móc họng

### Atropin và alcaloid kháng muscarin
- id: atropin
- aliases: cà độc dược, datura, scopamin, alcaloid kháng muscarin, cây họ Cà
- description: Có trong một số cây họ Cà như cà độc dược và các loài liên quan. Ngộ độc do ăn hoặc uống nhầm bộ phận cây hay quá liều thuốc chứa atropin.
- routes: anuong
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK534798 — Anticholinergic Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK534798/ — truy cập 2026-11-13
- antidote: Thuốc giải độc đặc hiệu chỉ dùng khi bác sĩ đánh giá và theo dõi
- earlySymptoms: khô miệng, khát, da nóng và khô, đỏ bừng, đồng tử giãn, nhìn mờ, tim nhanh
- severeSymptoms: bí tiểu, giảm nhu động ruột, kích động, lú lẫn, mê sảng, ảo giác, co giật, hôn mê, rối loạn thân nhiệt
- firstAid: Ngừng ngay việc ăn hoặc uống nghi ngờ, Gọi 115, Đưa nạn nhân đến nơi thoáng mát, Theo dõi tri giác và nhịp tim, Mang theo mẫu cây hoặc phần cây đã ăn, Không tự gây nôn
- avoid: Tự gây nôn, Tự dùng thuốc an thần, Phơi nắng hoặc ủ ấm, Cho uống thêm nước khi đã lú lẫn

### Aconitin (phụ tử và cây Aconitum)
- id: aconitin
- aliases: phụ tử, ô đầu, aconitum, củ ấu tàu, thuốc nam chứa aconitin
- description: Alcaloid có trong một số loài Aconitum và phụ tử. Ngộ độc do dùng nhầm cây, chế biến dược liệu không đúng hoặc dùng quá liều.
- routes: anuong
- severity: nguyhip
- source: PMC8314510 — The toxicology and detoxification of Aconitum: traditional and modern views — https://pmc.ncbi.nlm.nih.gov/articles/PMC8314510/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: tê ran ở miệng, tê lưỡi, tê đầu chi, dị cảm, chóng mặt, buồn nôn, nôn
- severeSymptoms: hạ thân nhiệt, tụt huyết áp, rối loạn nhịp tim nguy hiểm, suy hô hấp, ngừng tuần hoàn
- firstAid: Gọi cấp cứu ngay, Cho nạn nhân nằm yên và tránh vận động, Theo dõi mạch và nhịp thở liên tục, Mang theo mẫu dược liệu hoặc thang thuốc đã dùng, Không tự dùng thêm thuốc nam, Đưa đi viện để theo dõi tim mạch liên tục, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự dùng thêm thuốc nam, Tự uống chất gọi là giải độc tại nhà, Chờ hết tê mới đi viện, Ép nạn nhân vận động, Tự gây nôn hoặc móc họng

### Carbon monoxide (CO)
- id: co
- aliases: carbon monoxide, khí than, khí lò, khí ủ than, CO
- description: Tạo carboxyhemoglobin làm giảm vận chuyển và sử dụng oxy. Khí không màu không mùi nên rất khó nhận biết; SpO₂ thông thường có thể không phản ánh đúng mức độ ngộ độc.
- routes: hohap
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK557888 — Carboxyhemoglobin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK557888/ — truy cập 2026-11-13
- antidote: Oxy nồng độ cao và oxy cao áp theo chỉ định
- earlySymptoms: đau đầu, chóng mặt, hoa mắt, buồn nôn, nôn, mệt, thở nhanh
- severeSymptoms: lú lẫn, kích động, mất định hướng, ngất, co giật, hôn mê, nhịp tim nhanh hoặc loạn nhịp, tụt huyết áp, suy hô hấp, di chứng trí nhớ và vận động
- firstAid: Rời khỏi khu vực nhiễm khí ngay và đưa nạn nhân ra nơi thoáng khí, Gọi 115, Không quay lại vùng nghi nhiễm để tắt nguồn đốt hoặc mở cửa, Không quay lại cho đến khi lực lượng chuyên trách xác nhận an toàn, Cho thở oxy nồng độ cao nếu có và làm được an toàn, Đưa đi viện kể cả khi đã tỉnh táo
- avoid: Vào phòng kín để cứu người khi không có bảo hộ, Tin vào chỉ số SpO₂ bình thường, Đốt than hoặc lò sưởi trong phòng kín, Ngủ lại trong phòng có nguồn đốt

### Nitrogen oxides (NOx: NO và NO₂)
- id: nox
- aliases: nitrogen oxides, NO, NO2, khí nitơ, hơi acid nitric, khói hàn
- description: Hỗn hợp nitric oxide (NO) và nitrogen dioxide (NO₂) sinh ra từ khói thải, đốt nhiên liệu, hàn hồ quang và sản xuất acid nitric. Hai khí có độc tính trọng tâm khác nhau: NO gây methemoglobinemia nhanh và mạnh; NO₂ gây kích ứng và tổn thương phổi, có thể tiến triển muộn sau vài giờ đến vài ngày.
- routes: hohap
- severity: nang
- source: ATSDR — Medical Management Guidelines for Nitrogen Oxides — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=394&toxid=69 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: ho, khó thở, đau ngực, khàn tiếng, nhức đầu, buồn nôn, mệt, tím tái không đáp ứng oxy khi ngộ độc NO do methemoglobinemia
- severeSymptoms: viêm phổi, co thắt phế quản, giảm oxy máu, phù phổi không do tim xuất hiện muộn, tím tái, suy hô hấp, rối loạn tri giác, trụy tuần hoàn, methemoglobinemia
- firstAid: Đưa nạn nhân ra khỏi khu vực nhiễm khí, Gọi 115, Cho thở oxy và hỗ trợ hô hấp theo tình trạng, Theo dõi sát vì tổn thương phổi có thể xuất hiện muộn, Đưa đi viện để đánh giá phù phổi, Khai báo nghề nghiệp và thời gian phơi nhiễm
- avoid: Quay lại khu vực nhiễm khí để cứu người khi không có trang bị chuyên dụng, Coi nhẹ khi thấy đỡ ho, Tự dùng thuốc giãn phế quản, Về nhà ngay sau khi hết triệu chứng

### Hydrogen sulfide (H₂S)
- id: ngo-doc-hydrogen-sulfide
- aliases: hydro sulfua, hydro sunfua, khí H2S, khí trứng thối
- description: Hydrogen sulfide là khí không màu, có mùi trứng thối ở nồng độ thấp, gây độc chủ yếu qua đường hô hấp. Khí có thể làm suy giảm nhanh chức năng thần kinh và hô hấp. Khứu giác có thể mất khả năng nhận biết khí khi phơi nhiễm, vì vậy không được dựa vào mùi để đánh giá mức độ an toàn.
- routes: hohap, mat, da
- severity: nguyhip
- source: ATSDR — Hydrogen Sulfide — Medical Management Guidelines — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=387&toxid=67 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Cay mắt, kích ứng mũi họng, ho, khó thở, đau đầu, chóng mặt, buồn nôn, yếu cơ, mất phối hợp vận động, lú lẫn, rối loạn tri giác, co giật, hôn mê, suy hô hấp, rối loạn nhịp tim, ngừng tuần hoàn trong trường hợp nặng
- firstAid: Đảm bảo an toàn người cứu hộ — tuyệt đối không tự đi vào cống rãnh hoặc không gian kín nghi có H2S, Gọi 115 và lực lượng cứu hộ chuyên trách, Chỉ di chuyển nạn nhân ra nơi thoáng khí khi có thể thực hiện an toàn từ khu vực không nhiễm khí, Đặt nạn nhân ở nơi an toàn và đánh giá ABC, Nếu nạn nhân bất tỉnh hoặc khó thở gọi cấp cứu ngay và hỗ trợ hô hấp tuần hoàn theo hướng dẫn của nhân viên cấp cứu, Chỉ người được huấn luyện và có thiết bị bảo hộ hô hấp phù hợp mới được tiếp cận khu vực nguy hiểm, Nhân viên y tế đánh giá oxy hóa máu và điều trị hỗ trợ hô hấp tuần hoàn, Chuyển đến bệnh viện ngay cả khi nạn nhân có vẻ hồi phục sau phơi nhiễm đáng kể vì tổn thương phổi có thể xuất hiện muộn
- avoid: Không dựa vào mùi để xác định khí đã hết, Không tự ý vào hầm giếng cống rãnh để cứu người, Không dùng khẩu trang thông thường thay cho thiết bị bảo hộ chuyên dụng, Không tự ý sử dụng thuốc giải độc hoặc thuốc điều trị tại nhà, Không trì hoãn cấp cứu khi có rối loạn tri giác hoặc khó thở

### Ammonia (NH₃)
- id: ngo-doc-ammonia
- aliases: amoniac, khí amoniac, NH3, ammonia
- description: Ammonia là khí không màu, có mùi khai và tính kiềm mạnh, gây kích ứng và ăn mòn mô tiếp xúc. Phơi nhiễm có thể gây tổn thương mắt, da và đường hô hấp; trường hợp nặng có thể dẫn đến phù nề đường thở và tổn thương phổi.
- routes: hohap, mat, da, anuong
- severity: nguyhip
- source: ATSDR — Ammonia — Medical Management Guidelines — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=7&toxid=2 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Cay xót mắt, chảy nước mắt, kích ứng mũi họng, ho, khàn tiếng, đau tức ngực, khó thở, khò khè, buồn nôn, nôn, đau đầu, bỏng hóa chất ở mắt hoặc da, phù nề đường thở, co thắt phế quản, phù phổi, suy hô hấp trong trường hợp nặng
- firstAid: Đưa nạn nhân rời khỏi khu vực nhiễm khí đến nơi có không khí trong lành nếu có thể thực hiện an toàn, Gọi 115 khi có khó thở đau ngực ho nhiều hoặc tổn thương mắt da, Không cho người không có bảo hộ đi vào khu vực rò rỉ, Nếu hóa chất lỏng dính vào quần áo hoặc da thì người hỗ trợ phải tránh tiếp xúc trực tiếp và thực hiện loại bỏ quần áo nhiễm bẩn khi an toàn, Rửa vùng da tiếp xúc bằng nhiều nước sạch, Nếu mắt tiếp xúc với hóa chất rửa liên tục bằng nước sạch ít nhất 15 phút và chuyển đi khám khẩn cấp, Giữ nạn nhân nghỉ ngơi và theo dõi hô hấp, Nhân viên y tế hỗ trợ oxy và thông khí khi cần, Chuyển viện khẩn cấp nếu có khàn tiếng khó thở khò khè đau ngực hoặc bỏng hóa chất, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không trộn ammonia với thuốc tẩy hoặc các chất tẩy rửa khác, Không tự ý trung hòa hóa chất bằng acid, Không dụi mắt hoặc chà xát vùng da tổn thương, Không tự bôi hóa chất hoặc thuốc lên vùng bỏng, Không gây nôn nếu nuốt phải dung dịch ammonia, Không tự ý sử dụng thuốc giải độc, Không quay lại khu vực rò rỉ khi chưa được xác nhận an toàn

### Lưu huỳnh đioxit (SO₂)
- id: ngo-doc-luu-huynh-dioxit
- aliases: sulfur dioxide, sulfurous anhydride, khí SO2, khí lưu huỳnh dioxit
- description: Lưu huỳnh đioxit là khí không màu, có mùi hắc gây kích ứng mạnh niêm mạc mắt và đường hô hấp. Phơi nhiễm có thể gây co thắt phế quản, đặc biệt ở người mắc hen, và có thể dẫn đến phù phổi khi tiếp xúc nghiêm trọng.
- routes: hohap, mat, da
- severity: nang
- source: ATSDR — Sulfur Dioxide — Medical Management Guidelines — https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=249&toxid=46 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Cay mắt, chảy nước mắt, kích ứng mũi họng, chảy nước mũi, ho, khàn tiếng, đau họng, tức ngực, khó thở, khò khè, co thắt phế quản, buồn nôn, đau đầu, phù phổi, suy hô hấp trong trường hợp nặng
- firstAid: Đưa nạn nhân ra khỏi khu vực có khí đến nơi thoáng khí nếu có thể thực hiện an toàn, Gọi 115 khi có khó thở đau ngực ho kéo dài hoặc khò khè, Không để người cứu hộ tiếp xúc với khu vực nhiễm khí khi chưa có bảo hộ phù hợp, Nếu tiếp xúc với khí đơn thuần và không có hóa chất lỏng bám trên người thì ưu tiên đưa ra nơi an toàn và đánh giá hô hấp, Nếu tiếp xúc với lưu huỳnh đioxit dạng lỏng hoặc quần áo bị nhiễm hóa chất thì tránh tiếp xúc trực tiếp và thực hiện loại bỏ quần áo nhiễm bẩn khi an toàn, Rửa da hoặc mắt bị tiếp xúc với hóa chất lỏng bằng nhiều nước sạch, Giữ nạn nhân nghỉ ngơi và theo dõi tình trạng hô hấp, Nhân viên y tế hỗ trợ oxy thuốc giãn phế quản và thông khí khi có chỉ định, Chuyển viện để theo dõi nếu có triệu chứng hô hấp sau phơi nhiễm đáng kể
- avoid: Không tự ý vào khu vực rò rỉ để cứu người, Không dựa vào mùi để đánh giá mức độ an toàn, Không tự ý dùng thuốc xịt hen hoặc thuốc khác của người khác, Không tự ý sử dụng thuốc giải độc, Không trì hoãn cấp cứu khi có khó thở hoặc đau ngực

### Chất gây methemoglobin
- id: methemoglobin
- aliases: metHb, methemoglobin, nitrit, nitrat, anilin, dẫn xuất nitro thơm, clorat
- description: Sắt trong hemoglobin bị oxy hóa từ Fe2+ thành Fe3+ nên hemoglobin giảm khả năng vận chuyển oxy. Tác nhân thường gặp gồm nitrit, nitrat, anilin và dẫn xuất nitro thơm, clorat và một số chất oxy hóa mạnh.
- routes: anuong, hohap, da
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK537317 — Methemoglobinemia — https://www.ncbi.nlm.nih.gov/books/NBK537317/ — truy cập 2026-11-13
- antidote: Methylene blue do bác sĩ chỉ định và cần lưu ý chống chỉ định như thiếu G6PD và tương tác thuốc
- earlySymptoms: da môi và đầu chi tím tái, đau đầu, chóng mặt, mệt mỏi, buồn nôn, khó thở, tim đập nhanh
- severeSymptoms: lú lẫn, rối loạn ý thức, co giật, hôn mê, thiếu oxy mô nghiêm trọng
- firstAid: Gọi 115 hoặc đưa ngay đến cơ sở cấp cứu, Đưa nạn nhân ra khỏi khu vực nhiễm độc nếu làm được an toàn, Cởi bỏ quần áo nhiễm bẩn khi an toàn, Rửa vùng da tiếp xúc bằng nhiều nước, Không tự gây nôn và không tự dùng thuốc giải độc, Theo dõi hô hấp và ý thức trong khi chờ cấp cứu
- avoid: Tự gây nôn, Tự dùng methylene blue, Chạm trực tiếp vào hóa chất dính trên da nạn nhân, Cho uống khi đã rối loạn ý thức

### Chì (Pb)
- id: chi
- aliases: lead, Pb, nhiễm chì, sơn chì, ắc quy chì
- description: Kim loại nặng tích lũy trong xương và mô mềm. Chì vô cơ (sơn, bụi, ắc quy, luyện kim, nước nhiễm) hấp thu qua đường hô hấp và tiêu hóa. Chì hữu cơ (tetraethyl chì trong xăng cũ) hấp thu cả qua da và gây độc thần kinh trung ương nặng hơn. Trẻ em có nguy cơ tổn thương phát triển thần kinh ngay ở mức chì máu thấp và không có ngưỡng an toàn.
- routes: hohap, anuong, da
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK541097 — Lead Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK541097/ — truy cập 2026-11-13
- antidote: EDTA calci dinatri hoặc DMSA do bác sĩ chỉ định theo nồng độ chì và triệu chứng
- earlySymptoms: đau bụng, nôn, mệt, thiếu máu, giảm khả năng tập trung
- severeSymptoms: đau bụng quặn, táo bón, thiếu máu, bệnh lý thần kinh ngoại biên, tổn thương thận, biểu hiện thần kinh nặng, ảnh hưởng phát triển thần kinh và học tập ở trẻ
- firstAid: Ngừng phơi nhiễm ngay, Tìm và loại bỏ nguồn chì trong nhà hoặc nơi làm việc, Rửa tay và vệ sinh nhà bằng khăn ẩm thay vì quét khô, Đưa đến cơ sở y tế để định lượng chì máu, Mang theo vật hoặc mẫu nghi chứa chì, Không tự dùng thuốc chelat, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự dùng thuốc chelat, Hút bụi khô hoặc quét bụi sơn chì, Cho trẻ chơi ở khu vực có bụi sơn cũ, Ăn uống tại nơi làm việc có bụi chì, Tự gây nôn hoặc móc họng

### Arsen (As)
- id: arsen
- aliases: arsenic, As, thạch tín, asen, arsen vô cơ
- description: Có trong nước ngầm, đất, thực phẩm và môi trường bị nhiễm, trong khai khoáng, luyện kim và một số hóa chất bảo vệ thực vật cũ. Dạng vô cơ độc hơn dạng hữu cơ từ hải sản.
- routes: anuong, hohap, da
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK541125 — Arsenic Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK541125/ — truy cập 2026-11-13
- antidote: Dimercaprol (BAL) hoặc DMSA do chuyên gia chống độc cân nhắc tùy dạng arsen và thời điểm
- earlySymptoms: đau bụng, nôn, tiêu chảy nhiều, mất nước, mệt
- severeSymptoms: tụt huyết áp, rối loạn nhịp, tổn thương gan, tổn thương thận, tổn thương thần kinh, thay đổi sắc tố da, dày sừng lòng bàn tay và bàn chân, thiếu máu
- firstAid: Ngừng phơi nhiễm ngay, Gọi 115 nếu nôn nhiều đau bụng dữ dội hoặc li bì, Đánh giá đường thở hô hấp tuần hoàn trước, Đưa đi viện để xét nghiệm arsen nước tiểu và đánh giá điện giải, Không cho uống bất cứ thứ gì nếu người bệnh lơ mơ co giật nôn liên tục khó nuốt hoặc có nguy cơ sặc, Bù dịch do cơ sở y tế quyết định, Giữ ấm và theo dõi nhịp tim, Mang theo mẫu nước hoặc thực phẩm nghi nhiễm, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự dùng thuốc chelat, Tự gây nôn khi đã nôn nhiều, Tự bù nước bằng oresol khi còn nôn liên tục hoặc rối loạn ý thức, Cho uống khi đang lơ mơ hoặc co giật, Uống nước giếng nghi nhiễm chưa được xét nghiệm, Chờ đỡ đau bụng mới đi viện

### Thủy ngân (Hg)
- id: thuy-ngan
- aliases: mercury, Hg, thủy ngân kim loại, muối thủy ngân vô cơ, methylmercury, nhiệt kế vỡ
- description: Thủy ngân kim loại trong nhiệt kế và bóng đèn gây độc chủ yếu qua hơi hít vào; muối vô cơ gây bỏng tiêu hóa; methylmercury tích lũy trong chuỗi thức ăn thủy sản.
- routes: hohap, anuong, da
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK499935 — Mercury Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK499935/ — truy cập 2026-11-13
- antidote: DMSA hoặc thuốc tạo phức khác do chuyên khoa cân nhắc; không dùng BAL với hơi thủy ngân và thủy ngân hữu cơ
- earlySymptoms: ho, khó thở, đau rát miệng, nôn, tiêu chảy, run tay, đau đầu, mất ngủ, dễ kích thích
- severeSymptoms: viêm phổi, xuất huyết tiêu hóa, sốc, suy thận cấp, viêm lợi, tăng tiết nước bọt, giảm trí nhớ, rối loạn phối hợp vận động và nói nghe, tổn thương phát triển thần kinh thai nhi
- firstAid: Đưa nạn nhân ra khỏi vùng có hơi thủy ngân, Gọi 115 nếu khó thở hoặc đau ngực, Cởi bỏ quần áo nhiễm và rửa da bằng nhiều nước, Mở cửa thông khí và không hút bụi thủy ngân tràn, Thu gom thủy ngân theo hướng dẫn môi trường hoặc y tế, Đưa đi viện để đánh giá hô hấp và thận, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Hút bụi hoặc quét thủy ngân đổ tràn bằng dụng cụ gia đình, Tự dùng BAL, Đun nóng hoặc đốt thủy ngân, Mang thai mà ăn nhiều cá lớn ăn thịt nghi nhiễm, Tự gây nôn hoặc móc họng

### Acid vô cơ ăn mòn
- id: acid-vo-co
- aliases: acid sulfuric, acid nitric, acid clohydric, acid flohydric, H2SO4, HNO3, HCl, HF, nước ắc quy
- description: Gồm acid sulfuric, nitric, clohydric và hydrofluoric trong công nghiệp phân bón, ắc quy, tẩy rửa và xử lý kim loại. Gây bỏng ăn mòn đường tiêu hóa, da, mắt và đường thở. Acid flohydric (HF) khác các acid khác: dung dịch loãng vẫn ngấm sâu vào mô, gắn calci và magnesi, gây hạ calci máu, hạ magnesi máu, tăng kali máu và rối loạn nhịp tim có thể đe dọa tính mạng; biểu hiện toàn thân có thể xuất hiện chậm sau nhiều giờ.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK557442 — Caustic Ingestions — https://www.ncbi.nlm.nih.gov/books/NBK557442/ — truy cập 2026-11-13
- antidote: Không có chất trung hòa an toàn. Với HF, calci là điều trị đặc hiệu và chỉ thực hiện tại cơ sở y tế, không tự làm tại nhà.
- earlySymptoms: đau rát miệng và họng, đau rát ngực và bụng, khó nuốt, nôn, với HF: đau da dữ dội, da nhợt, tê vùng tiếp xúc
- severeSymptoms: nôn ra máu, thủng đường tiêu hóa, sốc, suy hô hấp, phù phổi, bỏng và loét da, tổn thương giác mạc, giảm thị lực, với HF: hạ calci máu, hạ magnesi máu, tăng kali máu, khoảng QT kéo dài, loạn nhịp thất
- firstAid: Cởi bỏ ngay quần áo nhiễm và rửa da bằng nhiều nước sạch, Rửa mắt liên tục bằng nước sạch ít nhất 15 phút, Nếu hít phải thì đưa ra nơi thoáng khí và gọi 115, Nếu nuốt phải thì KHÔNG gây nôn và KHÔNG cho uống chất trung hòa, Không tự rửa dạ dày và không cho uống thêm bất kỳ chất nào, Đưa ngay cơ sở y tế để đánh giá bỏng và biến chứng
- avoid: Gây nôn, Trung hòa bằng kiềm hoặc bằng nước vôi, Tự rửa dạ dày, Cho uống sữa hoặc nước chanh, Chờ đỡ đau mới đi viện

### Kiềm ăn mòn
- id: kiem-an-mon
- aliases: NaOH, KOH, amoniac, xút, nước tẩy, kiềm ăn mòn, xi măng, hóa chất hồ bơi
- description: Gồm NaOH, KOH, amoniac và các chất tẩy rửa, tẩy trắng, sản phẩm vệ sinh công nghiệp, hóa chất hồ bơi và xi măng. Kiềm ăn mòn gây tổn thương sâu và lan rộng hơn acid vì ngấm sâu vào mô. Hóa chất hồ bơi và xi măng là nguồn thường gặp ở trẻ em. Không dùng acid hoặc giấm để trung hòa.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK557442 — Caustic Ingestions — https://www.ncbi.nlm.nih.gov/books/NBK557442/ — truy cập 2026-11-13
- antidote: Không có chất trung hòa an toàn; điều trị đặc hiệu tại bệnh viện
- earlySymptoms: đau rát miệng và họng, đau rát ngực và bụng, chảy nước bọt, khó nuốt, khàn tiếng
- severeSymptoms: nôn, xuất huyết tiêu hóa, ho, thở rít, khó thở, bỏng da, phồng rộp, loét, tổn thương giác mạc
- firstAid: Cởi bỏ ngay quần áo nhiễm và rửa da bằng nhiều nước sạch, Rửa mắt liên tục bằng nước sạch ít nhất 15 phút, Nếu hít phải thì đưa ra nơi thoáng khí và gọi 115, Nếu nuốt phải thì KHÔNG gây nôn và KHÔNG dùng acid để trung hòa, Không tự rửa dạ dày và không cho uống thêm bất kỳ chất nào, Đưa ngay cơ sở y tế để bảo vệ đường thở và đánh giá tổn thương thực quản dạ dày
- avoid: Gây nôn, Dùng acid hoặc giấm chanh để trung hòa, Tự rửa dạ dày, Cho uống nước khi đang nôn nhiều hoặc lơ mơ, Nằm ngửa khi đang chảy nước bọt nhiều

### Kiến lửa đốt
- id: kien-lua-dot
- aliases: kiến lửa, fire ant, kiến lửa đỏ, Solenopsis
- description: Kiến lửa thường đốt nhiều lần khi tổ bị động chạm. Nọc gây đau rát, sẩn phù và mụn mủ tại chỗ; một số trường hợp có phản ứng dị ứng toàn thân hoặc phản vệ.
- routes: da, tiem
- severity: nang
- source: CDC — Insects and Scorpions at Work — https://www.cdc.gov/niosh/outdoor-workers/about/insects-and-scorpions.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: đau rát đột ngột, đỏ da, sưng, ngứa, nổi sẩn hoặc mụn nước/mụn mủ nhỏ tại vị trí đốt
- severeSymptoms: mề đay lan rộng, phù môi hoặc lưỡi, khàn tiếng, khó thở, khò khè, nôn đau bụng, chóng mặt, tụt huyết áp, ngất
- firstAid: Rời khỏi khu vực có kiến và tránh bị đốt thêm, Phủi kiến khỏi da và rửa vùng đốt bằng xà phòng cùng nước sạch, Chườm mát bọc khăn để giảm đau và sưng, Không gãi hoặc làm vỡ mụn mủ, Theo dõi dấu hiệu dị ứng toàn thân, Gọi 115 ngay nếu khó thở phù lưỡi họng choáng hoặc ngất, Nếu người bệnh có bút adrenalin đã được kê thì sử dụng theo kế hoạch cấp cứu đã được hướng dẫn và vẫn gọi cấp cứu
- avoid: Đắp hóa chất hoặc lá không rõ nguồn gốc, Chọc vỡ mụn mủ, Bóp hoặc cào xát vùng đốt, Trì hoãn cấp cứu khi có dấu hiệu phản vệ

### Viêm da tiếp xúc do kiến ba khoang
- id: kien-ba-khoang
- aliases: kiến ba khoang, Paederus, rove beetle, viêm da Paederus
- description: Dịch cơ thể kiến ba khoang chứa pederin gây viêm da tiếp xúc kích ứng/độc tế bào. Tổn thương thường xuất hiện sau khi nghiền hoặc chà xát côn trùng lên da; không phải do kiến đốt hay truyền nọc qua vết cắn.
- routes: da, mat
- severity: nang
- source: DermNet — Paederus dermatitis — https://dermnetnz.org/topics/paederus-dermatitis — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: nóng rát, đỏ da, dát hoặc mảng đỏ thành vệt, mụn nước hoặc mụn mủ nhỏ, tổn thương có thể thành hai dải đối xứng ở vùng da tiếp xúc
- severeSymptoms: phỏng rộp rộng, đau nhiều, tổn thương vùng mặt hoặc sinh dục, sưng đau mắt, đỏ mắt, chảy nước mắt, nhìn mờ hoặc tổn thương giác mạc
- firstAid: Không dùng tay đập hoặc nghiền côn trùng trên da, Nếu vừa tiếp xúc thì rửa vùng da bằng nhiều nước và xà phòng, Thay và giặt riêng quần áo có thể dính dịch côn trùng, Không dụi mắt nếu nghi tay đã tiếp xúc dịch côn trùng, Nếu dính mắt thì rửa liên tục bằng nước sạch hoặc NaCl 0.9% và đến cơ sở y tế, Khám y tế nếu phỏng rộp nhiều đau tăng hoặc tổn thương ở mắt
- avoid: Chà xát hoặc gãi vùng da tổn thương, Nghiền côn trùng bằng tay trần, Tự bôi hóa chất tẩy rửa hoặc thuốc không rõ thành phần, Tự chọc vỡ bóng nước

### Nhện cắn
- id: nhen-can
- aliases: nhện độc, spider bite, nhện góa phụ, nhện ẩn sĩ
- description: Đa số vết nhện cắn chỉ gây phản ứng tại chỗ; một số loài có nọc gây đau cơ, co cứng cơ, triệu chứng thần kinh hoặc hoại tử da. Nhận diện loài thường không chắc chắn, không dựa riêng vào hình dạng vết thương để kết luận.
- routes: da, tiem
- severity: nang
- source: CDC — Venomous Spiders at Work — https://www.cdc.gov/niosh/outdoor-workers/about/venomous-spiders.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ; thuốc giải nọc nhện chỉ dùng trong ca nặng tại cơ sở có sẵn
- earlySymptoms: đau hoặc châm chích tại chỗ, đỏ, sưng, ngứa, đôi khi có hai dấu chấm nhỏ
- severeSymptoms: đau cơ lan tỏa hoặc co thắt cơ, vã mồ hôi, đau bụng, buồn nôn nôn, tăng huyết áp, đau ngực, khó thở, sốt, vùng da phồng rộp hoặc hoại tử tiến triển, rối loạn ý thức
- firstAid: Rời khỏi nơi có nhện và giữ người bệnh bình tĩnh, Rửa nhẹ vùng cắn bằng xà phòng và nước, Tháo nhẫn hoặc vật bó chặt gần vùng sưng, Có thể chườm mát bọc khăn từng đợt ngắn, Giữ lại ảnh con nhện chụp từ khoảng cách an toàn nếu có, Đến cơ sở y tế nếu đau tăng sưng lan hoặc có triệu chứng toàn thân, Gọi 115 nếu khó thở đau ngực co giật hoặc rối loạn ý thức
- avoid: Rạch vết cắn hoặc hút nọc, Garô chi, Đắp lá hoặc hóa chất, Chườm đá trực tiếp kéo dài, Cố bắt nhện bằng tay

### Bò cạp đốt
- id: bo-cap-dot
- aliases: bò cạp, bọ cạp, scorpion sting, nọc bò cạp
- description: Nọc bò cạp tác động lên kênh ion thần kinh. Đa số gây đau và dị cảm tại chỗ; một số loài hoặc trường hợp, nhất là trẻ nhỏ, có thể gây kích thích thần kinh tự chủ, rối loạn tim mạch và suy hô hấp.
- routes: da, tiem
- severity: nguyhip
- source: PMC — Management of scorpion envenoming — systematic review and meta-analysis — https://pmc.ncbi.nlm.nih.gov/articles/PMC5385045/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: đau buốt hoặc bỏng rát tại chỗ, tê ran, dị cảm, sưng nhẹ, vã mồ hôi hoặc bồn chồn
- severeSymptoms: co giật cơ hoặc giật nhãn cầu, tăng tiết nước bọt, nôn, tim nhanh hoặc loạn nhịp, tăng hoặc tụt huyết áp, khó thở, phù phổi, rối loạn ý thức
- firstAid: Đưa người bệnh ra khỏi khu vực có bò cạp, Rửa nhẹ vị trí đốt bằng nước sạch và xà phòng, Giữ chi tương đối bất động và tháo vật bó chặt, Có thể chườm mát bọc khăn để giảm đau, Đưa trẻ em hoặc người có triệu chứng toàn thân đến bệnh viện ngay, Gọi 115 nếu khó thở co giật rối loạn ý thức hoặc bất thường tuần hoàn, Chụp ảnh con vật từ xa nếu an toàn
- avoid: Rạch hoặc hút nọc, Garô, Đốt hoặc chườm nóng vết đốt, Tự tiêm thuốc hoặc tự dùng thuốc giải nọc, Cố bắt bò cạp bằng tay

### Ngộ độc đồng (Cu)
- id: dong-cu
- aliases: copper, Cu, muối đồng, đồng sulfate, phèn xanh
- description: Phơi nhiễm đồng có thể xảy ra khi nuốt muối đồng, tiếp xúc nghề nghiệp hoặc dùng nguồn nước nhiễm đồng. Nuốt lượng lớn muối đồng có thể gây kích ứng tiêu hóa, tan máu và tổn thương gan thận.
- routes: anuong, hohap, da
- severity: nang
- source: ATSDR — Copper — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=206&tid=37 — truy cập 2026-11-13
- antidote: D-penicillamin hoặc DMPS (chất tạo phức kim loại) do bác sĩ chỉ định
- earlySymptoms: vị kim loại trong miệng, buồn nôn, nôn, đau bụng, tiêu chảy, đau đầu
- severeSymptoms: nôn dịch xanh hoặc xanh lam, tan máu, vàng da, thiếu máu, tiểu sẫm màu, suy thận cấp, tổn thương gan, tụt huyết áp, rối loạn ý thức
- firstAid: Ngừng phơi nhiễm và đưa người bệnh khỏi nguồn hóa chất, Nếu dính da thì cởi bỏ quần áo nhiễm và rửa bằng nhiều nước, Nếu dính mắt thì rửa liên tục bằng nước sạch hoặc NaCl 0.9%, Không gây nôn khi nuốt phải, Gọi 115 hoặc đến cơ sở y tế ngay nếu nuốt muối đồng hoặc có triệu chứng, Mang theo nhãn hóa chất hoặc ảnh bao bì, Việc xét nghiệm và điều trị thải kim loại do bác sĩ hoặc chuyên gia chống độc quyết định
- avoid: Tự gây nôn, Tự dùng thuốc tạo phức/chelat, Tự trung hòa hóa chất, Cho uống sữa hoặc chất dân gian để giải độc

### Ngộ độc kẽm (Zn)
- id: kem-zn
- aliases: zinc, Zn, muối kẽm, zinc sulfate, zinc chloride, khói oxit kẽm
- description: Ngộ độc kẽm cấp thường do nuốt lượng lớn muối kẽm hoặc hít khói oxit kẽm khi hàn mạ kim loại. Khói oxit kẽm có thể gây sốt khói kim loại; nuốt muối kẽm gây kích ứng tiêu hóa và trường hợp nặng có thể gây tổn thương toàn thân.
- routes: anuong, hohap, da
- severity: nang
- source: ATSDR — Zinc — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=302&tid=54 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, vị kim loại, ho, sốt, rét run, đau cơ sau phơi nhiễm khói
- severeSymptoms: nôn tiêu chảy dữ dội, mất nước, tụt huyết áp, khó thở, tổn thương phổi, rối loạn ý thức, tổn thương tụy hoặc thận trong trường hợp nặng
- firstAid: Đưa người hít khói ra nơi thoáng khí nếu bảo đảm an toàn, Cởi bỏ quần áo nhiễm và rửa da bằng nước, Rửa mắt liên tục nếu bị bắn hóa chất, Không gây nôn, Gọi 115 hoặc đưa đến cơ sở y tế khi nuốt lượng lớn hoặc có khó thở nôn nhiều hay rối loạn ý thức, Cung cấp tên hợp chất và đường phơi nhiễm cho nhân viên y tế
- avoid: Tự gây nôn, Tự dùng thuốc chelat, Tiếp tục làm việc trong vùng có khói kim loại, Coi sốt sau hàn mạ là cảm cúm thông thường mà không khai báo phơi nhiễm

### Crom hóa trị sáu (Cr VI)
- id: crom-hexavalent
- aliases: chromium VI, Cr(VI), crom hexavalent, chromate, dichromate, cromat
- description: Hợp chất crom hóa trị sáu có trong một số quy trình mạ, hàn thép không gỉ, sản xuất pigment và xử lý kim loại. Có thể gây bỏng/kích ứng da mắt, tổn thương đường hô hấp và độc tính toàn thân; phơi nhiễm nghề nghiệp kéo dài làm tăng nguy cơ ung thư phổi.
- routes: hohap, da, mat, anuong
- severity: nguyhip
- source: ATSDR — Chromium — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=62&tid=17 — truy cập 2026-11-13OSHA — Hexavalent Chromium — Overview — https://www.osha.gov/hexavalent-chromium — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: kích ứng mũi họng, ho, khó thở, đau rát da, viêm loét da, đỏ mắt, đau mắt, buồn nôn hoặc đau bụng nếu nuốt phải
- severeSymptoms: co thắt phế quản, phù phổi, bỏng hóa chất, loét vách ngăn mũi, tổn thương thận hoặc gan, sốc, rối loạn ý thức
- firstAid: Bảo đảm an toàn người cứu và tránh tiếp xúc thứ cấp, Đưa người hít phải bụi/khói ra nơi thoáng khí, Cởi bỏ quần áo nhiễm bẩn và rửa da bằng nhiều nước, Rửa mắt liên tục bằng nước sạch hoặc NaCl 0.9% và chuyển khám mắt, Không gây nôn nếu nuốt phải, Gọi 115 hoặc chuyển viện khẩn nếu khó thở bỏng rộng hoặc triệu chứng toàn thân, Khai báo rõ phơi nhiễm Cr(VI) và mang nhãn hóa chất nếu an toàn
- avoid: Quét khô hoặc thổi bụi crom, Chạm tay trần vào hóa chất, Tự trung hòa acid/kiềm, Tự dùng thuốc giải độc hoặc thuốc chelat, Tự gây nôn hoặc móc họng

### Ngộ độc nhôm (Al)
- id: nhom-al
- aliases: aluminium, aluminum, Al, muối nhôm, phosphua nhôm
- description: Độc tính phụ thuộc hợp chất và đường phơi nhiễm. Muối nhôm có thể gây kích ứng tiêu hóa; phơi nhiễm nghề nghiệp hoặc tích lũy ở người suy thận có thể liên quan độc tính thần kinh, xương và thiếu máu. Phosphua nhôm là độc chất riêng đã có mục trong nhóm thuốc BVTV và diệt chuột.
- routes: anuong, hohap, da
- severity: nang
- source: ATSDR — Aluminum — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=191&tid=34 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, táo bón hoặc tiêu chảy tùy hợp chất, mệt mỏi
- severeSymptoms: lú lẫn, co giật, bệnh lý thần kinh, thiếu máu, đau xương hoặc bệnh xương do tích lũy kéo dài, suy thận hoặc rối loạn đa cơ quan
- firstAid: Xác định tên hợp chất nhôm và đường phơi nhiễm, Ngừng phơi nhiễm và đưa khỏi khu vực bụi/khói nếu an toàn, Rửa da hoặc mắt bằng nhiều nước khi tiếp xúc, Không gây nôn, Đến cơ sở y tế nếu nuốt lượng lớn hoặc có triệu chứng, Người bệnh suy thận hoặc phơi nhiễm kéo dài cần được bác sĩ đánh giá riêng, Không nhầm muối nhôm thông thường với phosphua nhôm
- avoid: Tự dùng thuốc chelat, Tự gây nôn, Tự xử trí phosphua nhôm như ngộ độc nhôm thông thường, Tiếp tục phơi nhiễm nghề nghiệp không bảo hộ

### Ngộ độc thiếc (Sn)
- id: thiec-sn
- aliases: tin, Sn, muối thiếc, organotin, thiếc hữu cơ
- description: Độc tính thay đổi đáng kể theo dạng thiếc vô cơ hay hữu cơ. Muối thiếc vô cơ thường gây kích ứng tiêu hóa; một số hợp chất thiếc hữu cơ có thể gây độc thần kinh, gan và da.
- routes: anuong, hohap, da
- severity: nang
- source: ATSDR — Tin and Compounds — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=543&tid=98 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, kích ứng da hoặc mắt
- severeSymptoms: đau đầu, chóng mặt, lú lẫn, co giật, yếu cơ, tổn thương gan, rối loạn ý thức hoặc suy hô hấp trong phơi nhiễm nặng
- firstAid: Ngừng phơi nhiễm và đưa người bệnh ra khỏi nguồn hóa chất, Rửa da và mắt bằng nhiều nước nếu bị tiếp xúc, Không gây nôn, Gọi 115 hoặc đến cơ sở y tế nếu nuốt phải hóa chất công nghiệp hoặc có triệu chứng thần kinh, Mang nhãn sản phẩm để xác định dạng thiếc, Điều trị và đánh giá độc tính phụ thuộc chính xác hợp chất
- avoid: Tự gây nôn, Tự dùng thuốc chelat, Cho rằng mọi hợp chất thiếc có độc tính giống nhau, Tiếp tục tiếp xúc với hóa chất không rõ thành phần

### Ngộ độc thallium (Tl)
- id: thallium-tl
- aliases: thallium, Tl, tali, muối thallium
- description: Kim loại nặng rất độc, có thể hấp thu qua tiêu hóa, hô hấp hoặc da. Thallium phân bố rộng và gây độc thần kinh, tiêu hóa, tim mạch; rụng tóc có thể xuất hiện muộn.
- routes: anuong, hohap, da
- severity: nguyhip
- source: ATSDR — Thallium — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=309&tid=49 — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Thallium Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK513240/ — truy cập 2026-11-13
- antidote: Phổ xanh Berlin (Prussian blue) uống 250 mg/kg/ngày chia 2 đến 4 lần — thuốc giải chọn lọc do bác sĩ chỉ định
- earlySymptoms: đau bụng, buồn nôn, nôn, tiêu chảy hoặc táo bón, đau rát đầu chi, dị cảm, đau cơ, mệt mỏi
- severeSymptoms: bệnh lý thần kinh ngoại biên đau dữ dội, yếu liệt, rối loạn ý thức, co giật, loạn nhịp, suy đa cơ quan, rụng tóc muộn
- firstAid: Gọi 115 hoặc chuyển viện khẩn khi nghi phơi nhiễm, Ngừng tiếp xúc và bảo vệ người sơ cứu khỏi bụi hoặc chất nhiễm, Cởi bỏ quần áo nhiễm và rửa da bằng nước cùng xà phòng, Không gây nôn và không tự cho than hoạt, Giữ lại bao bì hoặc mẫu nghi nhiễm trong điều kiện an toàn, Báo rõ nghi thallium để cơ sở y tế liên hệ chuyên gia chống độc và xét nghiệm chuyên biệt
- avoid: Chờ rụng tóc mới đi viện, Tự dùng thuốc giải độc hoặc thuốc chelat, Chạm trực tiếp vào bột/chất nghi nhiễm, Tự thu gom chất độc không có bảo hộ, Tự gây nôn hoặc móc họng

### Ngộ độc antimon (Sb)
- id: antimon-sb
- aliases: antimony, Sb, stibium, hợp chất antimon
- description: Antimon và hợp chất của nó có thể gây kích ứng da, mắt và đường hô hấp; nuốt phải lượng lớn có thể gây triệu chứng tiêu hóa, tim mạch và tổn thương gan thận. Độc tính phụ thuộc dạng hóa học.
- routes: anuong, hohap, da, mat
- severity: nang
- source: ATSDR — Antimony — Toxicological Profile — https://wwwn.cdc.gov/TSP/ToxProfiles/ToxProfiles.aspx?id=332&tid=58 — truy cập 2026-11-13
- antidote: Dimercaprol (BAL) tiêm bắp hoặc DMPS do bác sĩ chỉ định
- earlySymptoms: kích ứng mắt mũi họng, ho, đau đầu, buồn nôn, nôn, đau bụng, tiêu chảy
- severeSymptoms: khó thở, viêm phổi, rối loạn nhịp tim, tụt huyết áp, tổn thương gan thận, rối loạn ý thức
- firstAid: Đưa người bệnh khỏi vùng phơi nhiễm nếu an toàn, Cởi bỏ quần áo nhiễm và rửa da bằng nước, Rửa mắt liên tục nếu bị bắn hóa chất, Không gây nôn, Gọi 115 hoặc đến cơ sở y tế khi nuốt phải hợp chất antimon hoặc có triệu chứng toàn thân, Mang nhãn hóa chất để xác định dạng hợp chất
- avoid: Tự gây nôn, Tự dùng thuốc chelat, Quét hoặc thổi bụi hóa chất, Tự trung hòa hóa chất

## Thực phẩm & đồ uống

### Ngộ độc cá biển
- id: ngo-doc-ca-bien
- aliases: ngộ độc cá biển, ngộ độc do ăn cá biển, ngộ độc độc tố biển, ciguatera, ngộ độc histamine ở cá, ngộ độc cá nóc
- description: Tình trạng ngộ độc sau khi ăn cá biển có chứa độc tố tự nhiên hoặc histamine hình thành do bảo quản không đúng cách. Các thể quan trọng gồm ngộ độc ciguatoxin, ngộ độc histamine (scombroid) và ngộ độc tetrodotoxin. Biểu hiện có thể từ rối loạn tiêu hóa, dị ứng giả đến rối loạn thần kinh, tim mạch và suy hô hấp.
- routes: anuong
- severity: nguyhip
- source: CDC — Food Poisoning from Marine Toxins — CDC Yellow Book — https://www.cdc.gov/yellow-book/hcp/environmental-hazards-risks/food-poisoning-from-marine-toxins.html — truy cập 2026-11-13US FDA — Fish and Fishery Products — Hazards and Controls Guidance — https://www.fda.gov/food/seafood-guidance-documents-regulatory-information/fish-and-fishery-products-hazards-and-controls — truy cập 2026-11-13PMC — Marine Biotoxins in Crustaceans and Fish — A Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC12737650/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — mannitol tĩnh mạch cho triệu chứng thần kinh
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau quặn bụng, tê và châm chích quanh miệng, đắng hoặc kim loại trong miệng, nổi mề đay, nóng bừng đầu mặt, nhức đầu, tim đập nhanh
- severeSymptoms: đảo ngược cảm giác nóng-lạnh, đau cơ và khớp, chóng mặt, nhịp tim chậm, tụt huyết áp, lú lẫn, liệt cơ hô hấp, ngừng thở
- firstAid: Ngừng ăn ngay cá nghi ngờ và không cho người khác tiếp tục sử dụng, Gọi 115 hoặc đưa người bệnh đến cơ sở cấp cứu ngay khi có triệu chứng sau ăn cá biển nghi nhiễm độc, Đặc biệt cấp cứu ngay nếu tê quanh miệng hoặc tay chân yếu cơ khó nuốt khó nói khó thở chóng mặt nhiều ngất hoặc hồi hộp bất thường, Nếu người bệnh khó thở hoặc rối loạn ý thức đặt ở tư thế an toàn và theo dõi hô hấp trong khi chờ cấp cứu, Nếu nôn hoặc tiêu chảy giữ người bệnh tránh sặc và theo dõi dấu hiệu mất nước, Chỉ cho uống từng ngụm nước khi người bệnh tỉnh táo hoàn toàn và nuốt bình thường, Giữ lại thông tin về loại cá thời điểm ăn cách chế biến và thời điểm xuất hiện triệu chứng, không nếm lại thức ăn nghi ngờ, Nếu nhiều người cùng ăn và cùng xuất hiện triệu chứng cần thông báo cho nhân viên y tế, Chuyển đến bệnh viện để theo dõi hô hấp tim mạch thần kinh và điều trị hỗ trợ theo nguyên nhân, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc thuốc giải độc, Tự ý dùng thuốc chống dị ứng để thay thế việc đi cấp cứu, Cho người lơ mơ hoặc khó nuốt ăn uống, Tiếp tục ăn phần cá còn lại, Chủ quan vì cá đã được nấu chín hoặc có mùi vị bình thường

### Lá đỗ quyên (Rhododendron spp.)
- id: ngo-doc-la-do-quyen
- aliases: ngộ độc lá đỗ quyên, ngộ độc cây đỗ quyên, ngộ độc Rhododendron, azalea poisoning, grayanotoxin poisoning
- description: Đỗ quyên thuộc chi Rhododendron, họ Ericaceae. Nhiều loài có chứa grayanotoxin trong lá, hoa, mật hoa và các bộ phận khác. Khi ăn phải, độc tố ảnh hưởng đến hoạt động của kênh natri ở tế bào thần kinh, cơ và cơ tim, có thể gây rối loạn tiêu hóa, thần kinh, nhịp tim và huyết áp.
- routes: anuong, da, mat
- severity: nguyhip
- source: PMC — Conservative management of mad honey poisoning presenting with bradycardia: a case report — https://pmc.ncbi.nlm.nih.gov/articles/PMC13371597/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — truyền dịch và atropin cho nhịp tim chậm có triệu chứng
- earlySymptoms: buồn nôn, nôn, tiêu chảy, tê và bỏng rát miệng, chóng mặt, yếu cơ, vã mồ hôi
- severeSymptoms: nhịp tim chậm và block nhĩ thất, tụt huyết áp, lừ đừ, co giật, ngừng tim
- firstAid: Ngừng tiếp xúc với cây và đưa người bị phơi nhiễm đến nơi an toàn, Nếu vừa nhai hoặc nuốt lá thì nhổ bỏ phần còn trong miệng nếu thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Gọi 115 hoặc đến cơ sở y tế ngay khi đã nuốt lá — không chờ xuất hiện triệu chứng, Nếu dính nhựa hoặc dịch cây lên da thì rửa kỹ bằng nước sạch và xà phòng, Nếu dính vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch và đi khám, Không tự gây nôn, không tự rửa dạ dày và không tự cho uống than hoạt, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Theo dõi tri giác và nhịp thở trong khi chờ hỗ trợ y tế, Giữ ảnh cây hoặc mẫu lá được chụp từ khoảng cách an toàn để hỗ trợ nhận diện, Tại bệnh viện đánh giá ABC, theo dõi điện tim, nhịp tim và huyết áp, kiểm tra điện giải và đường huyết khi cần, điều trị hỗ trợ và xử trí rối loạn nhịp tim hoặc tụt huyết áp theo chỉ định chuyên môn
- avoid: Ăn hoặc nhai thử lá đỗ quyên, Pha lá hoặc hoa đỗ quyên làm trà hay thuốc uống, Tự dùng cây làm thuốc, Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc thuốc điều trị tim mạch, Chờ xuất hiện triệu chứng nặng mới đi khám

### Lá ngô đồng cảnh (Jatropha podagrica)
- id: ngo-doc-la-ngo-dong-canh
- aliases: ngộ độc lá ngô đồng cảnh, ngộ độc Jatropha podagrica, ngộ độc dầu lai có củ, ngộ độc cây sen lục bình, ngộ độc nhựa ngô đồng cảnh
- description: Ngô đồng cảnh (Jatropha podagrica) là cây thuộc họ Thầu dầu, thường được trồng làm cảnh. Tài liệu độc chất học ghi nhận lá, nhựa và hạt có thể gây độc. Các thành phần độc được đề cập gồm curcin và phorbol ester. Nuốt phải có thể gây kích ứng đường tiêu hóa; nhựa cây có thể gây viêm da hoặc kích ứng mắt.
- routes: anuong, da, mat
- severity: nang
- source: WHO/IPCS INCHEM — Jatropha podagrica (PIM 647) — https://www.inchem.org/documents/pims/plant/jpoc.htm — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — bù dịch và điện giải tích cực là then chốt
- earlySymptoms: bỏng rát họng, đau bụng dữ dội, buồn nôn, nôn, tiêu chảy nhiều — bắt đầu 15 đến 30 phút sau khi ăn hạt
- severeSymptoms: nôn và tiêu chảy ra máu, mất nước nặng, tụt huyết áp, lú lẫn, ức chế hô hấp, sốc
- firstAid: Ngừng tiếp xúc với cây và đưa người bị phơi nhiễm đến nơi an toàn, Nếu vừa nhai hoặc nuốt lá thì nhổ bỏ phần còn trong miệng nếu thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Liên hệ cơ sở y tế hoặc trung tâm chống độc để được hướng dẫn, gọi 115 nếu có nôn ói nhiều, đau bụng dữ dội, lơ mơ hoặc dấu hiệu bất thường, Nếu nhựa cây dính lên da thì rửa kỹ bằng nước sạch và xà phòng, Nếu nhựa cây bắn vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch và đến cơ sở y tế, Không tự gây nôn, không tự rửa dạ dày và không tự cho uống than hoạt, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Giữ ảnh cây để hỗ trợ nhận diện, Tại bệnh viện đánh giá tình trạng hô hấp và tuần hoàn, theo dõi triệu chứng tiêu hóa, đánh giá mất nước và điện giải, điều trị hỗ trợ theo biểu hiện lâm sàng
- avoid: Ăn hoặc nhai thử lá ngô đồng cảnh, Dùng lá hoặc nhựa cây làm thuốc uống, Để nhựa cây tiếp xúc với mắt hoặc da, Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc thuốc điều trị, Tự nhận diện cây chỉ dựa vào tên gọi dân gian

### Sứa biển
- id: sua-bien
- aliases: Sứa độc, sứa biển đốt, jellyfish sting, nhiễm độc nọc sứa
- description: Sứa biển có các tế bào châm chứa độc tố trên xúc tu. Khi tiếp xúc với da, tế bào châm có thể phóng thích nọc độc gây đau rát, tổn thương da và các phản ứng toàn thân. Một số loài sứa nhiệt đới có thể gây rối loạn tim mạch, hô hấp và đe dọa tính mạng.
- routes: da, mat
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Cnidaria Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK538170/ — truy cập 2026-11-13PMC — Jellyfish Stings and Their Management: A Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC3640396/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — rửa bằng nước biển, dấm 4-6% 30 giây rồi ngâm nước nóng 42°C trong 20 phút
- earlySymptoms: dạt đỏ da thành đường kẻ, ngứa và bỏng rát tại chỗ, sưng, đau dữ dội, chuột rút cơ
- severeSymptoms: buồn nôn, nôn, tiêu chảy, tụt huyết áp, co thắt phế quản, phù phổi, sốc phản vệ
- firstAid: Đưa nạn nhân ra khỏi nước để tránh tiếp tục tiếp xúc với sứa, gọi 115 nếu có khó thở đau ngực choáng ngất co giật hoặc đau dữ dội, không chạm tay trần vào sứa hoặc xúc tu, rửa vùng bị đốt bằng nước biển để loại bỏ xúc tu còn sót nếu phù hợp, loại bỏ xúc tu nhìn thấy được bằng dụng cụ hoặc phương tiện bảo vệ mà không chà xát da, không dùng nước ngọt để rửa ngay vùng đốt khi chưa loại bỏ xúc tu, với trường hợp không có biểu hiện toàn thân có thể ngâm vùng bị đốt trong nước ấm khoảng 40–45 độ C nếu chịu được và không gây bỏng, chỉ sử dụng giấm khi đã xác định loài sứa và có hướng dẫn phù hợp từ nhân viên cứu hộ hoặc y tế, theo dõi hô hấp tuần hoàn và tri giác, nếu nạn nhân bất tỉnh hoặc ngừng thở bình thường thì gọi cấp cứu và tiến hành hồi sức tim phổi theo hướng dẫn của tổng đài, đưa người bị đốt đến cơ sở y tế khi có triệu chứng nặng hoặc vết đốt lan rộng
- avoid: Chà xát hoặc gãi vùng bị đốt, Dùng tay trần gỡ xúc tu, Rửa ngay bằng nước ngọt khi còn xúc tu trên da, Dùng nước tiểu hoặc cồn hoặc amoniac để xử lý, Tự ý bôi giấm khi chưa xác định loài sứa, Đắp cát hoặc chà khăn lên vùng bị đốt, Băng ép chặt vùng tổn thương, Tự ý sử dụng thuốc hoặc hóa chất để trung hòa nọc độc

### Ngộ độc nấm độc
- id: nam-doc
- aliases: nấm hoang dại, nấm rừng, ngộ độc nấm, ăn nhầm nấm độc
- description: Ăn phải nấm hoang dại không xác định được loài hoặc nhầm nấm độc với nấm ăn. Độc tố nấm gây tổn thương tiêu hóa, gan, thận hoặc hệ thần kinh tùy loài.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK537111 — Mushroom Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK537111/ — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK431052 — Amatoxin Mushroom Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK431052/ — truy cập 2026-11-13
- antidote: Silibinin (silymarin) là thuốc giải chọn lọc — kết hợp N-acetylcystein hoặc benzylpenicillin do bác sĩ chỉ định
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, mất nước, chóng mặt
- severeSymptoms: lú lẫn, kích động, ảo giác, co giật, rối loạn ý thức, men gan tăng, vàng da, rối loạn đông máu, suy gan, tiểu ít, suy thận
- firstAid: Đưa người đã ăn nấm nghi độc đến bệnh viện ngay mà không chờ triệu chứng xuất hiện, Giữ lại ảnh hoặc phần nấm/thức ăn còn lại trong vật chứa riêng và tránh tiếp xúc trực tiếp, Mang phần nấm và thông tin bữa ăn đến cơ sở y tế, Không tự gây nôn và không tự dùng than hoạt hay thuốc giải độc tại nhà, Nếu nhiều người cùng ăn thì tất cả những người đã ăn cần được tư vấn và đánh giá y tế kể cả khi chưa có triệu chứng, Gọi 115 nếu co giật hoặc lơ mơ hoặc khó thở
- avoid: Chờ triệu chứng xuất hiện mới đi viện, Nếm thử nấm để nhận diện, Tự gây nôn, Tự dùng than hoạt tại nhà, Tin vào màu sắc/hình dạng/mùi vị hay việc côn trùng ăn nấm để kết luận nấm an toàn

### Ngộ độc lá ngón
- id: la-ngon
- aliases: cây lá ngón, dây lá ngón, hoàng đằng, ngộ độc lá ngón
- description: Ăn nhầm lá hoặc bộ phận của cây lá ngón do nhầm với rau hay cây thuốc. Cây chứa alkaloid độc tác động lên hệ thần kinh, có thể gây suy hô hấp và rối loạn tuần hoàn — tình trạng cấp cứu nguy hiểm.
- routes: anuong
- severity: nguyhip
- source: PMC5434100 — Gelsemium elegans Poisoning: A Case with 8 Months of Follow-up — https://pmc.ncbi.nlm.nih.gov/articles/PMC5434100/ — truy cập 2026-11-13 | PMC13372272 — Epidemiological and clinical analysis of Gelsemium poisoning in Guangxi — https://pmc.ncbi.nlm.nih.gov/articles/PMC13372272/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, chóng mặt, đau đầu, yếu cơ, mệt lả, rối loạn phối hợp vận động
- severeSymptoms: co giật, rối loạn ý thức, khó thở, liệt cơ hô hấp, tụt huyết áp, rối loạn nhịp tim, suy hô hấp
- firstAid: Gọi 115 hoặc đưa đến khoa cấp cứu ngay kể cả khi người bệnh còn tỉnh, Giữ lại mẫu cây hoặc ảnh cây để hỗ trợ nhận diện nhưng không nếm thử, Nếu người bệnh lơ mơ hoặc co giật hoặc nuốt khó thì không cho bất cứ thứ gì vào miệng, Đặt người bệnh nằm nghiêng nếu còn tự thở và bảo đảm an toàn, Không tự gây nôn và không dùng mẹo dân gian hay tự cho uống thuốc, Theo dõi sát ý thức và hô hấp trong khi chờ cấp cứu
- avoid: Tự gây nôn, Cho ăn uống khi người bệnh lơ mơ hoặc co giật, Dùng mẹo dân gian, Tự cho uống thuốc, Nếm thử lá cây để nhận diện

### Ngộ độc khoai tây mọc mầm hoặc chuyển xanh
- id: khoai-tay-moc-mam
- aliases: khoai tây mọc mầm, khoai tây xanh, ngộ độc solanin, glycoalkaloid
- description: Ăn khoai tây đã mọc mầm hoặc chuyển xanh có chứa glycoalkaloid (solanin) với hàm lượng cao. Mức độ biểu hiện phụ thuộc lượng độc tố ăn vào và tình trạng người bệnh.
- routes: anuong
- severity: nang
- source: EFSA — Risk assessment of glycoalkaloids in feed and food, in particular in potatoes — https://pmc.ncbi.nlm.nih.gov/articles/PMC7417869/ — truy cập 2026-11-13 | Mensinga TT và cs — Potato glycoalkaloids and adverse effects in humans: an ascending dose study — https://pubmed.ncbi.nlm.nih.gov/15649828/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, đau đầu, chóng mặt, mệt mỏi
- severeSymptoms: lú lẫn, yếu cơ, rối loạn thần kinh, rối loạn nhịp tim, suy giảm ý thức
- firstAid: Ngừng ăn và bỏ phần khoai tây nghi ngờ cùng phần đã chế biến từ củ hư hoặc mọc mầm, Liên hệ cơ sở y tế hoặc đến cấp cứu nếu đã ăn và có triệu chứng, Gọi 115 nếu nôn nhiều hoặc lơ mơ hoặc co giật hoặc khó thở, Không tự gây nôn và không tự dùng thuốc cầm tiêu chảy hay thuốc giải độc khi chưa có hướng dẫn, Giữ lại thông tin về thực phẩm và thời điểm ăn để cung cấp cho nhân viên y tế, Theo dõi sát tri giác và nhịp tim trong khi chờ cấp cứu
- avoid: Tiếp tục dùng phần khoai đã chế biến từ củ hư hoặc mọc mầm, Tự gây nôn, Tự dùng thuốc cầm tiêu chảy, Tự dùng thuốc giải độc

### Ngộ độc cyanide từ sắn (khoai mì)
- id: ngo-doc-xyanua-tu-san
- aliases: ngộ độc sắn, ngộ độc khoai mì, ngộ độc cyanide từ sắn, ngộ độc glycoside sinh cyanide, ngộ độc HCN
- description: Ngộ độc cấp do ăn sắn có chứa glycoside sinh cyanide. Khi được giải phóng và chuyển hóa, các hợp chất này tạo thành hydrogen cyanide (HCN), gây cản trở quá trình tế bào sử dụng oxy. Ngộ độc có thể diễn tiến nhanh, ảnh hưởng nghiêm trọng đến hệ thần kinh, tim mạch và hô hấp.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13
- antidote: Hydroxocobalamin (Cyanokit) truyền tĩnh mạch do bác sĩ chỉ định
- earlySymptoms: Cảm giác khó chịu hoặc nóng rát miệng và họng, buồn nôn, nôn, đau bụng, chóng mặt, đau đầu, mệt mỏi, thở nhanh hoặc thở sâu, hồi hộp, tim đập nhanh, tụt huyết áp, lú lẫn, rối loạn ý thức, co giật, hôn mê, suy hô hấp, ngừng tuần hoàn
- firstAid: Ngừng ngay việc ăn sắn và không sử dụng tiếp phần thực phẩm nghi ngờ, Gọi 115 hoặc đưa người bệnh đến cơ sở cấp cứu gần nhất ngay khi nghi ngờ ngộ độc, Không chờ xuất hiện triệu chứng nặng mới đi cấp cứu, Ghi nhận thời điểm ăn sắn — loại sắn — cách chế biến — lượng đã ăn và số người cùng ăn, Giữ lại mẫu thực phẩm hoặc thông tin về nguồn gốc thực phẩm để cung cấp cho nhân viên y tế — không nếm hoặc ngửi mẫu, Theo dõi tri giác và nhịp thở trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Không cho người bệnh bất tỉnh hoặc khó nuốt ăn uống bất cứ thứ gì, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì gọi cấp cứu và tiến hành hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Nhân viên y tế ưu tiên bảo đảm đường thở — hỗ trợ oxy và thông khí — ổn định tuần hoàn, Điều trị thuốc giải độc cyanide như hydroxocobalamin theo chỉ định của bác sĩ, Theo dõi sát tri giác — hô hấp — tuần hoàn và các biến chứng tại cơ sở y tế, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn hoặc móc họng, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt hoặc thuốc giải độc, Không cho người bệnh uống sữa — rượu — nước chanh hoặc các chất khác để giải độc, Không cho người bệnh bất tỉnh hoặc co giật uống bất cứ thứ gì, Không trì hoãn cấp cứu để chờ triệu chứng tự hết, Không tiếp tục ăn phần sắn nghi ngờ còn độc tố, Không tự điều trị tại nhà khi có chóng mặt nhiều — nôn liên tục — lú lẫn — khó thở — co giật hoặc bất tỉnh

### Ngộ độc do tiếp xúc với dầu vỏ hạt điều
- id: ngo-doc-dau-vo-hat-dieu
- aliases: ngộ độc dầu vỏ hạt điều, kích ứng dầu vỏ điều, tiếp xúc dầu vỏ hạt điều, bỏng dầu vỏ điều, CNSL
- description: Dầu vỏ hạt điều (Cashew Nut Shell Liquid — CNSL) chứa các hợp chất phenolic như anacardic acid và cardol, có khả năng gây kích ứng da và mắt. Tiếp xúc trực tiếp có thể gây viêm da tiếp xúc hoặc tổn thương mắt. Đây không phải là ngộ độc cyanide từ nhân hạt điều.
- routes: da, mat, anuong, hohap
- severity: nang
- source: PubChem — Anacardic Acid — https://pubchem.ncbi.nlm.nih.gov/compound/Anacardic-acid — truy cập 2026-11-13PubChem — Urushiol — https://pubchem.ncbi.nlm.nih.gov/compound/Urushiol — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Da đỏ, nóng rát, đau, ngứa, viêm da tiếp xúc, phồng rộp hoặc tổn thương da, đau mắt, đỏ mắt, chảy nước mắt, nhìn mờ khi dầu bắn vào mắt, buồn nôn, nôn, đau bụng khi nuốt phải, ho hoặc khó thở nếu có kích ứng đường hô hấp
- firstAid: Ngừng ngay việc tiếp xúc với dầu vỏ hạt điều, Đưa người bị nạn ra khỏi khu vực phơi nhiễm nếu bảo đảm an toàn, Người sơ cứu sử dụng găng tay và phương tiện bảo hộ phù hợp, Nếu dính vào da thì cởi bỏ quần áo hoặc vật dụng nhiễm dầu và rửa vùng da bằng nhiều nước sạch và xà phòng, Nếu bắn vào mắt thì rửa mắt liên tục bằng nước sạch hoặc nước muối sinh lý trong ít nhất 15 đến 20 phút và đến cơ sở y tế để kiểm tra, Nếu nuốt phải thì súc miệng nhẹ nhàng nếu người bệnh tỉnh và có thể thực hiện an toàn, Gọi 115 hoặc đưa đến cơ sở y tế ngay nếu đau nhiều — tổn thương mắt — phồng rộp diện rộng — nôn nhiều — khó thở hoặc rối loạn ý thức, Giữ lại nhãn sản phẩm hoặc thông tin về loại dầu để cung cấp cho nhân viên y tế, Nhân viên y tế đánh giá tổn thương và điều trị hỗ trợ theo mức độ phơi nhiễm, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không dùng tay trần tiếp xúc với dầu vỏ điều, Không chà xát vùng da hoặc mắt bị dính dầu, Không tự ý bôi hóa chất hoặc dung môi để tẩy dầu trên da, Không dùng giấm hoặc chất kiềm để trung hòa, Không tự gây nôn khi nuốt phải, Không tự cho uống sữa hoặc dầu ăn để giải độc, Không trì hoãn khám mắt khi dầu bắn vào mắt

### Cây cần nước (chưa xác định loài)
- id: can-nuoc-chua-xac-dinh
- aliases: ngộ độc cây cần nước, ngộ độc rau cần nước, ngộ độc Oenanthe, water dropwort poisoning
- description: Tên cần nước có thể chỉ rau cần nước Oenanthe javanica, một loài được sử dụng làm thực phẩm, hoặc bị nhầm với các loài Oenanthe độc như Oenanthe crocata. Một số loài Oenanthe độc chứa oenanthotoxin, tác động lên hệ thần kinh trung ương và có thể gây co giật nghiêm trọng. Không thể xác định độc tính chỉ dựa vào tên dân gian.
- routes: anuong
- severity: nguyhip
- source: PubChem — Cicutoxin — https://pubchem.ncbi.nlm.nih.gov/compound/Cicutoxin — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — benzodiazepin kiểm soát co giật, thông khí và hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau thượng vị, vã mồ hôi, đỏ bừng, chóng mặt — xuất hiện sau 15 phút
- severeSymptoms: co giật toàn thân dữ dội kéo dài, giãn đồng tử, tím tái, tiêu cơ vân và suy thận cấp, suy hô hấp, rối loạn nhịp tim, ngừng thở
- firstAid: Ngừng ăn ngay nếu nghi ngờ cây cần nước không rõ loài hoặc bị nhầm cây, Không tiếp tục nếm hoặc sử dụng phần cây còn lại, Gọi 115 ngay nếu đã ăn cây nghi thuộc loài độc hoặc xuất hiện nôn ói, kích động, co giật, lơ mơ hay khó thở, Không tự gây nôn và không tự cho uống than hoạt, Không cho người bệnh ăn uống nếu rối loạn tri giác hoặc co giật, Dọn vật cứng xung quanh để hạn chế chấn thương khi người bệnh co giật nhưng không ghì giữ cơ thể, Theo dõi hô hấp và tri giác trong khi chờ cấp cứu, Giữ ảnh cây hoặc mẫu còn lại trong vật chứa an toàn để hỗ trợ nhận diện — không tiếp tục cầm nắm hoặc nếm thử, Tại bệnh viện đánh giá ABC, kiểm soát co giật và bảo vệ đường thở, theo dõi tim mạch, chức năng thận và biến chứng tiêu cơ vân, điều trị hỗ trợ tích cực theo chỉ định chuyên môn
- avoid: Ăn cây cần nước mọc hoang khi chưa xác định chính xác loài, Nhận diện cây chỉ dựa vào tên gọi hoặc hình dáng lá, Nhầm rau cần nước với các loài Oenanthe độc, Tự gây nôn, Tự cho thuốc chống co giật hoặc thuốc an thần, Chờ hết co giật mới đi cấp cứu

### Hoa loa kèn (Lilium spp.)
- id: ngo-doc-hoa-loa-ken
- aliases: ngộ độc hoa loa kèn, ngộ độc Lilium, ngộ độc lily, Lilium poisoning
- description: Hoa loa kèn thường thuộc chi Lilium, họ Liliaceae. Dữ liệu về ngộ độc cấp ở người sau khi ăn Lilium còn hạn chế và chưa đủ để khẳng định một hội chứng độc đặc hiệu ở người. Một số loài lily gây độc thận nghiêm trọng ở mèo, nhưng không được suy rộng độc tính này sang người. Cần phân biệt hoa loa kèn thật với lan chuông (Convallaria majalis), loa kèn hòa bình (Spathiphyllum) và các cây khác có tên lily.
- routes: anuong, da, mat
- severity: nhe
- source: PubMed — Lily toxicity in the cat — https://pubmed.ncbi.nlm.nih.gov/21147474/ — truy cập 2026-11-13PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ, truyền dịch sớm
- earlySymptoms: kích ứng và bỏng nhẹ ở miệng, buồn nôn, nôn nhẹ ở người, ở mèo: nôn, chán ăn, uể oải
- severeSymptoms: ở mèo: suy thận cấp vô niệu 12-72 giờ sau khi ăn, co giật do ure máu cao, người hiếm khi nặng
- firstAid: Ngừng ăn hoặc tiếp xúc với cây không rõ loài, Nếu vừa nhai hoặc nuốt cây thì nhổ bỏ phần còn trong miệng và súc miệng bằng nước sạch rồi nhổ bỏ, Rửa da bằng nước sạch nếu có kích ứng do tiếp xúc, Nếu dính vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch, Không tự gây nôn và không tự dùng than hoạt, Liên hệ cơ sở y tế hoặc trung tâm chống độc nếu đã nuốt cây không rõ loài hoặc xuất hiện triệu chứng, Gọi 115 nếu khó thở, sưng họng, ngất hoặc rối loạn tri giác, Giữ ảnh hoa và lá để xác định đúng loài, Tại bệnh viện đánh giá triệu chứng và điều trị hỗ trợ theo biểu hiện lâm sàng
- avoid: Ăn hoa hoặc lá cây cảnh không xác định, Nhầm hoa loa kèn với lan chuông hoặc cây có độc tính tim, Tự kết luận mức độ an toàn dựa trên thông tin độc tính ở chó mèo, Tự gây nôn, Tự dùng thuốc giải độc

### Xương rồng bát tiên (Euphorbia milii)
- id: ngo-doc-xuong-rong-bat-tien
- aliases: ngộ độc xương rồng bát tiên, ngộ độc hoa bát tiên, ngộ độc Euphorbia milii, crown of thorns poisoning
- description: Xương rồng bát tiên (Euphorbia milii) thuộc họ Thầu dầu (Euphorbiaceae), có thân nhiều gai và nhựa trắng. Nhựa cây chứa các chất gây kích ứng như milliamines và các diterpene ester. Tiếp xúc với da có thể gây viêm da, phồng rộp; tiếp xúc mắt có thể gây viêm kết mạc, tổn thương giác mạc và giảm thị lực tạm thời. Nuốt phải có thể gây kích ứng miệng và đường tiêu hóa.
- routes: da, mat, anuong
- severity: nang
- source: PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — rửa nước sạch ngay và súc miệng liên tục
- earlySymptoms: bỏng rát và sưng môi miệng, chảy nhiều nước bọt, đỏ da, phỏng nước nơi dính nhựa mủ
- severeSymptoms: sưng lưỡi và họng gây nghẹt thở — hiếm khi, nôn ra máu, tổn thương giác mạc nếu dính mắt
- firstAid: Ngừng tiếp xúc với cây và nhựa cây ngay, Không chạm tay trần vào nhựa cây, Nếu nhựa dính lên da thì rửa kỹ bằng nước sạch và xà phòng, Nếu nhựa bắn vào mắt thì rửa liên tục bằng nhiều nước sạch ít nhất 15 phút và đi khám mắt khẩn cấp, Nếu vừa nuốt nhựa hoặc bộ phận cây thì nhổ bỏ phần còn trong miệng và súc miệng bằng nước sạch rồi nhổ bỏ, Không tự gây nôn và không tự cho uống than hoạt, Không dụi mắt hoặc bôi hóa chất lên vùng da tiếp xúc, Gọi 115 nếu sưng miệng họng, khó thở, rối loạn tri giác hoặc có biểu hiện nặng, Giữ ảnh cây để hỗ trợ nhận diện, Tại bệnh viện đánh giá tổn thương mắt và giác mạc, kiểm tra da và niêm mạc, điều trị hỗ trợ theo mức độ tổn thương
- avoid: Để nhựa cây tiếp xúc với mắt hoặc niêm mạc, Chạm tay vào mắt sau khi cắt tỉa cây, Ăn hoặc nhai thử lá và thân cây, Tự bôi thuốc hoặc hóa chất lên mắt, Trì hoãn khám mắt sau khi nhựa cây bắn vào mắt, Tự gây nôn hoặc móc họng

### Lục bình (Eichhornia crassipes)
- id: ngo-doc-luc-binh
- aliases: ngộ độc lục bình, ngộ độc bèo tây, ngộ độc Eichhornia crassipes, water hyacinth exposure
- description: Lục bình (Eichhornia crassipes), còn gọi là bèo tây, là thực vật thủy sinh thuộc họ Pontederiaceae. Chưa có đủ bằng chứng cho thấy bản thân cây gây hội chứng ngộ độc cấp đặc hiệu ở người khi tiếp xúc thông thường. Tuy nhiên, cây sinh trưởng trong nguồn nước ô nhiễm có thể tích lũy kim loại nặng và các chất ô nhiễm; nguy cơ sức khỏe phụ thuộc môi trường nước và chất ô nhiễm đi kèm.
- routes: anuong, da
- severity: nhe
- source: PubMed — Evaluation of acute toxicity potential of water hyacinth leaves — https://pubmed.ncbi.nlm.nih.gov/22933551/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — rửa sạch và điều trị hỗ trợ
- earlySymptoms: kích ứng và ngứa da khi tiếp xúc nhựa cây, ho và hắt hơi khi tiếp xúc bụiphấn, buồn nôn nhẹ nếu ăn phải
- severeSymptoms: hiếm khi nặng — phần lớn chỉ kích ứng da và đường tiêu hóa nhẹ
- firstAid: Ngừng sử dụng hoặc ăn cây thu hái từ nguồn nước không rõ chất lượng, Nếu ăn phải cây từ khu vực nghi ô nhiễm thì liên hệ cơ sở y tế để được đánh giá, Nếu có biểu hiện nôn ói, đau bụng hoặc tiêu chảy kéo dài thì đi khám, Nếu nhựa hoặc nước ô nhiễm dính lên da thì rửa bằng nước sạch và xà phòng, Nếu dính vào mắt thì rửa nhẹ nhàng bằng nước sạch, Không tự gây nôn và không tự dùng thuốc giải độc, Giữ thông tin về địa điểm thu hái và nguồn nước để hỗ trợ đánh giá nguy cơ, Tại bệnh viện đánh giá triệu chứng và cân nhắc xét nghiệm độc chất hoặc kim loại nặng khi có căn cứ phơi nhiễm
- avoid: Ăn lục bình thu hái từ kênh rạch hoặc nguồn nước ô nhiễm, Dùng cây lục bình làm thực phẩm khi chưa xác định nguồn gốc và điều kiện an toàn, Cho rằng cây thủy sinh tự nhiên luôn an toàn, Tự dùng thuốc thải độc hoặc thuốc giải độc khi chưa có chỉ định, Tự gây nôn hoặc móc họng

### Lan chuông (Convallaria majalis)
- id: ngo-doc-lan-chuong
- aliases: ngộ độc lan chuông, ngộ độc hoa linh lan, ngộ độc Convallaria majalis, lily of the valley poisoning, convallatoxin poisoning
- description: Lan chuông (Convallaria majalis) thuộc họ Asparagaceae. Toàn cây, gồm lá, hoa, quả và rễ, chứa các glycoside tim như convallatoxin, convallamarin và convallarin. Các chất này ảnh hưởng đến bơm natri-kali của tế bào cơ tim, có thể gây rối loạn dẫn truyền và nhịp tim. Đây là cây có nguy cơ ngộ độc tim mạch nghiêm trọng khi ăn phải.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Cardiac Glycoside and Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459165/ — truy cập 2026-11-13
- antidote: Kháng thể kháng digoxin (Digoxin Fab) do bác sĩ chỉ định
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau quặn bụng, chóng mặt, nhìn mờ
- severeSymptoms: nhịp tim chậm, block nhĩ thất, ngoại tâm thu thất, rung thất, tăng kali máu, ngừng tim
- firstAid: Ngừng ăn hoặc sử dụng cây ngay, Nếu còn mảnh cây trong miệng thì nhổ bỏ khi có thể thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Gọi 115 hoặc đến bệnh viện ngay khi nghi ngờ đã nuốt bất kỳ bộ phận nào của lan chuông — không chờ xuất hiện triệu chứng, Không tự gây nôn, không tự rửa dạ dày và không tự cho uống than hoạt, Không tự sử dụng thuốc tim mạch hoặc thuốc lợi tiểu, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Theo dõi tri giác và nhịp thở trong khi chờ cấp cứu, Giữ ảnh cây hoặc mẫu cây được bảo quản an toàn để hỗ trợ nhận diện, Tại bệnh viện đánh giá ABC, theo dõi điện tim liên tục, nhịp tim và huyết áp, kiểm tra điện giải và chức năng thận, điều trị rối loạn nhịp và hỗ trợ tuần hoàn theo chỉ định chuyên môn
- avoid: Ăn lá, hoa, quả hoặc rễ lan chuông, Dùng lan chuông làm trà hoặc thuốc uống, Nhầm lan chuông với hoa loa kèn hoặc cây cảnh khác, Tự gây nôn, Tự dùng thuốc điều trị rối loạn nhịp tim, Chờ xuất hiện triệu chứng tim mạch mới đi cấp cứu

### Cây xương rồng
- id: ngo-doc-cay-xuong-rong
- aliases: xương rồng, gai xương rồng, nhựa xương rồng, xương rồng cảnh, cây mọng nước có gai
- description: Nhóm cây có hình thái đa dạng, phần lớn thuộc họ Cactaceae. Tổn thương thường gặp là gai đâm gây đau và viêm tại chỗ. Một số cây cảnh có hình dáng giống xương rồng nhưng thuộc chi Euphorbia, có nhựa mủ gây kích ứng da, mắt và niêm mạc. Không thể xác định độc tính cụ thể nếu chưa nhận diện được loài.
- routes: da, mat, anuong
- severity: nang
- source: PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — nhổ gai, rửa sạch và sát trùng
- earlySymptoms: đâm thủng da, đau và rát tại vết gai, sưng đỏ, ngứa
- severeSymptoms: viêm da kích ứng lan rộng, nhiễm trùng thứ phát tại vết gai — hiếm khi ngộ độc hệ thống
- firstAid: Ngừng tiếp xúc với cây và bảo đảm an toàn cho người sơ cứu, Khi bị gai đâm — rửa nhẹ vùng da bằng nước sạch và xà phòng, Không cố moi hoặc đào sâu gai cắm trong da, Đến cơ sở y tế nếu gai đâm sâu hoặc có dấu hiệu sưng viêm và nhiễm trùng, Khi nhựa cây dính da — cởi bỏ quần áo nhiễm nhựa và rửa kỹ bằng nước sạch cùng xà phòng nhẹ, Khi nhựa cây bắn vào mắt — rửa liên tục bằng nước sạch trong ít nhất 15–20 phút và đến cơ sở y tế khám mắt khẩn cấp, Khi ăn phải cây — loại bỏ phần cây còn trong miệng và súc miệng bằng nước rồi nhổ bỏ, Không tự gây nôn hoặc tự dùng thuốc giải độc và than hoạt, Gọi 115 nếu khó thở hoặc khó nuốt hoặc sưng vùng miệng họng hoặc rối loạn ý thức, Chụp ảnh cây để hỗ trợ nhân viên y tế nhận diện loài
- avoid: Dụi mắt sau khi chạm vào cây, Chạm tay trần vào nhựa cây, Tự chọc hoặc rạch da để lấy gai sâu, Cố moi dị vật nằm sâu, Tự gây nôn, Tự dùng thuốc nhỏ mắt hoặc thuốc giải độc, Cho người rối loạn ý thức uống bất cứ thứ gì

### Cây kim tiền (Zamioculcas zamiifolia)
- id: ngo-doc-cay-kim-tien
- aliases: ngộ độc cây kim tiền, ngộ độc kim phát tài, ngộ độc Zamioculcas zamiifolia, ZZ plant poisoning, Zanzibar gem poisoning
- description: Cây kim tiền (Zamioculcas zamiifolia) thuộc họ Ráy (Araceae), thường trồng trong nhà. Các bộ phận cây chứa tinh thể calcium oxalate không hòa tan dạng kim, có thể gây kích ứng cơ học tại miệng, lưỡi, họng, da và mắt. Khi nhai hoặc nuốt có thể gây đau rát, sưng niêm mạc, tăng tiết nước bọt, buồn nôn và khó nuốt.
- routes: anuong, da, mat
- severity: nang
- source: PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — uống nước lạnh hoặc sữa để loãng
- earlySymptoms: bỏng rát và sưng môi miệng, chảy nhiều nước bọt, khó nuốt, buồn nôn
- severeSymptoms: sưng lưỡi và họng gây khó thở — hiếm khi, nôn, tiêu chảy
- firstAid: Ngừng tiếp xúc với cây ngay, Loại bỏ mảnh cây còn trong miệng nếu thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Nếu nhựa cây dính lên da thì rửa bằng nước sạch và xà phòng, Nếu dính vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch, Không tự gây nôn và không tự cho uống than hoạt, Không cho người bệnh ăn uống nếu sưng miệng họng hoặc khó nuốt, Gọi 115 ngay nếu sưng lưỡi hoặc họng, khó thở hoặc khó nuốt tăng dần, Liên hệ cơ sở y tế nếu đã nuốt lượng đáng kể hoặc triệu chứng kéo dài, Giữ ảnh cây để hỗ trợ nhận diện, Tại bệnh viện đánh giá đường thở và mức độ phù nề niêm mạc, điều trị hỗ trợ và bảo đảm đường thở khi cần
- avoid: Nhai hoặc nuốt lá, thân hoặc củ cây kim tiền, Dùng cây kim tiền làm thuốc uống, Dụi mắt sau khi chạm vào nhựa cây, Tự gây nôn, Ép người bệnh uống nước khi khó nuốt, Chờ xuất hiện khó thở mới đi cấp cứu

### Thủy tiên (Narcissus spp.)
- id: ngo-doc-thuy-tien
- aliases: ngộ độc hoa thủy tiên, ngộ độc củ thủy tiên, ngộ độc Narcissus, daffodil poisoning, lycorine poisoning
- description: Thủy tiên (Narcissus spp.) thuộc họ Amaryllidaceae. Các bộ phận cây chứa alkaloid như lycorine và các chất liên quan; củ thường là bộ phận dễ gây ngộ độc do nhầm với củ hành hoặc thực phẩm. Nuốt phải có thể gây kích ứng tiêu hóa, buồn nôn, nôn, đau bụng và tiêu chảy. Tinh thể oxalate trong dịch cây cũng có thể gây kích ứng miệng và da.
- routes: anuong, da, mat
- severity: nang
- source: StatPearls, NCBI Bookshelf — Cardiac Glycoside and Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459165/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau quặn bụng, tiêu chảy — nặng nhất khi ăn củ nhầm với củ hành
- severeSymptoms: run, co giật, hạ huyết áp, rối loạn nhịp tim khi ăn lượng lớn
- firstAid: Ngừng ăn hoặc sử dụng cây ngay, Nếu còn mảnh cây trong miệng thì nhổ bỏ khi có thể thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Gọi cơ sở y tế hoặc trung tâm chống độc để được đánh giá nếu đã nuốt củ hoặc bộ phận cây, Gọi 115 nếu nôn ói liên tục, đau bụng dữ dội, lơ mơ, co giật hoặc khó thở, Nếu nhựa cây dính lên da thì rửa bằng nước sạch và xà phòng, Nếu dính vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch, Không tự gây nôn, không tự rửa dạ dày và không tự cho uống than hoạt, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Giữ ảnh cây và phần còn lại để hỗ trợ nhận diện, Tại bệnh viện đánh giá tình trạng tiêu hóa, mất nước và điện giải, theo dõi huyết áp và tri giác khi có triệu chứng nặng, điều trị hỗ trợ theo biểu hiện lâm sàng
- avoid: Ăn củ hoặc các bộ phận của cây thủy tiên, Nhầm củ thủy tiên với củ hành hoặc thực phẩm, Dùng hoa thủy tiên để pha trà hoặc thuốc uống, Tự gây nôn, Tự dùng than hoạt hoặc thuốc giải độc, Chờ nôn ói kéo dài mới đi khám

### Trầu bà (Epipremnum aureum)
- id: ngo-doc-trau-ba
- aliases: ngộ độc trầu bà, ngộ độc trầu bà vàng, ngộ độc Epipremnum aureum, golden pothos poisoning, devil's ivy poisoning
- description: Trầu bà (Epipremnum aureum) thuộc họ Ráy (Araceae), thường trồng làm cây cảnh. Lá và thân chứa tinh thể calcium oxalate không hòa tan dạng kim. Khi nhai hoặc nuốt, tinh thể gây kích ứng cơ học và viêm tại niêm mạc miệng, lưỡi, môi và họng. Trường hợp sưng nhiều có thể gây khó nuốt hoặc khó thở.
- routes: anuong, da, mat
- severity: nang
- source: ASPCA — Golden Pothos (Epipremnum aureum) — https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants/golden-pothos — truy cập 2026-11-13PMC — Toxicity of House Plants to Pet Animals — https://pmc.ncbi.nlm.nih.gov/articles/PMC10220692/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — súc miệng bằng nước lạnh, uống sữa lạnh
- earlySymptoms: bỏng rát và sưng miệng, chảy nhiều nước bọt, khó nuốt, buồn nôn, khàn tiếng
- severeSymptoms: sưng lưỡi và họng gây nghẹt thở — hiếm khi, tiêu chảy ra máu — rất hiếm
- firstAid: Ngừng tiếp xúc với cây ngay, Loại bỏ mảnh cây còn trong miệng nếu thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Không cố móc sâu trong họng hoặc ép người bệnh nuốt, Nếu dính nhựa cây lên da thì rửa bằng nước sạch và xà phòng, Nếu dính vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch, Không tự gây nôn và không tự cho uống than hoạt, Không cho người bệnh ăn uống nếu đang sưng miệng họng hoặc khó nuốt, Gọi 115 ngay nếu sưng lưỡi hoặc họng, khàn tiếng tăng dần, khó nuốt hoặc khó thở, Liên hệ cơ sở y tế nếu đau rát nhiều hoặc đã nuốt lượng đáng kể, Giữ ảnh cây để hỗ trợ nhận diện, Tại bệnh viện đánh giá đường thở và mức độ phù nề niêm mạc, điều trị hỗ trợ và bảo đảm đường thở khi cần
- avoid: Nhai hoặc nuốt lá trầu bà, Dùng lá trầu bà làm thuốc uống, Chạm tay lên mắt sau khi tiếp xúc với nhựa cây, Tự gây nôn, Cố ép người bệnh uống nước khi khó nuốt, Chờ khi khó thở mới tìm trợ giúp

### Tulip (Tulipa spp.)
- id: ngo-doc-tulip
- aliases: ngộ độc tulip, ngộ độc củ tulip, tulip poisoning, tulip bulb dermatitis, tulip fingers
- description: Tulip (Tulipa spp.) thuộc họ Liliaceae. Củ và các bộ phận cây có thể chứa các chất gây kích ứng, trong đó có tuliposide và tulipalin A. Nuốt phải củ hoặc bộ phận cây có thể gây rối loạn tiêu hóa; tiếp xúc lặp lại với củ tulip có thể gây viêm da tiếp xúc, ngứa, đỏ và tổn thương vùng đầu ngón tay.
- routes: anuong, da, mat
- severity: nhe
- source: ASPCA — Tulip (Tulipa spp.) — https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants/tulip — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — rửa sạch da và điều trị hỗ trợ
- earlySymptoms: đau dạ dày, chảy nhiều nước bọt, buồn nôn, nôn, tiêu chảy, viêm da đỏ rát khi cầm củ
- severeSymptoms: hiếm khi nặng — phần lớn chỉ rối loạn tiêu hóa và viêm da tiếp xúc
- firstAid: Ngừng ăn hoặc tiếp xúc với cây, Nếu vừa nhai hoặc nuốt cây thì nhổ bỏ phần còn trong miệng và súc miệng bằng nước sạch rồi nhổ bỏ, Rửa da bằng nước sạch và xà phòng nếu tiếp xúc với củ hoặc nhựa cây, Nếu dính vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch, Không tự gây nôn và không tự dùng thuốc điều trị, Liên hệ cơ sở y tế nếu đã nuốt củ tulip hoặc xuất hiện nôn ói, đau bụng kéo dài, khó thở hoặc phản ứng dị ứng, Gọi 115 nếu có khó thở, sưng họng, ngất hoặc biểu hiện nặng, Giữ ảnh cây và phần đã tiếp xúc để hỗ trợ nhận diện, Tại bệnh viện đánh giá triệu chứng tiêu hóa và phản ứng da, điều trị hỗ trợ theo biểu hiện
- avoid: Ăn củ hoặc các bộ phận của tulip, Nhầm củ tulip với củ hành hoặc thực phẩm, Tiếp xúc kéo dài với củ tulip bằng tay trần, Dụi mắt sau khi chạm cây, Tự gây nôn, Tự dùng thuốc điều trị khi chưa được hướng dẫn

### Lá xoan (Melia azedarach)
- id: ngo-doc-la-xoan
- aliases: ngộ độc lá xoan, ngộ độc cây xoan, ngộ độc Melia azedarach, chinaberry poisoning, Persian lilac poisoning
- description: Cây xoan (Melia azedarach) thuộc họ Xoan (Meliaceae), thường được trồng làm cây bóng mát. Nhiều bộ phận của cây có thể chứa các hợp chất limonoid và meliatoxin. Nuốt phải lá hoặc các bộ phận khác có thể gây rối loạn tiêu hóa, thần kinh và trong trường hợp nặng có thể ảnh hưởng tim mạch, hô hấp.
- routes: anuong
- severity: nguyhip
- source: PubMed — Human Melia azedarach poisoning (Clin Toxicol 2008; PMID 18763152) — https://pubmed.ncbi.nlm.nih.gov/18763152/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: chảy nhiều nước bọt, buồn nôn, nôn, tiêu chảy — thường trong vòng 1 giờ sau khi ăn quả
- severeSymptoms: buồn ngủ, yếu cơ, giật cơ và co giật, vàng da, suy hô hấp, hôn mê
- firstAid: Ngừng ăn hoặc sử dụng lá xoan ngay, Nếu còn mảnh lá trong miệng thì nhổ bỏ khi có thể thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Gọi 115 hoặc đến cơ sở y tế ngay khi đã nuốt phải lá hoặc chế phẩm từ cây xoan, Không tự gây nôn, không tự rửa dạ dày và không tự cho uống than hoạt, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Theo dõi tri giác và nhịp thở trong khi chờ hỗ trợ y tế, Giữ ảnh cây hoặc thông tin về chế phẩm đã sử dụng để hỗ trợ nhận diện, Tại bệnh viện đánh giá ABC, theo dõi thần kinh và tim mạch, kiểm tra chức năng gan thận và điện giải khi cần, điều trị hỗ trợ theo triệu chứng và biến chứng
- avoid: Ăn lá hoặc quả xoan, Dùng lá xoan để pha trà hoặc sắc uống, Tự dùng lá xoan làm thuốc, Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc thuốc điều trị, Chờ xuất hiện triệu chứng nặng mới đi khám

### Cây phụ tử (Aconitum spp.)
- id: ngo-doc-cay-phu-tu
- aliases: ngộ độc phụ tử, ngộ độc ô đầu, ngộ độc Aconitum, aconitine poisoning, aconite poisoning
- description: Phụ tử là dược liệu có nguồn gốc từ rễ củ của một số loài Aconitum, thuộc họ Mao lương (Ranunculaceae). Cây có các alkaloid diterpenoid độc như aconitine và các alkaloid liên quan. Các chất này ảnh hưởng đến kênh natri ở tế bào thần kinh và cơ tim, có thể gây rối loạn cảm giác, rối loạn nhịp tim nguy hiểm và suy hô hấp. Không chỉ rễ củ mà các bộ phận khác của cây cũng cần được xem là có nguy cơ độc.
- routes: anuong, da
- severity: nguyhip
- source: PubMed — Aconite poisoning — https://pubmed.ncbi.nlm.nih.gov/19514874/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — atropin cho nhịp chậm, amiodaron cho loạn nhịp thất, hỗ trợ tuần hoàn
- earlySymptoms: bỏng rát và tê môi lưỡi miệng ngay sau khi ăn, tê tay chân, buồn nôn, nôn, đau bụng, vã mồ hôi
- severeSymptoms: hồi hộp, nhịp tim quá chậm hoặc quá nhanh, tụt huyết áp, ngoại tâm thu thất, rung thất, ngừng tim
- firstAid: Ngừng tiếp xúc với cây hoặc chế phẩm phụ tử ngay, Nếu vừa nhai hoặc nuốt cây thì nhổ bỏ phần còn trong miệng nếu thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Gọi 115 ngay khi nghi ngờ đã nuốt phải phụ tử hoặc chế phẩm chứa Aconitum — kể cả khi chưa có triệu chứng, Nếu dính nhựa hoặc dịch cây lên da thì rửa kỹ bằng nước sạch và xà phòng, Không tự gây nôn, không tự rửa dạ dày và không tự cho uống than hoạt, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Theo dõi tri giác và nhịp thở trong khi chờ cấp cứu, Giữ lại nhãn hoặc ảnh cây và chế phẩm để cung cấp cho nhân viên y tế, Tại bệnh viện đánh giá ABC, theo dõi điện tim liên tục, huyết áp và hô hấp, điều chỉnh rối loạn nhịp tim và huyết động theo chỉ định chuyên môn, điều trị hỗ trợ và hồi sức tích cực khi cần
- avoid: Tự ý ăn hoặc nhai cây phụ tử, Dùng phụ tử sống hoặc chế phẩm không rõ nguồn gốc, Tự sắc hoặc pha chế phụ tử làm thuốc, Tự cho rằng chế biến thông thường sẽ loại bỏ hoàn toàn độc tính, Tự gây nôn, Tự dùng thuốc tim mạch hoặc thuốc giải độc, Chờ triệu chứng xuất hiện mới đi cấp cứu

### Cây sui (Antiaris toxicaria)
- id: ngo-doc-cay-sui
- aliases: ngộ độc cây sui, ngộ độc nhựa sui, ngộ độc Antiaris toxicaria, cây thuốc bắn, upas tree poisoning
- description: Cây sui (Antiaris toxicaria) thuộc họ Dâu tằm (Moraceae). Nhựa mủ và một số bộ phận của cây có chứa các glycoside tim như antiarin và các chất liên quan. Những chất này có thể ảnh hưởng đến hoạt động cơ tim, gây rối loạn nhịp tim, rối loạn dẫn truyền và suy tuần hoàn. Nhựa cây tiếp xúc với vùng da bị tổn thương hoặc mắt cũng có thể gây nguy hiểm.
- routes: da, mat, anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK470568/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Cardiac Glycoside and Digoxin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459165/ — truy cập 2026-11-13
- antidote: Kháng thể kháng digoxin (Digoxin Fab) do bác sĩ chỉ định
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, chóng mặt, nhìn mờ
- severeSymptoms: nhịp tim chậm, rối loạn nhịp thất, tụt huyết áp, sốc, ngừng tim
- firstAid: Ngừng tiếp xúc với cây và nhựa cây ngay, Không chạm tay trần vào nhựa cây hoặc vùng da đang nhiễm nhựa, Nếu nhựa dính lên da thì rửa kỹ bằng nhiều nước sạch và xà phòng, Nếu nhựa bắn vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch và đến cơ sở y tế ngay, Nếu có vết thương tiếp xúc với nhựa cây hoặc nghi ngờ nuốt phải bộ phận cây thì gọi 115 hoặc đến bệnh viện ngay, Không tự gây nôn, không tự rửa dạ dày và không tự dùng than hoạt, Không bôi hóa chất hoặc thuốc dân gian lên vùng tiếp xúc, Theo dõi nhịp thở, tri giác và tình trạng tuần hoàn trong khi chờ hỗ trợ, Giữ ảnh cây để hỗ trợ nhận diện, Tại bệnh viện đánh giá ABC, theo dõi điện tim liên tục, huyết áp và điện giải, đánh giá tổn thương mắt hoặc da khi có tiếp xúc, điều trị hỗ trợ và xử trí rối loạn nhịp tim theo chỉ định chuyên môn
- avoid: Tiếp xúc trực tiếp với nhựa cây sui, Để nhựa cây tiếp xúc với mắt hoặc vết thương hở, Tự sử dụng nhựa cây làm thuốc, Tự gây nôn, Tự rửa dạ dày, Tự dùng thuốc điều trị tim mạch, Chờ xuất hiện triệu chứng mới đi khám

### Cây củ chi - tạm định danh là mã tiền (Strychnos nux-vomica)
- id: ngo-doc-cay-cu-chi
- aliases: ngộ độc cây củ chi, ngộ độc mã tiền, ngộ độc Strychnos nux-vomica, strychnine poisoning, nux vomica poisoning
- description: Nếu tên củ chi đang đề cập là cây mã tiền (Strychnos nux-vomica), cây thuộc họ Mã tiền (Loganiaceae), hạt chứa các alkaloid độc, trong đó có strychnine và brucine. Strychnine gây rối loạn dẫn truyền ức chế thần kinh, làm tăng kích thích cơ và có thể gây co cứng cơ toàn thân, co giật và suy hô hấp. Hạt là bộ phận được ghi nhận có nguy cơ độc nổi bật; không được suy rộng thông tin này cho một cây khác chỉ có tên dân gian tương tự.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Strychnine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK459306/ — truy cập 2026-11-13CDC — Strychnine — NIOSH Pocket Guide — https://www.cdc.gov/niosh/npg/npgd0570.html — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — benzodiazepin kiểm soát co giật, thông khí hỗ trợ
- earlySymptoms: kích động, căng cứng cơ, tăng phản xạ, nôn, bồn chồn — 15 đến 60 phút sau khi ăn
- severeSymptoms: co giật toàn thân dữ dội kiểu opisthotonus, co cứng cơ mặt, khó thở, suy hô hấp, ngừng thở
- firstAid: Gọi 115 ngay khi nghi ngờ đã ăn phải mã tiền hoặc chế phẩm không rõ thành phần, Ngừng ăn và không cho người bệnh tiếp tục sử dụng chế phẩm, Không tự gây nôn và không ép người bệnh uống nước hoặc thức ăn, Không tự cho uống than hoạt hoặc thuốc điều trị, Hạn chế kích thích không cần thiết như tiếng động lớn hoặc ánh sáng chói trong khi chờ cấp cứu, Không ghì giữ hoặc cố ép duỗi các cơ khi người bệnh co cứng, Bảo đảm khu vực xung quanh an toàn để tránh va đập, Theo dõi hô hấp và tri giác, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn nếu không nghi ngờ chấn thương, Nếu ngừng thở hoặc không thở bình thường thì gọi cấp cứu và thực hiện hồi sức tim phổi nếu đã được huấn luyện, Giữ lại bao bì hoặc ảnh chế phẩm để cung cấp cho nhân viên y tế, Tại bệnh viện đánh giá ABC, kiểm soát co cứng cơ và co giật bằng thuốc theo chỉ định, theo dõi thân nhiệt, điện giải, chức năng thận và hô hấp, hỗ trợ thông khí hoặc hồi sức tích cực khi cần
- avoid: Ăn hoặc nhai thử hạt và các bộ phận cây mã tiền, Tự sử dụng mã tiền làm thuốc, Dùng rượu thuốc hoặc chế phẩm không rõ thành phần, Tự gây nôn, Tự cho uống nước hoặc thuốc khi người bệnh có rối loạn tri giác hoặc co giật, Ghì giữ người bệnh đang co cứng, Chờ triệu chứng tự hết mới đi cấp cứu

### Thơm ổi (Lantana camara)
- id: ngo-doc-thom-oi
- aliases: ngộ độc thơm ổi, ngộ độc trâm ổi, ngộ độc bông ổi, ngộ độc Lantana camara, lantana poisoning
- description: Thơm ổi (Lantana camara) thuộc họ Cỏ roi ngựa (Verbenaceae), là cây bụi thường trồng làm cảnh. Cây chứa các triterpenoid như lantadene A và lantadene B. Nuốt phải các bộ phận của cây, đặc biệt quả xanh chưa chín, có thể gây rối loạn tiêu hóa và tổn thương gan. Lá và nhựa cây có thể gây viêm da tiếp xúc ở một số người.
- routes: anuong, da, mat
- severity: nang
- source: PMC — Toxic Plants and Their Impact on Livestock Health and Economic Losses: A Comprehensive Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC11669433/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ, tránh ánh nắng
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau bụng, chán ăn, sụt cân, vàng da, ngứa và bong tróc da khi ra nắng
- severeSymptoms: suy gan với vàng da và viêm da ánh sáng, suy thận, uể oải, li bì
- firstAid: Ngừng ăn hoặc tiếp xúc với cây ngay, Nếu còn mảnh cây trong miệng thì nhổ bỏ khi có thể thực hiện an toàn và súc miệng bằng nước sạch rồi nhổ bỏ, Liên hệ cơ sở y tế ngay nếu đã nuốt bất kỳ bộ phận nào của cây, gọi 115 nếu có nôn ói nhiều, khó thở, lơ mơ hoặc biểu hiện bất thường, Nếu nhựa hoặc dịch cây dính lên da thì rửa kỹ bằng nước sạch và xà phòng, Nếu dính vào mắt thì rửa nhẹ nhàng liên tục bằng nước sạch và đi khám, Không tự gây nôn, không tự rửa dạ dày và không tự cho uống than hoạt, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Giữ ảnh cây và quả để hỗ trợ nhận diện, Tại bệnh viện đánh giá ABC, theo dõi tình trạng tiêu hóa và hô hấp, kiểm tra men gan, bilirubin và chức năng đông máu khi có chỉ định, điều trị hỗ trợ và xử trí tổn thương gan theo biểu hiện lâm sàng
- avoid: Ăn quả xanh hoặc các bộ phận của cây thơm ổi, Dùng lá hoặc hoa làm trà và thuốc uống, Để nhựa cây tiếp xúc với mắt hoặc da, Tự gây nôn, Tự dùng thuốc giải độc hoặc thuốc bảo vệ gan, Chờ xuất hiện vàng da hoặc triệu chứng nặng mới đi khám

### Lưu ly (tạm định danh là Borago officinalis)
- id: ngo-doc-cay-luu-ly
- aliases: ngộ độc cây lưu ly, ngộ độc Borago officinalis, borage poisoning, pyrrolizidine alkaloid exposure
- description: Lưu ly (Borago officinalis) thuộc họ Boraginaceae. Một số bộ phận cây, đặc biệt lá và thân, có thể chứa alkaloid pyrrolizidine không bão hòa. Các chất này được chuyển hóa tại gan thành chất có khả năng gây tổn thương tế bào gan và hệ thống xoang gan. Nguy cơ đáng chú ý là tổn thương gan tích lũy khi phơi nhiễm lặp lại hoặc kéo dài; không nên mặc định mọi sản phẩm dầu hạt lưu ly tinh chế đều có cùng mức nguy cơ với lá và thân cây.
- routes: anuong
- severity: nang
- source: Memorial Sloan Kettering — Borage — https://www.mskcc.org/cancer-care/integrative-medicine/herbs/borage — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — ngừng dùng, điều trị hỗ trợ
- earlySymptoms: thường chỉ gây kích ứng tiêu hóa nhẹ nếu ăn, đau quặn bụng, nôn, tiêu chảy — khi ăn lượng lớn
- severeSymptoms: khi dùng lâu ngày thuốc chứa alkaloid pyrrolizid: đau bụng quặn, gan to và xơ tĩnh mạch gan, cổ trướng, vàng da
- firstAid: Ngừng sử dụng cây hoặc chế phẩm lưu ly không rõ thành phần ngay, Nếu nghi ngờ đã uống chế phẩm từ cây có chứa alkaloid pyrrolizidine thì liên hệ cơ sở y tế hoặc trung tâm chống độc để được đánh giá, Nếu xuất hiện vàng da, nước tiểu sẫm màu, đau vùng bụng trên, bụng trướng, buồn nôn kéo dài hoặc mệt nhiều thì cần đi khám ngay, Gọi 115 nếu có lơ mơ, xuất huyết bất thường, khó thở hoặc tình trạng suy sụp, Không tự gây nôn, không tự rửa dạ dày và không tự dùng thuốc giải độc, Giữ lại bao bì và thành phần sản phẩm để cung cấp cho bác sĩ, Tại bệnh viện khai thác thời gian và mức độ sử dụng, kiểm tra men gan, bilirubin, chức năng đông máu và các chỉ số chức năng gan khác, theo dõi tổn thương gan và điều trị hỗ trợ theo chỉ định chuyên môn
- avoid: Tự ý ăn lá hoặc thân cây lưu ly với mục đích chữa bệnh, Uống trà hoặc chế phẩm thảo dược không rõ thành phần, Sử dụng kéo dài sản phẩm có nguy cơ chứa alkaloid pyrrolizidine, Tự dùng thuốc giải độc hoặc thuốc bảo vệ gan, Cho rằng sản phẩm có nguồn gốc tự nhiên luôn an toàn, Bỏ qua các dấu hiệu tổn thương gan, Tự gây nôn hoặc móc họng

### Dị ứng hạt điều
- id: di-ung-hat-dieu
- aliases: dị ứng hạt điều, phản ứng dị ứng điều, sốc phản vệ do hạt điều, dị ứng protein hạt điều
- description: Phản ứng miễn dịch bất thường với protein trong hạt điều. Dị ứng có thể biểu hiện từ nhẹ đến nặng; trường hợp nghiêm trọng có thể gây phản vệ và đe dọa tính mạng. Đây là phản ứng dị ứng, không phải ngộ độc cyanide.
- routes: anuong
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Food Allergies — https://www.ncbi.nlm.nih.gov/books/NBK482187/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Scombroid and Histamine Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK499871/ — truy cập 2026-11-13
- antidote: Epinephrin (adrenalin) tiêm bắp — thuốc giải chọn lọc của sốc phản vệ, dùng ngay khi sưng họng hoặc khó thở
- earlySymptoms: Ngứa miệng, ngứa môi, nổi mề đay, phát ban, sưng môi, sưng mặt, đau bụng, buồn nôn, nôn, tiêu chảy, khàn tiếng, cảm giác nghẹn họng, khó thở, khò khè, chóng mặt, tụt huyết áp, ngất, phản vệ
- firstAid: Ngừng ngay việc ăn hạt điều và loại bỏ thực phẩm còn trong miệng nếu người bệnh tỉnh và có thể thực hiện an toàn, Gọi 115 ngay khi xuất hiện khó thở — sưng lưỡi hoặc họng — khàn tiếng — chóng mặt nhiều — ngất hoặc nghi phản vệ, Nếu người bệnh đã được bác sĩ kê bút tiêm adrenaline thì sử dụng theo đúng hướng dẫn đã được hướng dẫn trước đó, Đặt người bệnh nằm và hạn chế đứng dậy hoặc đi lại nếu có dấu hiệu choáng, Nếu khó thở nhiều có thể để người bệnh ở tư thế dễ thở, Nếu nôn hoặc bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Theo dõi liên tục nhịp thở và tri giác trong khi chờ cấp cứu, Nếu ngừng thở hoặc không có dấu hiệu tuần hoàn thì tiến hành hồi sức tim phổi nếu người sơ cứu đã được huấn luyện, Đưa người bệnh đến bệnh viện để theo dõi ngay cả khi triệu chứng đã cải thiện sau xử trí ban đầu, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tiếp tục cho người bệnh ăn hạt điều, Không tự ý thử lại thực phẩm để kiểm tra dị ứng, Không chờ phát ban xuất hiện mới gọi cấp cứu nếu đã có dấu hiệu khó thở hoặc tụt huyết áp, Không cho người khó nuốt uống thuốc hoặc nước, Không tự thay thế adrenaline bằng thuốc kháng histamine khi nghi phản vệ, Không để người có dấu hiệu choáng tự đứng dậy hoặc đi lại, Tự gây nôn hoặc móc họng

### Rối loạn tiêu hóa do củ cải trắng nhiễm bẩn hoặc hư hỏng
- id: ngo-doc-cu-cai-trang
- aliases: ngộ độc củ cải trắng, ngộ độc thực phẩm do củ cải, rối loạn tiêu hóa sau ăn củ cải, nhiễm khuẩn từ củ cải trắng
- description: Củ cải trắng thông thường không phải nguồn cyanide điển hình. Triệu chứng sau khi ăn củ cải có thể liên quan đến vi sinh vật gây bệnh, chất ô nhiễm, tồn dư hóa chất hoặc thực phẩm bị hư hỏng trong quá trình trồng trọt — bảo quản — chế biến.
- routes: anuong
- severity: nang
- source: WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn, đau bụng, co thắt bụng, tiêu chảy, sốt, mệt mỏi, chán ăn, mất nước, khô miệng, khát nước, tiểu ít, chóng mặt, tiêu chảy ra máu hoặc rối loạn ý thức trong trường hợp nặng
- firstAid: Ngừng ăn củ cải nghi ngờ gây bệnh và không sử dụng phần thực phẩm còn lại, Ghi nhận thời điểm ăn — cách chế biến — nguồn gốc thực phẩm và các món ăn dùng cùng, Giữ lại bao bì hoặc mẫu thực phẩm nếu có để cung cấp cho cơ quan y tế nhưng không nếm hoặc ngửi mẫu, Nếu người bệnh tỉnh táo và nuốt bình thường thì uống dung dịch oresol pha đúng hướng dẫn để bù nước khi bị tiêu chảy hoặc nôn, Cho người bệnh nghỉ ngơi và theo dõi số lần nôn — tiêu chảy — lượng nước tiểu và dấu hiệu mất nước, Đưa đến cơ sở y tế nếu nôn liên tục — tiêu chảy ra máu — sốt cao — đau bụng dữ dội — tiểu ít — khát nhiều hoặc chóng mặt, Gọi 115 nếu người bệnh lơ mơ — ngất — co giật — khó thở hoặc có dấu hiệu sốc, Nhân viên y tế đánh giá tình trạng mất nước và chỉ định bù dịch — xét nghiệm — điều trị theo nguyên nhân, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự ý dùng kháng sinh hoặc thuốc cầm tiêu chảy, Không uống oresol pha đặc hoặc pha sai hướng dẫn, Không cho người bất tỉnh hoặc khó nuốt uống nước, Không tiếp tục ăn củ cải có mùi lạ — nhớt — mốc hoặc dấu hiệu hư hỏng, Không trì hoãn khám khi có dấu hiệu mất nước nặng hoặc tiêu chảy ra máu

### Dị ứng dứa
- id: di-ung-dua
- aliases: dị ứng thơm, dị ứng trái thơm, bromelain, phản vệ do dứa
- description: Phản ứng quá mẫn với protein trong quả dứa sau khi ăn hoặc tiếp xúc. Bromelain và tính acid của dứa cũng có thể gây kích ứng niêm mạc miệng — kích ứng không đồng nghĩa với dị ứng miễn dịch.
- routes: anuong, da
- severity: nang
- source: StatPearls, NCBI Bookshelf NBK482187 — Food Allergies — https://www.ncbi.nlm.nih.gov/books/NBK482187/ — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK482124 — Anaphylaxis — https://www.ncbi.nlm.nih.gov/books/NBK482124/ — truy cập 2026-11-13
- antidote: Adrenalin dạng bút tiêm tự động nếu người bệnh đã được bác sĩ kê và hướng dẫn trước
- earlySymptoms: rát lưỡi, xót miệng, khó chịu tại môi sau ăn, ngứa miệng, nổi mề đay, ngứa da, đỏ da
- severeSymptoms: sưng môi, sưng lưỡi, sưng họng, khàn tiếng, khó thở, khò khè, đau bụng, nôn, chóng mặt, tụt huyết áp, ngất
- firstAid: Ngừng ăn dứa và tránh tiếp xúc thêm, Nếu chỉ kích ứng nhẹ thì súc miệng bằng nước sạch và theo dõi, Đi khám nếu triệu chứng kéo dài hoặc tăng lên, Gọi 115 ngay nếu sưng lưỡi hoặc sưng họng hoặc khó thở hoặc khàn tiếng hoặc choáng, Dùng bút adrenalin theo kế hoạch cấp cứu đã được hướng dẫn nếu có và không trì hoãn gọi cấp cứu, Không tự gây nôn và không tự dùng thuốc khi người bệnh khó nuốt hoặc lơ mơ
- avoid: Tự thử ăn lại dứa để kiểm tra, Trì hoãn gọi 115 vì chưa thấy biểu hiện ngoài da, Tự gây nôn, Tự dùng thuốc khi người bệnh khó nuốt hoặc lơ mơ

### Rắn độc cắn
- id: ran-doc-can
- aliases: rắn cắn, nọc rắn, rắn lục, rắn hổ mang
- description: Bị rắn có nọc cắn khi làm đồng, làm vườn, đi rừng hoặc dọn bụi rậm. Nọc gây tổn thương tại chỗ, rối loạn đông máu, tổn thương thần kinh, cơ hoặc thận tùy loài.
- routes: tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK553151 — Evaluation and Treatment of Snake Envenomations — https://www.ncbi.nlm.nih.gov/books/NBK553151/ — truy cập 2026-11-13 | StatPearls, NCBI Bookshelf NBK557565 — Snake Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK557565/ — truy cập 2026-11-13
- antidote: Huyết thanh kháng nọc đặc hiệu theo loài rắn — do nhân viên y tế chỉ định
- earlySymptoms: đau tại vết cắn, sưng, bầm tím, chảy máu hoặc phồng rộp quanh vết cắn, buồn nôn, nôn, chóng mặt, vã mồ hôi, yếu cơ
- severeSymptoms: sụp mi, nhìn đôi, nói khó, nuốt khó, yếu liệt, khó thở, chảy máu chân răng, chảy máu vết thương, bầm tím bất thường, xuất huyết nội
- firstAid: Đưa nạn nhân ra khỏi khu vực có rắn và trấn an, Để chi bị cắn bất động tương đối, Tháo nhẫn hoặc vòng hoặc vật bó chặt trước khi sưng tăng, Ghi nhớ thời điểm bị cắn và chụp ảnh con rắn từ khoảng cách an toàn nếu thuận tiện, Gọi 115 hoặc đưa đến bệnh viện ngay kể cả khi chưa có triệu chứng rõ, Hạn chế vận động và theo dõi sát hô hấp cùng tri giác trên đường đi
- avoid: Garô, Rạch vết thương, Hút nọc, Chườm đá, Đắp lá hoặc thuốc, Xoa bóp vết cắn, Cố bắt hoặc giết rắn

### Ong đốt
- id: ong-dot
- aliases: ong mật, ong vò vẽ, ong bắp cày, sốc phản vệ do ong
- description: Bị ong đốt khi đến gần tổ ong hoặc khuấy động đàn ong. Độc tố gây phản ứng viêm tại chỗ; một số người bị dị ứng toàn thân hoặc phản vệ, nhiều vết đốt có thể gây độc tính toàn thân.
- routes: da, tiem
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf NBK482124 — Anaphylaxis — https://www.ncbi.nlm.nih.gov/books/NBK482124/ — truy cập 2026-11-13 | ANZCOR — Guideline 9.4.3 Envenomation from tick bites and bee, wasp and ant stings — https://www.anzcor.org/home/first-aid/guideline-9-4-3-envenomation-from-tick-bites-and-bee-wasp-and-ant-stings/ — truy cập 2026-11-13
- antidote: Adrenalin dạng bút tiêm tự động nếu người bệnh đã được bác sĩ kê và hướng dẫn trước
- earlySymptoms: đau rát, đỏ, sưng, ngứa tại vị trí đốt, nổi mề đay lan rộng, ngứa nhiều, phù môi, phù lưỡi, phù mặt
- severeSymptoms: khó thở, khò khè, khàn tiếng, cảm giác nghẹn họng, choáng, ngất, tụt huyết áp, nôn, đau bụng, đau cơ, tiểu ít, nước tiểu sẫm màu, tổn thương thận
- firstAid: Rời khỏi khu vực có ong để tránh bị đốt thêm, Nếu còn ngòi cắm thì gạt nhẹ để loại bỏ sớm và không bóp ép túi nọc, Rửa vùng đốt bằng nước sạch và có thể chườm mát bên ngoài, Gọi 115 ngay nếu khó thở hoặc sưng lưỡi hoặc sưng họng hoặc choáng hoặc ngất hoặc nổi mề đay toàn thân, Dùng bút adrenalin theo hướng dẫn đã được dạy nếu có và không trì hoãn cấp cứu, Đưa người bị nhiều vết đốt đi đánh giá y tế khẩn cấp
- avoid: Bóp ép túi nọc, Cố gắng lấy ngòi bằng cách nặn, Tự cho thuốc uống khi người bệnh khó nuốt hoặc lơ mơ hoặc khó thở, Trì hoãn gọi 115

### Ngộ độc mật cá trắm/cá trôi
- id: mat-ca-tram-ca-troi
- aliases: mật cá trắm, mật cá trôi, mật cá mè, nuốt mật cá
- description: Ăn mật cá trắm, cá trôi hoặc dùng mật cá theo kinh nghiệm dân gian để chữa bệnh. Mật cá chứa độc chất gây tổn thương gan và thận; nấu chín không bảo đảm loại bỏ độc tính.
- routes: anuong
- severity: nang
- source: PMC3942750 — Food Poisonings by Ingestion of Cyprinid Fish — https://pmc.ncbi.nlm.nih.gov/articles/PMC3942750/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, mệt lả, chóng mặt, đau vùng hông lưng, tiểu ít
- severeSymptoms: vàng da, nước tiểu sẫm màu, suy thận cấp, rối loạn điện giải, toan chuyển hóa, suy đa cơ quan
- firstAid: Ngừng sử dụng mật cá và không ăn hoặc uống phần còn lại, Đến bệnh viện ngay kể cả khi chưa có triệu chứng vì tổn thương có thể xuất hiện muộn, Mang theo thông tin hoặc mẫu thực phẩm còn lại được bảo quản an toàn nếu có, Không tự gây nôn, Không uống rượu hoặc thuốc nam hoặc thuốc lợi tiểu, Theo dõi lượng nước tiểu và màu nước tiểu để báo cho nhân viên y tế
- avoid: Tự gây nôn, Uống rượu, Dùng thuốc nam, Dùng thuốc lợi tiểu, Dùng mật cá theo kinh nghiệm dân gian, Chờ triệu chứng mới đi viện

### So biển (Carcinoscorpius rotundicauda)
- id: ngo-doc-so-bien
- aliases: ngộ độc so biển, ngộ độc sam nhỏ, ngộ độc Carcinoscorpius rotundicauda, ngộ độc tetrodotoxin từ so biển, ngộ độc trứng so biển
- description: So biển là động vật chân đốt sống ở vùng ven biển, có hình dạng tương tự sam biển nhưng là loài có độc. Độc tố chính là tetrodotoxin (TTX), tác động lên kênh natri phụ thuộc điện thế, làm gián đoạn dẫn truyền thần kinh và gây yếu liệt cơ, đặc biệt nguy hiểm khi ảnh hưởng đến cơ hô hấp. Độc tố có thể tồn tại sau khi nấu chín hoặc chế biến thông thường.
- routes: anuong
- severity: nguyhip
- source: PubChem — Tetrodotoxin (CID 11174599) — https://pubchem.ncbi.nlm.nih.gov/compound/Tetrodotoxin — truy cập 2026-11-13PMC — Marine Biotoxins in Crustaceans and Fish — A Review — https://pmc.ncbi.nlm.nih.gov/articles/PMC12737650/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — thông khí hỗ trợ là sống còn
- earlySymptoms: tê môi và lưỡi, buồn nôn, nôn, chóng mặt, yếu cơ — 20 phút đến 3 giờ sau khi ăn
- severeSymptoms: liệt cơ tiến triển, khó nói và khó nuốt, tụt huyết áp, ngừng thở, hôn mê
- firstAid: Nghi ngờ ăn phải so biển hoặc thức ăn có thể chứa so biển phải gọi 115 và đưa đến bệnh viện ngay cả khi chưa có triệu chứng, Ngừng ăn và ngăn người khác tiếp tục sử dụng phần thức ăn nghi ngờ, Không tự gây nôn và không tự rửa dạ dày, Không tự cho uống than hoạt hoặc bất kỳ thuốc nào, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Theo dõi tri giác và nhịp thở trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn nếu không nghi ngờ chấn thương, Nếu ngừng thở hoặc không thở bình thường thì người đã được huấn luyện tiến hành hồi sức tim phổi và làm theo hướng dẫn của tổng đài cấp cứu, Giữ lại ảnh hoặc thông tin món ăn và thời điểm ăn để cung cấp cho nhân viên y tế — không tiếp tục cầm nắm hoặc chế biến mẫu nghi ngờ, Tại bệnh viện ưu tiên đánh giá ABC, theo dõi hô hấp và tuần hoàn, hỗ trợ oxy và thông khí hoặc thở máy khi liệt cơ hô hấp, theo dõi ECG và huyết áp, kiểm tra khí máu và điện giải, điều trị hỗ trợ tại khoa hồi sức khi cần, xét nghiệm xác định TTX trong mẫu thức ăn hoặc bệnh phẩm chỉ thực hiện tại phòng xét nghiệm chuyên biệt và không được làm chậm cấp cứu
- avoid: Ăn so biển hoặc trứng so biển dưới bất kỳ hình thức nào, Nhầm so biển với sam biển, Cho rằng nấu chín hoặc phơi khô sẽ loại bỏ độc tố, Tiếp tục ăn món nghi ngờ có độc, Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc thuốc điều trị, Chờ xuất hiện liệt hoặc khó thở mới đến bệnh viện

### Ngộ độc hải sản biển
- id: ngo-doc-hai-san-bien
- aliases: ngộ độc hải sản, ngộ độc cá biển, ngộ độc tôm cua, ngộ độc sò ốc, ngộ độc nhuyễn thể, seafood poisoning, marine toxin poisoning, seafood foodborne illness
- description: Ngộ độc hải sản biển là tình trạng bệnh lý sau khi ăn hải sản nhiễm độc tố tự nhiên, histamine hình thành do bảo quản không đúng cách hoặc vi sinh vật gây bệnh. Các tác nhân có thể gây rối loạn tiêu hóa, dị ứng giả, tổn thương thần kinh, rối loạn tim mạch và suy hô hấp. Một số độc tố biển không bị phá hủy bởi nhiệt độ nấu thông thường. Mức độ nặng phụ thuộc tác nhân, lượng phơi nhiễm và tình trạng người bệnh.
- routes: anuong, da
- severity: nguyhip
- source: CDC — Food Poisoning from Marine Toxins — CDC Yellow Book — https://www.cdc.gov/yellow-book/hcp/environmental-hazards-risks/food-poisoning-from-marine-toxins.html — truy cập 2026-11-13US FDA — Fish and Fishery Products — Hazards and Controls Guidance — https://www.fda.gov/food/seafood-guidance-documents-regulatory-information/fish-and-fishery-products-hazards-and-controls — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — thông khí hỗ trợ khi liệt cơ hô hấp
- earlySymptoms: tê và châm chích môi, mặt, tay chân, buồn nôn, nôn, tiêu chảy, nhức đầu — 30 đến 60 phút sau khi ăn
- severeSymptoms: mất điều hòa, nói khó, nuốt khó, liệt mềm, suy hô hấp, ngừng thở
- firstAid: Ngừng ăn ngay hải sản nghi ngờ và không cho người khác tiếp tục sử dụng, Gọi 115 nếu có tê môi hoặc lưỡi yếu cơ khó nuốt khó thở đau ngực ngất co giật hoặc rối loạn ý thức, Đến cơ sở y tế sớm nếu nhiều người cùng mắc bệnh sau một bữa ăn hoặc nghi ngờ ăn phải hải sản có độc tố biển, Ghi nhận loại hải sản thời điểm ăn nơi mua và thời gian xuất hiện triệu chứng, Giữ lại hóa đơn bao bì hoặc ảnh món ăn nếu có — không nếm lại thức ăn nghi ngờ, Không tự gây nôn hoặc tự rửa dạ dày, Không tự dùng than hoạt thuốc kháng histamine kháng sinh hoặc thuốc điều trị khác, Không cho người lơ mơ hoặc khó nuốt ăn uống bất cứ thứ gì, Nếu người bệnh tỉnh táo hoàn toàn và chỉ tiêu chảy nhẹ có thể bù nước bằng dung dịch oresol pha đúng hướng dẫn trong khi liên hệ nhân viên y tế, Nếu người bệnh bất tỉnh nhưng còn thở đặt nằm nghiêng an toàn nếu không nghi ngờ chấn thương, Nếu ngừng thở hoặc không thở bình thường gọi cấp cứu và thực hiện hồi sức tim phổi nếu đã được huấn luyện, Tại bệnh viện đánh giá ABC và tình trạng mất nước, theo dõi hô hấp tuần hoàn và thần kinh, kiểm tra điện giải chức năng thận và các xét nghiệm phù hợp, xét nghiệm phân hoặc máu khi nghi nhiễm khuẩn, điều trị hỗ trợ bù dịch và điện giải, hỗ trợ hô hấp tuần hoàn khi cần, điều trị đặc hiệu theo tác nhân và chỉ định của bác sĩ
- avoid: Tiếp tục ăn hải sản nghi ngờ, Ăn hải sản sống hoặc chưa chín kỹ từ nguồn không bảo đảm, Sử dụng hải sản không rõ nguồn gốc hoặc thu hoạch tại vùng có cảnh báo ô nhiễm hoặc tảo nở hoa, Cho rằng nấu chín sẽ phá hủy mọi độc tố biển, Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt hoặc kháng sinh, Tự điều trị phản ứng dị ứng nặng tại nhà, Chờ có triệu chứng liệt hoặc khó thở mới đi cấp cứu

### Ngộ độc mắm
- id: ngo-doc-mam
- aliases: ngộ độc mắm cá, ngộ độc mắm tôm, ngộ độc mắm tép, ngộ độc cá muối, ngộ độc histamine, ngộ độc Botulinum
- description: Ngộ độc mắm xảy ra khi sử dụng sản phẩm bị nhiễm vi sinh vật, độc tố hoặc chứa hàm lượng histamine cao do nguyên liệu cá không được bảo quản đúng cách. Một số trường hợp có thể liên quan đến độc tố Botulinum gây tổn thương thần kinh, liệt cơ và suy hô hấp.
- routes: anuong
- severity: nguyhip
- source: CDC — Clinical Overview of Botulism — https://www.cdc.gov/botulism/hcp/clinical-overview/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Botulism — https://www.ncbi.nlm.nih.gov/books/NBK459273/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — thuốc kháng histamin H1 và H2 là phương thức điều trị chính
- earlySymptoms: Buồn nôn, nôn ói, đau bụng, tiêu chảy, đỏ bừng mặt, nổi mẩn đỏ, ngứa da, đau đầu, hồi hộp, tim đập nhanh trong ngộ độc histamine, Nhìn mờ hoặc nhìn đôi, sụp mi mắt, khô miệng, khó nói, khó nuốt, yếu cơ tiến triển trong ngộ độc Botulinum, Khó thở, suy hô hấp trong trường hợp nặng
- firstAid: Ngừng ngay việc sử dụng mắm nghi ngờ gây ngộ độc, Gọi 115 ngay nếu xuất hiện nhìn đôi hoặc sụp mi hoặc khó nuốt hoặc yếu cơ hoặc khó thở, Đưa người bệnh đến cơ sở y tế khi có triệu chứng dị ứng toàn thân hoặc rối loạn tiêu hóa nghiêm trọng, Giữ lại bao bì và nhãn sản phẩm để cung cấp cho nhân viên y tế, Ghi nhận thời điểm ăn và những người cùng sử dụng thực phẩm, Theo dõi tri giác và nhịp thở, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Nếu ngừng thở hoặc không có dấu hiệu tuần hoàn bình thường thì hồi sức tim phổi nếu đã được huấn luyện, Nghi ngờ Botulinum cần nhập viện đánh giá và điều trị khẩn cấp, Thuốc kháng độc tố Botulinum và hỗ trợ hô hấp được thực hiện tại bệnh viện theo chỉ định, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tiếp tục ăn mắm nghi ngờ nhiễm độc, Không nếm thử sản phẩm để kiểm tra, Không tự gây nôn, Không tự ý dùng thuốc điều trị, Không cho người khó nuốt hoặc bất tỉnh uống nước, Không chờ xuất hiện suy hô hấp mới đi cấp cứu

### Ngộ độc thức ăn lên men
- id: ngo-doc-thuc-an-len-men
- aliases: ngộ độc thực phẩm lên men, ngộ độc dưa muối, ngộ độc cà muối, ngộ độc nem chua, ngộ độc thực phẩm ủ chua, ngộ độc Botulinum
- description: Ngộ độc thức ăn lên men xảy ra khi thực phẩm được chế biến hoặc bảo quản không đúng quy trình, tạo điều kiện cho vi sinh vật gây bệnh phát triển hoặc sinh độc tố. Các thực phẩm có nguy cơ bao gồm rau củ muối, thịt cá lên men và thực phẩm đóng hộp tự chế biến. Đặc biệt cần cảnh giác với độc tố Botulinum gây liệt thần kinh và suy hô hấp.
- routes: anuong
- severity: nguyhip
- source: CDC — Clinical Overview of Botulism — https://www.cdc.gov/botulism/hcp/clinical-overview/ — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Botulism — https://www.ncbi.nlm.nih.gov/books/NBK459273/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn ói, đau bụng, tiêu chảy, sốt, mệt mỏi, đau bụng và rối loạn tiêu hóa tùy theo tác nhân, nhìn mờ hoặc nhìn đôi, sụp mi mắt, khô miệng, khó nuốt, khó nói, yếu cơ, yếu cơ tiến triển, khó thở, suy hô hấp trong trường hợp ngộ độc Botulinum
- firstAid: Ngừng ngay việc sử dụng thực phẩm nghi ngờ, Gọi 115 nếu có dấu hiệu nhìn đôi hoặc sụp mi hoặc khó nuốt hoặc yếu cơ hoặc khó thở, Đưa người bệnh đến cơ sở y tế nếu nôn ói nhiều hoặc tiêu chảy nhiều hoặc có dấu hiệu mất nước, Nếu tỉnh táo và nuốt bình thường có thể uống Oresol pha đúng hướng dẫn khi bị tiêu chảy, Giữ lại bao bì và thông tin thực phẩm để cung cấp cho nhân viên y tế, Ghi nhận những người cùng ăn để hỗ trợ điều tra nguồn ngộ độc, Theo dõi tri giác và hô hấp liên tục, Nếu bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Nếu ngừng thở hoặc không có dấu hiệu tuần hoàn bình thường thì hồi sức tim phổi nếu đã được huấn luyện, Nghi ngờ Botulinum cần được cấp cứu và đánh giá điều trị kháng độc tố sớm tại bệnh viện, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tiếp tục ăn thực phẩm nghi nhiễm độc, Không nếm thử thực phẩm có dấu hiệu bất thường, Không tự gây nôn, Không tự rửa dạ dày, Không tự ý sử dụng kháng sinh hoặc thuốc giải độc, Không cho người bệnh khó nuốt hoặc bất tỉnh uống nước, Không trì hoãn cấp cứu khi có dấu hiệu thần kinh

### Ngộ độc thức ăn sống hoặc chưa nấu chín
- id: ngo-doc-thuc-an-song
- aliases: ngộ độc thức ăn sống, ngộ độc gỏi cá, ngộ độc hải sản sống, ngộ độc thịt tái, ngộ độc trứng sống, ngộ độc thực phẩm chưa nấu chín
- description: Ngộ độc thức ăn sống xảy ra khi ăn thực phẩm chưa được nấu chín hoặc chưa được xử lý vệ sinh đúng cách, có chứa vi khuẩn, virus, ký sinh trùng hoặc độc tố. Các loại thực phẩm thường liên quan gồm gỏi cá, hải sản sống, thịt tái, trứng sống và rau sống nhiễm bẩn.
- routes: anuong
- severity: nang
- source: CDC — Food Poisoning Symptoms — https://www.cdc.gov/food-safety/signs-symptoms/ — truy cập 2026-11-13WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Buồn nôn, nôn ói, đau bụng, đau quặn bụng, tiêu chảy, tiêu chảy phân lỏng hoặc phân có máu, sốt, ớn lạnh, đau đầu, mệt mỏi, mất nước, khô miệng, khát nước, tiểu ít, chóng mặt, Trường hợp nặng có thể xuất hiện rối loạn ý thức, suy thận hoặc nhiễm khuẩn huyết
- firstAid: Ngừng ăn thực phẩm nghi ngờ gây ngộ độc, Đưa người bệnh đến cơ sở y tế nếu tiêu chảy ra máu hoặc sốt cao hoặc nôn liên tục hoặc có dấu hiệu mất nước, Gọi 115 nếu người bệnh bất tỉnh hoặc co giật hoặc khó thở hoặc có dấu hiệu sốc, Nếu người bệnh tỉnh táo và nuốt bình thường thì cho uống Oresol pha đúng hướng dẫn, Cho uống từng ngụm nhỏ và thường xuyên nếu buồn nôn, Theo dõi lượng nước tiểu và tình trạng tri giác, Giữ lại mẫu thức ăn hoặc bao bì nếu có thể, Thông báo cho nhân viên y tế nếu có nhiều người cùng mắc bệnh, Điều trị bù dịch và điều trị nguyên nhân tại cơ sở y tế theo chỉ định, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn, Không tự ý dùng kháng sinh, Không tự ý dùng thuốc cầm tiêu chảy khi có sốt cao hoặc tiêu chảy ra máu, Không cho người bất tỉnh uống nước hoặc Oresol, Không tiếp tục ăn thực phẩm nghi nhiễm khuẩn, Không trì hoãn khám khi có dấu hiệu mất nước nặng

### Ngộ độc cà phê (CF)
- id: ngo-doc-ca-phe
- aliases: ngộ độc cà phê, ngộ độc cafein, ngộ độc caffeine, quá liều caffeine, ngộ độc đồ uống chứa caffeine
- description: Ngộ độc cà phê là tình trạng cơ thể hấp thu quá nhiều caffeine trong thời gian ngắn, gây kích thích quá mức hệ thần kinh trung ương và hệ tim mạch. Trường hợp nặng có thể gây rối loạn nhịp tim, co giật và rối loạn ý thức.
- routes: anuong
- severity: nang
- source: MedlinePlus — Caffeine overdose — https://medlineplus.gov/ency/article/002579.htm — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Caffeine — https://www.ncbi.nlm.nih.gov/books/NBK519490/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Bồn chồn, lo lắng, kích động, run tay chân, mất ngủ, đau đầu, chóng mặt, buồn nôn, nôn ói, đau bụng, tim đập nhanh, hồi hộp, tăng huyết áp, tiểu nhiều, rối loạn nhịp tim, lú lẫn, co giật trong trường hợp nặng
- firstAid: Ngừng ngay việc sử dụng cà phê và các sản phẩm chứa caffeine, Gọi 115 nếu xuất hiện đau ngực hoặc tim đập bất thường hoặc khó thở hoặc co giật hoặc rối loạn ý thức, Đưa người bệnh đến cơ sở y tế khi nghi ngờ hấp thu lượng caffeine lớn hoặc triệu chứng tăng dần, Giữ lại bao bì và nhãn sản phẩm để xác định thành phần, Nếu người bệnh tỉnh táo và nuốt bình thường có thể cho uống từng ngụm nước nhỏ, Để người bệnh nghỉ ngơi tại nơi an toàn, Theo dõi nhịp tim và tri giác trong khi chờ cấp cứu, Nếu bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Nếu ngừng thở hoặc không có dấu hiệu tuần hoàn bình thường thì hồi sức tim phổi nếu đã được huấn luyện, Điều trị tại bệnh viện có thể bao gồm theo dõi tim mạch và điều chỉnh rối loạn điện giải theo chỉ định, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tiếp tục uống cà phê hoặc nước tăng lực, Không tự gây nôn, Không tự ý sử dụng thuốc an thần hoặc thuốc điều trị tim mạch, Không vận động gắng sức, Không cho người bất tỉnh uống nước, Không tự sử dụng thuốc giải độc, Không trì hoãn cấp cứu khi có biểu hiện co giật hoặc rối loạn nhịp tim

### Ngộ độc trà
- id: ngo-doc-tra
- aliases: ngộ độc trà đặc, ngộ độc nước trà, ngộ độc caffeine từ trà, ngộ độc chiết xuất trà, quá liều caffeine từ trà
- description: Ngộ độc trà có thể xảy ra khi hấp thu quá nhiều caffeine từ trà hoặc sử dụng sản phẩm chiết xuất trà có hàm lượng hoạt chất cao. Caffeine kích thích hệ thần kinh trung ương và tim mạch, gây hồi hộp, run tay, mất ngủ và rối loạn nhịp tim trong trường hợp nặng. Ngoài ra, trà bị nhiễm vi sinh vật hoặc hóa chất cũng có thể gây ngộ độc thực phẩm.
- routes: anuong
- severity: nang
- source: MedlinePlus — Caffeine overdose — https://medlineplus.gov/ency/article/002579.htm — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Caffeine — https://www.ncbi.nlm.nih.gov/books/NBK519490/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: Bồn chồn, lo lắng, run tay chân, mất ngủ, đau đầu, chóng mặt, buồn nôn, nôn ói, đau bụng, tim đập nhanh, hồi hộp, tăng huyết áp, tiểu nhiều, rối loạn nhịp tim, lú lẫn, co giật trong trường hợp nặng, tiêu chảy và đau bụng nếu trà bị nhiễm vi sinh vật
- firstAid: Ngừng ngay việc sử dụng loại trà nghi ngờ gây ngộ độc, Ngừng sử dụng các sản phẩm khác chứa caffeine, Gọi 115 nếu người bệnh có đau ngực hoặc khó thở hoặc co giật hoặc rối loạn ý thức, Đưa người bệnh đến cơ sở y tế nếu nôn ói nhiều hoặc tim đập nhanh kéo dài, Giữ lại bao bì và nhãn sản phẩm để cung cấp cho nhân viên y tế, Nếu tỉnh táo và nuốt bình thường có thể uống nước từng ngụm nhỏ, Theo dõi tri giác và nhịp tim, Nếu bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn, Nếu ngừng thở hoặc không có dấu hiệu tuần hoàn bình thường thì hồi sức tim phổi nếu đã được huấn luyện, Điều trị hỗ trợ và theo dõi tim mạch tại bệnh viện theo chỉ định, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tiếp tục uống trà nghi ngờ nhiễm bẩn, Không sử dụng thêm cà phê hoặc nước tăng lực, Không tự gây nôn, Không tự ý dùng thuốc điều trị tim mạch, Không cho người bất tỉnh uống nước, Không tự ý sử dụng thuốc giải độc, Không trì hoãn cấp cứu khi xuất hiện co giật hoặc rối loạn ý thức

### Ngộ độc măng
- id: ngo-doc-mang
- aliases: ngộ độc măng tươi, ngộ độc cyanide từ măng, ngộ độc cyanogenic glycoside, ngộ độc măng chưa chế biến kỹ
- description: Ngộ độc do ăn măng có chứa glycoside sinh cyanide, có thể giải phóng hydrogen cyanide (HCN) trong quá trình chế biến hoặc chuyển hóa trong cơ thể. Cyanide làm cản trở tế bào sử dụng oxy, gây thiếu oxy mô, ảnh hưởng chủ yếu đến hệ thần kinh, tim mạch và hô hấp. Mức độ ngộ độc phụ thuộc vào hàm lượng độc tố và lượng măng tiêu thụ.
- routes: anuong
- severity: nguyhip
- source: WHO — Food safety — https://www.who.int/news-room/fact-sheets/detail/food-safety — truy cập 2026-11-13StatPearls, NCBI Bookshelf — Cyanide Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK507796/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — trường hợp nặng xử trí như ngộ độc cyanid với hydroxocobalamin do bác sĩ chỉ định
- earlySymptoms: Buồn nôn, nôn, đau bụng, chóng mặt, đau đầu, mệt mỏi, lo lắng, thở nhanh, hồi hộp, lú lẫn, rối loạn ý thức, tụt huyết áp, co giật, hôn mê, rối loạn nhịp tim, suy hô hấp, ngừng tuần hoàn
- firstAid: Ngừng ngay việc ăn măng và không sử dụng tiếp phần măng hoặc nước luộc măng nghi nhiễm độc, Gọi 115 hoặc đưa người bệnh đến cơ sở cấp cứu gần nhất ngay khi nghi ngờ ngộ độc — không chờ xuất hiện triệu chứng nặng, Ghi nhận thời điểm ăn măng — loại măng — cách chế biến — lượng đã ăn và số người cùng ăn, Giữ lại mẫu măng hoặc nước luộc măng và thông tin về thực phẩm để cung cấp cho nhân viên y tế — không nếm hoặc ngửi mẫu, Đánh giá tri giác và hô hấp — theo dõi nhịp thở và mạch trong khi chờ cấp cứu, Nếu người bệnh còn tỉnh và nuốt bình thường thì để nghỉ ở tư thế thoải mái — không tự ý cho ăn uống hoặc dùng thuốc, Nếu người bệnh bất tỉnh nhưng còn thở thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn thì gọi cấp cứu và tiến hành hồi sức tim phổi bằng phương tiện bảo hộ hoặc thiết bị hỗ trợ nếu người sơ cứu đã được huấn luyện, Nhân viên y tế ưu tiên bảo đảm đường thở — hỗ trợ thông khí và oxy — ổn định tuần hoàn, Điều trị đặc hiệu bằng thuốc giải độc cyanide như hydroxocobalamin hoặc phác đồ phù hợp theo chỉ định của bác sĩ, Theo dõi sát tri giác — hô hấp — tuần hoàn và các biến chứng tại cơ sở y tế, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tự gây nôn hoặc móc họng, Không tự rửa dạ dày, Không tự ý sử dụng than hoạt hoặc thuốc giải độc, Không cho người bệnh uống sữa — rượu — nước chanh hoặc các chất khác để giải độc, Không cho người bệnh bất tỉnh hoặc co giật uống bất cứ thứ gì, Không trì hoãn việc gọi cấp cứu để chờ triệu chứng tự hết, Không tiếp tục sử dụng măng nghi ngờ còn độc tố, Không tự xử trí tại nhà khi có chóng mặt nhiều — nôn liên tục — lú lẫn — khó thở — co giật hoặc bất tỉnh

### Brodifacoum – Thuốc diệt chuột chống đông máu thế hệ mới
- id: brodifacoum
- aliases: Brodifacoum, thuốc diệt chuột chống đông máu, siêu warfarin, superwarfarin, thuốc diệt chuột thế hệ mới, ngộ độc brodifacoum
- description: Brodifacoum là thuốc diệt chuột chống đông máu thuộc nhóm superwarfarin, có tác dụng kéo dài và độc tính cao. Chất này ức chế enzym vitamin K epoxide reductase tại gan, làm giảm khả năng tái tạo vitamin K dạng hoạt động, từ đó cản trở quá trình tổng hợp các yếu tố đông máu II, VII, IX và X. Hậu quả là rối loạn đông máu kéo dài, gây xuất huyết dưới da, niêm mạc và xuất huyết nội tạng. Triệu chứng thường xuất hiện chậm sau phơi nhiễm và tình trạng rối loạn đông máu có thể kéo dài nhiều tuần đến nhiều tháng.
- routes: anuong, da
- severity: nguyhip
- source: WHO/IPCS INCHEM — Brodifacoum (PIM 077) — https://www.inchem.org/documents/pims/chemical/pim077.htm — truy cập 2026-11-13US EPA — Recognition and Management of Pesticide Poisonings — https://www.epa.gov/pesticide-worker-safety/recognition-and-management-pesticide-poisonings — truy cập 2026-11-13
- antidote: Vitamin K1 (phytomenadione) uống hoặc truyền — truyền huyết tương tươi đông lạnh khi đang xuất huyết nặng
- earlySymptoms: không có triệu chứng vài ngày đầu, sau đó chảy máu lợi, chảy máu cam, tiểu ra máu, bầm tím, kinh nguyệt ra nhiều
- severeSymptoms: xuất huyết tiêu hóa, xuất huyết não, tụt huyết áp, sốc, giảm thể tích máu tuần hoàn
- firstAid: Bảo đảm an toàn cho người sơ cứu — tránh tiếp xúc trực tiếp với bả chuột hoặc chất nôn, Ngừng phơi nhiễm — đưa nạn nhân ra khỏi khu vực có hóa chất nếu bảo đảm an toàn, Phơi nhiễm qua da — cởi bỏ quần áo nhiễm bẩn và rửa vùng da tiếp xúc bằng nước sạch và xà phòng, Gọi 115 hoặc liên hệ trung tâm chống độc — thông báo nghi ngờ ngộ độc Brodifacoum ngay cả khi chưa xuất hiện triệu chứng, Đưa nạn nhân đến bệnh viện để kiểm tra đông máu vì biểu hiện xuất huyết có thể xuất hiện muộn, Đánh giá ABC — kiểm tra đường thở hô hấp tuần hoàn và hỗ trợ chức năng sống khi cần thiết, Nếu có chảy máu — dùng gạc sạch ép trực tiếp lên vị trí chảy máu bên ngoài nếu có thể thực hiện an toàn, Theo dõi dấu hiệu xuất huyết — chảy máu cam chảy máu chân răng bầm tím bất thường tiểu máu hoặc đi ngoài phân đen, Nếu có dấu hiệu xuất huyết nội tạng hoặc rối loạn tri giác — chuyển cấp cứu ngay, Tại bệnh viện — xét nghiệm PT/INR và công thức máu, đánh giá chức năng gan thận và tình trạng mất máu, Điều trị đặc hiệu tại bệnh viện — sử dụng vitamin K1 theo chỉ định và theo dõi đáp ứng đông máu, Trường hợp xuất huyết nặng — bác sĩ có thể chỉ định huyết tương tươi đông lạnh hoặc phức hợp prothrombin để bổ sung yếu tố đông máu, Theo dõi PT/INR kéo dài và tái khám định kỳ vì nguy cơ rối loạn đông máu tái phát sau khi ngừng điều trị, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Chờ xuất hiện xuất huyết mới đưa đi bệnh viện, Tự ý sử dụng vitamin K1 hoặc thuốc cầm máu, Tự gây nôn, Tự rửa dạ dày, Tự ý sử dụng than hoạt, Cho người bất tỉnh uống bất cứ thứ gì, Tự ý ngừng điều trị khi thấy hết chảy máu, Dùng tay trần thu gom bả chuột hoặc chất nôn, Tự điều trị tại nhà khi nghi ngờ đã nuốt phải thuốc diệt chuột

### Podophyllin – Chất độc từ nhựa cây chân vịt
- id: podophyllin
- aliases: Podophyllin, nhựa cây chân vịt, Podophyllum resin, Podophyllotoxin, Podophyllum peltatum, Podophyllum hexandrum, độc chất cây chân vịt, ngộ độc Podophyllin
- description: Podophyllin là hỗn hợp nhựa thực vật được chiết xuất từ thân rễ và rễ của một số loài thuộc chi Podophyllum. Thành phần có độc tính quan trọng là podophyllotoxin, có tác dụng ức chế sự hình thành vi ống và quá trình phân chia tế bào. Ngộ độc có thể xảy ra khi nuốt phải nhựa cây hoặc chế phẩm chứa Podophyllin, sử dụng thuốc bôi không đúng cách hoặc hấp thu quá mức qua da và niêm mạc. Chất độc gây tổn thương đường tiêu hóa, hệ thần kinh trung ương và ngoại biên, tủy xương, gan và thận. Trường hợp nặng có thể dẫn đến suy hô hấp, suy đa cơ quan và tử vong.
- routes: anuong, da, mat
- severity: nguyhip
- source: PMC — A Rare Case of Podophyllin Poisoning: Early Intervention is Lifesaving — https://pmc.ncbi.nlm.nih.gov/articles/PMC7435106/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — than hoạt sớm, thẩm phân máu trong ngộ độc nặng
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau bụng, nhức đầu — vài giờ sau khi nuốt
- severeSymptoms: lú lẫn, ảo giác, co giật, hôn mê, giảm tiểu cầu và bạch cầu, suy thận, suy gan, viêm đa dây thần kinh ngoại biên kéo dài
- firstAid: Bảo đảm an toàn cho người sơ cứu — tránh tiếp xúc trực tiếp với nhựa cây hoặc chế phẩm chứa Podophyllin, Ngừng phơi nhiễm — đưa nạn nhân ra khỏi nguồn độc, Phơi nhiễm qua da — cởi bỏ quần áo nhiễm độc và rửa vùng da bằng nhiều nước sạch cùng xà phòng nhẹ, Phơi nhiễm qua mắt — rửa mắt liên tục bằng nước sạch và đến cơ sở y tế, Nghi nuốt phải Podophyllin — gọi 115 hoặc liên hệ trung tâm chống độc và chuyển nạn nhân đến bệnh viện ngay cả khi chưa có triệu chứng, Không tự gây nôn và không tự ý cho uống sữa hoặc dầu ăn, Đánh giá ABC — kiểm tra đường thở hô hấp tuần hoàn và hỗ trợ chức năng sống khi cần thiết, Theo dõi tri giác và thần kinh — chú ý lú lẫn co giật tê bì yếu cơ và giảm phản xạ, Theo dõi hô hấp — phát hiện sớm khó thở hoặc yếu cơ hô hấp, Tại bệnh viện — đánh giá công thức máu chức năng gan thận điện giải và tình trạng thần kinh, Trường hợp nặng — hồi sức tích cực và hỗ trợ hô hấp tuần hoàn theo chỉ định, Khử nhiễm đường tiêu hóa — chỉ được bác sĩ chuyên khoa chống độc cân nhắc khi có chỉ định và bảo đảm an toàn đường thở, Điều trị chủ yếu là hỗ trợ chức năng cơ quan vì chưa có thuốc giải độc đặc hiệu được công nhận, Theo dõi kéo dài để phát hiện suy tủy xương tổn thương thần kinh và suy gan thận xuất hiện muộn
- avoid: Tự ý sử dụng nhựa cây chân vịt làm thuốc, Nuốt chế phẩm chứa Podophyllin, Tự ý bôi Podophyllin lên diện rộng hoặc niêm mạc, Tự gây nôn, Tự rửa dạ dày, Tự ý sử dụng than hoạt, Tự dùng thuốc giải độc hoặc thuốc điều trị tại nhà, Chà xát mạnh vùng da nhiễm độc, Cho người bất tỉnh uống bất cứ thứ gì, Trì hoãn cấp cứu khi xuất hiện rối loạn tri giác hoặc yếu cơ

### Axit Oxalic – Chất độc gây kết tủa oxalat
- id: axit-oxalic
- aliases: Axit Oxalic, Oxalic acid, oxalat, độc chất oxalat, ngộ độc oxalic acid, tinh thể calci oxalat, chất tẩy rửa chứa axit oxalic
- description: Axit Oxalic là hợp chất hữu cơ có trong một số thực vật như đại hoàng, rau bina và một số loại thực phẩm khác, đồng thời được sử dụng trong các sản phẩm tẩy rửa và xử lý bề mặt. Khi hấp thu quá mức, oxalat kết hợp với calci tạo thành calci oxalat ít tan, làm giảm calci máu và có thể hình thành tinh thể lắng đọng trong ống thận, gây tổn thương thận cấp. Ngộ độc nặng có thể gây rối loạn điện giải, co giật, rối loạn nhịp tim và suy thận cấp.
- routes: anuong, da, mat, hohap
- severity: nguyhip
- source: PubChem — Oxalic Acid — https://pubchem.ncbi.nlm.nih.gov/compound/Oxalic-acid — truy cập 2026-11-13CDC — Oxalic acid — IDLH documentation — https://www.cdc.gov/niosh/idlh/144627.html — truy cập 2026-11-13
- antidote: Canxi gluconat hoặc canxi clorid truyền tĩnh mạch do bác sĩ chỉ định
- earlySymptoms: sưng và bỏng miệng, chảy nhiều nước bọt, nôn, tiêu chảy, tê và co rút cơ do hạ canxi máu
- severeSymptoms: co giật, kéo dài QT, rối loạn nhịp tim, suy thận cấp, ngừng tim
- firstAid: Bảo đảm an toàn cho người sơ cứu — tránh tiếp xúc trực tiếp với hóa chất, Ngừng phơi nhiễm — đưa nạn nhân ra khỏi nguồn hóa chất nếu thực hiện an toàn, Phơi nhiễm qua da — cởi bỏ quần áo nhiễm hóa chất và rửa vùng tiếp xúc bằng nhiều nước sạch, Phơi nhiễm qua mắt — rửa mắt liên tục bằng nước sạch và chuyển đến cơ sở y tế, Phơi nhiễm qua hô hấp — đưa nạn nhân đến nơi có không khí trong lành nếu có thể thực hiện an toàn, Gọi 115 hoặc liên hệ trung tâm chống độc khi nghi ngờ nuốt phải lượng hóa chất đáng kể, Không tự gây nôn và không tự ý trung hòa axit bằng hóa chất khác, Đánh giá ABC — kiểm tra đường thở hô hấp tuần hoàn và hỗ trợ chức năng sống khi cần thiết, Chuyển ngay đến bệnh viện nếu có đau bụng nôn nhiều yếu cơ co giật hoặc rối loạn tri giác, Tại bệnh viện — đánh giá calci máu điện giải chức năng thận và điện tâm đồ, Điều trị hạ calci máu có triệu chứng bằng calci theo chỉ định của bác sĩ, Theo dõi lượng nước tiểu và chức năng thận, Trường hợp suy thận nặng — đánh giá chỉ định lọc máu, Theo dõi rối loạn điện giải và biến chứng tim mạch
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự dùng chất kiềm để trung hòa axit, Tự ý uống calci hoặc thuốc giải độc, Tự cho than hoạt, Cho người bất tỉnh uống bất cứ thứ gì, Tiếp xúc tay trần với hóa chất, Trì hoãn cấp cứu khi có co giật hoặc rối loạn nhịp tim

### Ngộ độc cà chua xanh (α-tomatine)
- id: ngo-doc-ca-chua-xanh
- aliases: ngộ độc cà chua xanh, ngộ độc tomatine, alpha-tomatine poisoning, green tomato poisoning, ngộ độc lá cà chua
- description: Cà chua chưa chín chứa glycoalkaloid tự nhiên, chủ yếu là α-tomatine. Hàm lượng thường giảm khi quả chín. Ăn lượng lớn quả chưa chín hoặc sử dụng lá và thân cây cà chua làm thực phẩm có thể gây rối loạn tiêu hóa và các biểu hiện toàn thân. Hiện chưa có bằng chứng rõ ràng về ngộ độc cấp ở người do ăn lượng cà chua xanh thông thường.
- routes: anuong
- severity: nhe
- source: PubChem — Tomatine — https://pubchem.ncbi.nlm.nih.gov/compound/Tomatine — truy cập 2026-11-13EFSA — Glycoalkaloids in potatoes: public health risks assessed — https://www.efsa.europa.eu/en/news/glycoalkaloids-potatoes-public-health-risks-assessed — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ
- earlySymptoms: đắng miệng, buồn nôn, nôn, đau bụng, tiêu chảy, nhức đầu
- severeSymptoms: lú lẫn, uể oải, yếu cơ, nhìn mờ, rối loạn nhịp tim, khó thở — chỉ khi ăn lượng rất lớn
- firstAid: Ngừng ăn cà chua xanh hoặc sản phẩm nghi gây triệu chứng, Ghi nhận loại thực phẩm lượng ăn ước tính và thời điểm ăn, Súc miệng và nhổ bỏ phần thức ăn còn trong miệng, Không tự gây nôn, Không tự dùng than hoạt hoặc thuốc giải độc, Liên hệ nhân viên y tế nếu ăn lượng lớn hoặc xuất hiện buồn nôn nôn đau bụng hay tiêu chảy, Gọi 115 nếu người bệnh nôn ói liên tục đau bụng dữ dội lơ mơ ngất co giật hoặc khó thở, Nếu người bệnh giảm ý thức không cho ăn uống, Nếu bất tỉnh nhưng còn thở bình thường đặt nằm nghiêng an toàn, Giữ lại thông tin hoặc hình ảnh loại cà chua và thực phẩm đã ăn để cung cấp cho nhân viên y tế, Tại bệnh viện đánh giá đường thở hô hấp tuần hoàn tri giác và tình trạng mất nước, Điều trị chủ yếu là hỗ trợ và xử trí triệu chứng, Bù nước và điện giải theo đánh giá của nhân viên y tế, Theo dõi và đánh giá các nguyên nhân ngộ độc thực phẩm khác nếu biểu hiện không phù hợp
- avoid: Ăn số lượng lớn cà chua chưa chín, Ăn lá và thân cây cà chua, Tự gây nôn, Tự dùng than hoạt hoặc thuốc giải độc, Cho người lơ mơ hoặc bất tỉnh ăn uống, Nhầm lẫn α-tomatine trong cà chua với α-solanine trong khoai tây, Chủ quan khi có triệu chứng nặng hoặc kéo dài

## Khí độc & phóng xạ

### Ozone (O3 — nồng độ cao)
- id: ozone-o3
- aliases: ozone tầng mặt đất, khí ozone nồng độ cao, O3, ô nhiễm ozone
- description: Khí oxy hóa mạnh hình thành từ phản ứng quang hóa giữa oxit nitơ và hợp chất hữu cơ bay hơi. Tác động chính là kích ứng đường thở và giảm chức năng phổi khi hít phải. Đây là tác động môi trường và hô hấp, không phải ngộ độc toàn thân cấp tính.
- routes: hohap
- severity: nang
- source: US EPA — Health Effects of Ozone in the General Population — https://www.epa.gov/ozone-pollution-and-your-patients-health/health-effects-ozone-general-population — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — đưa ra khỏi nguồn phơi nhiễm và điều trị hỗ trợ
- earlySymptoms: ho, rát họng, tức ngực, đau rát ngực khi hít sâu, khò khè, khó thở
- severeSymptoms: tổn thương phổi và suy hô hấp — có thể xuất hiện chậm 12 đến 24 giờ, tím tái
- firstAid: Đưa nạn nhân ra khỏi khu vực ô nhiễm đến nơi có không khí sạch nếu thực hiện an toàn, Gọi 115 nếu khó thở nhiều đau ngực tím tái hoặc triệu chứng tăng nhanh, Cho nạn nhân nghỉ ngơi và tránh gắng sức, Nới lỏng quần áo chật và theo dõi nhịp thở ý thức, Hỗ trợ thuốc điều trị hen hoặc bệnh hô hấp theo đơn sẵn có của chính người bệnh nếu phù hợp, Chuyển đến cơ sở y tế nếu ho khó thở khò khè hoặc đau ngực kéo dài, Nhân viên y tế đánh giá oxy máu và chức năng hô hấp đồng thời điều trị hỗ trợ theo tình trạng
- avoid: Không tiếp tục ở lại khu vực ô nhiễm, Không tự ý quay lại khu vực có nồng độ ozone cao, Không gắng sức khi đang khó thở, Không tự ý sử dụng thuốc giãn phế quản hoặc corticosteroid của người khác

### Bụi Amiăng (Asbestos)
- id: amiang-asbestos
- aliases: amiăng, asbestos, bụi sợi amiăng, bệnh bụi phổi amiăng, asbestosis
- description: Amiăng là nhóm khoáng chất dạng sợi. Hít phải các sợi amiăng có thể khiến chúng lưu lại trong phổi và màng phổi, gây viêm và xơ hóa phổi sau thời gian dài. Phơi nhiễm kéo dài làm tăng nguy cơ ung thư phổi và ung thư trung biểu mô màng phổi. Bệnh thường có thời gian tiềm tàng nhiều năm.
- routes: hohap
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Asbestosis — https://www.ncbi.nlm.nih.gov/books/NBK555985/ — truy cập 2026-11-13
- antidote: Không có thuốc giải — ngắt phơi nhiễm và theo dõi y tế lâu dài
- earlySymptoms: khó thở khi gắng sức, ho khan, tức ngực — xuất hiện muộn 10 đến 20 năm sau phơi nhiễm
- severeSymptoms: suy hô hấp tiến triển, tăng áp phổi và suy tim phải, ung thư phổi hoặc ung thư màng phổi (mesothelioma)
- firstAid: Nếu phát hiện bụi amiăng phát tán thì rời khỏi khu vực theo lối an toàn và tránh làm bụi bay thêm, Không tự thu gom hoặc xử lý vật liệu nghi chứa amiăng, Gọi 115 nếu xuất hiện khó thở cấp đau ngực nhiều tím tái hoặc ho ra máu, Nếu đã tiếp xúc nhưng chưa có triệu chứng thì ghi nhận thời gian và hoàn cảnh tiếp xúc, thay quần áo nghi nhiễm và tắm rửa theo hướng dẫn an toàn, Không giũ quần áo nghi nhiễm trong nhà hoặc nơi đông người, Khám chuyên khoa hô hấp hoặc y học lao động để đánh giá nguy cơ và lập kế hoạch theo dõi, Nếu có bệnh phổi liên quan amiăng thì điều trị hỗ trợ và theo dõi biến chứng tại cơ sở chuyên khoa
- avoid: Không quét khô hoặc dùng chổi làm phát tán bụi, Không dùng máy hút bụi thông thường để hút bụi amiăng, Không khoan cắt phá dỡ hoặc tự lấy mẫu vật liệu nghi chứa amiăng, Không tự kết luận mắc bệnh chỉ dựa trên một lần tiếp xúc, Không hút thuốc lá

### Bụi Silic (Silica)
- id: silic-silica
- aliases: bụi silic tinh thể, silica tinh thể hô hấp, silicon dioxide, bệnh bụi phổi silic, silicosis
- description: Bụi silic tinh thể có thể phát sinh trong một số hoạt động khai thác mỏ, xây dựng và gia công vật liệu. Hít phải bụi mịn trong thời gian dài gây viêm và xơ hóa phổi, dẫn đến bệnh bụi phổi silic. Phơi nhiễm rất cao có thể gây thể bệnh cấp tính tiến triển nhanh; bệnh cũng làm tăng nguy cơ lao phổi và một số bệnh khác.
- routes: hohap
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Silicosis — https://www.ncbi.nlm.nih.gov/books/NBK594245/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — ngắt phơi nhiễm và theo dõi y tế
- earlySymptoms: ho khan, khó thở khi gắng sức — có thể không có triệu chứng nhiều năm
- severeSymptoms: khó thở nặng và suy hô hấp, tăng áp phổi, suy tim phải, dễ mắc lao phổi
- firstAid: Khi xảy ra sự cố phát tán bụi, đưa người bị phơi nhiễm ra nơi có không khí sạch nếu an toàn, Gọi 115 nếu khó thở nặng đau ngực tím tái hoặc giảm ý thức, Cho nghỉ ngơi và theo dõi nhịp thở, Không quay lại khu vực nhiều bụi khi chưa được xác nhận an toàn, Nếu có ho kéo dài khó thở hoặc tiền sử tiếp xúc nghề nghiệp thì khám chuyên khoa hô hấp hoặc y học lao động, Bác sĩ đánh giá bằng khai thác nghề nghiệp chụp X-quang hoặc CT ngực và đo chức năng hô hấp, Người đã được chẩn đoán cần tránh phơi nhiễm tiếp và được theo dõi biến chứng
- avoid: Không tiếp tục làm việc trong môi trường phát sinh bụi khi chưa kiểm soát phơi nhiễm, Không quét khô hoặc thổi khí nén làm bụi phát tán, Không tự ý xử lý vật liệu tạo bụi, Không hút thuốc lá, Không bỏ qua triệu chứng ho kéo dài hoặc khó thở tiến triển

### Beryllium (Berili)
- id: beryllium-berili
- aliases: berili, beryllium, bụi berili, bệnh phổi berili mạn tính, chronic beryllium disease
- description: Beryllium là kim loại có thể gây mẫn cảm miễn dịch và bệnh phổi dạng u hạt ở người tiếp xúc. Hít phải bụi hoặc khói chứa beryllium có thể gây kích ứng và tổn thương phổi cấp khi phơi nhiễm nặng; phơi nhiễm kéo dài ở người đã mẫn cảm có thể dẫn đến bệnh phổi berili mạn tính, với triệu chứng xuất hiện sau nhiều tháng hoặc nhiều năm.
- routes: hohap, da
- severity: nguyhip
- source: ATSDR — Beryllium — ToxFAQs — https://wwwn.cdc.gov/tsp/ToxFAQs/ToxFAQsDetails.aspx?faqid=184&toxid=33 — truy cập 2026-11-13PMC — Pathology and Mineralogy of the Pneumoconioses — https://pmc.ncbi.nlm.nih.gov/articles/PMC11617341/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — corticoid do bác sĩ chỉ định
- earlySymptoms: ho, khó thở, mệt mỏi, sụt cân, đau khớp, đổ mồ hôi đêm
- severeSymptoms: suy hô hấp tiến triển, xơ phổi, tăng áp phổi, suy tim phải
- firstAid: Đưa nạn nhân ra khỏi khu vực có bụi hoặc khói chứa beryllium đến nơi có không khí sạch nếu thực hiện an toàn, Gọi 115 nếu khó thở nhiều đau ngực tím tái hoặc rối loạn ý thức, Tránh tiếp xúc trực tiếp với bụi và quần áo nhiễm bẩn, Nếu da tiếp xúc với bụi thì rửa sạch bằng nước và xà phòng khi đã ở nơi an toàn, Không làm phát tán bụi trong quá trình thay quần áo hoặc vệ sinh, Khám chuyên khoa hô hấp hoặc y học lao động khi có tiền sử phơi nhiễm, ho kéo dài hoặc khó thở, Bác sĩ có thể chỉ định xét nghiệm BeLPT đo chức năng hô hấp và chẩn đoán hình ảnh, Điều trị bệnh phổi berili mạn tính do bác sĩ chuyên khoa quyết định và có thể bao gồm corticosteroid khi bệnh ảnh hưởng đáng kể đến chức năng phổi
- avoid: Không tiếp tục tiếp xúc với bụi hoặc khói chứa beryllium, Không tự vệ sinh khu vực nhiễm bụi, Không giũ quần áo nhiễm bẩn, Không tự ý dùng corticosteroid hoặc thuốc điều trị, Không bỏ qua triệu chứng hô hấp xuất hiện muộn sau phơi nhiễm

### Hơi Radon
- id: radon
- aliases: khí Radon, Rn-222, khí phóng xạ tự nhiên, phơi nhiễm radon trong nhà
- description: Radon là khí phóng xạ tự nhiên không màu không mùi không vị, hình thành từ quá trình phân rã phóng xạ của uranium trong đất đá. Khí có thể xâm nhập và tích tụ trong nhà, tầng hầm, hầm mỏ hoặc nơi thông khí kém. Hít phải radon và các sản phẩm phân rã phóng xạ trong thời gian dài làm tăng nguy cơ ung thư phổi. Radon thường không gây triệu chứng cấp tính ngay sau khi hít phải.
- routes: hohap
- severity: nguyhip
- source: WHO — Radon — https://www.who.int/news-room/fact-sheets/detail/radon-and-health — truy cập 2026-11-13
- antidote: Không có thuốc giải — tránh phơi nhiễm lâu dài, cai thuốc lá
- earlySymptoms: không có triệu chứng cấp tính sau phơi nhiễm
- severeSymptoms: ung thư phổi sau nhiều năm phơi nhiễm — ho kéo dài, ho ra máu, khó thở, sụt cân
- firstAid: Nếu nghi ngờ nồng độ radon trong công trình cao thì rời khỏi khu vực và thông báo người phụ trách an toàn, Không tự ý vào hầm hoặc khu vực kín để kiểm tra, Liên hệ đơn vị chuyên môn để đo nồng độ radon trong không khí, Nếu có kết quả radon cao cần thực hiện biện pháp giảm nồng độ như thông khí và hệ thống hút radon dưới nền do đơn vị có chuyên môn thực hiện, Người có tiền sử phơi nhiễm kéo dài cần trao đổi với cơ sở y tế về nguy cơ sức khỏe và theo dõi hô hấp, Nếu xuất hiện khó thở cấp đau ngực hoặc ho ra máu cần khám cấp cứu vì đây không phải biểu hiện đặc hiệu của radon
- avoid: Không dựa vào mùi hoặc màu sắc để nhận biết radon, Không tự ý đoán nồng độ radon, Không tiếp tục sử dụng khu vực có kết quả đo vượt mức khuyến cáo khi chưa được đánh giá và xử lý, Không tự ý sửa chữa hệ thống thông khí hoặc kết cấu nền móng khi chưa có chuyên môn, Không hút thuốc lá vì hút thuốc làm tăng đáng kể nguy cơ ung thư phổi liên quan radon

### Acrolein
- id: acrolein
- aliases: acrolein, acraldehyde, propenal, khí acrolein, khói dầu mỡ cháy khét
- description: Acrolein là hợp chất aldehyde dễ bay hơi có khả năng kích ứng mạnh mắt và đường hô hấp. Chất có thể phát sinh trong khói từ quá trình đốt cháy không hoàn toàn và khi dầu mỡ bị đun quá nóng hoặc cháy. Hít phải có thể gây kích ứng niêm mạc, co thắt đường thở và tổn thương phổi; phơi nhiễm nặng có nguy cơ gây phù phổi xuất hiện muộn.
- routes: hohap, mat, da, anuong
- severity: nang
- source: ATSDR — Acrolein — ToxFAQs — https://wwwn.cdc.gov/tsp/ToxFAQs/ToxFAQsDetails.aspx?faqid=555&toxid=102 — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — đưa ra khỏi nguồn phơi nhiễm và điều trị hỗ trợ
- earlySymptoms: chảy nước mắt và bỏng rát mắt, ho, ngạt mũi, rát họng, thở chậm lại
- severeSymptoms: co thắt phế quản, phù phổi, xuất huyết phổi, khó thở dữ dội, ngừng thở
- firstAid: Nhanh chóng rời khỏi khu vực có khói hoặc hơi acrolein đến nơi có không khí sạch nếu thực hiện an toàn, Không quay lại khu vực có khói để lấy đồ hoặc cứu người khi không có bảo hộ phù hợp, Gọi 115 nếu khó thở đau tức ngực ho nhiều khò khè hoặc tiếp xúc với khói đậm đặc, Cho nạn nhân nghỉ ngơi và theo dõi nhịp thở ý thức, Nếu mắt tiếp xúc với hóa chất thì rửa nhẹ nhàng bằng nước sạch liên tục ít nhất 15 phút, Nếu da tiếp xúc với hóa chất thì cởi bỏ quần áo nhiễm bẩn khi an toàn và rửa da bằng nhiều nước, Nhân viên y tế đánh giá đường thở hô hấp tuần hoàn và SpO2, Hỗ trợ oxy và thông khí nếu có chỉ định, Theo dõi tại cơ sở y tế khi phơi nhiễm đáng kể vì tổn thương phổi và phù phổi có thể xuất hiện muộn, Điều trị chủ yếu là hỗ trợ hô hấp và xử trí biến chứng theo chỉ định chuyên môn, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Không tiếp tục hít khói hoặc hơi hóa chất, Không tự ý quay lại khu vực cháy hoặc nhiều khói, Không dùng khăn ướt hoặc khẩu trang thông thường để xem đó là biện pháp bảo vệ đầy đủ trong môi trường hóa chất, Không tự ý dùng thuốc điều trị hô hấp của người khác, Không trì hoãn khám khi có ho khó thở hoặc đau ngực sau phơi nhiễm, Không hô hấp nhân tạo trực tiếp miệng-miệng khi chưa loại trừ nguy cơ nhiễm bẩn, Tự gây nôn hoặc móc họng

### Ngộ độc Ricin
- id: ngo-doc-ricin
- aliases: ngộ độc ricin, ricin poisoning, ricin toxicity, độc tố thầu dầu
- description: Ricin là độc tố protein có nguồn gốc tự nhiên, có khả năng ức chế quá trình tổng hợp protein trong tế bào, gây tổn thương nhiều cơ quan. Mức độ ngộ độc phụ thuộc vào đường phơi nhiễm và tình trạng người bệnh. Có thể gây tổn thương đường tiêu hóa, phổi, gan, thận và hệ tuần hoàn.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Ricin Toxicity — https://www.ncbi.nlm.nih.gov/books/NBK441948/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ tích cực tại bệnh viện
- earlySymptoms: nuốt: nôn, tiêu chảy có thể ra máu, đau quặn bụng, mất nước nặng, hít: ho, sốt, tức ngực, khó thở
- severeSymptoms: tụt huyết áp và sốc, co giật, tiểu ra máu, suy thận, suy gan, phù phổi, ngừng thở
- firstAid: Nhanh chóng gọi 115 khi nghi ngờ phơi nhiễm ricin, Đưa người bệnh rời khỏi khu vực nghi nhiễm nếu có thể thực hiện an toàn, Không chạm tay trần vào bột chất lạ quần áo hoặc vật dụng nghi nhiễm, Không tự gây nôn và không tự cho người bệnh uống bất cứ thứ gì để giải độc, Nếu mắt bị phơi nhiễm cần báo ngay cho nhân viên cấp cứu và thực hiện hướng dẫn rửa mắt an toàn, Nếu người bệnh khó thở tím tái hoặc giảm ý thức cần ưu tiên cấp cứu hô hấp tuần hoàn, Nếu người bệnh bất tỉnh nhưng còn thở bình thường đặt nằm nghiêng an toàn, Giữ lại thông tin về thời điểm và đường phơi nhiễm nhưng không tự thu gom hoặc vận chuyển mẫu nghi nhiễm, Tại bệnh viện đánh giá đường thở hô hấp tuần hoàn và chức năng các cơ quan, Điều trị chủ yếu là hỗ trợ hô hấp tuần hoàn bù dịch và xử trí biến chứng, Hiện chưa có thuốc giải độc đặc hiệu được sử dụng thường quy
- avoid: Tự gây nôn, Tự rửa dạ dày, Tự dùng than hoạt, Tự thu gom hoặc lau dọn chất nghi nhiễm, Chạm trực tiếp vào bột hoặc vật dụng nghi nhiễm, Tự sử dụng thuốc giải độc, Chờ xuất hiện triệu chứng nặng mới đi cấp cứu

### Ngộ độc Polonium-210
- id: ngo-doc-polonium
- aliases: ngộ độc polonium, polonium-210 poisoning, Po-210, nhiễm xạ polonium, nhiễm độc phóng xạ polonium
- description: Polonium-210 là đồng vị phóng xạ phát ra hạt alpha. Nguy cơ nghiêm trọng chủ yếu xảy ra khi chất phóng xạ đi vào bên trong cơ thể qua đường tiêu hóa, hô hấp hoặc vết thương hở. Chất này có thể gây tổn thương tế bào và cơ quan nội tạng, đặc biệt là tủy xương, gan, thận và đường tiêu hóa.
- routes: anuong, hohap, da
- severity: nguyhip
- source: PMC — Polonium 210, exposed — https://pmc.ncbi.nlm.nih.gov/articles/PMC3550089/ — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — điều trị hỗ trợ, ghép tủy trong ca nặng
- earlySymptoms: buồn nôn, nôn, tiêu chảy, chán ăn, sốt, mệt mỏi — xuất hiện trong vài giờ đến vài ngày
- severeSymptoms: suy tủy xương: nhiễm trùng nặng, xuất huyết dưới da và niêm mạc, mất nước và rối loạn điện giải, sốc, tử vong
- firstAid: Gọi 115 và thông báo rõ nghi ngờ phơi nhiễm chất phóng xạ, Không tự tiếp xúc hoặc thu gom vật liệu nghi chứa polonium, Không đưa người khác vào khu vực nghi nhiễm, Không ăn uống hoặc sử dụng vật dụng có khả năng bị nhiễm bẩn, Chờ hướng dẫn của lực lượng ứng phó sự cố phóng xạ và nhân viên y tế, Nếu người bệnh có khó thở giảm ý thức hoặc rối loạn tuần hoàn cần ưu tiên cấp cứu ABC, Không trì hoãn hồi sức chức năng sống để thực hiện các biện pháp xử lý nhiễm bẩn, Tại bệnh viện đánh giá đường thở hô hấp tuần hoàn và tiền sử phơi nhiễm, Chuyển đánh giá đến đơn vị có chuyên môn về y học phóng xạ và chống độc, Xét nghiệm chuyên biệt có thể bao gồm định lượng polonium trong nước tiểu và theo dõi công thức máu, Đánh giá tổn thương tủy xương gan thận và đường tiêu hóa, Điều trị nhiễm bẩn bên trong phải do chuyên gia y học phóng xạ và chống độc quyết định, Không tự gây nôn, không móc họng và không tự cho uống than hoạt hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế
- avoid: Tự xử lý vật liệu phóng xạ, Tự thu gom hoặc vận chuyển mẫu nghi nhiễm, Tự sử dụng thuốc giải độc hoặc thuốc tạo phức, Tự ý sử dụng kali iodid để điều trị nhiễm polonium, Cho rằng không có triệu chứng ban đầu nghĩa là không bị nhiễm, Đưa người không có bảo hộ vào khu vực nghi nhiễm, Tự gây nôn hoặc móc họng

### Ngộ độc Botulinum toxin
- id: ngo-doc-botulinum
- aliases: ngộ độc botulinum, botulism, botulinum toxin poisoning, độc tố thần kinh botulinum, ngộ độc thịt hộp
- description: Botulinum toxin là độc tố thần kinh do một số vi khuẩn Clostridium sinh ra. Độc tố làm gián đoạn dẫn truyền thần kinh đến cơ, gây liệt mềm đối xứng thường bắt đầu ở các dây thần kinh sọ và có thể lan xuống các cơ hô hấp. Ngộ độc có thể liên quan đến thực phẩm nhiễm độc tố, vết thương nhiễm vi khuẩn hoặc ngộ độc ở trẻ nhỏ.
- routes: anuong, da
- severity: nguyhip
- source: StatPearls, NCBI Bookshelf — Botulism — https://www.ncbi.nlm.nih.gov/books/NBK459273/ — truy cập 2026-11-13CDC — Clinical Overview of Botulism — https://www.cdc.gov/botulism/hcp/clinical-overview/ — truy cập 2026-11-13
- antidote: Kháng độc tố botulinum (huyết thanh ngựa 7 giá với người trên 1 tuổi, immunoglobulin người với trẻ nhỏ) do bác sĩ chỉ định sớm
- earlySymptoms: nhìn đôi, sụp mi, khó nuốt, nói khó, khô miệng, liệt dây thần kinh sọ đối xứng
- severeSymptoms: yếu cơ đối xứng lan từ trên xuống, liệt mềm toàn thân, suy hô hấp, ngừng thở
- firstAid: Gọi 115 ngay khi nghi ngờ ngộ độc botulinum, Đưa người bệnh đến cơ sở y tế có khả năng hồi sức hô hấp, Không chờ xuất hiện liệt toàn thân hoặc suy hô hấp mới đi cấp cứu, Không tự gây nôn hoặc tự dùng thuốc điều trị, Không cho người bệnh ăn uống nếu có biểu hiện khó nuốt hoặc giảm ý thức, Nếu người bệnh bất tỉnh nhưng còn thở bình thường đặt nằm nghiêng an toàn, Theo dõi sát khả năng nói nuốt và hô hấp trong khi chờ cấp cứu, Cung cấp thông tin về thực phẩm đã ăn và thời điểm xuất hiện triệu chứng, Không tự xử lý hoặc nếm thực phẩm nghi nhiễm, Tại bệnh viện đánh giá chức năng dây thần kinh sọ sức cơ khả năng nuốt và chức năng hô hấp, Xét nghiệm có thể tìm độc tố trong huyết thanh phân thức ăn hoặc mẫu bệnh phẩm phù hợp, Không chờ kết quả xét nghiệm mới điều trị khi nghi ngờ lâm sàng cao, Bác sĩ chỉ định kháng độc tố botulinum càng sớm càng tốt khi có chỉ định, Hỗ trợ thông khí và hồi sức tích cực nếu xuất hiện suy hô hấp, Theo dõi kéo dài vì tình trạng liệt có thể cần nhiều tuần hoặc nhiều tháng để hồi phục
- avoid: Tự gây nôn, Tự dùng thuốc giải độc, Tự điều trị tại nhà, Cho người bệnh khó nuốt ăn uống, Chờ kết quả xét nghiệm mới đến bệnh viện, Chủ quan khi người bệnh vẫn tỉnh táo nhưng xuất hiện nói khó hoặc sụp mi

### Ngộ độc Batrachotoxin (BTX)
- id: ngo-doc-batrachotoxin
- aliases: ngộ độc batrachotoxin, BTX poisoning, độc tố ếch phi tiêu, độc tố ếch độc, batrachotoxin toxicity
- description: Batrachotoxin là độc tố alkaloid có trong một số loài ếch phi tiêu độc, đặc biệt thuộc nhóm Phyllobates. Độc tố tác động lên kênh natri phụ thuộc điện thế của tế bào thần kinh và cơ, làm rối loạn hoạt động điện sinh lý. Ngộ độc có thể gây rối loạn thần kinh cơ, rối loạn nhịp tim, suy tuần hoàn và ngừng tim.
- routes: da, anuong
- severity: nguyhip
- source: PubChem — Batrachotoxin — https://pubchem.ncbi.nlm.nih.gov/compound/Batrachotoxin — truy cập 2026-11-13
- antidote: Không có thuốc giải đặc hiệu — hồi sức tim phổi, điều trị hỗ trợ
- earlySymptoms: tê và bỏng rát môi miệng, đắng miệng, buồn nôn, chóng mặt, yếu cơ, vã mồ hôi, chảy nhiều nước bọt
- severeSymptoms: co giật cơ, rung thất và loạn nhịp tim, ngừng tim, ngừng thở
- firstAid: Ngừng tiếp xúc với động vật hoặc vật liệu nghi nhiễm và gọi 115, Không tiếp tục cầm nắm hoặc kiểm tra động vật nghi có độc, Tránh để chất nghi nhiễm tiếp xúc với da mắt miệng và người xung quanh, Không tự gây nôn nếu nghi nuốt phải độc tố, Nếu có tiếp xúc với mắt hoặc da cần báo ngay cho nhân viên cấp cứu và làm theo hướng dẫn xử lý an toàn, Theo dõi ý thức nhịp thở và tuần hoàn trong khi chờ cấp cứu, Nếu người bệnh bất tỉnh nhưng còn thở bình thường đặt nằm nghiêng an toàn, Nếu người bệnh ngừng thở hoặc không có dấu hiệu tuần hoàn gọi cấp cứu và thực hiện hồi sinh tim phổi nếu đã được huấn luyện, Tại bệnh viện đánh giá đường thở hô hấp tuần hoàn và thực hiện điện tâm đồ, Theo dõi liên tục nhịp tim huyết áp và các dấu hiệu rối loạn điện giải, Điều trị chủ yếu là hỗ trợ hô hấp tuần hoàn và xử trí rối loạn nhịp tim, Hiện chưa có thuốc giải độc đặc hiệu được công nhận để điều trị ngộ độc BTX
- avoid: Tự bắt hoặc cầm nắm ếch nghi có độc, Chạm tay trần vào động vật hoặc vật liệu nghi nhiễm, Tự gây nôn, Tự sử dụng thuốc chống loạn nhịp hoặc thuốc giải độc, Ăn hoặc nếm động vật không rõ nguồn gốc, Trì hoãn cấp cứu khi có tê yếu cơ hoặc hồi hộp bất thường

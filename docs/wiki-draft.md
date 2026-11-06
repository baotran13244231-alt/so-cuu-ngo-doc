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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- firstAid: Bảo đảm an toàn hiện trường trước — không để người sơ cứu thành nạn nhân thứ hai, Ngừng phơi nhiễm — đưa nạn nhân ra khỏi nguồn độc đến nơi thoáng khí nếu làm được an toàn, Gọi 115 hoặc trung tâm chống độc — báo tên sản phẩm/hoạt chất/thời điểm/đường tiếp xúc/triệu chứng và bệnh nền nếu biết, Đánh giá ABC ngay — đường thở (A)/hô hấp (B)/tuần hoàn (C) — hỗ trợ oxy và thông khí nếu suy hô hấp, Đánh giá D và E — tri giác/đồng tử/co giật/đường huyết — tìm dấu vết phơi nhiễm và mùi và bao bì, Không trì hoãn can thiệp sống còn để hoàn tất hỏi bệnh hoặc chờ xét nghiệm, Giữ lại bao bì/nhãn/vỏ thuốc hoặc ảnh sản phẩm hoặc mẫu thức ăn/dịch nôn — không nếm hay ngửi mẫu, Khi đã có triệu chứng nặng thì ưu tiên hồi sức chức năng sống và thuốc giải độc cần thiết trước các biện pháp chống độc khác, Chỉ dùng thuốc giải độc đặc hiệu khi có chỉ định của nhân viên y tế
- avoid: Tự gây nôn, Tự rửa dạ dày, Dùng acid hoặc kiềm để trung hòa hóa chất đã nuốt, Tự cho than hoạt, Cho uống sữa hoặc dầu ăn, Cho uống rượu, Tự dùng thuốc giải độc, Cho người bất tỉnh uống bất cứ thứ gì, Chạm tay trần vào hóa chất hoặc chất nôn hoặc quần áo nhiễm độc, Vào khu vực khí độc hoặc hầm giếng hoặc phòng kín để cứu người khi không có bảo hộ và huấn luyện, Nếm hoặc ngửi mẫu để nhận diện chất độc

### Khử nhiễm theo đường tiếp xúc
- id: khu-nhiem
- aliases: khử nhiễm, khử độc, hạn chế hấp thu, tẩy độc, sơ cứu theo đường tiếp xúc
- description: Cách khử nhiễm và hạn chế hấp thu theo từng đường phơi nhiễm. Thủ thuật đường tiêu hóa chỉ do nhân viên y tế quyết định.
- routes: hohap, da, mat, anuong
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- firstAid: Hô hấp — đưa nạn nhân khỏi vùng độc đến nơi thoáng khí và bảo đảm an toàn cho người cứu hộ, Hô hấp — hỗ trợ hô hấp và cho oxy theo tình trạng, Da — cởi bỏ quần áo nhiễm độc, Da — rửa da bằng nhiều nước và xà phòng phù hợp, Da — người cứu hộ tránh tiếp xúc thứ cấp và dùng quy trình khử nhiễm riêng với hóa chất đặc biệt, Mắt — rửa liên tục bằng nước hoặc nước muối sinh lý NaCl 0.9%, Mắt — sau khi rửa thì đánh giá chuyên khoa mắt, Tiêu hóa — không tự gây nôn thường quy — đặc biệt tránh khi giảm tri giác hoặc co giật hoặc nguy cơ sặc hoặc đã uống chất ăn mòn và hydrocarbon, Tiêu hóa — than hoạt chỉ dùng khi chất độc hấp phụ được và đường thở phù hợp — không hiệu quả với alcohol hoặc kim loại hoặc chất ăn mòn, Tiêu hóa — rửa dạ dày không phải thủ thuật thường quy — chỉ cân nhắc ở ca chọn lọc có nguy cơ nghiêm trọng và đường thở đã được bảo vệ, Tiêu hóa — không trung hòa acid-kiềm tại nhà — thủ thuật khử nhiễm do nhân viên y tế hoặc toxicologist quyết định
- avoid: Tự gây nôn thường quy, Tự rửa dạ dày tại nhà, Tự dùng than hoạt tại nhà, Trung hòa acid-kiềm tại nhà, Can thiệp gây sặc hoặc làm tổn thương thêm, Chạm tay trần vào chất nôn hoặc quần áo nhiễm độc

### Thuốc giải độc thường gặp
- id: thuoc-giai-thuong-gap
- aliases: thuốc giải độc, antidote, giải độc, bảng thuốc giải
- description: Bảng đối chiếu nhanh độc chất với thuốc hoặc biện pháp đặc hiệu. Không nêu liều, không tự dùng tại nhà.
- routes: anuong, hohap, tiem
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Thuốc giải độc không thay thế hồi sức hỗ trợ và chỉ dùng theo chỉ định của nhân viên y tế.
- firstAid: Paracetamol → N-acetylcysteine (NAC), Opioid → naloxone kèm hỗ trợ thông khí, Phospho hữu cơ → atropine (oxime theo chỉ định), Methanol → fomepizole hoặc ethanol (lọc máu khi cần), Cyanide → hydroxocobalamin hoặc phác đồ giải độc thích hợp — cấp cứu tức thì và không chờ xét nghiệm nếu nghi ngờ cao, CO → oxy 100% (cân nhắc oxy cao áp), Methemoglobin → methylene blue ở ca phù hợp (lưu ý G6PD), Rắn độc → huyết thanh kháng nọc đúng loại khi có chỉ định, Thuốc giải độc không thay thế hồi sức hỗ trợ — theo dõi tái phát độc tính và biến chứng, Không tự dùng thuốc giải độc tại nhà — chỉ dùng theo chỉ định của nhân viên y tế
- avoid: Tự mua hoặc tự dùng NAC thay cho cấp cứu, Tự pha hoặc dùng bộ thuốc giải cyanid tại nhà, Dùng ethanol để giải độc, Chờ xác nhận xét nghiệm mới xử trí khi nghi ngờ cyanide cao

## Hóa chất gia dụng

### Cloramin B / nước tẩy clo
- id: cloramin
- aliases: chloramine, tẩy trắng, bleach
- description: Chất tẩy rửa phổ biến; gây bỏng ăn/da, hơi khí kích ứng hô hấp.
- routes: anuong, da, mat, hohap
- severity: nang
- source: Giáo trình Độc chất học, ĐH Y Dược TP.HCM
- earlySymptoms: bỏng rát miệng, nôn, sặc, ho, chảy nước mắt
- severeSymptoms: khó thở, mất tiếng, ho ra máu, đau bụng dữ dội, hôn mê
- firstAid: Nếu dính da thì xả ngay nước sạch 15–20 phút, Nếu dính mắt thì rửa mắt nước sạch liên tục 15 phút rồi đến viện, Nếu uống thì KHÔNG gây nôn và cho uống một ít nước để loãng (nếu tỉnh), Gọi 115 hoặc đưa ngay cơ sở y tế
- avoid: Gây nôn, Uống giấm/chanh trung hòa, Uống nước khi hôn mê

## Thuốc

### Barbiturat
- id: barbiturat
- description: Thuốc an thần nhóm dẫn xuất acid barbituric; quá liều ức chế thần kinh trung ương gây hôn mê và suy hô hấp.
- routes: anuong
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn ngủ tăng dần, giảm phản xạ, thở chậm và nông, hạ thân nhiệt, đồng tử giãn nhưng còn phản xạ ánh sáng
- severeSymptoms: mất phản xạ gân xương và giác mạc, giảm thông khí, hạ huyết áp, trụy tuần hoàn, hôn mê, suy thận cấp
- firstAid: Gọi 115 hoặc đưa ngay đến cơ sở y tế, Bảo đảm đường thở thông thoáng và theo dõi nhịp thở, Không tự gây nôn và không tự cho uống than hoạt, Mang theo vỏ thuốc cùng các thuốc đã dùng, Tại bệnh viện bác sĩ cân nhắc than hoạt hoặc lọc máu theo từng trường hợp
- avoid: Tự gây nôn, Tự cho uống than hoạt tại nhà, Uống thêm rượu hoặc thuốc an thần khác, Chờ triệu chứng nặng mới đi viện

### Benzodiazepin
- id: benzodiazepin
- description: Nhóm thuốc an thần gây ngủ gà và giảm tri giác; nguy cơ suy hô hấp tăng khi dùng chung rượu hoặc opioid.
- routes: anuong
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn ngủ, chóng mặt, lơ mơ, giảm tỉnh táo
- severeSymptoms: giảm tri giác sâu, hôn mê, suy giảm hô hấp, bất thường điện tâm đồ - kéo dài khoảng QTc
- firstAid: Gọi 115 hoặc đến bệnh viện ngay nếu lơ mơ nhiều hoặc khó đánh thức, Nếu bất tỉnh nhưng còn thở bình thường thì đặt nằm nghiêng an toàn và theo dõi hô hấp, Không gây nôn và không cho ăn uống, Không tự xử trí bằng thuốc tại nhà, Mang theo vỏ thuốc và tên chế phẩm đã dùng
- avoid: Tự gây nôn, Cho ăn uống khi đang lơ mơ, Uống thêm rượu hoặc thuốc an thần khác, Tự dùng thuốc giải độc tại nhà

### Paracetamol
- id: paracetamol
- description: Thuốc giảm đau hạ sốt; quá liều gây tổn thương gan do chất chuyển hóa NAPQI. Không có triệu chứng sớm không có nghĩa là an toàn.
- routes: anuong
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: N-acetylcysteine (NAC)
- earlySymptoms: có thể không có triệu chứng, buồn nôn, nôn, chán ăn, khó chịu vùng bụng
- severeSymptoms: đau vùng bụng trên bên phải, dấu hiệu tổn thương gan, suy gan cấp, rối loạn đông máu, hạ đường huyết, tổn thương thận, rối loạn ý thức
- firstAid: Nghi ngờ dùng quá liều thì đi cấp cứu ngay kể cả khi chưa có triệu chứng, Gọi 115 hoặc đến cơ sở y tế, Mang theo vỏ hộp hoặc ảnh nhãn thuốc, Không gây nôn và không tự uống thuốc giải độc, Không chờ theo dõi tại nhà, Tại bệnh viện bác sĩ định lượng paracetamol trong máu và xét nghiệm chức năng gan
- avoid: Tự gây nôn, Tự dùng N-acetylcysteine thay cho cấp cứu, Chờ có triệu chứng mới đi viện, Dùng trùng nhiều chế phẩm cùng chứa paracetamol

## Thuốc BVTV & diệt chuột

### Clo hữu cơ (DDT / lindan / cyclodien)
- id: clo-huu-co
- aliases: DDT, lindan, cyclodien, thuốc trừ sâu clo hữu cơ
- description: Nhóm thuốc trừ sâu clo hữu cơ kích thích hệ thần kinh; một số chất bền trong môi trường và tích lũy trong mô mỡ.
- routes: da, hohap, anuong, mat
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn nôn, nôn, tiêu chảy, đau đầu, kích động, run
- severeSymptoms: co giật, liệt thần kinh, suy hô hấp, trụy tuần hoàn, tổn thương gan thận, rối loạn huyết học
- firstAid: Ra khỏi vùng phơi nhiễm ngay, Cởi bỏ quần áo nhiễm bẩn và để riêng trong túi kín, Rửa da bằng nước và xà phòng khi làm được an toàn, Rửa mắt bằng nước sạch nếu bị bắn vào mắt, Gọi 115 hoặc đưa ngay tới cơ sở y tế, Mang nhãn sản phẩm theo nếu lấy được an toàn
- avoid: Dùng dầu sữa hoặc rượu để giải độc, Tự gây nôn, Chờ triệu chứng nặng mới đi viện

### Phospho hữu cơ (thuốc trừ sâu ức chế cholinesterase)
- id: phospho-huu-co
- aliases: lân hữu cơ, organophosphate, thuốc trừ sâu ức chế cholinesterase, hội chứng cholinergic
- description: Nhóm thuốc trừ sâu ức chế acetylcholinesterase gây hội chứng cholinergic; dấu hiệu đặc trưng là tăng tiết và co đồng tử.
- routes: da, hohap, anuong, mat
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Atropin theo đáp ứng lâm sàng và oxime (ví dụ pralidoxime) do bác sĩ tại cơ sở y tế quyết định
- earlySymptoms: tăng tiết nước bọt, chảy nước mắt, vã mồ hôi, tăng tiết dịch phế quản, co đồng tử (đồng tử co nhỏ), co thắt phế quản, nhịp tim chậm, nôn, tiêu chảy, giật bó cơ
- severeSymptoms: yếu cơ, liệt cơ hô hấp, tăng tiết phế quản nặng, lo âu, lú lẫn, co giật, hôn mê
- firstAid: Người cứu hộ mang phương tiện bảo hộ và tránh chạm thuốc hoặc dịch nôn, Đưa người bệnh ra khỏi vùng phun tới nơi thoáng khí, Cởi bỏ quần áo nhiễm bẩn và đóng gói riêng, Rửa da bằng nước và xà phòng khi làm được an toàn, Hút dịch tiết và hỗ trợ đường thở ngay khi có thể, Gọi 115 và nói rõ nghi ngộ độc phospho hữu cơ
- avoid: Tự tiêm atropin hoặc pralidoxime, Để người cứu hộ tiếp xúc trực tiếp thuốc và chất nôn, Chờ hết tăng tiết mới đưa đi viện

### Carbamat
- id: carbamat
- aliases: carbofuran, carbamate, thuốc trừ sâu carbamat
- description: Nhóm thuốc trừ sâu ức chế cholinesterase gây hội chứng cholinergic; diễn tiến và vai trò oxime khác phospho hữu cơ nên phải đánh giá từng chất.
- routes: da, hohap, anuong
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Atropin khi có hội chứng muscarin rõ theo chỉ định bác sĩ; oxime cân nhắc tùy hoạt chất
- earlySymptoms: tăng tiết dịch, co đồng tử, co thắt phế quản, nôn, tiêu chảy, nhịp tim bất thường
- severeSymptoms: giật bó cơ, yếu cơ, rối loạn tri giác, suy hô hấp
- firstAid: Đưa người bệnh ra khỏi vùng phơi nhiễm, Khử nhiễm da bằng nước và xà phòng khi làm được an toàn, Cởi bỏ quần áo nhiễm và để riêng trong bao kín, Gọi 115 hoặc đưa ngay tới cơ sở y tế, Mang nhãn hoạt chất theo để bác sĩ xác định thuốc
- avoid: Tự xử trí tại nhà, Tự gây nôn, Mặc định giống hệt phospho hữu cơ rồi chờ đợi

### Nereistoxin và dẫn xuất (cartap)
- id: nereistoxin
- aliases: cartap, nereistoxine, thuốc trừ sâu cartap
- description: Nhóm thuốc bảo vệ thực vật gây biểu hiện thần kinh – cơ; không mặc định gây hội chứng ức chế cholinesterase.
- routes: anuong, hohap, da, mat
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, đau đầu, chóng mặt, mệt, tê bì, yếu cơ, đi đứng không vững, kích ứng da mắt hoặc đường hô hấp
- severeSymptoms: co giật, rối loạn ý thức, suy hô hấp, rối loạn tuần hoàn
- firstAid: Đưa người bệnh ra nơi thoáng khí nếu việc này an toàn cho người sơ cứu, Tránh chạm trực tiếp hóa chất và quần áo nhiễm bẩn, Rửa vùng da hoặc mắt bằng nhiều nước sạch khi làm được an toàn, Cởi bỏ quần áo nhiễm và để riêng trong bao kín, Gọi 115 hoặc trung tâm chống độc ngay, Mang nhãn hoặc ảnh bao bì theo
- avoid: Gây nôn, Cho uống sữa rượu dầu hoặc thuốc, Coi đây là ngộ độc ức chế cholinesterase điển hình

### Phosphua nhôm / phosphua kẽm (kẽm phosphid)
- id: phosphua-nhom-kem
- aliases: kẽm phosphid, zinc phosphide, aluminium phosphide, phosphine, bả chuột viên
- description: Chế phẩm diệt sinh vật gây hại giải phóng khí phosphine khi gặp độ ẩm hoặc môi trường acid; gây độc tim mạch và nhiều cơ quan, nguy hiểm cả cho người cứu hộ.
- routes: anuong, hohap, da
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn nôn, nôn, đau bụng, bồn chồn, lú lẫn, kích động, hồi hộp
- severeSymptoms: co giật, hôn mê, nhịp tim bất thường, tụt huyết áp, suy tuần hoàn, khó thở, suy hô hấp, hạ đường huyết, rối loạn điện giải
- firstAid: Gọi 115 hoặc đưa tới bệnh viện ngay khi nghi nuốt phải, Không gây nôn và không cho uống sữa rượu dầu hoặc thuốc, Không tự rửa dạ dày hoặc dùng than hoạt, Nếu đang co giật hoặc lơ mơ thì không cho gì vào miệng, Bảo đảm khu vực xung quanh an toàn cho người bệnh, Giữ lại nhãn hoặc ảnh bao bì nếu lấy được an toàn
- avoid: Tự dùng chất được quảng cáo là giải độc, Chờ triệu chứng nặng mới cấp cứu, Cho ăn uống khi đang co giật hoặc rối loạn ý thức

### Strychnin
- id: strychnin
- aliases: strychnine, mã tiền, thuốc diệt chuột strychnin
- description: Chất gây co cứng và co giật cơ toàn thân từng cơn; cơn dễ khởi phát khi bị kích thích bởi ánh sáng hoặc tiếng động.
- routes: anuong, hohap, da
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: kích ứng da, nôn, đau bụng, tiêu chảy, mệt, buồn ngủ
- severeSymptoms: rối loạn cơ, rối loạn tim mạch, tổn thương gan thận, suy hô hấp
- firstAid: Cởi bỏ quần áo nhiễm bẩn, Rửa da và mắt bằng nhiều nước sạch, Tránh để người khác tiếp xúc thứ cấp với quần áo và chất nôn, Không gây nôn nếu đã nuốt phải, Không tự rửa dạ dày hoặc cho than hoạt, Liên hệ cấp cứu hoặc trung tâm chống độc
- avoid: Gây nôn, Tự rửa dạ dày, Tự cho than hoạt

### Dioxin
- id: dioxin
- aliases: TCDD, chất da cam, dioxin trong thuốc diệt cỏ
- description: Chất bền tan trong lipid và tích lũy trong cơ thể; gây đột biến và ung thư, tác hại môi trường kéo dài.
- routes: da, anuong, hohap
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- severeSymptoms: đột biến, ung thư
- firstAid: Cởi bỏ quần áo nhiễm bẩn, Rửa da và mắt bằng nhiều nước sạch, Tránh để người khác tiếp xúc thứ cấp với quần áo nhiễm, Không gây nôn nếu đã nuốt phải, Không tự rửa dạ dày hoặc cho than hoạt, Liên hệ cấp cứu hoặc trung tâm chống độc
- avoid: Gây nôn, Tự rửa dạ dày, Tự cho than hoạt

### DNOC
- id: dnoc
- aliases: dinitro-ortho-cresol, thuốc diệt cỏ DNOC, thuốc diệt cỏ gây sốt
- description: Thuốc diệt cỏ gây vã mồ hôi, khát và tim yếu; trường hợp nặng có sốt cao, khó thở và rối loạn tri giác.
- routes: da, hohap, anuong
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: vã mồ hôi, khát, mệt, tim yếu, tụt huyết áp
- severeSymptoms: sốt cao, khó thở, loạn nhịp, rối loạn tri giác
- firstAid: Cởi bỏ quần áo nhiễm bẩn, Rửa da và mắt bằng nhiều nước sạch, Tránh để người khác tiếp xúc thứ cấp với quần áo nhiễm, Không gây nôn nếu đã nuốt phải, Không tự rửa dạ dày hoặc cho than hoạt, Liên hệ cấp cứu hoặc trung tâm chống độc
- avoid: Gây nôn, Tự rửa dạ dày, Tự cho than hoạt

## Độc chất tự nhiên

### Ngộ độc nấm độc
- id: nam-doc
- aliases: nấm hoang dại, nấm rừng, ngộ độc nấm, ăn nhầm nấm độc
- description: Ăn phải nấm hoang dại không xác định được loài hoặc nhầm nấm độc với nấm ăn. Độc tố nấm gây tổn thương tiêu hóa, gan, thận hoặc hệ thần kinh tùy loài.
- routes: anuong
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, đau đầu, chóng mặt, mệt mỏi
- severeSymptoms: lú lẫn, yếu cơ, rối loạn thần kinh, rối loạn nhịp tim, suy giảm ý thức
- firstAid: Ngừng ăn và bỏ phần khoai tây nghi ngờ cùng phần đã chế biến từ củ hư hoặc mọc mầm, Liên hệ cơ sở y tế hoặc đến cấp cứu nếu đã ăn và có triệu chứng, Gọi 115 nếu nôn nhiều hoặc lơ mơ hoặc co giật hoặc khó thở, Không tự gây nôn và không tự dùng thuốc cầm tiêu chảy hay thuốc giải độc khi chưa có hướng dẫn, Giữ lại thông tin về thực phẩm và thời điểm ăn để cung cấp cho nhân viên y tế, Theo dõi sát tri giác và nhịp tim trong khi chờ cấp cứu
- avoid: Tiếp tục dùng phần khoai đã chế biến từ củ hư hoặc mọc mầm, Tự gây nôn, Tự dùng thuốc cầm tiêu chảy, Tự dùng thuốc giải độc

### Dị ứng dứa
- id: di-ung-dua
- aliases: dị ứng thơm, dị ứng trái thơm, bromelain, phản vệ do dứa
- description: Phản ứng quá mẫn với protein trong quả dứa sau khi ăn hoặc tiếp xúc. Bromelain và tính acid của dứa cũng có thể gây kích ứng niêm mạc miệng — kích ứng không đồng nghĩa với dị ứng miễn dịch.
- routes: anuong, da
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn nôn, nôn, đau bụng, tiêu chảy, mệt lả, chóng mặt, đau vùng hông lưng, tiểu ít
- severeSymptoms: vàng da, nước tiểu sẫm màu, suy thận cấp, rối loạn điện giải, toan chuyển hóa, suy đa cơ quan
- firstAid: Ngừng sử dụng mật cá và không ăn hoặc uống phần còn lại, Đến bệnh viện ngay kể cả khi chưa có triệu chứng vì tổn thương có thể xuất hiện muộn, Mang theo thông tin hoặc mẫu thực phẩm còn lại được bảo quản an toàn nếu có, Không tự gây nôn, Không uống rượu hoặc thuốc nam hoặc thuốc lợi tiểu, Theo dõi lượng nước tiểu và màu nước tiểu để báo cho nhân viên y tế
- avoid: Tự gây nôn, Uống rượu, Dùng thuốc nam, Dùng thuốc lợi tiểu, Dùng mật cá theo kinh nghiệm dân gian, Chờ triệu chứng mới đi viện

### Ngộ độc cá nóc (tetrodotoxin)
- id: ca-noc-tetrodotoxin
- aliases: cá nóc, tetrodotoxin, ngộ độc cá nóc, cá nóc mít
- description: Ăn cá nóc hoặc sản phẩm chế biến từ cá nóc có chứa tetrodotoxin. Độc tố chẹn kênh Na+ phụ thuộc điện thế gây dị cảm, yếu/liệt cơ và suy hô hấp; chế biến thông thường không phá hủy được độc tố.
- routes: anuong
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Không có thuốc giải độc đặc hiệu — điều trị hỗ trợ hô hấp và tuần hoàn tại bệnh viện
- earlySymptoms: tê quanh môi, tê lưỡi, tê đầu chi, cảm giác kiến bò, buồn nôn, nôn, đau bụng, chóng mặt
- severeSymptoms: yếu cơ, đi đứng khó, nói khó, nuốt khó, liệt cơ hô hấp, suy hô hấp, tụt huyết áp, rối loạn nhịp tim
- firstAid: Gọi 115 và đưa đến bệnh viện ngay khi nghi ngờ ăn cá nóc, Không để người bệnh tự đi lại, Theo dõi sát ý thức và hô hấp trong khi chờ trợ giúp, Không cho ăn uống nếu người bệnh tê lưỡi hoặc nuốt khó hoặc nôn hoặc lơ mơ, Không tự gây nôn, Gọi 115 ngay nếu người bệnh yếu cơ tăng nhanh hoặc thở yếu
- avoid: Để người bệnh tự đi lại, Cho ăn uống khi tê lưỡi hoặc nuốt khó, Tự gây nôn, Chờ hết tê mới đi viện, Tin rằng chế biến kỹ là loại bỏ được độc tố

### Ngộ độc nọc cóc
- id: noc-coc
- aliases: nọc cóc, ăn thịt cóc, tuyến cóc, ngộ độc cóc
- description: Ăn thịt cóc hoặc bộ phận lẫn tuyến độc, hoặc tiếp xúc/nuốt phải chất tiết từ tuyến da và tuyến mang tai của cóc. Độc tố ảnh hưởng đến tim và hệ tiêu hóa; nguy cơ tăng khi chế biến không đúng cách.
- routes: anuong, da
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: buồn nôn, nôn, đau bụng, chóng mặt, mệt, rối loạn ý thức, hồi hộp, choáng
- severeSymptoms: rối loạn nhịp tim, tụt huyết áp, co giật, ngất, rối loạn dẫn truyền tim, ngừng tuần hoàn
- firstAid: Gọi 115 hoặc đến bệnh viện ngay khi nghi ngờ ăn phải độc tố cóc, Ngừng ăn và giữ lại thông tin về món ăn cùng phần còn lại nếu có, Không tự gây nôn và không dùng mẹo dân gian, Không tự dùng thuốc điều trị rối loạn nhịp, Nếu người bệnh ngất hoặc không thở bình thường thì gọi 115 và làm theo hướng dẫn của tổng đài, Người đã được huấn luyện có thể thực hiện hồi sức tim phổi
- avoid: Tự gây nôn, Dùng mẹo dân gian, Tự dùng thuốc chống loạn nhịp, Chế biến cóc làm thực phẩm khi không bảo đảm loại bỏ tuyến độc, Chờ triệu chứng nặng mới đi viện

## Dung môi, khí, kim loại

### Cyanid (HCN và các muối cyanid)
- id: cyanid
- aliases: cyanide, axit xyanhydric, xyanua, kali xyanua, natri xyanua
- description: Ức chế cytochrome c oxidase gây thiếu oxy tế bào và toan lactic nặng. Gặp trong mạ kim loại, luyện quặng, khói cháy vật liệu chứa nitơ và một số hạt thực vật có glycosid sinh cyanid.
- routes: hohap, anuong, da
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Hydroxocobalamin hoặc phác đồ giải độc khác do nhân viên y tế quyết định
- earlySymptoms: đau đầu, chóng mặt, lo lắng, buồn nôn, nôn, thở nhanh
- severeSymptoms: rối loạn tri giác, co giật, tụt huyết áp, loạn nhịp, suy hô hấp, hôn mê, ngừng tuần hoàn, toan lactic nặng
- firstAid: Gọi 115 và báo nghi ngộ độc cyanid, Chỉ tiếp cận khi đã có phương tiện bảo hộ và đưa nạn nhân ra khỏi vùng nhiễm, Không chạm trực tiếp vào quần áo hoặc dịch tiết nhiễm độc, Cởi bỏ quần áo nhiễm và rửa da bằng nhiều nước sạch, Hỗ trợ đường thở và cho thở oxy nếu có, Đưa ngay cơ sở y tế để dùng thuốc giải độc
- avoid: Tự pha hoặc dùng bộ thuốc giải độc cyanid tại nhà, Chạm trực tiếp vào dịch tiết của nạn nhân, Chờ triệu chứng nặng mới đi viện

### Ethanol (ngộ độc rượu)
- id: ethanol
- aliases: rượu etylic, cồn, alcohol, ngộ độc rượu, rượu mạnh
- description: Ức chế thần kinh trung ương gây hạ đường huyết, hạ thân nhiệt và nguy cơ sặc. Nặng hơn khi phối hợp với opioid, barbiturat hoặc benzodiazepin.
- routes: anuong, hohap
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: nói nhiều, mất ức chế, giảm phối hợp vận động, đi loạng choạng, rung giật nhãn cầu, buồn nôn, nôn
- severeSymptoms: ngủ gà, hôn mê, mất phản xạ bảo vệ đường thở, thở chậm, hạ thân nhiệt, hạ đường huyết, tụt huyết áp, suy hô hấp
- firstAid: Đặt nạn nhân ở tư thế an toàn nếu còn tỉnh và không có chấn thương, Gọi cấp cứu nếu lơ mơ hoặc bất tỉnh và tuyệt đối không cho uống, Không để người say một mình, Theo dõi đường thở và nhịp thở liên tục, Báo nhân viên y tế về lượng và thời điểm uống cùng chất uống kèm, Đưa đi viện để kiểm tra đường huyết và điện giải
- avoid: Để người say một mình, Cố làm tỉnh bằng cà phê, Tắm lạnh hoặc ép vận động, Cho ăn uống khi lơ mơ

### Methanol (cồn công nghiệp)
- id: methanol
- aliases: methyl alcohol, cồn công nghiệp, rượu pha methanol, cồn tẩy
- description: Chuyển hóa thành formate gây toan chuyển hóa và tổn thương thị giác. Triệu chứng có thể xuất hiện muộn nên không được chờ biểu hiện ở mắt mới đi cấp cứu.
- routes: anuong, hohap, da
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Naloxone do người được huấn luyện hoặc nhân viên y tế sử dụng theo hướng dẫn
- earlySymptoms: buồn ngủ, giảm ý thức, thở chậm, đồng tử co nhỏ
- severeSymptoms: hôn mê, suy hô hấp, ngừng thở, tụt huyết áp, hạ thân nhiệt, tím tái, phù phổi
- firstAid: Gọi 115 ngay, Hỗ trợ hô hấp và thông khí là ưu tiên, Cho dùng naloxone theo hướng dẫn nếu có sẵn, Không để nạn nhân một mình, Không cho ăn uống khi lơ mơ, Theo dõi sát vì tác dụng giải độc có thể ngắn hơn tác dụng của thuốc
- avoid: Để nạn nhân một mình, Cho ăn uống khi lơ mơ, Dùng thuốc hoặc chất không rõ nguồn gốc

### Cocain và amphetamin / MDMA
- id: cocain-amphetamin
- aliases: cocain, amphetamin, MDMA, ecstasy, ma túy đá, chất kích thích
- description: Nhóm chất kích thích gây kích động, tăng thân nhiệt và biến chứng tim mạch, thần kinh. Sản phẩm bất hợp pháp thường không rõ thành phần.
- routes: hohap, anuong, tiem
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: kích động, bồn chồn, mất ngủ, giãn đồng tử, vã mồ hôi, tim đập nhanh, tăng huyết áp
- severeSymptoms: tăng thân nhiệt, đau ngực, loạn nhịp, co giật, hoang tưởng, rối loạn tâm thần, đột quỵ, tiêu cơ vân
- firstAid: Gọi 115, Giảm ánh sáng và tiếng ồn quanh nạn nhân, Theo dõi thân nhiệt và nhịp tim, Làm mát cơ thể nếu thân nhiệt tăng cao, Không giữ chặt hoặc trói nạn nhân đang kích động, Đưa đi viện để xử trí co giật và biến chứng tim mạch
- avoid: Tự dùng thuốc an thần, Tự dùng thuốc tim mạch, Để nạn nhân một mình khi đang kích động, Ủ ấm hoặc để nơi nóng

### Atropin và alcaloid kháng muscarin
- id: atropin
- aliases: cà độc dược, datura, scopamin, alcaloid kháng muscarin, cây họ Cà
- description: Có trong một số cây họ Cà như cà độc dược và các loài liên quan. Ngộ độc do ăn hoặc uống nhầm bộ phận cây hay quá liều thuốc chứa atropin.
- routes: anuong
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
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
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: tê ran ở miệng, tê lưỡi, tê đầu chi, dị cảm, chóng mặt, buồn nôn, nôn
- severeSymptoms: hạ thân nhiệt, tụt huyết áp, rối loạn nhịp tim nguy hiểm, suy hô hấp, ngừng tuần hoàn
- firstAid: Gọi cấp cứu ngay, Cho nạn nhân nằm yên và tránh vận động, Theo dõi mạch và nhịp thở liên tục, Mang theo mẫu dược liệu hoặc thang thuốc đã dùng, Không tự dùng thêm thuốc nam, Đưa đi viện để theo dõi tim mạch liên tục
- avoid: Tự dùng thêm thuốc nam, Tự uống chất gọi là giải độc tại nhà, Chờ hết tê mới đi viện, Ép nạn nhân vận động

### Carbon monoxide (CO)
- id: co
- aliases: carbon monoxide, khí than, khí lò, khí ủ than, CO
- description: Tạo carboxyhemoglobin làm giảm vận chuyển và sử dụng oxy. Khí không màu không mùi nên rất khó nhận biết; SpO₂ thông thường có thể không phản ánh đúng mức độ ngộ độc.
- routes: hohap
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Oxy nồng độ cao và oxy cao áp theo chỉ định
- earlySymptoms: đau đầu, chóng mặt, hoa mắt, buồn nôn, nôn, mệt, thở nhanh
- severeSymptoms: lú lẫn, kích động, mất định hướng, ngất, co giật, hôn mê, nhịp tim nhanh hoặc loạn nhịp, tụt huyết áp, suy hô hấp, di chứng trí nhớ và vận động
- firstAid: Mở cửa và tắt nguồn đốt nếu làm được an toàn, Chỉ vào vùng nhiễm khi đã có bảo hộ và huấn luyện, Đưa nạn nhân ra nơi thoáng khí, Gọi 115 ngay, Cho thở oxy nồng độ cao nếu có, Đưa đi viện kể cả khi đã tỉnh táo
- avoid: Vào phòng kín để cứu người khi không có bảo hộ, Tin vào chỉ số SpO₂ bình thường, Đốt than hoặc lò sưởi trong phòng kín, Ngủ lại trong phòng có nguồn đốt

### Nitrogen oxides (NOx: NO và NO₂)
- id: nox
- aliases: nitrogen oxides, NO, NO2, khí nitơ, hơi acid nitric, khói hàn
- description: Sinh ra từ khói thải xe cộ, đốt nhiên liệu, hàn hồ quang và sản xuất acid nitric. NO₂ gây kích ứng và tổn thương phổi, có thể tiến triển muộn sau vài giờ đến vài ngày.
- routes: hohap
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- earlySymptoms: ho, khó thở, đau ngực, khàn tiếng, nhức đầu, buồn nôn, mệt
- severeSymptoms: viêm phổi, co thắt phế quản, giảm oxy máu, phù phổi, tím tái, suy hô hấp, rối loạn tri giác, trụy tuần hoàn
- firstAid: Đưa nạn nhân ra khỏi khu vực nhiễm khí, Gọi 115, Cho thở oxy và hỗ trợ hô hấp theo tình trạng, Theo dõi sát vì tổn thương phổi có thể xuất hiện muộn, Đưa đi viện để đánh giá phù phổi, Khai báo nghề nghiệp và thời gian phơi nhiễm
- avoid: Quay lại khu vực nhiễm khí để cứu người khi không có trang bị chuyên dụng, Coi nhẹ khi thấy đỡ ho, Tự dùng thuốc giãn phế quản, Về nhà ngay sau khi hết triệu chứng

### Chất gây methemoglobin
- id: methemoglobin
- aliases: metHb, methemoglobin, nitrit, nitrat, anilin, dẫn xuất nitro thơm, clorat
- description: Sắt trong hemoglobin bị oxy hóa từ Fe2+ thành Fe3+ nên hemoglobin giảm khả năng vận chuyển oxy. Tác nhân thường gặp gồm nitrit, nitrat, anilin và dẫn xuất nitro thơm, clorat và một số chất oxy hóa mạnh.
- routes: anuong, hohap, da
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Methylene blue do bác sĩ chỉ định và cần lưu ý chống chỉ định như thiếu G6PD và tương tác thuốc
- earlySymptoms: da môi và đầu chi tím tái, đau đầu, chóng mặt, mệt mỏi, buồn nôn, khó thở, tim đập nhanh
- severeSymptoms: lú lẫn, rối loạn ý thức, co giật, hôn mê, thiếu oxy mô nghiêm trọng
- firstAid: Gọi 115 hoặc đưa ngay đến cơ sở cấp cứu, Đưa nạn nhân ra khỏi khu vực nhiễm độc nếu làm được an toàn, Cởi bỏ quần áo nhiễm bẩn khi an toàn, Rửa vùng da tiếp xúc bằng nhiều nước, Không tự gây nôn và không tự dùng thuốc giải độc, Theo dõi hô hấp và ý thức trong khi chờ cấp cứu
- avoid: Tự gây nôn, Tự dùng methylene blue, Chạm trực tiếp vào hóa chất dính trên da nạn nhân, Cho uống khi đã rối loạn ý thức

### Chì (Pb)
- id: chi
- aliases: lead, Pb, nhiễm chì, sơn chì, ắc quy chì
- description: Nguồn phơi nhiễm gồm sản xuất và tái chế ắc quy, luyện kim, hàn, sơn và vật liệu chứa chì, bụi đất và nước nhiễm chì. Trẻ em có nguy cơ tổn thương phát triển thần kinh.
- routes: hohap, anuong, da
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: EDTA calci dinatri hoặc DMSA do bác sĩ chỉ định theo nồng độ chì và triệu chứng
- earlySymptoms: đau bụng, nôn, mệt, thiếu máu, giảm khả năng tập trung
- severeSymptoms: đau bụng quặn, táo bón, thiếu máu, bệnh lý thần kinh ngoại biên, tổn thương thận, biểu hiện thần kinh nặng, ảnh hưởng phát triển thần kinh và học tập ở trẻ
- firstAid: Ngừng phơi nhiễm ngay, Tìm và loại bỏ nguồn chì trong nhà hoặc nơi làm việc, Rửa tay và vệ sinh nhà bằng khăn ẩm thay vì quét khô, Đưa đến cơ sở y tế để định lượng chì máu, Mang theo vật hoặc mẫu nghi chứa chì, Không tự dùng thuốc chelat
- avoid: Tự dùng thuốc chelat, Hút bụi khô hoặc quét bụi sơn chì, Cho trẻ chơi ở khu vực có bụi sơn cũ, Ăn uống tại nơi làm việc có bụi chì

### Arsen (As)
- id: arsen
- aliases: arsenic, As, thạch tín, asen, arsen vô cơ
- description: Có trong nước ngầm, đất, thực phẩm và môi trường bị nhiễm, trong khai khoáng, luyện kim và một số hóa chất bảo vệ thực vật cũ. Dạng vô cơ độc hơn dạng hữu cơ từ hải sản.
- routes: anuong, hohap, da
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Dimercaprol (BAL) hoặc DMSA do chuyên gia chống độc cân nhắc tùy dạng arsen và thời điểm
- earlySymptoms: đau bụng, nôn, tiêu chảy nhiều, mất nước, mệt
- severeSymptoms: tụt huyết áp, rối loạn nhịp, tổn thương gan, tổn thương thận, tổn thương thần kinh, thay đổi sắc tố da, dày sừng lòng bàn tay và bàn chân, thiếu máu
- firstAid: Ngừng phơi nhiễm ngay, Gọi 115 nếu nôn nhiều hoặc li bì, Bù nước bằng dung dịch oresol nếu còn tỉnh, Giữ ấm và theo dõi nhịp tim, Mang theo mẫu nước hoặc thực phẩm nghi nhiễm, Đưa đi viện để xét nghiệm arsen nước tiểu
- avoid: Tự dùng thuốc chelat, Tự gây nôn khi đã nôn nhiều, Uống nước giếng nghi nhiễm chưa được xét nghiệm, Chờ đỡ đau bụng mới đi viện

### Thủy ngân (Hg)
- id: thuy-ngan
- aliases: mercury, Hg, thủy ngân kim loại, muối thủy ngân vô cơ, methylmercury, nhiệt kế vỡ
- description: Thủy ngân kim loại trong nhiệt kế và bóng đèn gây độc chủ yếu qua hơi hít vào; muối vô cơ gây bỏng tiêu hóa; methylmercury tích lũy trong chuỗi thức ăn thủy sản.
- routes: hohap, anuong, da
- severity: nang
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: DMSA hoặc thuốc tạo phức khác do chuyên khoa cân nhắc; không dùng BAL với hơi thủy ngân và thủy ngân hữu cơ
- earlySymptoms: ho, khó thở, đau rát miệng, nôn, tiêu chảy, run tay, đau đầu, mất ngủ, dễ kích thích
- severeSymptoms: viêm phổi, xuất huyết tiêu hóa, sốc, suy thận cấp, viêm lợi, tăng tiết nước bọt, giảm trí nhớ, rối loạn phối hợp vận động và nói nghe, tổn thương phát triển thần kinh thai nhi
- firstAid: Đưa nạn nhân ra khỏi vùng có hơi thủy ngân, Gọi 115 nếu khó thở hoặc đau ngực, Cởi bỏ quần áo nhiễm và rửa da bằng nhiều nước, Mở cửa thông khí và không hút bụi thủy ngân tràn, Thu gom thủy ngân theo hướng dẫn môi trường hoặc y tế, Đưa đi viện để đánh giá hô hấp và thận
- avoid: Hút bụi hoặc quét thủy ngân đổ tràn bằng dụng cụ gia đình, Tự dùng BAL, Đun nóng hoặc đốt thủy ngân, Mang thai mà ăn nhiều cá lớn ăn thịt nghi nhiễm

### Acid vô cơ ăn mòn
- id: acid-vo-co
- aliases: acid sulfuric, acid nitric, acid clohydric, acid flohydric, H2SO4, HNO3, HCl, HF, nước ắc quy
- description: Gồm acid sulfuric, nitric, clohydric và hydrofluoric có trong công nghiệp phân bón, ắc quy, tẩy rửa và xử lý kim loại. Gây bỏng ăn mòn đường tiêu hóa, da, mắt và đường thở.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Không có chất trung hòa an toàn; điều trị đặc hiệu tại bệnh viện tùy loại acid
- earlySymptoms: đau rát miệng và họng, đau rát ngực và bụng, khó nuốt, nôn
- severeSymptoms: nôn ra máu, thủng đường tiêu hóa, sốc, suy hô hấp, phù phổi, bỏng và loét da, tổn thương giác mạc, giảm thị lực, hạ calci và rối loạn nhịp khi ngộ độc HF
- firstAid: Cởi bỏ ngay quần áo nhiễm và rửa da bằng nhiều nước sạch, Rửa mắt liên tục bằng nước sạch ít nhất 15 phút, Nếu hít phải thì đưa ra nơi thoáng khí và gọi 115, Nếu nuốt phải thì KHÔNG gây nôn và KHÔNG cho uống chất trung hòa, Không tự rửa dạ dày và không cho uống thêm bất kỳ chất nào, Đưa ngay cơ sở y tế để đánh giá bỏng và biến chứng
- avoid: Gây nôn, Trung hòa bằng kiềm hoặc bằng nước vôi, Tự rửa dạ dày, Cho uống sữa hoặc nước chanh, Chờ đỡ đau mới đi viện

### Kiềm ăn mòn
- id: kiem-an-mon
- aliases: NaOH, KOH, amoniac, xút, nước tẩy, kiềm ăn mòn, xi măng, hóa chất hồ bơi
- description: Gồm NaOH, KOH, amoniac và các chất tẩy rửa, tẩy trắng, sản phẩm vệ sinh công nghiệp, hóa chất hồ bơi và xi măng. Kiềm ăn mòn gây tổn thương sâu và lan rộng.
- routes: anuong, hohap, da, mat
- severity: nguyhip
- source: Hệ thống kiến thức ngộ độc — tài liệu nhóm (11/2026)
- antidote: Không có chất trung hòa an toàn; điều trị đặc hiệu tại bệnh viện
- earlySymptoms: đau rát miệng và họng, đau rát ngực và bụng, chảy nước bọt, khó nuốt, khàn tiếng
- severeSymptoms: nôn, xuất huyết tiêu hóa, ho, thở rít, khó thở, bỏng da, phồng rộp, loét, tổn thương giác mạc
- firstAid: Cởi bỏ ngay quần áo nhiễm và rửa da bằng nhiều nước sạch, Rửa mắt liên tục bằng nước sạch ít nhất 15 phút, Nếu hít phải thì đưa ra nơi thoáng khí và gọi 115, Nếu nuốt phải thì KHÔNG gây nôn và KHÔNG dùng acid để trung hòa, Không tự rửa dạ dày và không cho uống thêm bất kỳ chất nào, Đưa ngay cơ sở y tế để bảo vệ đường thở và đánh giá tổn thương thực quản dạ dày
- avoid: Gây nôn, Dùng acid hoặc giấm chanh để trung hòa, Tự rửa dạ dày, Cho uống nước khi đang nôn nhiều hoặc lơ mơ, Nằm ngửa khi đang chảy nước bọt nhiều

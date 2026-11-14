"""Sua cac loi noi dung uu tien cao theo 3 bao cao trong thu muc "wiki chuan hoa".

Chay: python tools/fix_content.py [--check]
Ghi truc tiep vao tools/raw/*.txt (nguon cua sync_wiki.py).
Chi sua gia tri; khong them key moi ngoai schema 16 key.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / 'tools' / 'raw'

CHLORINE_MMG = 'https://wwwn.cdc.gov/TSP/MMG/MMGDetails.aspx?mmgid=202&toxid=35'
POISON_CHLORINE = 'https://www.poison.org/articles/chlorine-gas'
CAUSTIC = 'https://www.ncbi.nlm.nih.gov/books/NBK557442/'

FIX = {
    # 3.1 Dioxin: bo "gay dot bien", tach hau qua dai han
    'dioxin': {
        'description': ('Chất ô nhiễm hữu cơ bền, tan trong lipid và tích lũy trong chuỗi thức ăn. Phơi nhiễm cấp '
                        'liều cao gây chloracne và thay đổi chức năng gan. Phơi nhiễm kéo dài liên quan đến ung '
                        'thư, suy giảm miễn dịch, rối loạn nội tiết tuyến giáp, suy giảm sinh sản và ảnh hưởng '
                        'phát triển thần kinh ở trẻ. TCDD là chất gây ung thư ở người nhưng không tác động trực '
                        'tiếp lên vật liệu di truyền, nên không mô tả là gây đột biến.'),
        'earlySymptoms': ('chloracne ở mặt và cổ và lưng, sạm da, mệt mỏi, buồn nôn, đau đầu'),
        'severeSymptoms': ('tổn thương gan tiến triển, tăng men gan, rối loạn chuyển hóa porphyrin, viêm da nặng '
                           'lan rộng, suy nhược kéo dài'),
        'diagnosis': ('Khai thác nguồn và thời gian phơi nhiễm, khám da tìm chloracne, xét nghiệm men gan và chức '
                      'năng tuyến giáp. Ung thư và rối loạn nội tiết là hậu quả dài hạn, không phải triệu chứng '
                      'cấp và không dùng để chẩn đoán phơi nhiễm cấp.'),
    },
    # 3.2 NOx: tach ro NO va NO2
    'nox': {
        'description': ('Hỗn hợp nitric oxide (NO) và nitrogen dioxide (NO₂) sinh ra từ khói thải, đốt nhiên liệu, '
                        'hàn hồ quang và sản xuất acid nitric. Hai khí có độc tính trọng tâm khác nhau: NO gây '
                        'methemoglobinemia nhanh và mạnh; NO₂ gây kích ứng và tổn thương phổi, có thể tiến triển '
                        'muộn sau vài giờ đến vài ngày.'),
        'earlySymptoms': ('ho, khó thở, đau ngực, khàn tiếng, nhức đầu, buồn nôn, mệt; tím tái không đáp ứng oxy '
                          'khi ngộ độc NO do methemoglobinemia'),
        'severeSymptoms': ('viêm phổi, co thắt phế quản, giảm oxy máu, phù phổi không do tim xuất hiện muộn, tím '
                           'tái, suy hô hấp, rối loạn tri giác, trụy tuần hoàn, methemoglobinemia'),
        'diagnosis': ('Khai thác nguồn phơi nhiễm và thời gian tiếp xúc; khí máu động mạch và SpO₂; đo '
                      'methemoglobin bằng co-oximetry khi nghi ngộ độc NO; X-quang ngực. Người có triệu chứng cần '
                      'theo dõi hô hấp trong môi trường kiểm soát vì phù phổi có thể xuất hiện muộn. Nitrit và '
                      'nitrat niệu không có giá trị quyết định điều trị.'),
    },
    # 3.3 HF: canh bao doc tinh toan than trong muc acid vo co
    'acid-vo-co': {
        'description': ('Gồm acid sulfuric, nitric, clohydric và hydrofluoric trong công nghiệp phân bón, ắc quy, '
                        'tẩy rửa và xử lý kim loại. Gây bỏng ăn mòn đường tiêu hóa, da, mắt và đường thở. Acid '
                        'flohydric (HF) khác các acid khác: dung dịch loãng vẫn ngấm sâu vào mô, gắn calci và '
                        'magnesi, gây hạ calci máu, hạ magnesi máu, tăng kali máu và rối loạn nhịp tim có thể đe '
                        'dọa tính mạng; biểu hiện toàn thân có thể xuất hiện chậm sau nhiều giờ.'),
        'earlySymptoms': ('đau rát miệng và họng, đau rát ngực và bụng, khó nuốt, nôn; với HF: đau da dữ dội, da '
                          'nhợt, tê vùng tiếp xúc'),
        'severeSymptoms': ('nôn ra máu, thủng đường tiêu hóa, sốc, suy hô hấp, phù phổi, bỏng và loét da, tổn '
                           'thương giác mạc, giảm thị lực; với HF: hạ calci máu, hạ magnesi máu, tăng kali máu, '
                           'khoảng QT kéo dài, loạn nhịp thất'),
        'diagnosis': ('Đánh giá ABC và nội soi tiêu hóa khi có chỉ định. Với HF phải đo calci, magnesi, kali máu và '
                      'làm điện tâm đồ, theo dõi tim mạch liên tục vì điện giải có thể còn bình thường lúc đầu dù '
                      'nguy cơ loạn nhịp đã có.'),
        'antidote': ('Không có chất trung hòa an toàn. Với HF, calci là điều trị đặc hiệu và chỉ thực hiện tại cơ '
                     'sở y tế, không tự làm tại nhà.'),
    },
    # 3.4 Cloramin B: tach khoi hypochlorite, bo chi dan uong nuoc
    'cloramin': {
        'name': 'Cloramin B (chloramin B)',
        'aliases': 'chloramin B, tosylchloramide, cloramin T',
        'description': ('Chloramin B là hợp chất clo hữu cơ dạng bột, dùng khử khuẩn nước và bề mặt. Đây không phải '
                        'nước tẩy gia dụng chứa sodium hypochlorite và không phải chloramine tạo ra khi trộn '
                        'hypochlorite với ammonia. Nuốt phải gây kích ứng và bỏng ăn mòn miệng, thực quản, dạ dày; '
                        'bột hoặc hơi gây kích ứng mắt và đường hô hấp.'),
        'cause': ('Nuốt nhầm bột hoặc dung dịch khử khuẩn pha sai nồng độ; đựng hóa chất trong chai nước uống; hít '
                  'bột khi pha; để trẻ em tiếp cận.'),
        'routes': 'anuong, da, mat, hohap',
        'firstAid': ('Cởi bỏ quần áo nhiễm và rửa da bằng nhiều nước sạch, Rửa mắt liên tục bằng nước sạch ít nhất '
                     '15 phút rồi đi khám, Nếu hít phải thì đưa ra nơi thoáng khí, Gọi 115 hoặc trung tâm chống '
                     'độc, Không gây nôn, Không tự cho uống nước sữa hoặc than hoạt khi chưa có hướng dẫn của '
                     'nhân viên y tế, Không cho bất cứ thứ gì qua miệng nếu người bệnh lơ mơ co giật khó nuốt '
                     'hoặc có nguy cơ sặc'),
        'avoid': ('Gây nôn, Tự cho uống nước hoặc sữa để pha loãng, Tự cho than hoạt, Uống giấm hoặc chanh để '
                  'trung hòa, Trộn với acid hoặc ammonia hoặc chất tẩy khác, Cho uống khi đang lơ mơ hoặc nôn nhiều'),
        'diagnosis': ('Khai thác tên sản phẩm nồng độ và lượng nuốt; khám miệng họng; nội soi khi đau khi nuốt hoặc '
                      'chảy nước bọt nhiều; đánh giá đường thở nếu hít bột. Trộn hypochlorite với acid giải phóng '
                      'khí chlorine, trộn với ammonia tạo chloramine; đây là hai tình huống khí độc riêng, không '
                      'gộp chung với chloramin B.'),
        'source': ('CDC — Medical Management Guidelines for Chlorine — %s — truy cập 2026-11-13 | '
                   'Poison Control — Chlorine gas — %s — truy cập 2026-11-13 | '
                   'StatPearls, NCBI Bookshelf NBK557442 — Caustic Ingestions — %s — truy cập 2026-11-13'
                   % (CHLORINE_MMG, POISON_CHLORINE, CAUSTIC)),
    },
    # 3.5 CO: bo cau "mo cua tat nguon dot", them chan doan COHb
    'co': {
        'firstAid': ('Rời khỏi khu vực nhiễm khí ngay và đưa nạn nhân ra nơi thoáng khí, Gọi 115, Không quay lại '
                     'vùng nghi nhiễm để tắt nguồn đốt hoặc mở cửa, Không quay lại cho đến khi lực lượng chuyên '
                     'trách xác nhận an toàn, Cho thở oxy nồng độ cao nếu có và làm được an toàn, Đưa đi viện kể '
                     'cả khi đã tỉnh táo'),
        'diagnosis': ('Chẩn đoán dựa trên bệnh sử phơi nhiễm và định lượng carboxyhemoglobin (COHb) bằng '
                      'co-oximetry. SpO₂ đo bằng pulse oximeter đầu ngón tay không phát hiện và không loại trừ ngộ '
                      'độc CO. Ca nặng cần điện tâm đồ, troponin và đánh giá thần kinh. Di chứng thần kinh muộn có '
                      'thể xuất hiện sau khi hồi phục ban đầu.'),
    },
    # 3.6 Methemoglobin: co-oximetry va gioi han methylene blue
    'methemoglobin': {
        'diagnosis': ('Đo methemoglobin bằng co-oximetry, dùng máy khí máu có co-oximetry hoặc máy đo '
                      'methemoglobin chuyên dụng. Pulse oximeter thường cho SpO₂ giả bình thường nên không loại '
                      'trừ. Khai thác tác nhân oxy hóa như nitrit, nitrat, anilin, dẫn xuất nitro thơm, clorat, '
                      'benzocain, dapsone; đánh giá thiếu oxy mô và khí máu. Methylene blue là quyết định điều trị '
                      'của bác sĩ, không dùng cho mọi trường hợp tím tái; phải cân nhắc thiếu G6PD, bệnh lý mạch '
                      'vành và tương tác thuốc.'),
    },
    # 3.7 Arsen: bo chi dan uong oresol mac dinh
    'arsen': {
        'firstAid': ('Ngừng phơi nhiễm ngay, Gọi 115 nếu nôn nhiều đau bụng dữ dội hoặc li bì, Đánh giá đường thở '
                     'hô hấp tuần hoàn trước, Đưa đi viện để xét nghiệm arsen nước tiểu và đánh giá điện giải, '
                     'Không cho uống bất cứ thứ gì nếu người bệnh lơ mơ co giật nôn liên tục khó nuốt hoặc có nguy '
                     'cơ sặc, Bù dịch do cơ sở y tế quyết định, Giữ ấm và theo dõi nhịp tim, Mang theo mẫu nước '
                     'hoặc thực phẩm nghi nhiễm'),
        'avoid': ('Tự dùng thuốc chelat, Tự gây nôn khi đã nôn nhiều, Tự bù nước bằng oresol khi còn nôn liên tục '
                  'hoặc rối loạn ý thức, Cho uống khi đang lơ mơ hoặc co giật, Uống nước giếng nghi nhiễm chưa '
                  'được xét nghiệm, Chờ đỡ đau bụng mới đi viện'),
        'diagnosis': ('Định lượng arsen trong nước tiểu 24 giờ và trong máu khi cấp; đánh giá điện giải, chức năng '
                      'gan thận, điện tâm đồ. Arsen hữu cơ từ hải sản làm arsen niệu tăng mà không phản ánh ngộ '
                      'độc, nên diễn giải kết quả do chuyên gia chống độc thực hiện. Chelat do bác sĩ chỉ định.'),
    },
    # 3.8 Chi: phan biet chi vo co va chi huu co
    'chi': {
        'description': ('Kim loại nặng tích lũy trong xương và mô mềm. Chì vô cơ (sơn, bụi, ắc quy, luyện kim, nước '
                        'nhiễm) hấp thu qua đường hô hấp và tiêu hóa. Chì hữu cơ (tetraethyl chì trong xăng cũ) hấp '
                        'thu cả qua da và gây độc thần kinh trung ương nặng hơn. Trẻ em có nguy cơ tổn thương phát '
                        'triển thần kinh ngay ở mức chì máu thấp và không có ngưỡng an toàn.'),
        'diagnosis': ('Định lượng chì trong máu toàn phần; công thức máu tìm thiếu máu hồng cầu nhỏ và hồng cầu có '
                      'hạt base ưa kiềm; đánh giá chức năng thận và thần kinh. Chẩn đoán phơi nhiễm mạn dựa trên '
                      'chì máu, không dựa trên triệu chứng. Ca có triệu chứng thần kinh cần xử trí cấp cứu. Chelat '
                      'do bác sĩ chỉ định theo mức chì máu và triệu chứng.'),
    },
    # Cac muc moi: phan biet ngo doc cap voi tac dong moi truong
    'ozone-o3': {
        'description': ('Khí oxy hóa mạnh hình thành từ phản ứng quang hóa giữa oxit nitơ và hợp chất hữu cơ bay '
                        'hơi. Tác động chính là kích ứng đường thở và giảm chức năng phổi khi hít phải. Đây là tác '
                        'động môi trường và hô hấp, không phải ngộ độc toàn thân cấp tính.'),
    },
    'kiem-an-mon': {
        'description': ('Gồm NaOH, KOH, amoniac và các chất tẩy rửa, tẩy trắng, sản phẩm vệ sinh công nghiệp, hóa '
                        'chất hồ bơi và xi măng. Kiềm ăn mòn gây tổn thương sâu và lan rộng hơn acid vì ngấm sâu vào '
                        'mô. Hóa chất hồ bơi và xi măng là nguồn thường gặp ở trẻ em. Không dùng acid hoặc giấm để '
                        'trung hòa.'),
    },
}

FIELD_ORDER = ['id', 'name', 'aliases', 'description', 'cause', 'routes', 'severity', 'antidote',
               'source', 'earlySymptoms', 'severeSymptoms', 'symptoms', 'diagnosis',
               'firstAid', 'avoid', 'neverInduceVomiting']


def parse_blocks(path):
    lines = path.read_text(encoding='utf-8').splitlines(keepends=True)
    head, blocks, cur = [], [], None
    for ln in lines:
        if ln.startswith('### ') or ln.startswith('## '):
            if cur is not None:
                blocks.append(cur)
            cur = {'title': ln, 'body': []}
        elif cur is None:
            head.append(ln)
        else:
            cur['body'].append(ln)
    if cur is not None:
        blocks.append(cur)
    return head, blocks


def block_id(block):
    for ln in block['body']:
        m = re.match(r'^- id:\s*(\S+)', ln.strip())
        if m:
            return m.group(1)
    return None


def apply_patch(block, patch):
    out, seen = [], set()
    for ln in block['body']:
        m = re.match(r'^- ([A-Za-z]+):\s?(.*)$', ln.rstrip('\r\n'))
        if not m or m.group(1) not in patch:
            out.append(ln)
            continue
        seen.add(m.group(1))
        val = patch[m.group(1)]
        if val:
            out.append('- %s: %s\n' % (m.group(1), val))
    for key in FIELD_ORDER:
        if key in patch and key not in seen and patch[key]:
            idx = len(out)
            for i, ln in enumerate(out):
                m = re.match(r'^- ([A-Za-z]+):', ln)
                if m and m.group(1) in ('firstAid', 'avoid', 'neverInduceVomiting'):
                    idx = i
                    break
            out.insert(idx, '- %s: %s\n' % (key, patch[key]))
    block['body'] = out


def main():
    check = '--check' in sys.argv
    hits = []
    for src in sorted(RAW.glob('*.txt')):
        if src.name.startswith('_'):
            continue
        head, blocks = parse_blocks(src)
        changed = False
        for b in blocks:
            eid = block_id(b)
            if eid in FIX:
                apply_patch(b, FIX[eid])
                hits.append(eid)
                changed = True
        if changed and not check:
            src.write_text(''.join(head) + ''.join(bl['title'] + ''.join(bl['body']) for bl in blocks),
                           encoding='utf-8')
    print('[ok] da sua %d muc' % len(hits))


if __name__ == '__main__':
    raise SystemExit(main())

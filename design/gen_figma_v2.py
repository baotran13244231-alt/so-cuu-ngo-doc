#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Sinh bộ khung Figma v2 — PoisonHelp: tối giản, khẩn cấp.

Triết lý:
- Một điểm nhấn duy nhất: đỏ 115. Mọi thứ khác là mực đen trên nền trắng.
- Bỏ icon trang trí, bỏ bóng đổ, bỏ thẻ lồng thẻ. Chỉ đường kẻ tóc 1px.
- Chữ lớn hơn, ít chữ hơn. Mỗi màn một hành động chính.
- 115 luôn hiện: khối đầu trang hoặc thanh dính đáy.

Kết quả: 00-design-system.svg + 01..08 màn hình 390x844 + index.html
"""
import os
import pathlib

W, H = 390, 844
INK = "#0E1116"
MUTED = "#6B7280"
LINE = "#E4E2DC"
CANVAS = "#FFFFFF"
SOFT = "#F5F3EF"
DANGER = "#C42B22"
DANGER_DARK = "#8F1D17"
SAFE = "#0F6F66"
FONT = "Inter, 'Segoe UI', system-ui, sans-serif"

out = pathlib.Path(r"D:/workspace Agent/poisonhelp/design/figma-v2")
out.mkdir(parents=True, exist_ok=True)


def esc(s):
    return (s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;"))


def text(x, y, s, size=16, weight=400, fill=INK, ls=0, anchor="start", lh=None):
    lh = lh or size * 1.4
    return (f'<text x="{x}" y="{y}" font-family="{FONT}" font-size="{size}" '
            f'font-weight="{weight}" fill="{fill}" letter-spacing="{ls}" '
            f'text-anchor="{anchor}" style="line-height:{lh}px">{esc(s)}</text>')


def lines(x, y, items, size=16, weight=400, fill=INK, lh=None, ls=0):
    lh = lh or size * 1.45
    return "".join(text(x, y + i * lh, s, size, weight, fill, ls) for i, s in enumerate(items))


def rect(x, y, w, h, fill="none", stroke=None, sw=1, rx=0):
    s = f' stroke="{stroke}" stroke-width="{sw}"' if stroke else ""
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}"{s}/>'


def hair(y, x=20, w=W - 40, color=LINE):
    return rect(x, y, w, 1, fill=color)


def frame(name, body, bg=CANVAS):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" '
            f'viewBox="0 0 {W} {H}" role="img" aria-label="{esc(name)}">'
            f'<g id="{esc(name)}">'
            f'<rect width="{W}" height="{H}" fill="{bg}"/>{body}</g></svg>')


def status_bar(dark=False):
    c = "#FFFFFF" if dark else INK
    return (text(24, 34, "9:41", 13, 700, c) +
            f'<g fill="{c}" opacity="0.9">' +
            rect(316, 24, 3, 10, fill=c) +
            rect(322, 21, 3, 13, fill=c) +
            rect(328, 18, 3, 16, fill=c) +
            rect(340, 22, 20, 11, fill="none", stroke=c, rx=3) +
            rect(342, 24, 14, 7, fill=c, rx=2) +
            "</g>")


def home_bar(active, dark=False):
    """Thanh điều hướng đáy tối giản: chỉ nhãn, không icon."""
    y = H - 56
    c_line = "#2A2F36" if dark else LINE
    base = rect(0, y, W, 1, fill=c_line)
    items = ["Trang chủ", "Tra cứu", "Sơ cứu", "Tôi"]
    xs = [26, 122, 214, 300]
    out_t = ""
    for label, x in zip(items, xs):
        on = label == active
        out_t += text(x, y + 34, label, 11.5, 700 if on else 500,
                      (DANGER if on else (MUTED if not dark else "#9AA3AE")), ls=0.4)
    return base + out_t


def emergency_bar(label="GỌI 115 NGAY", sub="Tổng đài cấp cứu · miễn phí"):
    """Khối 115 toàn chiều rộng, vuông góc — khẩn cấp không bo mềm."""
    y = 96
    h = 108
    return (
        rect(0, y, W, h, fill=DANGER) +
        text(20, y + 44, label, 30, 800, "#FFFFFF", ls=-0.4) +
        text(20, y + 72, sub, 13.5, 500, "#FFD9D5") +
        f'<g transform="translate(322,{y + h / 2 - 16})">'
        f'<circle cx="0" cy="0" r="0" fill="none"/></g>' +
        # mũi tên phải, gợi ý "bấm"
        text(348, y + 62, "›", 34, 400, "#FFFFFF")
    )


def shell(title, body, nav=None, dark=False, back=True):
    b = status_bar(dark)
    if back:
        b += text(20, 74, "‹  Quay lại", 15, 500, MUTED)
    b += text(20, 78 if not back else 78, title, 26, 800, INK, ls=-0.3) if not back else ""
    return b + body + (home_bar(nav, dark) if nav else "")


# ---------------------------------------------------------------- 01 Trang chủ
s = status_bar()
s += text(20, 66, "SƠ CỨU NGỘ ĐỘC", 11.5, 700, MUTED, ls=1.6)
s += emergency_bar()
s += text(20, 248, "Bạn đang cần gì?", 24, 800, INK, ls=-0.3)

rows = [
    ("Đã biết chất độc", "Xem bước sơ cứu cho đúng chất"),
    ("Chưa rõ chất độc", "Khai triệu chứng, app gợi ý hướng xử trí"),
    ("Đang sơ cứu", "Đồng hồ đếm ngược và checklist"),
]
y = 282
for t1, t2 in rows:
    s += text(20, y, t1, 19, 700, INK)
    s += text(20, y + 24, t2, 14, 400, MUTED)
    s += text(346, y + 8, "›", 26, 400, LINE)
    s += hair(y + 44)
    y += 74

s += rect(20, 560, W - 40, 88, fill=SOFT, rx=12)
s += text(36, 592, "Không thay bác sĩ", 15, 700, INK)
s += lines(36, 614, ["App đưa hướng sơ cứu ban đầu, không chẩn đoán."], 13.5, 400, MUTED)
s += home_bar("Trang chủ")
frame01 = frame("01 · Trang chủ", s)

# ------------------------------------------------------- 02 Sơ cứu theo chất
s = status_bar()
s += text(20, 74, "Chọn chất độc", 26, 800, INK, ls=-0.3)
s += rect(20, 96, W - 40, 48, fill=SOFT, rx=10)
s += text(38, 126, "Tìm tên chất, biệt dược, mùi đặc trưng…", 15, 400, MUTED)

groups = [
    ("THUỐC BVTV & DIỆT CHUỘT", ["Phospho hữu cơ", "Carbamat", "Clo hữu cơ (DDT)"]),
    ("THUỐC", ["Paracetamol", "Barbiturat", "Benzodiazepin"]),
    ("ĐỘC CHẤT TỰ NHIÊN", ["Cá nóc (tetrodotoxin)", "Nấm độc", "Lá ngón"]),
]
y = 176
for g, items in groups:
    s += text(20, y, g, 11, 700, MUTED, ls=1.4)
    y += 22
    for it in items:
        s += text(20, y + 16, it, 17, 500, INK)
        s += text(348, y + 10, "›", 24, 400, LINE)
        y += 44
        s += hair(y - 6)
    y += 18
s += text(20, H - 76, "44 chất · có nguồn", 12.5, 500, MUTED)
s += home_bar("Tra cứu")
frame02 = frame("02 · Chọn chất độc", s)

# ------------------------------------------------------------ 03 Chi tiết chất
s = status_bar()
s += text(20, 72, "‹  Quay lại", 15, 500, MUTED)
s += text(20, 108, "Phospho hữu cơ", 30, 800, INK, ls=-0.5)
s += text(20, 134, "Thuốc trừ sâu ức chế cholinesterase", 14.5, 400, MUTED)

# khối cảnh báo duy nhất được dùng đỏ
s += rect(20, 156, W - 40, 76, fill="#FDF0EE", stroke=DANGER, sw=1.5, rx=10)
s += text(36, 184, "KHÔNG gây nôn", 17, 800, DANGER_DARK, ls=0.2)
s += lines(36, 206, ["Chất ăn mòn/dung môi: gây nôn làm bỏng lại thực quản."], 12.5, 400, DANGER_DARK)

s += text(20, 268, "LÀM NGAY", 11, 700, MUTED, ls=1.4)
steps = [
    "Ra khỏi vùng phun, cởi bỏ quần áo dính thuốc.",
    "Rửa da bằng nước sạch 15 phút, xà phòng.",
    "Nếu uống: súc miệng, không gây nôn.",
    "Gọi 115, đọc tên thuốc trên nhãn.",
]
y = 296
for i, st in enumerate(steps, 1):
    s += text(20, y + 18, f"{i}", 17, 800, DANGER)
    s += lines(44, y + 16, [st], 15.5, 500, INK, lh=23)
    y += 62
    s += hair(y - 12, 44, W - 64)

s += text(20, y + 26, "DẤU HIỆU NẶNG", 11, 700, MUTED, ls=1.4)
s += lines(20, y + 52, ["Đồng tử co nhỏ · chảy nước bọt · khó thở", "co giật · hôn mê"], 14.5, 400, INK, lh=22)

# thanh dính đáy
s += rect(0, H - 96, W, 96, fill=DANGER)
s += text(20, H - 52, "GỌI 115", 26, 800, "#FFFFFF", ls=-0.3)
s += text(20, H - 28, "Đọc tên thuốc và thời điểm phơi nhiễm", 12.5, 500, "#FFD9D5")
s += text(330, H - 44, "›", 34, 400, "#FFFFFF")
frame03 = frame("03 · Chi tiết chất độc", s)

# --------------------------------------------------------- 04 Khai triệu chứng
s = status_bar()
s += text(20, 72, "‹  Quay lại", 15, 500, MUTED)
s += rect(20, 92, W - 40, 3, fill=LINE, rx=2)
s += rect(20, 92, (W - 40) * 0.34, 3, fill=INK, rx=2)
s += text(20, 130, "Câu 5/16", 12, 600, MUTED, ls=1.2)
s += lines(20, 172, ["Bạn hoặc người bệnh", "đang khó thở?"], 28, 800, INK, lh=34, ls=-0.4)

opts = [("Có, rất khó thở", "ưu tiên gọi 115 ngay"),
        ("Thở nhanh nhưng còn nói được", ""),
        ("Không", "")]
y = 268
for t1, t2 in opts:
    s += rect(20, y, W - 40, 72, fill="none", stroke=LINE, sw=1.5, rx=12)
    s += text(40, y + 34, t1, 17, 600, INK)
    if t2:
        s += text(40, y + 54, t2, 12.5, 500, MUTED)
    y += 88

s += text(20, H - 110, "Chọn một đáp án để tiếp tục", 12.5, 500, MUTED)
s += home_bar("Sơ cứu")
frame04 = frame("04 · Khai triệu chứng", s)

# -------------------------------------------------------------- 05 Kết quả
s = status_bar()
s += text(20, 72, "‹  Quay lại", 15, 500, MUTED)
s += text(20, 116, "CẦN CẤP CỨU", 11.5, 800, DANGER, ls=1.6)
s += lines(20, 158, ["Nghi ngộ độc", "phospho hữu cơ"], 28, 800, INK, lh=34, ls=-0.4)
s += lines(20, 236, ["Có dấu hiệu suy hô hấp — gọi 115 ngay,", "không chờ thêm."], 15, 400, MUTED, lh=23)
s += hair(276)

s += text(20, 308, "VIỆC LÀM TRƯỚC KHI XE ĐẾN", 11, 700, MUTED, ls=1.4)
acts = ["Đưa người bệnh ra nơi thoáng khí.",
        "Cởi quần áo dính thuốc, lau da bằng nước.",
        "Đặt nằm nghiêng nếu nôn, giữ đường thở.",
        "Giữ vỏ chai/thuốc để bác sĩ xem."]
y = 336
for i, a in enumerate(acts, 1):
    s += text(20, y + 16, f"{i}", 15, 800, MUTED)
    s += lines(40, y + 14, [a], 15, 400, INK, lh=22)
    y += 52
    s += hair(y - 14, 40, W - 60)

s += rect(0, H - 96, W, 96, fill=DANGER)
s += text(20, H - 52, "GỌI 115", 26, 800, "#FFFFFF", ls=-0.3)
s += text(20, H - 28, "Một chạm · tổng đài cấp cứu", 12.5, 500, "#FFD9D5")
s += text(330, H - 44, "›", 34, 400, "#FFFFFF")
frame05 = frame("05 · Kết quả cấp cứu", s)

# ---------------------------------------------------------- 06 Đang sơ cứu
s = status_bar()
s += text(20, 74, "Đang sơ cứu", 24, 800, INK, ls=-0.3)
s += text(20, 100, "Phospho hữu cơ · bắt đầu 21:14", 13.5, 500, MUTED)
s += rect(20, 118, W - 40, 3, fill=LINE, rx=2)
s += rect(20, 118, (W - 40) * 0.5, 3, fill=SAFE, rx=2)

todo = [("Ra khỏi vùng phun", True), ("Cởi bỏ quần áo dính", True),
        ("Rửa da 15 phút", False), ("Súc miệng, không gây nôn", False),
        ("Giữ vỏ chai cho bác sĩ", False)]
y = 152
for label, done in todo:
    if done:
        s += f'<circle cx="30" cy="{y + 10}" r="9" fill="{SAFE}"/>'
        s += text(30, y + 15, "✓", 11, 800, "#FFFFFF", anchor="middle")
        s += text(52, y + 16, label, 16, 500, MUTED)
    else:
        s += f'<circle cx="30" cy="{y + 10}" r="9" fill="none" stroke="{LINE}" stroke-width="1.6"/>'
        s += text(52, y + 16, label, 16, 600, INK)
    y += 56
    s += hair(y - 18, 52, W - 72)

s += rect(0, H - 152, W, 152, fill=CANVAS)
s += hair(H - 152, 0, W)
s += text(20, H - 112, "Đang ở phút thứ 3/15", 13, 600, MUTED, ls=0.4)
s += rect(20, H - 76, W - 40, 56, fill=INK, rx=12)
s += text(W / 2, H - 40, "Hoàn tất và lưu ca", 17, 700, "#FFFFFF", anchor="middle")
frame06 = frame("06 · Đang sơ cứu", s)

# ------------------------------------------------------------- 07 Đồng hồ 15
s = status_bar(dark=True)
s += rect(0, 0, W, H, fill="#0E1116")
s += text(W / 2, 120, "RỬA MẮT", 12, 700, "#8A929C", ls=2.2, anchor="middle")
# vòng tiến trình
cx, cy, r = W / 2, 340, 118
circ = 2 * 3.14159 * r
s += f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="none" stroke="#242A31" stroke-width="10"/>'
s += (f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="none" stroke="#FFFFFF" stroke-width="10" '
      f'stroke-linecap="round" stroke-dasharray="{circ * 0.68:.1f} {circ:.1f}" '
      f'transform="rotate(-90 {cx} {cy})"/>')
s += text(cx, cy + 30, "10:12", 76, 700, "#FFFFFF", anchor="middle", ls=-2)
s += text(cx, cy + 74, "còn lại", 14, 500, "#8A929C", anchor="middle")
s += lines(20, 528, ["Rửa liên tục bằng nước sạch,", "mí mở, từ trong ra ngoài."], 16, 400, "#C7CDD4", lh=24)
s += rect(20, H - 148, W - 40, 56, fill="#1B2128", rx=12)
s += text(W / 2, H - 112, "Tạm dừng", 16, 600, "#FFFFFF", anchor="middle")
s += rect(20, H - 80, W - 40, 56, fill=DANGER, rx=12)
s += text(W / 2, H - 44, "GỌI 115", 17, 800, "#FFFFFF", anchor="middle")
frame07 = frame("07 · Đồng hồ rửa 15 phút", s, bg="#0E1116")

# ---------------------------------------------------------------- 08 Cài đặt
s = status_bar()
s += text(20, 74, "Cài đặt", 26, 800, INK, ls=-0.3)
items = [
    ("Dữ liệu wiki", "2026-11-06 · kiểm tra cập nhật"),
    ("Danh bạ khẩn cấp", "115 · chống độc Bạch Mai · Chợ Rẫy"),
    ("Lịch sử ca", "8 ca đã lưu"),
    ("Trợ lý AI", "Hỏi nhanh về chất độc"),
    ("Về app", "1.1.0 · dữ liệu offline"),
]
y = 124
for t1, t2 in items:
    s += text(20, y + 18, t1, 17, 600, INK)
    s += text(20, y + 40, t2, 13, 400, MUTED)
    s += text(348, y + 22, "›", 24, 400, LINE)
    y += 68
    s += hair(y - 16)
s += text(20, H - 92, "Không thay thế chẩn đoán của bác sĩ.", 12.5, 400, MUTED)
s += home_bar("Tôi")
frame08 = frame("08 · Cài đặt", s)

# ------------------------------------------------------------ 00 design system
sys_h = 1200
b = text(40, 76, "PoisonHelp — hệ thống tối giản", 34, 800, INK, ls=-0.6)
b += text(40, 108, "Một điểm nhấn. Không trang trí. Chữ lớn, ít chữ.", 16, 400, MUTED)

b += text(40, 168, "MÀU", 11, 700, MUTED, ls=1.6)
sw = [(INK, "ink — chữ, khối chính"), (DANGER, "danger — 115 & nguy hiểm"),
      (SAFE, "safe — đã làm"), (MUTED, "muted — phụ"), (LINE, "line — kẻ 1px"),
      (SOFT, "soft — nền phụ")]
x = 40
for c, label in sw:
    b += rect(x, 184, 92, 92, fill=c, stroke=LINE if c in (SOFT, CANVAS) else None, rx=8)
    b += text(x, 296, label.split(" — ")[0], 13, 700, INK)
    b += text(x, 314, label.split(" — ")[1], 11.5, 400, MUTED)
    x += 108

b += text(40, 372, "CHỮ", 11, 700, MUTED, ls=1.6)
b += text(40, 424, "Ba giây đầu", 44, 800, INK, ls=-1)
b += text(40, 444, "display 44/48 · 800 — chỉ dùng cho 115 và tiêu đề màn", 11.5, 400, MUTED)
b += text(40, 508, "Quyết định tất cả", 28, 800, INK, ls=-0.4)
b += text(40, 528, "h1 28/34 · 800", 11.5, 400, MUTED)
b += text(40, 584, "Rửa da 15 phút, không gây nôn", 17, 600, INK)
b += text(40, 604, "body 17/26 · 600 — nhãn hành động", 11.5, 400, MUTED)
b += text(40, 652, "Đọc tên thuốc và thời điểm phơi nhiễm", 14, 400, MUTED)
b += text(40, 672, "body phụ 14/22 · 400", 11.5, 400, MUTED)

b += text(40, 730, "KHOẢNG CÁCH & BO GÓC", 11, 700, MUTED, ls=1.6)
for i, (w_, label) in enumerate([(8, "8"), (16, "16"), (24, "24"), (40, "40")]):
    b += rect(40 + i * 92, 748, w_, 8, fill=INK)
    b += text(40 + i * 92, 776, label, 12, 500, MUTED)
b += rect(40, 812, 120, 52, fill=INK, rx=12)
b += text(40, 890, "nút 52 cao · bo 12", 11.5, 400, MUTED)
b += rect(180, 812, 120, 52, fill=DANGER, rx=0)
b += text(180, 890, "115 · bo 0 (khẩn cấp)", 11.5, 400, MUTED)

b += text(40, 950, "QUY TẮC", 11, 700, MUTED, ls=1.6)
b += lines(40, 980, [
    "1. Mỗi màn một hành động chính, không cạnh tranh thị giác.",
    "2. Đỏ chỉ dùng cho 115 và tình trạng nguy hiểm — không dùng trang trí.",
    "3. Không icon minh hoạ, không bóng đổ, không thẻ lồng thẻ.",
    "4. Khối 115 bo vuông (0) để không bị đọc như một card thông thường.",
    "5. Cỡ chữ tối thiểu 13; nhãn hành động ≥ 16.",
], 13.5, 400, INK, lh=26)

b += rect(0, 1120, W * 2, 1, fill=LINE)
b += text(40, 1160, "390 × 844 · Inter · lưới 8pt", 12, 500, MUTED)
frame00 = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{sys_h}" '
           f'viewBox="0 0 {W} {sys_h}" role="img" aria-label="00 · Hệ thống thiết kế">'
           f'<g id="00 · Hệ thống thiết kế"><rect width="{W}" height="{sys_h}" fill="{CANVAS}"/>{b}</g></svg>')

files = {
    "00-design-system.svg": frame00,
    "01-trang-chu.svg": frame01,
    "02-chon-chat-doc.svg": frame02,
    "03-chi-tiet-chat-doc.svg": frame03,
    "04-khai-trieu-chung.svg": frame04,
    "05-ket-qua-canh-bao.svg": frame05,
    "06-dang-so-cuu.svg": frame06,
    "07-dong-ho-15-phut.svg": frame07,
    "08-cai-dat.svg": frame08,
}
for name, svg in files.items():
    (out / name).write_text(svg, encoding="utf-8")
    print("ok", name, len(svg), "bytes")
print("->", out)

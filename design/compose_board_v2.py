#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Ghép 9 khung v2 thành MỘT bảng duy nhất để kéo vào Figma một lần."""
import re
import pathlib

src = pathlib.Path(r"D:/workspace Agent/poisonhelp/design/figma-v2")
out = src / "poisonhelp-v2-board.svg"

order = [
    ("00-design-system.svg", "00 · Hệ thống"),
    ("01-trang-chu.svg", "01 · Trang chủ"),
    ("02-chon-chat-doc.svg", "02 · Chọn chất"),
    ("03-chi-tiet-chat-doc.svg", "03 · Chi tiết"),
    ("04-khai-trieu-chung.svg", "04 · Triệu chứng"),
    ("05-ket-qua-canh-bao.svg", "05 · Kết quả"),
    ("06-dang-so-cuu.svg", "06 · Đang sơ cứu"),
    ("07-dong-ho-15-phut.svg", "07 · Đồng hồ"),
    ("08-cai-dat.svg", "08 · Cài đặt"),
]

GAP = 32
TOP = 56
parts = []
x = GAP
max_h = 0
for fname, label in order:
    svg = (src / fname).read_text(encoding="utf-8")
    m = re.search(r"<g id=\"[^\"]*\">(.*)</g>\s*</svg>", svg, re.S)
    inner = m.group(1) if m else svg
    h = int(re.search(r'height="(\d+)"', svg).group(1))
    w = int(re.search(r'width="(\d+)"', svg).group(1))
    parts.append(f'<g transform="translate({x},{TOP})">{inner}</g>')
    parts.append(
        f'<text x="{x}" y="{TOP - 22}" font-family="Inter, Segoe UI, sans-serif" '
        f'font-size="14" font-weight="700" fill="#0E1116">{label}</text>'
    )
    x += w + GAP
    max_h = max(max_h, h)

W = x
H = TOP + max_h + GAP
board = (
    f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" '
    f'viewBox="0 0 {W} {H}" role="img" aria-label="PoisonHelp v2 — bảng màn hình">'
    f'<rect width="{W}" height="{H}" fill="#EDEBE6"/>'
    + "".join(parts)
    + "</svg>"
)
out.write_text(board, encoding="utf-8")
print("ok", out, W, "x", H, len(board), "bytes")

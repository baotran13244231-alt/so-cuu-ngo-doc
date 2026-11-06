# PLAN — poisonhelp-landing

## Page grammar

**product-spec descent**: claim → vấn đề → sản phẩm (rail màn hình) → năng lực →
bằng chứng (đồng hồ) → tải. Khác 4 build đã có (chaptered editorial, scroll-lecture,
duel-descent, path-descent).

## Score (device theo beat)

| # | Beat | Device | Span | Ghi chú |
|---|------|--------|------|---------|
| 1 | Claim + phone | `kinetic` (lines) + `parallax` | 1.0 (flow-like hero) | cue greet `0 0.9 0` |
| 2 | Vấn đề | `pin` | 2.8 | 3 cue chồng 15%, cue cuối 2 giá trị |
| 3 | Sản phẩm | `pan` | 5.0 | rail 5 item: heading + 3 màn + note |
| 4 | Năng lực | `flow` + `in` stagger 60 | — | 6 card, 1 dải số |
| 5 | Signature | `pin` | 4.0 | vòng 15:00 → 00:00 theo `--sc-p` |
| 6 | Tải | `flow` (close) | — | 2 card nền tảng + QR + colophon |

Bốn họ device trở lên, không lặp liền nhau: kinetic → pin → pan → flow → pin → flow.

## Nav

Hairline tiến trình ở đỉnh + monogram trái, không menu, không rail dọc, không dock.
Khác folio lề (row 1), rail dọc (row 2), cờ sticky (row 3), dock đáy (row 4).

## Hero

Điện thoại thật (ảnh chụp Home) nghiêng nhẹ + vòng xung đỏ "115" phía sau, chữ
claim lớn bên trái. Khác type-only (row 1), split duotone (row 3), hypnogram (row 2),
sợi đau (row 4).

## Close

Download shelf: 2 card nền tảng (Android có link thật, iOS "đang phát triển") + QR
trỏ về chính trang. Khác colophon chữ ký (row 1) và bảng recap/flip (row 2–4).

## Signature

Countdown scrub: SVG ring + số phút:giây cập nhật theo `--sc-p`, kết ở khối đỏ
"GỌI 115 NGAY".

## World

"hi-vis on bone": nền `#F3F0EA`, surface `#FBFAF7`, ink `#141518`, đỏ `#C42B22`,
teal `#0F6F66`, đường kẻ `#DDD6CB`. Khác warm paper (row 1) và clinical night (row 2–4).

## Port

desktop 1440×900 · mobile 390×844 · reduced motion.

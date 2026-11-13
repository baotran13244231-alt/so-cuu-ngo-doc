
# PHẦN H — Video launch v7 (glass + aurora, 13/11/2026)

File: `D:\Applications\task\dist\poisonhelp-launch-v7.mp4` (bản sao `poisonhelp-media\media\`)
1920×1080 / 30fps / 2919f / 97,300s / −14,0 LUFS / TP −1,7 dBFS / ~26 MB. Audio giữ nguyên `mix-launch-v4b.wav` (loudnorm I=-14:TP=-2).

Thiết kế theo token `lib\theme.dart` + `site.css`: 4 màu `#1A1A1A #FEF9E2 #58AEBE #C52222`, nền kem `#F7F4EC` + vệt aurora (ngọc/đỏ/kem), kính trắng 62→24% viền 90% (backdrop-filter chỉ tấm lớn, còn lại gradient fallback), Noto Variable 800 tracking −0.035em, số tabular, eyebrow viên kính chữ ngọc `#2F7F8C`. KHÔNG ảnh stock.

Nguồn: `poisonhelp-media\media\promo-v3\launch-v7.html` + `app-v7.js`. Camera PARK 8 điểm như v6, whip 0,65s tb−1,05→tb−0,40, chữ vào tb+0,25. Nhịp band: kem(Z1–Z3) → tối đỏ(Z4) → tối mực(Z5–Z6) → kem(Z7–Z8).

Điểm mới vs v6: Z1 hero kem + dải kính 147/9/25/0đ; Z2 lưới 3×3 nhóm (43/31/29/12/11/10/7/3/1); Z3 hai khung điện thoại HTML (Trang chủ + Tra cứu, gõ "cloramin", chớp đỏ khi bấm Cloramin B); Z4 kính tối + 6 bước tick; Z5 ring ngọc 15:00→14:12 + con dấu; Z7 ring đỏ 0→72%; Z8 QR + "APK 2.0.0 · 62 MB".

Render: `PAGE=launch-v7.html DURATION=97.30 OUT_DIR=frames-v7 node render.mjs`; encode ffmpeg CRF 18 + `loudnorm`. Frame render.mjs đặt tên `f%04d.png` (4 chữ số — pattern ffmpeg phải là `f%04d`, không phải %05d).

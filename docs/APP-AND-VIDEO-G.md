# PHẦN G — Video launch v6 (editorial one continuous take, 12/11/2026)

**v6** = v5 dựng lại theo **editorial tạp chí toàn video** + nhịp **0,25s nghỉ thật** cả audio lẫn
hình, cùng CUT/giọng/mốc của v3–v5:

- **Audio**: mix lại trong `mix_v3.ps1` (output `assets/mix-launch-v4b.wav`) — chỉ dịch 2 câu vi phạm
  0,25s: v3 11130→**11290**, v12 75660→**75820**; 19 khoảng lặng ≥0,25s, tổng vẫn 97,300s.
- **Camera**: mỗi vùng **1 điểm đứng duy nhất** = đầu vùng (PARK [[0,0],[10.73,1920],[18.16,3840],
  [33.35,5760],[47.97,7680],[62.70,9600],[75.26,11520],[81.66,13440]]); whip 0,65s chạy
  `tb−1,05 → tb−0,40` (easeInOutCubic); chữ vào từ `tb+0,25` sau khi camera dừng; cấm mọi
  chuyển động `tb−1,30…tb+0,25` (trừ camera). Occluders f1–f7 tại `1,4·seam−520`
  (2168/4856/7544/10232/12920/15608/18296), fade in tb−1,05 / fade out tb−0,40.
- **Editorial**: lưới 96px, ảnh tràn mép (Z2 leaf 560px full-height, Z3 2 phone dán mép, Z7 2 ảnh
  tràn đáy), số lớn in đè (147 300px, 15:00 190px, 0đ 260px, 08:00→04:00 120px), đường kẻ 1px thay
  hộp bóng, nhãn tracking .30em; giấy chứng từ chỉ ở Z4 checklist + Z5 phiếu; Z8 end card
  **cream-on-dark** đối xứng Z1 mở màn.

Nguồn `launch-v6.html` + `app-v6.js`, snap `snap-v5.mjs "times" "launch-v6.html"`, render
`PAGE=launch-v6.html DURATION=97.30 OUT_DIR=frames-v6 node render.mjs`. Encode CRF 18 +
loudnorm I=-14:TP=-2 trên `mix-launch-v4b.wav`.

**Bẫy v6 đã vá**: gsap.set `autoAlpha:0` lên **container** (#z3rows, #z4chips) làm con pop không
bao giờ hiện (chỉ ẩn từng con); đường kẻ đỏ Z8 không nằm trong thẻ ẩn → lộ từ đầu trong khung
whip (thêm #z8rule vào set + pop); Z8 chữ đen trên ảnh tối chìm vào tóc → đổi cream-on-dark;
render.mjs thêm `fs.existsSync` skip khung cũ (resume sau timeout).

## Bản v5 (tham chiếu)

**v5** bỏ cú cắt: một thế giới liên tục **15360×1080** (8 vùng Z1–Z8 × 1920px) chạy dọc theo
cùng CUT/giọng/mix của v3–v4. Camera = **hàm thuần của t** (`camX` keyframes K, quét trong cửa sổ
u 0.10–0.60 của mỗi đoạn, easeInOutCubic, scale thở 1.02+0.008·sin(0.33t)) — dừng/nghỉ ở mỗi vùng
đúng nhịp giọng, quét nhanh khi chuyển vùng, đi **qua vật tiền cảnh nhoè** (lớp fore 1.4×) ở ranh
giới để che mối nối ảnh. 3 lớp parallax: back 0.6× · mid 1.0× · fore 1.4×. Ảnh stock tải miễn phí
(Openverse/Flickr license thương mại tự do, loại by-nd; 21 ảnh grade teal/cream saturation .60 vào
`media/promo-v3/assets/stock/`, scripts `dl_stock.ps1` + `grade_stock.ps1`). Type nằm trong vật
(nhãn, giấy, màn hình); thoi GHS chỉ dạng vật thật (dấu, nhãn, khắc); con trỏ thoi đỏ 62px có 2 cú
bấm thật ở Z3 (24.0→checklist 01, 30.2→dòng Cloramin B → chớp đỏ @31.0). Encode CRF 18 +
loudnorm trên mix-launch-v3.wav. Camera K cuối: [[0,0],[4.0,620],[10.73,1920],[18.16,3840],
[27.13,4400],[31.2,4400],[33.35,5760],[40.82,6100],[46.9,6100],[47.97,7680],[54.81,8400],
[62.70,9600],[70.16,10320],[75.26,11520],[81.66,13440],[97.3,13440]].

## Bản v4 (tham chiếu)

**v4** dựng lại motion trên cùng CUT/giọng/mix của v3, theo chuẩn launch film +
motion craft (hyperframes) + anti-slop (claude-design): entrance mỗi cảnh một kiểu
(blur-line / mực-loang-chữ / mask / stamp), title đáp rồi im, camera chạy 20–25% đầu
cảnh rồi dừng, **mọi chuyển cảnh có nguyên nhân trên màn hình** (5 kiểu: thoi GHS phồng
tràn khung · iris mở từ vật vừa bấm · icon app mang xuyên cảnh · whip dọc/ngang · màu
loang; 2 cú màu loang S7→S8, S11→S12), **con trỏ thoi đỏ 62px** bấm thật trong S4/S5
(click mở thế giới; S5 bấm dòng "Cloramin B" → dòng phồng ×20 thành nền đỏ S6), S12 phiếu
kem phồng ×4 → end card. Bỏ: bounce UI, pulse-loop, pop() chung, camera ron rì; nhãn ≥24px.
Nguồn `media/promo-v3/launch-v4.html` + `app-v4.js` (snap-v4.mjs để soát khung).

## Bản v3 (tham chiếu, giữ nguyên bên dưới)

Bản dựng lại **toàn bộ** sau khi nguồn `media/promo` (v2) bị mất — dựng mới trong
`media/promo-v3/` theo hệ chuyển động **one-motif 2.0**: mỗi cảnh đúng 1 động cơ chuyển động
+ 1 cú camera macro (push/pan 1.03 chạy suốt cảnh), chữ vào bằng mask theo dòng (`expo.out`),
ra bằng `power2.in`, một accent đỏ/cảnh canh theo từ khoá giọng. Thoi GHS giữ vai "diễn viên
chính": iris chuyển cảnh 3 kiểu xoay vòng **beat → corner → spin** (không lặp liền).

| Thông số | Giá trị |
|---|---|
| File | `D:\Applications\task\dist\poisonhelp-launch-v3.mp4` (bản sao trong `media/`) |
| Khung / fps | 1920×1080 · 30 fps · 2919 frame · 97,300 s |
| Nguồn | `media/promo-v3/launch-v3.html` + `app.js` (GSAP master timeline, `CUT` + `L`) |
| Giọng | Mỹ Duyên (VieNeu v3 Turbo local, `vendor/VieNeu-TTS-main`) 11 câu + Kore (Gemini) 3 câu |
| Mix | `mix_v3.ps1` → `assets/mix-launch-v3.wav` (37 input: 14 voice + 12 whoosh + 6 tick + 4 accent + BGM drone) |
| Encode | H.264 CRF 18, AAC 192k, loudnorm `I=-14:TP=-2:LRA=11 -ar 48000`, faststart |

**Vì sao giọng phải sinh lại**: nguồn bị xoá mất cả 14 file voice đã xử lý. 11 câu Mỹ Duyên viết
lại (giữ mốc cut, chỉnh câu cho khít slot); v12 viết ngắn lại vì lấn cut ("Paracetamol lúc tám
giờ, liều sau sớm nhất là bốn giờ sau. Thời gian vàng, app tự giữ."). Kore k12 nén atempo 1,10.

**CUT giữ nguyên** như PHẦN C/D; delay giọng (ms từ 0, v6 đã dịch v3/v12 +160 cho nghỉ 0,25s):
k1 550 · v2 4400 · v3 **11290** · v4 18560 · v5 27530 · v6 33750 · v7 41220 · v8 48370 ·
v9 55210 · v10 63100 · v11 70560 · v12 **75820** · k12 82710 · k13 89630.

**Khác biệt so với v2 (PHẦN D)**: camera macro mỗi cảnh (v2 không có); iris 3 kiểu có nhịp đúp,
không phải flood 12 lần giống nhau; số liệu "có vũ đạo" (147 đếm @12,6, đồng hồ 15:00→14:12
@48,6, checklist counter x/6 nhịp 0,62s khớp SFX tick @43,37, chữ "cloramin" gõ từng ký tự
@27,8, thanh paracetamol nở @78,9); bộ đếm chữ/số là **hàm thuần của t** trong `window.__ticker`
(render seek không bắn onUpdate — bẫy đã gặp).

**Bẫy đã gặp (ghi lại cho lần sau)**:
- PowerShell: `"[$i:a]"` / `[$mixIns:a]` → rỗng vì `:` kết thúc tên biến; viết `[$($i):a]`.
- Filter file cho `-/filter_complex` phải ghi **không BOM** (`UTF8Encoding($false)`).
- Class `.shape` từng có `position:absolute` → mọi viên thoi nhỏ đè lên chữ; đã bỏ, absolute
  đặt inline cho thoi lớn (s1diamond/s3field/s9stamp/s13field/#iris).
- ffmpeg 9: `-/filter_complex file.txt`; loudnorm xong bắt `-ar 48000`; TP=-2.

Bản v2 (PHẦN D) không còn nguồn; giữ lại mục này chỉ làm tham chiếu thiết kế.

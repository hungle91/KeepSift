# KeepSift – Trang web giới thiệu

Trang giới thiệu sản phẩm, chính sách quyền riêng tư và điều khoản sử dụng, ở `web/IntroductionPage`. Dự kiến host tại `https://keepsift.xocami.com` trên Cloudflare Pages; chưa deploy.

Web tĩnh: HTML, CSS, JS thuần, không framework, không cần cài gói nào. Các trang đã sinh được commit sẵn, nên host chỉ việc phục vụ thư mục. Không analytics, không cookie, không font hay script bên thứ ba.

## Cấu trúc

- `index.html`, `privacy/index.html`, `terms/index.html`, `404.html`, `legal/`, `sitemap.xml`, `robots.txt`: **file sinh ra**, không sửa tay.
- `src/layout.html` (khung chung: head, header, footer), `src/index.html`, `src/legal.html`, `src/404.html`: template. Phần tử có `data-i18n="key"` để trống; build điền chữ tiếng Anh. Thuộc tính dịch được ghi là `data-i18n-attr="alt:key"` (nhiều cặp cách nhau bằng `;`).
- `i18n/<code>.json`: chuỗi giao diện, `en.json` là nguồn. Trình duyệt tải thẳng các file này.
- `tools/build.mjs`: sinh các file trên từ template, `i18n/en.json` và `docs/legal`. Hằng số ở đầu file: `SITE`, `PLAY_LIVE`, `PLAY_URL`, `SUPPORT_EMAIL`.
- `tools/legal.mjs`: chuyển markdown pháp lý sang HTML (tiêu đề, đoạn, danh sách, bảng, chữ đậm, link; đủ cho những gì `docs/legal` dùng). Bỏ dòng link ngôn ngữ ở đầu file; link `../terms-of-use/xx.md` thành `/terms/?lang=xx` và `en.md` trong bản dịch thành link bản tiếng Anh của cùng văn bản. Kết quả: `legal/{privacy,terms}/<code>.json` (`{title, html}`), bản tiếng Anh còn được in sẵn trong trang.
- `assets/css/site.css`: toàn bộ giao diện; màu theo vai trò tối trong [DESIGN_TOKENS.md](design/DESIGN_TOKENS.md).
- `assets/js/languages.js`: 20 ngôn ngữ và `resolveLang`, dùng chung cho trình duyệt, build và test. Mã của site theo bảng ngôn ngữ (`zh_TW`); `file` là tên file ARB và file pháp lý (`zh_Hant_TW`).
- `assets/js/i18n.js`: đổi ngôn ngữ trong trình duyệt.
- `assets/img/`: logo và ảnh màn hình WebP.

## Đổi ngôn ngữ

- Chỉ qua tham số `?lang=`: `https://keepsift.xocami.com/?lang=vi`, `/privacy/?lang=ja`. Không đoán theo trình duyệt, không lưu localStorage; thiếu tham số là tiếng Anh.
- `resolveLang` nhận mọi dạng: không phân biệt hoa thường, `-` hay `_`; `pt-BR` → `pt`; `zh-Hant`, `zh_Hant_TW`, `zh-TW`, `zh-HK` → `zh_TW`; `zh-Hans`, `zh-CN` → `zh`. Giá trị lạ → `en`.
- Mỗi trang có sẵn bản tiếng Anh trong HTML (crawler và trình duyệt tắt JS đọc được); Google chỉ index bản tiếng Anh. Khi có `lang` khác tiếng Anh, script đầu trang ẩn nội dung tối đa 300 ms; `i18n.js` tải đúng một file chuỗi (và một file pháp lý trên trang pháp lý), thay chữ theo `data-i18n` và `data-i18n-attr`, đặt `<html lang dir>` (tiếng Ả Rập `rtl`), thêm `lang` vào các link nội bộ (`data-local`). Lỗi tải thì giữ tiếng Anh.
- Bộ chọn ngôn ngữ (đầu và cuối trang) đổi `?lang=` bằng `history.replaceState`, không tải lại trang.
- App mở chính sách tại `https://keepsift.xocami.com/privacy/?lang=<AppLocalizations.localeName>` (`lib/data/privacy_policy.dart`), từ S01 và S17.

## Lệnh

Chạy trong `web/IntroductionPage`, Node 22 trở lên:

```
node tools/build.mjs          # sau khi sửa src/, i18n/en.json hoặc docs/legal; commit cả file sinh ra
node --test                   # resolveLang, văn bản pháp lý, đủ khoá ở 20 file chuỗi, file sinh ra khớp nguồn
python -m http.server 8765    # xem thử ở http://localhost:8765/
```

Phải xem qua server: mở file trực tiếp (`file://`) không tải được file ngôn ngữ. Server này không phục vụ `404.html`.

`node --test` báo lỗi nếu file sinh ra khác với kết quả build từ nguồn, nên quên chạy build là test đỏ.

## Cloudflare Pages

- Root directory: `web/IntroductionPage`
- Build command: để trống
- Build output directory: để trống (là chính root directory), giống smart_warranty
- Tên miền tuỳ chỉnh: `keepsift.xocami.com`
- Pages phục vụ `/privacy/` từ `privacy/index.html` (`/privacy` tự chuyển sang `/privacy/`) và dùng `404.html` cho trang không có. `src/`, `tools/`, `test/` cũng được phục vụ công khai; chúng không chứa gì bí mật.

## Nội dung và cập nhật

- Thêm hay sửa chuỗi: sửa `i18n/en.json`, rồi cùng khoá ở 19 file còn lại, rồi `node tools/build.mjs`. `node --test` báo khoá thiếu, giá trị rỗng, và tên riêng (KeepSift, Xocami Studio, Google Play) bị dịch mất.
- Thêm một ngôn ngữ: thêm dòng vào `LANGUAGES` trong `assets/js/languages.js` (`code` của site, `html` là thẻ BCP 47, `file` là tên file ARB và file pháp lý, `dir: 'rtl'` nếu viết từ phải sang trái), thêm `i18n/<code>.json` và hai file `docs/legal/*/<file>.md`, sửa số 20 trong `test/languages.test.js`, rồi build.
- Bản dịch do AI làm theo [TRANSLATION_GLOSSARY.md](TRANSLATION_GLOSSARY.md), chưa có người bản ngữ duyệt `[HYP]`.
- Chỉ giới thiệu tính năng đã có trong app. Khi một tính năng Pro ra mắt, thêm nó vào `pricing.pro.*` và `features.*`.
- Văn bản pháp lý: sửa trong `docs/legal/` theo quy tắc ở CLAUDE.md, rồi build.
- App lên Google Play: đặt `PLAY_LIVE = true` trong `tools/build.mjs` rồi build. Nút hiện là chữ "Get it on Google Play"; muốn dùng huy hiệu chính thức thì lấy từ trang huy hiệu của Google Play và theo hướng dẫn thương hiệu của họ.
- Ảnh minh hoạ hiện là ảnh chụp mockup trong `docs/design/prototype` (S02, S04, S06, S09, S10, chữ tiếng Việt, giống nhau ở mọi ngôn ngữ). Có ảnh thật thì thay file cùng tên trong `assets/img/screens/`: WebP, rộng 640 px, tỉ lệ 390:844 (640 × 1385); đổi kích thước thì sửa `width`/`height` trong `src/index.html`.

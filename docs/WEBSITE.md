# KeepSift – Trang web giới thiệu

Trang giới thiệu sản phẩm, chính sách quyền riêng tư và điều khoản sử dụng, ở `web/IntroductionPage`. Dự kiến host tại `https://keepsift.xocami.com` trên Cloudflare Pages; chưa deploy.

## Cấu trúc

- Astro, xuất site tĩnh (`build.format: 'file'`): `index.html`, `privacy.html`, `terms.html`, `404.html`. Không analytics, không cookie, không font hay script bên thứ ba.
- Mỗi trang có sẵn bản tiếng Anh trong HTML (crawler và trình duyệt tắt JS đọc được). Google chỉ index bản tiếng Anh.
- Chuỗi giao diện: `src/i18n/strings/<code>.json`, `en.json` là nguồn. Build xuất ra `/i18n/<code>.json`.
- Văn bản pháp lý: đọc thẳng `docs/legal/{privacy-policy,terms-of-use}/<file>.md` lúc build (`src/i18n/legal.js`, dùng `marked`), trình bày bằng CSS `.prose`. Bỏ dòng link ngôn ngữ ở đầu file; link `../terms-of-use/xx.md` thành `/terms?lang=xx`, tương tự cho chính sách. Build xuất ra `/legal/{privacy,terms}/<code>.json` (`{title, html}`).
- Mã ngôn ngữ của site theo bảng 20 ngôn ngữ (`zh_TW`); tên file pháp lý theo tên file ARB (`zh_Hant_TW`). Ánh xạ ở `src/i18n/languages.js`.

## Đổi ngôn ngữ

- Chỉ qua tham số `?lang=`: `https://keepsift.xocami.com/?lang=vi`, `/privacy?lang=ja`. Không đoán theo trình duyệt, không lưu localStorage; thiếu tham số là tiếng Anh.
- `resolveLang` nhận mọi dạng: không phân biệt hoa thường, `-` hay `_`; `pt-BR` → `pt`; `zh-Hant`, `zh_Hant_TW`, `zh-TW`, `zh-HK` → `zh_TW`; `zh-Hans`, `zh-CN` → `zh`. Giá trị lạ → `en`.
- Khi có `lang` khác tiếng Anh, script đầu trang ẩn nội dung tối đa 300 ms; `src/scripts/i18n.js` tải đúng một file chuỗi (và một file pháp lý trên trang pháp lý), thay chữ theo `data-i18n` và `data-i18n-attr`, đặt `<html lang dir>` (tiếng Ả Rập `rtl`), thêm `lang` vào các link nội bộ (`data-local`). Lỗi tải thì giữ tiếng Anh.
- Bộ chọn ngôn ngữ (đầu và cuối trang) đổi `?lang=` bằng `history.replaceState`, không tải lại trang.
- App mở chính sách tại `https://keepsift.xocami.com/privacy?lang=<AppLocalizations.localeName>` (`lib/data/privacy_policy.dart`), từ S01 và S17.

## Lệnh

Chạy trong `web/IntroductionPage`, Node 22 trở lên:

```
npm install
npm run dev        # http://localhost:4321
npm test           # resolveLang, biến đổi văn bản pháp lý, đủ khoá ở 20 file chuỗi
npm run build      # ra dist/
npm run screens    # chụp lại ảnh giữ chỗ từ docs/design/prototype (cần Chrome hoặc Edge)
```

## Cloudflare Pages

- Root directory: `web/IntroductionPage`
- Build command: `npm run build`
- Build output directory: `dist`
- Biến môi trường: `NODE_VERSION=22`
- Tên miền tuỳ chỉnh: `keepsift.xocami.com`
- Cloudflare clone cả repo nên build đọc được `docs/legal`. Pages tự phục vụ `/privacy` từ `privacy.html` và dùng `404.html` cho trang không có.

## Nội dung và cập nhật

- Thêm hay sửa chuỗi: sửa `en.json`, rồi cùng khoá ở 19 file còn lại. `npm test` báo khoá thiếu, giá trị rỗng, và tên riêng (KeepSift, Xocami Studio, Google Play) bị dịch mất.
- Thêm một ngôn ngữ: thêm dòng vào `LANGUAGES` trong `src/i18n/languages.js` (`code` của site, `html` là thẻ BCP 47, `file` là tên file ARB và file pháp lý, `dir: 'rtl'` nếu viết từ phải sang trái), thêm `src/i18n/strings/<code>.json` và hai file `docs/legal/*/<file>.md`. Sửa số 20 trong `test/languages.test.js`.
- Bản dịch do AI làm theo [TRANSLATION_GLOSSARY.md](TRANSLATION_GLOSSARY.md), chưa có người bản ngữ duyệt `[HYP]`.
- Chỉ giới thiệu tính năng đã có trong app. Khi một tính năng Pro ra mắt, thêm nó vào `pricing.pro.*` và `features.*`.
- Văn bản pháp lý: sửa trong `docs/legal/` theo quy tắc ở CLAUDE.md; build lại là site cập nhật.
- App lên Google Play: đặt `PLAY_LIVE = true` trong `src/config.js`. Nút hiện là chữ "Get it on Google Play"; muốn dùng huy hiệu chính thức thì lấy từ trang huy hiệu của Google Play và theo hướng dẫn thương hiệu của họ.
- Ảnh minh hoạ hiện là ảnh chụp mockup (S02, S04, S06, S09, S10, chữ tiếng Việt, giống nhau ở mọi ngôn ngữ). Có ảnh thật thì thay PNG cùng tên trong `src/assets/screens/` (tỉ lệ 390:844); Astro tự chuyển sang WebP.

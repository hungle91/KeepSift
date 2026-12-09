# Bản nháp Data safety và giải trình quyền ảnh/video

Soạn ngày 2026-12-05 cho issue #14. Nguồn: SYSTEM_DESIGN.md §7.1, §9, §13 và các trang chính sách ở cuối tài liệu (đọc cùng ngày). Đây là bản nháp: chủ dự án rà lại và tự nộp trên Play Console. Nhãn `[HYP]` là điều chưa xác minh.

**Bản nháp mô tả MVP dự kiến, không phải bản build hiện tại.** Đã có `google_mobile_ads` (UMP, khởi tạo Mobile Ads, #65; chưa tải quảng cáo) Play Billing (`in_app_purchase`, #66) và Firebase Analytics, Crashlytics (`firebase_core/analytics/crashlytics`, #71; chưa ghi sự kiện, chưa có công tắc bật; ba `meta-data` trong manifest tắt thu thập, kể cả ad ID cho Analytics). Plugin Firebase không thêm quyền nào ngoài danh sách dưới đây (kiểm tra manifest gộp release 2026-12-08). Manifest gộp (debug, 2026-12-08) có `INTERNET`, `ACCESS_NETWORK_STATE`, `AD_ID`, `ACCESS_ADSERVICES_AD_ID`, `ACCESS_ADSERVICES_ATTRIBUTION`, `ACCESS_ADSERVICES_TOPICS`, `WAKE_LOCK` và `com.android.vending.BILLING`. Trước khi nộp phải đối chiếu lại với manifest đã gộp của bản release.

## 1. Quyền

| Quyền | Dùng cho | Trong manifest hiện tại |
|---|---|---|
| `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO` (API 33+) | dung lượng theo danh mục, tìm ảnh trùng/tương tự | Có |
| `READ_MEDIA_VISUAL_USER_SELECTED` (API 34+) | chế độ giới hạn | Có |
| `READ_MEDIA_AUDIO` | danh mục âm thanh, chỉ xin khi mở | Có |
| `READ_EXTERNAL_STORAGE` (`maxSdkVersion=32`) | như trên, cho Android 11–12 | Có |
| `POST_NOTIFICATIONS` | quy tắc tự dọn, nhắc hằng tháng, tiến trình quét và nén | Có |
| `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_DATA_SYNC` | quét và nén tiếp khi app ra nền (SD §5.5, §10), xem mục 5 | Có |
| `ACCESS_MEDIA_LOCATION` | chép vị trí chụp từ ảnh gốc sang bản nén (SD §5.5, §9); chỉ xin khi mở S12 | Có (#92) |
| `MANAGE_MEDIA` | quy tắc tự dọn không hộp thoại, tuỳ chọn `[HYP]` | Chưa |
| `INTERNET`, `ACCESS_NETWORK_STATE`, `AD_ID`, `ACCESS_ADSERVICES_*`, `WAKE_LOCK` | ads, billing, analytics | Có, gộp từ `google_mobile_ads` và `connectivity_plus` |

Thư viện Play Billing 9.1.0 (qua `in_app_purchase_android` 0.5.5) chỉ thêm `com.android.vending.BILLING` (đã thấy trong manifest gộp); việc gọi mạng do ứng dụng Play Store làm. WorkManager cũng gộp thêm quyền của nó, chưa xác minh `[HYP]`.

Không xin: `MANAGE_EXTERNAL_STORAGE`, `QUERY_ALL_PACKAGES`, `PACKAGE_USAGE_STATS`, Accessibility, Notification Listener, vị trí thiết bị (`ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`), danh bạ, tài khoản.

## 2. Giải trình quyền ảnh và video

Chính sách: app target Android 13+ chỉ được xin `READ_MEDIA_IMAGES`/`READ_MEDIA_VIDEO` khi bộ chọn hệ thống (Photo Picker) không đủ cho chức năng cốt lõi; app phải nộp khai báo trong Play Console và cố gắng phục vụ người dùng không cấp quyền rộng. Trang đã đọc không liệt kê các ô của form, giới hạn ký tự hay yêu cầu video, nên các đoạn dưới viết ngắn để dễ cắt `[HYP]`.

Google có chấp nhận app dọn dung lượng là trường hợp hợp lệ hay không: chưa thấy văn bản nào nói rõ `[HYP]`. Lập luận của KeepSift là app quản lý ảnh/video.

### 2.1 Core functionality (bản tiếng Anh để nộp)

> KeepSift is a photo and video storage manager. Its core function is to show how much space the user's photos and videos take, find exact duplicate photos and similar photos across the library, and list videos by size. The user reviews photo groups and the video list, sees the space to be freed, and moves selected items to the system trash. All processing happens on the device; photos, videos and their hashes are never uploaded.

### 2.2 Why the Photo Picker is not sufficient

> Duplicate and similar-photo detection must compare each photo against the rest of the library. With the Photo Picker, the user would have to find and select the duplicates by hand, which is the task the app exists to do. Videos are listed by size across the whole library so the user can find what takes the most space; a picker cannot show that without the user choosing the videos first. Storage totals per category and incremental rescans also require persistent access to the media library, not a one-time selection.

### 2.3 Partial access

> If the user grants access to selected photos only (Android 14+), KeepSift keeps working in a limited mode: it analyzes the selected items, shows a banner explaining that results are partial, and offers an "Allow all" button. If the user denies access, the app still shows total and free storage. Access is never forced.

### 2.4 Cần có trước khi nộp

- Chế độ giới hạn và trạng thái chưa cấp quyền (SCREENS.md S02, S04, S07) chạy thật trong build nộp.
- S01 giải thích lý do trước hộp thoại quyền.
- Video quay luồng xin quyền, quét, xem nhóm, danh sách video theo dung lượng (S07), chuyển vào thùng rác, và chế độ giới hạn (chuẩn bị sẵn phòng khi bị hỏi `[HYP]`).
- Mô tả trên Store nêu tìm ảnh trùng và quản lý dung lượng ảnh/video là chức năng chính.
- Nếu bị từ chối: phương án dự phòng là Photo Picker (SD §15), khi đó phải bỏ hai quyền khỏi manifest và thu hẹp tính năng.

## 3. Data safety

Theo Google, "collect" là gửi dữ liệu ra khỏi thiết bị, kể cả do SDK; dữ liệu chỉ xử lý trên máy không phải khai. Bên xử lý thay mặt nhà phát triển (service provider) không tính là "share".

### 3.1 Câu hỏi chung

| Câu hỏi | Trả lời nháp |
|---|---|
| App có thu thập hoặc chia sẻ dữ liệu người dùng? | Có (do SDK) |
| Mọi dữ liệu mã hoá khi truyền? | Có (AdMob dùng TLS, Firebase dùng HTTPS) |
| Có cách để người dùng yêu cầu xoá dữ liệu? | **Chủ dự án quyết.** App không có tài khoản; trả lời "Có" chỉ khi công bố được kênh nhận yêu cầu và cách thực hiện |
| Tạo tài khoản | Không |
| Dữ liệu có chỉ được xử lý tạm thời (ephemeral)? | Không, cho mọi loại ở §3.2 (dữ liệu dùng cho quảng cáo, hồ sơ không được tính là ephemeral) `[HYP]` |

### 3.2 Loại dữ liệu phải khai

| Loại (Play) | Nguồn | Thu thập | Chia sẻ | Bắt buộc/Tuỳ chọn | Mục đích |
|---|---|---|---|---|---|
| Location › Approximate location | AdMob (địa chỉ IP, có thể suy ra vị trí chung) `[HYP]` | Có | Có | Bắt buộc | Advertising, Analytics, Fraud prevention |
| App activity › App interactions | AdMob; Firebase Analytics (sự kiện SD §13) | Có | Có (AdMob) | Bắt buộc (do AdMob) | Advertising, Analytics, Fraud prevention |
| App info and performance › Crash logs | AdMob; Crashlytics | Có | Có (AdMob) | Bắt buộc (do AdMob) | Advertising, Analytics, Fraud prevention |
| App info and performance › Diagnostics | AdMob; Crashlytics | Có | Có (AdMob) | Bắt buộc (do AdMob) | Advertising, Analytics, Fraud prevention |
| Device or other IDs | AdMob (ad ID, app set ID); ID cài đặt của Analytics, Crashlytics | Có | Có (AdMob) | Bắt buộc (do AdMob) | Advertising, Analytics, Fraud prevention |

- Sự kiện analytics theo SD §13, đều thuộc App interactions: `scan_started`, `scan_completed` (mode, count, duration_bucket), `groups_found` (n_bucket), `selection_whatif` (bytes_bucket), `delete_confirmed` (action, count_bucket), `trash_restore`, `paywall_view` (source), `purchase_success`, `ad_impression` (type), `compress_completed` (level, count_bucket, saved_ratio_bucket: phần dung lượng bản nén tiết kiệm so với ảnh gốc, bậc 10%).
- Danh sách của AdMob lấy từ trang công bố cho Google Mobile Ads SDK (Legacy) 25.5.0; trang UMP hiện cùng nội dung. Đối chiếu lại theo phiên bản SDK thực dùng.
- Cách xếp dữ liệu Analytics và Crashlytics vào loại của Play là suy luận; trang Firebase không gán loại, và trang của Google Analytics (answer/11582702) chưa đọc `[HYP]`.
- Firebase là service provider nên phần của Firebase không tính "share" `[HYP]`: phải tắt mọi tuỳ chọn chia sẻ dữ liệu trong Google Analytics.
- Người dùng Pro không tải ads, nhưng form khai theo mọi người dùng.

### 3.3 Không khai, và lý do

| Dữ liệu | Lý do |
|---|---|
| Photos, Videos, Audio files, Files and docs | Chỉ xử lý trên máy; ảnh và hash không rời thiết bị |
| Tên file, đường dẫn, hash | Không gửi qua analytics hay crash log |
| Vị trí EXIF | Chỉ đọc trên máy để chép vào bản nén (`ACCESS_MEDIA_LOCATION`); không gửi đi, nên không tính là thu thập |
| Financial info › Purchase history, payment info | Google Play xử lý thanh toán; app chỉ lưu quyền Pro trên máy. Sự kiện `purchase_success` tính vào App interactions. Tài liệu Data safety của Play Billing chưa đọc `[HYP]` |
| Personal info, Contacts, Messages | App không đọc. Email "Báo lỗi bản dịch" do người dùng tự gửi bằng app email |

## 4. Điều kiện để các câu trả lời trên đúng

Việc phải làm khi tích hợp SDK:

- Analytics và Crashlytics tắt mặc định trong manifest, chỉ bật khi người dùng bật công tắc "Gửi dữ liệu ẩn danh" (S01, S17; FEATURE_MATRIX Q8).
- AdMob chỉ khởi tạo sau UMP; không khởi tạo cho Pro.
- Sự kiện analytics đúng danh sách SD §13, cộng thuộc tính ngôn ngữ app (SD §16.9); giá trị dạng nhóm (`*_bucket`).
- Crashlytics không có custom key, log hay user ID chứa tên file, đường dẫn, `Uri`, hash. Rà cả thông điệp ngoại lệ, vì chúng có thể chứa đường dẫn.
- Có chính sách quyền riêng tư công khai (bản tiếng Anh bắt buộc, SD §16.6), mở được từ S01 và S17, khớp với form. Bản nguồn ở `docs/legal/privacy-policy/` (20 ngôn ngữ, `en.md` là bản gốc); Điều khoản sử dụng ở `docs/legal/terms-of-use/`. Trang web (docs/WEBSITE.md) hiển thị chúng ở `https://keepsift.xocami.com/privacy/` và `/terms/`, app mở `/privacy/?lang=<ngôn ngữ app>`; chưa deploy.
- Google Analytics: thời gian lưu dữ liệu 2 tháng (Admin › Data collection and modification › Data retention), tắt mọi mục Data sharing settings, tắt Google signals. Chính sách §3.3 và §7 dựa vào ba cài đặt này.
- AdMob: bật thông báo UMP cho các bang Hoa Kỳ ([PLAY_CONSOLE_SETUP.md](PLAY_CONSOLE_SETUP.md) mục 6.5). Chính sách §3.1 và §8 dựa vào nó.
- Form phải nộp cho cả closed, open và production; chỉ internal testing được miễn.

## 5. Khai báo foreground service

App target Android 14+ nên Play Console bắt khai từng loại foreground service (App content > Foreground service permissions).

- **Loại:** `dataSync`, một service duy nhất `ScanService`.
- **Trường hợp dùng (bản tiếng Anh để nộp):** "Local file processing. While the user's own photo scan runs, KeepSift hashes and compares photos on the device to find duplicates. The scan starts only when the user taps Scan, shows its progress in an ongoing notification with a Cancel button, and stops when the scan ends. Nothing is uploaded."
- **Video:** bấm Quét trên S02, ra màn hình chính, kéo khay thông báo thấy N01 có tiến trình, bấm Huỷ trên N01, mở lại app thấy quét đã dừng.
- Service chỉ chạy khi người dùng bấm Quét; không có quét ngầm định kỳ bằng service này (quy tắc tự dọn dùng WorkManager).

## Nguồn

- [Chính sách quyền hạn chế, gồm Photo and Video permissions](https://support.google.com/googleplay/android-developer/answer/14115180)
- [Data safety](https://support.google.com/googleplay/android-developer/answer/10787469)
- [Foreground service types: dataSync](https://developer.android.com/develop/background-work/services/fgs/service-types#data-sync)
- [AdMob: Play data disclosure](https://developers.google.com/admob/android/privacy/play-data-disclosure)
- [UMP: Play data disclosure](https://developers.google.com/admob/ump/android/play-data-disclosure)
- [Firebase: Play data disclosure](https://firebase.google.com/docs/android/play-data-disclosure)

# APK Feature Analysis – Cleaner apps → đề xuất app indie

Ngày phân tích: 2026-12-04. Nhãn nguồn: `[REA]` `[EXT:<tool>]` `[WEB]` `[HYP]`.

## 1. Executive Summary

- 3 APK (bundle `.apks`), cùng nhóm "phone cleaner": Avast Cleanup, CCleaner, CleanMax Pro.
- Avast Cleanup và CCleaner dùng **cùng một codebase** `[REA]` (cùng versionCode 800011534, cùng package nội bộ `com.avast.android.cleaner.*`, class count 68.545 vs 68.547). Thực chất chỉ có 2 sản phẩm khác biệt: "bộ công cụ lớn kiểu Avast/CCleaner" và "cleaner nhỏ gọn CleanMax".
- Đối thủ lớn nặng: 46 permission, 4–6 mạng quảng cáo, đăng nhập tài khoản, billing. CleanMax nhẹ nhưng nặng ads + tracking + cấu hình từ xa.
- **Đề xuất**: **SpaceSense** (storage intelligence, Android trước) – app offline-first giúp người dùng *hiểu* dung lượng đang đi đâu rồi mới xoá: phân tích theo danh mục ảnh/video/âm thanh/download, **ảnh trùng/tương tự**, file lớn, mô phỏng "What-if" và lý do đề xuất xoá; Pro mua đứt (nén ảnh, tự dọn theo quy tắc, bỏ ads). Không login, quyền hẹp (MediaStore). Xem mục 11. (Photo Tidy ở mục 9–10 là hướng A; SpaceSense là định vị và phạm vi mở rộng có kiểm soát của A.)
- Giới hạn lớn: REA đã đọc code thật cho ảnh trùng, quét danh sách nén ảnh, quét audio (CleanMax) và cấu trúc Auto Clean (Avast); các tính năng còn lại chỉ ở mức class/field; chưa chạy UI (mục 2, 18, Phụ lục A).

> Ghi chú tên: hướng A ở mục 9–10 vẫn gọi là Photo Tidy (tên lúc chấm điểm); sản phẩm đề xuất cuối là SpaceSense = A + lớp phân tích dung lượng (xem mục 11). Phụ lục A dùng tên SpaceSense.

## 2. REA Setup & Analysis Status

| Hạng mục | Kết quả |
|---|---|
| REA MCP | `claude mcp list`: `rea: npx -y rea-agents@6.8.0 mcp` – ✔ Connected `[EXT:claude mcp]` |
| Dependency | JDK 17 (PATH), Apktool 3.0.3 (`inspect_apktool_client`) `[REA]`, JADX MCP JAR qua `REA_JADX_MCP_JAR` (jadx-headless-mcp 0.7.1) `[REA]`; `jadx`/`aapt` CLI không có trên PATH (không cần) |
| Tool REA đã dùng | `inspect_android_package`, `search_android_classes`, `inspect_android_class`, `decode_android_resources`, `inspect_apktool_client` |
| Test chạy | Thành công trên Avast base.apk |
| Trạng thái | **Hoàn thành mức sơ bộ cho cả 3 APK; không bị gián đoạn.** Đã làm thêm (2026-12-04): đọc method ảnh trùng/nén ảnh/audio/GarbageType/AutoClean (Phụ lục A). Chưa làm: thuật toán nén, quy tắc quét rác, thân hàm AutoClean, UI, runtime |
| Sai lệch so với tham số | `APK_DIR=./apks` không tồn tại; 3 file `.apks` nằm ở thư mục gốc dự án, đã được giải nén sẵn vào `./work/<tên>/x/` (bản sao; file gốc không bị sửa). REA phân tích `base.apk` của mỗi bundle |
| Lỗi/giới hạn | `decode_android_resources` trả `strings: []` (0 chuỗi) cho Avast → không đọc được tên tính năng từ string resource `[REA]`. Output REA rất lớn, phải lọc bằng script `[EXT:python]` |

## 3. APK Inventory

| # | File | App | Package | Version (code) | minSdk/target | Dung lượng bundle | Class / resource |
|---|---|---|---|---|---|---|---|
| 1 | Avast-Cleanup-Phone-Cleaner_26.16.1_apkcube.apks | Avast Cleanup | com.avast.android.cleaner | 26.16.1 (800011534) | 29/36 | 41,2 MB | 68.545 / 3.650 |
| 2 | CCleaner-Phone-Cleaner_26.16.1_apkcube.apks | CCleaner | com.piriform.ccleaner | 26.16.1 (800011534) | 29/36 | 83,4 MB | 68.547 / 3.783 |
| 3 | CleanMax-Pro_1.3.4_apkcube.apks | CleanMax Pro | com.cleanmax.pro | 1.3.4 (38) | 26/36 | 44,0 MB | 30.245 / 2.328 |

Tất cả `[REA]` (inspect_android_package). Chữ ký APK chưa xác minh (`signature_verification: not_performed`).

**Permission đáng chú ý**
- Avast/CCleaner (46, giống nhau): `MANAGE_EXTERNAL_STORAGE`, `PACKAGE_USAGE_STATS`, `ACCESS_FINE/COARSE_LOCATION`, `READ_PHONE_STATE`, `GET_ACCOUNTS`/`AUTHENTICATE_ACCOUNTS`, `REQUEST_DELETE_PACKAGES`, `KILL_BACKGROUND_PROCESSES`, `BILLING`, `AD_ID`, `WRITE_SETTINGS`, foreground service.
- CleanMax (30): `MANAGE_EXTERNAL_STORAGE`, `READ_MEDIA_IMAGES/VIDEO`, `QUERY_ALL_PACKAGES`, `BIND_NOTIFICATION_LISTENER_SERVICE`, `SCHEDULE_EXACT_ALARM`, `BIND_APPWIDGET`, `AD_ID`; **không có** `BILLING` `[REA]`.

**SDK bên thứ ba** (từ component manifest `[REA]`)
- Avast/CCleaner: AppLovin MAX, IronSource, Unity Ads, Vungle, Facebook Audience Network, AdMob, Singular, Firebase, Play Billing, Dropbox, Google Sign-In, Facebook Login, gendigital SharedLicense, Room, WorkManager, Compose.
- CleanMax: AppLovin MAX, Facebook Ads, Vungle, InMobi, Mintegral, Bigo Ads, ByteDance, Adjust, Firebase (Crashlytics), Picasso, `com.pairip.licensecheck` (bảo vệ Play), nhiều package bị obfuscate (`fkm.*`), TDAnalytics nội bộ (`com.cleanmax.td`).

## 4. Individual APK Analysis

### 4.1 Avast Cleanup (mục 1)

**Sản phẩm.** Bộ công cụ dọn dẹp + tối ưu đa năng, nhiều cổng kiếm tiền (Pro, Pro-for-free bằng video ads). Giá trị: lấy lại dung lượng, giảm pin. Giữ chân: tự động dọn, thông báo nhắc.

**Tính năng** (chỉ liệt kê cái REA thấy; "mức xác minh" xem khối Evidence):

| Tính năng | Bằng chứng `[REA]` | Phân loại | Giá trị | Phức tạp | Kiếm tiền | Giữ? |
|---|---|---|---|---|---|---|
| Auto Clean theo lịch (junk, ảnh, download, app data; tuổi ảnh/ảnh chụp màn hình; tần suất; thông báo dung lượng) | ~97 class `autoclean.*` gồm `AutoCleanWorker`, `AutoCleanUtil.schedule`, `AutoCleanFrequency`, `AutoCleanSettings*` | Unique/Advanced | Cao (giữ chân) | Trung bình | Pro | Có (bản rút gọn) |
| Phân tích pin theo app (foreground/background drain, WiFi/cellular) | 21 class `batteryanalysis.core.*`, `BatteryDrainService` | Advanced | Trung bình | Cao (cần usage stats) | Pro | Không |
| Thùng rác (Trash bin) | `debug.trashbin.TrashBinDemoActivity` (chỉ thấy màn debug) | Supporting | Cao (an toàn xoá) | Trung bình | Free | Có (ý tưởng) |
| Phân tích ảnh (Photo analyzer) | `DebugPhotoAnalyzerActivity` | Core | Cao | Cao | Pro một phần | Có (ý tưởng) |
| Video xem video gỡ quảng cáo / "Pro for free" | `p4f.ProForFreeVideoAdActivity`, `VideoDetailActivity` | Monetization | Trung bình | Thấp | Ads | Một phần |
| Accessibility service (tự thao tác) | `cleanercore2.accessibility.AccessibilityService` | Advanced | Thấp–rủi ro chính sách | Cao | – | Không |
| Cloud upload (Dropbox, Google Drive) | `CloudUploaderService`, `AuthActivity` | Supporting | Thấp | Cao | Pro | Không |
| Widget, Notification stats, thông báo lịch | `WidgetService`, `NotificationListenerStatsService`, `ScheduledNotificationTabsActivity` | Supporting | Thấp–TB | TB | – | Widget nhẹ |
| Đăng nhập tài khoản, license chia sẻ | `account.*`, `SharedLicenseApiService` | Supporting | Thấp cho indie | Cao | – | Không |
| Đa màn hình billing/campaign/exit overlay | `billing.*`, `ExitOverlayActivity`, `CampaignRouterActivity` | Monetization | – | Cao | Pro | Đơn giản hoá |

**UI/UX.** `[HYP]` REA không cho thấy layout; chưa chạy emulator. Chỉ biết: StartActivity → MainActivity (alias), Compose có mặt, nhiều màn hình purchase/overlay (có thể làm gián đoạn).

**Kỹ thuật.** Online (INTERNET, Firebase, billing), có tài khoản/login, cloud, 5+ ad SDK, analytics. Chi phí vận hành: server phía hãng, không phù hợp indie.

**REA Evidence.** Phân tích: **Một phần**. REA đã xác minh: manifest, permission, 136 component, số class, namespace/class của autoclean và battery analysis (search_android_classes). Đã bổ sung ở Phụ lục A: `ha.a`/`DuplicatePhotoActivity.onCreate` (không phải Avast). Chưa: thân hàm `AutoCleanUtil` (tên obfuscate `m14403–m14409`), `AutoCleanWorker`, UI, billing, giá. Tồn tại đầy đủ các tính năng "junk/boost" của Avast chỉ suy từ tên component `[HYP]`. Công cụ bổ sung: Python để lọc JSON `[EXT:python]`.

### 4.2 CCleaner (mục 2)

**Sản phẩm.** Cùng engine với Avast Cleanup, khác package/branding/permission nội bộ (`com.avast.android.applocker.piriform.*`).

**Bằng chứng `[REA]`.** Package `com.piriform.ccleaner`; version/versionCode trùng Avast; class `com.avast.android.cleaner.autoclean.AutoCleanUtil` và 6 class lồng nhau tồn tại; 46 permission tương đương, 136 component cùng họ. Do đó: toàn bộ bảng tính năng mục 4.1 áp dụng, mức xác minh: **chỉ AutoClean xác minh trực tiếp trong CCleaner; phần còn lại suy từ cùng codebase `[HYP]`**. Thêm `com.dropbox.core`, Singular, nhiều ad SDK giống Avast.

**REA Evidence.** Phân tích: **Một phần**. Chưa phân tích: UI, method, billing, khác biệt tính năng cụ thể giữa hai app. Công cụ bổ sung: không.

### 4.3 CleanMax Pro (mục 3)

**Sản phẩm.** Phone cleaner gọn: quét rác, quản lý file lớn, ảnh trùng, nén ảnh, thông báo, pin. Nhắm người dùng muốn "dọn nhanh" và hướng dẫn theo bước.

**Tính năng `[REA]` (từ activity + class + field):**

| Tính năng | Bằng chứng | Loại | Giá trị | Phức tạp | Kiếm tiền | Giữ? |
|---|---|---|---|---|---|---|
| Quét rác/dọn rác | `ScanGarbageActivity` + enum `GarbageType` (6 loại) `[REA]`; quy tắc quét chưa đọc được | Core (giá trị thật thấp trên Android hiện đại `[HYP]`) | TB | TB | Ads | Chỉ APK/thumbnail/screenshot cũ |
| Ảnh trùng | `DuplicatePhotoActivity` + `ha.a.subscribe`: MediaStore → aHash 8×8 → Hamming ≤ 10 → nhóm O(n²) `[REA]` | Core | Cao (thuật toán yếu, làm tốt hơn được) | TB–Cao | Pro | Có |
| Nén ảnh + màn cài đặt/kết quả | `CompressPhotoActivity/SettingActivity/ResultListActivity`, `CompressPhotoFragment`, `CompressedPhotoFragment` | Unique | Cao (lấy lại GB) | TB | Pro | Có |
| File lớn | `LargeFileCleanActivity`, `LargeFileDataBean` | Essential | Cao | Thấp–TB | Free | Có |
| Quản lý media | `MediaCleanActivity`, `MediaDataBean` | Essential | TB | TB | Free | Có (gộp) |
| Quản lý app / gỡ app | `AppManagerActivity`, `REQUEST_DELETE_PACKAGES`, `QUERY_ALL_PACKAGES` | Essential | TB | Thấp | Free | Có |
| Quản lý process | `ProcessManagerActivity`, `ForceProcessDialogActivity` | Có thể thừa | Thấp (Android hiện đại hạn chế) | TB | – | Không |
| Dọn thông báo | `NotificationCleanService` (NotificationListener), `NotificationCleanUpActivity` | Advanced | Thấp–TB (permission nhạy cảm) | TB | – | Không (MVP) |
| Thông tin thiết bị/pin | `EquipmentInfoActivity`, `BatteryInformationActivity`, `BatteryInfoDataBean` | Supporting | Thấp | Thấp | – | Có thể |
| Widget Storage/Battery | `StorageWidget`, `BatteryWidget` | Supporting | TB | Thấp | – | Phase 2 |
| Gợi ý gỡ chính app | `UninstallSelfActivity` | Lạ | – | – | – | Không |

**Kỹ thuật.** Phụ thuộc server: `ConfigManager.fetchConfigInternal`, `AppConfigDataBean`, `AdOuterBean`, `InAdsBean` (cấu hình + quảng cáo từ xa), `FeedBackViewModel.sendFeedback`, TDAnalytics + Adjust + Crashlytics, UMP consent (`UmpChecker.isEUUser`), push thông báo định kỳ (`Notifications.showIntervalGenericsPushNotification`). Local: Room (`Db_Impl`), SharedPreferences.

**UI/UX.** Màn hình: Welcome (splash + UMP) → Guide/NewUserGuide → Main. Có loading dialog quảng cáo (`AdLoadingDialogKt`), interstitial (`AdManagerHelper.showFull`), dialog xin quyền nhiều lớp. `[HYP]` UX bị chi phối bởi ads, chưa xác minh bằng giao diện.

**REA Evidence.** Phân tích: **Một phần (khá tốt)**. Xác minh `[REA]`: 26 activity, 6 receiver/service, ~464 class `com.cleanmax.*`, field/loại view của DuplicatePhoto và CompressPhoto. Đã xác minh `[REA]` (Phụ lục A1): ảnh trùng = average-hash 8×8, nhóm khi Hamming ≤ 10, so sánh O(n²), đọc cột `_data`. Đã xác minh: `GarbageType` có 6 loại; quét danh sách nén ảnh dùng Room + `Thread.sleep` kéo dài ~3 giây. Chưa: thuật toán nén ảnh thật, quy tắc nhận diện rác, `cleanGarbage`, gói giá (không có BILLING → có thể không bán Pro trong app, hoặc bán ngoài), giao diện. Obfuscation nặng (`fkm.*`, tên 1 chữ cái) hạn chế truy vết. Công cụ bổ sung: không.

## 5. Feature Comparison Matrix

`✔` = REA xác minh class/component tương ứng; `~` = suy từ codebase chung `[HYP]`; `–` = không thấy.

| Tính năng | Avast | CCleaner | CleanMax |
|---|---|---|---|
| Quét rác / cache | ~ | ~ | ✔ |
| Ảnh trùng/tương tự | ~ (Photo analyzer debug) | ~ | ✔ |
| Nén ảnh | – | – | ✔ |
| File lớn | ~ | ~ | ✔ |
| Quản lý app / gỡ | ~ | ~ | ✔ |
| Auto Clean theo lịch | ✔ | ✔ | – |
| Thùng rác an toàn | ~ (debug) | ~ | – |
| Phân tích pin | ✔ | ~ | ~ (chỉ info) |
| Quản lý process/boost | ~ | ~ | ✔ |
| Dọn thông báo | – | – | ✔ |
| Widget | ✔ | ~ | ✔ |
| Cloud (Dropbox/GDrive) | ✔ | ✔ | – |
| Tài khoản/login | ✔ | ✔ | – |
| Billing Pro trong app | ✔ | ✔ | – (không có permission BILLING) |
| Số ad SDK (tối thiểu) | 5+ | 5+ | 6+ |
| Accessibility service | ✔ | ~ | – |

## 6. Feature Value Assessment

- **Phổ biến/kỳ vọng cơ bản**: quét rác, file lớn, quản lý app, ảnh trùng `[REA]`.
- **Đặc sắc**: nén ảnh (CleanMax), Auto Clean cấu hình theo tuổi file/loại (Avast/CCleaner).
- **Phức tạp, giá trị thấp cho indie**: accessibility, cloud, tài khoản, phân tích pin theo app, process manager (Android hiện đại hạn chế kill app `[HYP]`).
- **Rủi ro chính sách**: `MANAGE_EXTERNAL_STORAGE`, `QUERY_ALL_PACKAGES`, notification listener, accessibility đều bị Google Play kiểm tra; app indie phải có lý do hợp lệ `[HYP]`.
- **Có thể kết hợp có chọn lọc**: ảnh trùng + nén ảnh + file lớn + Auto Clean nhẹ + thùng rác.

## 7. Competitive Advantages & Weaknesses

| | Điểm mạnh | Điểm yếu |
|---|---|---|
| Avast/CCleaner | Thương hiệu, bộ tính năng rộng, auto clean | Nặng (68k class), 46 permission, tài khoản, nhiều lớp upsell, ads nhiều mạng |
| CleanMax | Nhẹ hơn, có nén ảnh | Ads-first, cấu hình/tracking từ xa, UX dồn quyền, tính năng nông (`[HYP]`) |
| Điểm yếu chung | Quyền rộng, ads, thiếu sự tin cậy | Cơ hội: app nhỏ, ít quyền, minh bạch, an toàn xoá |

## 8. International Market Analysis

| Nhận định | Mức | Nguồn |
|---|---|---|
| Nhiều cleaner trên Play bị gỡ vì quảng cáo xâm phạm/malware (McAfee, HiddenAds) | Dữ liệu đã xác minh (qua kết quả tìm kiếm) | [WEB] https://www.mcafee.com/blogs/other-blogs/mcafee-labs/new-hiddenads-malware-that-runs-automatically-and-hides-on-google-play-1m-users-affected/ (truy cập 2026-12-04) |
| Báo chí/blog cho rằng cleaner kém hiệu quả, có rủi ro; Files by Google được khuyên dùng | Dữ liệu đã xác minh (blog, không phải số liệu thống kê) | [WEB] https://www.thestar.com.my/tech/tech-news/2020/08/30/cleaner-apps-useless-risky-and-a-waste-of-your-time ; https://bestforandroid.com/optimizing-cleaning-apps/.md (2026-12-04) |
| Google Photos và Files by Google đã có tính năng free up space/duplicate miễn phí → cạnh tranh trực tiếp | Dữ liệu đã xác minh (blog) | [WEB] https://bestforandroid.com/remove-duplicate-photos-on-android/.md (2026-12-04) |
| Giá tham chiếu: Remo duplicate Android $19.99/năm; Gemini Photos $2.99/tháng | Dữ liệu đã xác minh (kết quả tìm kiếm tóm tắt, chưa đọc trang gốc) | [WEB] cùng nguồn trên |
| Nhu cầu "storage full" tồn tại; hàng chục app free+IAP cùng nhóm trên Play/App Store | Nhận định có cơ sở | [WEB] https://play.google.com/store/apps/details?id=ct.duplicate (2026-12-04) |
| Số tải/doanh thu, rating thực của CCleaner/Avast | **Chưa thu thập** | – |
| Người dùng Mỹ/Anh/Canada/Úc/EU sẵn sàng trả Pro một lần cho tiện ích ảnh | Giả thuyết cần kiểm chứng `[HYP]` | – |
| Tần suất dùng: thấp (dọn theo đợt), giữ chân cần Auto Clean/nhắc | Giả thuyết `[HYP]` | – |

Cảnh báo: chưa đọc review Google Play, chưa có số liệu tải/doanh thu; mọi con số doanh thu đều không kết luận.

## 9. Product Opportunities

| # | Ý tưởng | Vấn đề / người dùng | APK tham khảo | Cải tiến | Độ phức tạp | Rủi ro |
|---|---|---|---|---|---|---|
| A | **Photo Tidy**: ảnh trùng/tương tự + ảnh chụp màn hình cũ + nén ảnh, vuốt để giữ/xoá | Điện thoại đầy ảnh | CleanMax (duplicate, compress) | Offline, ít quyền (MediaStore), thùng rác an toàn, UX vuốt | TB | Cạnh tranh Google Photos |
| B | **Storage Lite**: quét rác + file lớn + app lâu không dùng, 1 nút | "Điện thoại đầy" nói chung | CleanMax, Avast | Gọn, không quyền thừa | Thấp | Giá trị rác bị Android hạn chế |
| C | **Auto Clean Scheduler**: dọn tự động theo quy tắc (screenshot > 30 ngày, Download cũ) | Người lười dọn | Avast/CCleaner autoclean | Quy tắc rõ ràng, thùng rác phục hồi | TB | Cần quyền, cần tin cậy |
| D | **Notification Cleaner/Summary** | Quá nhiều noti | CleanMax | – | TB | Quyền nhạy cảm, nhu cầu thấp |
| E | **Battery drain per app** | Pin tụt | Avast | – | Cao | Cần usage stats, thay thế bằng Android settings |
| F | **SpaceSense** (đề xuất của người dùng, 2026-12-04): A + phân tích dung lượng theo danh mục + What-if + giải thích lý do đề xuất xoá | Không biết xoá gì khi báo đầy | CleanMax (duplicate/nén), Avast (Adviser/feed, Auto Clean) | Hiểu trước khi xoá, mua đứt, minh bạch | TB | Phạm vi dễ phình; xem mục 11 và 17 |

## 10. Product Scoring & Ranking

Điểm 1–10; chi phí vận hành/độ phức tạp: **cao = tốt** (ít tốn). Điểm dựa trên bằng chứng mục 4–8, nhiều điểm là nhận định `[HYP]`.

| Tiêu chí | A Photo Tidy | B Storage Lite | C Auto Clean | D Notif | E Pin |
|---|---|---|---|---|---|
| Nhu cầu | 8 | 7 | 6 | 4 | 5 |
| Giá trị cốt lõi | 8 | 6 | 7 | 4 | 5 |
| Thu hút | 7 | 7 | 5 | 4 | 5 |
| Giữ chân | 6 | 5 | 8 | 5 | 5 |
| Kiếm tiền (ads) | 7 | 7 | 5 | 5 | 5 |
| Chuyển đổi Pro | 7 | 5 | 7 | 4 | 5 |
| Cạnh tranh | 5 | 3 | 6 | 6 | 5 |
| Khác biệt hoá | 7 | 3 | 6 | 4 | 4 |
| Độ phức tạp | 6 | 8 | 6 | 6 | 3 |
| Chi phí vận hành | 9 | 9 | 9 | 9 | 8 |
| Khả thi cá nhân | 7 | 9 | 7 | 7 | 4 |
| Mở rộng | 7 | 5 | 7 | 4 | 4 |
| **Tổng** | **84** | 74 | 79 | 62 | 57 |

Xếp hạng: A > C > B > D > E. F (SpaceSense) không chấm riêng: là A cộng lớp phân tích/What-if (độ phức tạp thêm thấp–TB nếu chỉ dùng MediaStore + `StorageStatsManager`); chấm lại nếu mở rộng sang treemap toàn file hoặc iOS.

## 11. Recommended Product: **SpaceSense** (trước đây ghi Photo Tidy; tên tạm, chưa kiểm tra trùng tên/nhãn hiệu `[HYP]`)

**Định vị:** "Hiểu điện thoại đầy vì cái gì, rồi mới xoá" – chẩn đoán trước, xoá sau, thay vì nút dọn một chạm. Nền tảng: Android trước; iOS là sản phẩm riêng (chỉ có thư viện ảnh, không có file system), chưa nằm trong phạm vi.


- **Vì sao chọn**: giá trị dễ thấy (GB lấy lại), có bằng chứng tính năng khả thi ở CleanMax (duplicate đã đọc code `[REA]`; compress mới xác minh phần quét danh sách, chưa thấy thuật toán nén), không cần backend/login, quyền hẹp (MediaStore), Pro một lần dễ giải thích.
- **Vì sao không chọn khác**: B không khác biệt, Android/Files by Google đã làm; C cần quyền rộng và niềm tin; D/E quyền nhạy cảm, nhu cầu thấp/độ phức tạp cao.
- **Lợi thế lớn nhất**: app nhỏ, minh bạch, ít quyền, thùng rác phục hồi, mua đứt, mỗi đề xuất xoá có lý do rõ ràng, không ads xâm nhập.
- **Rủi ro lớn nhất**: Google Photos/Files by Google miễn phí; người dùng không tin "cleaner".
- **Điều kiện thành công**: nhận diện tương tự chính xác, xoá an toàn, ASO tốt, ads không gây khó chịu.
- **Giả thuyết cần kiểm chứng trước khi làm**: (1) người dùng chấp nhận trả Pro một lần cho tiện ích ảnh; (2) thuật toán trùng/tương tự on-device đủ nhanh trên máy tầm trung; (3) Play Store chấp nhận quyền cần dùng (nên dùng MediaStore/Photo Picker, tránh `MANAGE_EXTERNAL_STORAGE`); (4) CPI/ASO khả thi; (5) người dùng thấy "phân tích dung lượng + What-if" khác biệt đủ để chọn app này thay Files by Google (Files by Google đã có phần visualization `[WEB]`, mục 8).

## 12. Feature Classification (SpaceSense)

| Nhóm | Tính năng |
|---|---|
| **Core** | Home phân tích dung lượng theo danh mục (ảnh, video, âm thanh, download; tổng/trống qua `StorageStatsManager`); quét ảnh trùng; xem trước, chọn nhóm, xoá; **What-if** (chọn mục → xem số GB sẽ giải phóng, chỉ là tổng dung lượng đã chọn) |
| **Essential UX** | Thùng rác phục hồi (30 ngày); **lý do đề xuất** cho mỗi mục (vd. "cùng ảnh chụp liên tiếp, giữ bản nét nhất"); onboarding 1 màn; quyền giải thích rõ; dark mode; localization sẵn |
| **Pro** | Nén ảnh hàng loạt (người dùng nặng, giá trị cao; độ phức tạp TB); xoá ảnh chụp màn hình/ảnh cũ theo quy tắc tự động (người lười, giữ chân); bỏ ads; ảnh tương tự nâng cao (nhóm chụp liên tiếp, chọn giữ 1); widget |
| **Excluded** | Login, cloud (kể cả tích hợp cloud storage), sync, AI (server hoặc on-device ngữ nghĩa – chưa cần ở MVP), process killer, boost RAM, dọn thông báo, accessibility, đo pin, thông tin thiết bị, social; cache của app khác và "app ít dùng" (cần `PACKAGE_USAGE_STATS`/`QUERY_ALL_PACKAGES`, chỉ xem được, không xoá được cache app khác `[HYP]`) |

Không khoá chức năng cơ bản vào Pro: phân tích dung lượng, What-if, quét và xoá ảnh trùng 100% đều Free, không giới hạn số ảnh.

## 13. MVP Scope

| Ưu tiên | Tính năng | Giá trị | Độ phức tạp | Phụ thuộc | Free/Pro |
|---|---|---|---|---|---|
| Must | Home: phân tích dung lượng theo danh mục (MediaStore + `StorageStatsManager`), hiển thị dạng thanh/biểu đồ (chưa treemap) | Cao | TB | quyền media | Free |
| Must | Quét MediaStore, nhóm trùng chính xác (hash) | Cao | TB | quyền media | Free |
| Must | What-if: chọn mục → hiển thị GB sẽ giải phóng; kèm lý do đề xuất | Cao | Thấp | kết quả quét | Free |
| Must | Màn kết quả + chọn + xoá qua MediaStore/system confirm | Cao | TB | – | Free |
| Must | Thùng rác nội bộ phục hồi | Cao | TB | – | Free |
| Must | Onboarding + giải thích quyền | TB | Thấp | – | Free |
| Should | Ảnh tương tự: dHash/pHash 64-bit + bucket theo thời gian (tránh O(n²) và nhầm ảnh tối/screenshot như aHash ngưỡng 10 của CleanMax) | Cao | Cao | quét | Free cơ bản / Pro (chọn giữ 1 trong nhóm chụp liên tiếp, độ nhạy tuỳ chỉnh) |
| Should | Billing Pro lifetime + bỏ ads | Cao | TB | Play Billing | Pro |
| Should | Banner ads màn kết quả (tuỳ chọn) | – | Thấp | AdMob + UMP | Free |
| Could | Nén ảnh (thuật toán tự thiết kế: preset, giữ EXIF, bản nén vào album mới; chưa có tham chiếu từ APK) | Cao | TB | – | Pro |
| Could | Auto rule screenshot cũ | TB | TB | WorkManager | Pro |
| Could | Danh sách file/video lớn (MediaStore) | TB | Thấp | – | Free |
| Not in MVP | Treemap (Phase 2, theo album/thư mục MediaStore), widget, quản lý app, cache/app ít dùng, cloud, AI | – | – | – | – |

## 14. Monetization Strategy `[HYP]` toàn bộ

- **Free**: phân tích dung lượng, What-if, quét + xoá trùng chính xác không giới hạn (không giới hạn số ảnh/lần – giới hạn kiểu "50 ảnh/lần" bị loại vì khoá chức năng cơ bản).
- **Ads**: banner nhỏ ở màn danh sách kết quả; 1 interstitial sau khi hoàn tất dọn (tối đa 1 lần/phiên); rewarded tuỳ chọn để mở nén ảnh một lần. Không ads khi đang quét/xoá.
- **Pro**: lifetime làm chính (khoảng giá tham khảo **$4.99–$9.99**), thêm năm **~$2.99–$4.99** (tham chiếu giá thị trường mục 8, chưa kiểm chứng). Không mặc định subscription.
- Cần UMP consent cho EU/UK.
- Định vị giá: mua đứt thay cho thuê bao tuần của các cleaner iOS/Android (nhận định `[HYP]`, chưa xác minh gói giá thực của đối thủ). Giá tham khảo Việt Nam ~99.000 VNĐ, quốc tế ~$5.99 `[HYP]` (nằm trong khoảng $4.99–$9.99 ở trên).

**Mô hình doanh thu (giả thuyết, thay bảng MAU × tỷ lệ Pro hàng tháng của bản nháp)**

Mua đứt phát sinh một lần mỗi người mua; người mua mới mỗi tháng chỉ đến từ người dùng mới. Dựng theo phễu, tách theo thị trường:

`doanh thu Pro = lượt cài mới × tỷ lệ chuyển đổi Pro (tính trên lượt cài) × giá × (1 − phí store)`
`doanh thu ads = số lần hiển thị × eCPM theo thị trường ÷ 1000 × (1 − phí store nếu có) × tỷ lệ người dùng chưa mua Pro`

- Phí Google Play: 15% cho $1 triệu doanh thu đầu tiên mỗi năm với nhà phát triển nhỏ (không phải 30%) `[HYP]`, cần xác nhận lại trên trang chính sách Google trước khi dùng.
- eCPM: $3–5 chỉ hợp với Mỹ/Anh/Canada/Úc/châu Âu; Việt Nam và thị trường mới nổi thấp hơn nhiều `[HYP]`. App dọn dẹp dùng thưa nên số hiển thị/người dùng/tháng cần đo thật.
- Lượt cài năm đầu phụ thuộc ngân sách quảng bá/ASO; 20.000–50.000 MAU trong năm đầu là kịch bản lạc quan, không phải mặc định.
- Ba kịch bản (thận trọng/trung bình/lạc quan) giữ như bản nháp ý tưởng nhưng chỉ là giả thuyết cho tới khi có dữ liệu D1/D7, tỷ lệ Pro và eCPM thật từ bản beta. Không dùng làm cơ sở quyết định đầu tư.

## 15. UI/UX Recommendations

- 3 màn: **Home** (phân tích dung lượng theo danh mục + gợi ý hàng đầu + nút Quét) → **Kết quả** (nhóm trùng, lưới; thanh What-if cố định phía dưới hiện "sẽ giải phóng X GB") → **Thùng rác/Cài đặt**. Bottom nav tối đa 3 tab.
- Onboarding 1 màn: giải thích vì sao cần quyền ảnh, "không gửi ảnh ra ngoài".
- Luồng chính: Quét → chọn thông minh (giữ bản chất lượng cao nhất, có lý do) → xem What-if → xoá 1 chạm → thấy số GB lấy lại.
- Ads: tránh màn xin quyền và đang quét. Pro: banner nhỏ + màn so sánh, không overlay thoát.
- Nguyên tắc: Material 3, tối giản, chuỗi dùng resource để localize, không sao chép giao diện APK tham khảo.

## 16. Development Roadmap

| Phase | Mục tiêu | Tính năng | Điều kiện |
|---|---|---|---|
| 1 MVP | Phát hành Play | Mục 13 Must + Should | Qua kiểm tra quyền |
| 2 UX/retention | Giữ chân | Auto rule screenshot (Pro), nhắc theo tháng, widget, treemap theo album/thư mục MediaStore | Có dữ liệu D7 |
| 3 Monetization | Tối ưu | Thử giá, A/B vị trí ads | ≥ vài nghìn MAU `[HYP]` |
| 4 Mở rộng | Theo bằng chứng | Video trùng, ngôn ngữ mới; cân nhắc iOS (sản phẩm riêng, PhotoKit) | Retention/Pro tốt |

## 17. Risks & Assumptions

- Cạnh tranh miễn phí từ Google Photos/Files by Google (dữ liệu).
- Chính sách quyền Google Play; tránh `MANAGE_EXTERNAL_STORAGE`.
- Mọi giá, tỉ lệ chuyển đổi, doanh thu: giả thuyết.
- Phạm vi phình (treemap toàn file, cache, app ít dùng, cloud, AI, iOS) làm MVP vượt mục tiêu 'nhỏ nhất, phát hành thật được' – giữ danh sách Excluded ở mục 12.
- Số liệu thị trường trong bản nháp ý tưởng (lượt tải/chi tiêu của Cleanup, trích dẫn phàn nàn về CleanMax/Avast) chưa được xác minh; Cleanup và AI Cleaner có thể là app iOS – cần kiểm tra đối thủ thực trên Google Play trước khi dùng `[HYP]`.
- Khả năng truy cập storage: treemap toàn file cần `MANAGE_EXTERNAL_STORAGE` (Google Play kiểm soát chặt) – MVP chỉ dùng MediaStore.
- Chưa đọc review Google Play thật cho 3 app.

- Thuật toán ảnh trùng của đối thủ yếu (aHash, ngưỡng lỏng): cơ hội khác biệt hoá, nhưng cũng cho thấy chất lượng nhận diện phải tự kiểm thử trên tập ảnh thật `[HYP]`.
- Một số tính năng CleanMax dùng loading giả và quảng cáo chặn luồng `[REA]` — không bắt chước.

## 18. REA Evidence & Limitations

- REA đã **xác minh**: danh tính APK, version, SDK, permission, component, số class; sự tồn tại và cấu trúc của class `autoclean.*` (Avast, CCleaner), `batteryanalysis.core.*` (Avast), toàn bộ namespace `com.cleanmax.*` và field của `DuplicatePhotoActivity`, `CompressPhotoActivity` (CleanMax). Evidence ID nằm trong kết quả công cụ (ví dụ `ev_c43348e2…` Avast, `ev_0ccb4b86…` CCleaner, `ev_d2f0858a…` CleanMax).
- **Đã làm thêm**: `inspect_android_method` + `trace_android_references` cho ảnh trùng, nén ảnh (quét danh sách), audio, `GarbageType`, `AutoCleanFrequency/AutoCleanUtil` (xem Phụ lục A, kèm evidence ID).
- **Chưa làm / chưa xác minh**: thuật toán nén ảnh, quy tắc quét rác, `cleanGarbage`, thân hàm Auto Clean, large file, notification, battery; UI; billing/giá; runtime; chữ ký; split APK (config/native). Tính năng đánh `~` chỉ suy luận từ codebase chung `[HYP]`.
- Resource strings không đọc được (strings rỗng) → không dựa nhãn UI.
- Công cụ bổ sung: Python (lọc JSON), `claude mcp list`, WebSearch (kết quả tóm tắt, chưa đọc trang gốc).

## 19. Final Recommendation

Làm **SpaceSense** (Android trước): phân tích dung lượng theo danh mục, ảnh trùng/tương tự, What-if kèm lý do đề xuất, thùng rác an toàn, Pro lifetime (nén ảnh, rule tự động, bỏ ads). Trước khi code: kiểm chứng 4 giả thuyết ở mục 11, đọc review thực tế trên Google Play của CleanMax/CCleaner, và quyết định chiến lược quyền (MediaStore thay vì all-files).

---

## Phụ lục A. Deep-dive workflow / ý tưởng / giải pháp từng tính năng (bổ sung 2026-12-04)

Nhãn: **[XM]** = REA đã đọc code (method/class) và xác minh; **[CT]** = REA chỉ xác minh cấu trúc class/field/permission, workflow là suy luận; **[HYP]** = giả thuyết. Công cụ: `inspect_android_method`, `inspect_android_class`, `trace_android_references` `[REA]`.

### A1. Ảnh trùng / tương tự – CleanMax **[XM]**

**Workflow (REA đọc `ha.a.subscribe`, nhánh mặc định, + `DuplicatePhotoActivity.onCreate`)**

1. `DuplicatePhotoActivity` mở → `AppFeature.setFeatureUsed` → dựng UI (scan view, result view, empty view, preview, nút "Delete") → xin quyền storage qua `permission.b.q(..., "DuplicatePhotos")`.
2. Sau khi có quyền, một `Observable` (RxJava) chạy nền, phát tiến trình `j5.h(progress, ScanDuplicatePhotoProgressDataBean{progress, similarImageCount, totalSize, currentScanningPath})`.
3. Liệt kê ảnh: `ContentResolver.query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, ["_data"])` → danh sách đường dẫn file.
4. Với mỗi ảnh: `BitmapFactory` decode **chỉ kích thước** (inJustDecodeBounds) → tính `inSampleSize` sao cho cạnh ≥ 8 → decode bản thu nhỏ → `Bitmap.createScaledBitmap(…, 8, 8)` → lấy 64 pixel, trung bình RGB mỗi pixel `(R+G+B)/3`, tính trung bình toàn ảnh, mỗi pixel > trung bình = `"1"` còn lại `"0"` → chuỗi hash 64 bit (**average hash / aHash**).
5. Gom nhóm: duyệt O(n²). Với ảnh chưa gán nhóm, so sánh với các ảnh sau bằng **khoảng cách Hamming**; nếu độ dài hash khác → bỏ; **nếu ≤ 10 bit khác → cùng nhóm**. Mỗi ảnh thêm vào nhóm thì cập nhật tổng dung lượng (`j5.g` callback) và đếm `similarImageCount`.
6. Kết quả: `GroupedImageItemDataBean{imageItems, isSelect, size}`; `a5.o` adapter hiển thị nhóm; `a5.i` header; preview toàn màn hình (`CustomPreviewPhotoView`); nút Delete xoá các ảnh đã chọn; `CustomResultView` hiển thị kết quả sau dọn.

**Ý tưởng:** dùng *hash cảm nhận rất rẻ* để bắt cả bản sao đúng lẫn ảnh gần giống (chụp liên tiếp), không cần ML, không cần mạng.

**Giải pháp kỹ thuật tốt:** decode downsample (không nạp ảnh gốc vào RAM), Rx chạy nền + phát tiến trình, nhóm kèm dung lượng "có thể lấy lại".

**Điểm yếu (Nhận định có cơ sở, từ code):**
- aHash 8×8 trên độ sáng trung bình dễ **nhầm** ảnh nhiều vùng tối/ảnh chụp màn hình/ảnh nền đơn giản; ngưỡng 10/64 khá lỏng.
- O(n²) so sánh chuỗi ký tự → chậm khi hàng chục nghìn ảnh; chỉ có progress giả lập ở bước hash.
- Dùng cột `_data` (đường dẫn file) – cách cũ, mong manh với Scoped Storage; xoá phụ thuộc quyền rộng (`MANAGE_EXTERNAL_STORAGE`).
- Không thấy bước kiểm tra trùng chính xác (size + checksum) trước aHash `[XM]` (không có trong nhánh này).
- Không có hoàn tác/thùng rác trong nhánh này (chưa thấy) `[CT]`.

**Cho SpaceSense:** (1) Pass 1: nhóm theo size + SHA-1/Hash nhanh (trùng 100%); (2) Pass 2: dHash/pHash 64-bit + chỉ so sánh trong cùng nhóm thời gian (±1 ngày/EXIF) hoặc dùng bucket (BK-tree/LSH) thay vì O(n²); (3) lấy ảnh qua `MediaStore` id + `MediaStore.createDeleteRequest` (không cần all-files); (4) "Giữ bản tốt nhất" tự chọn theo độ phân giải/dung lượng/ngày; (5) thùng rác phục hồi.

---

### A2. Nén ảnh – CleanMax **[XM một phần]**

**Workflow xác minh:** `CompressPhotoActivity` có `CustomScanView` (đang quét), hai danh sách (chưa nén / đã nén) trong `o5.a` (hai `StateFlow`), điều hướng 2 tab (`CompressPhotoFragment`, `CompressedPhotoFragment`), `CompressPhotoSettingActivity` (cài đặt), `CompressPhotoResultListActivity` (kết quả).
`ha.a.subscribe` nhánh `case 6` (quét danh sách nén):
1. Lấy tập ID ảnh **đã nén** từ **Room DB** (`Db.r()` → DAO `f5.a`).
2. Query `MediaStore.Images [_data, _id]`; mỗi ảnh lấy `File.length()` + kích thước pixel (decode bounds) → tạo `ImageItemDataBean(path, size, false, w, h)`.
3. Nếu `_id` nằm trong tập đã nén → danh sách "đã nén", ngược lại → "chưa nén".
4. **Đáng chú ý:** có `Thread.sleep(...)` để kéo thời gian quét tối thiểu ~3 giây (`3000ms`) dù xong sớm, rồi phát `ScanResultDataBean(chưa nén, đã nén, progress ≤ 99, count)`, cuối cùng 100%. → *Loading giả để tạo cảm giác "đang làm việc"*.

**Chưa xác minh:** thuật toán nén thực sự (JPEG quality? resize? giữ EXIF? thay file gốc hay tạo bản mới?) – **chưa decompile**. `[HYP]` Nén bằng `Bitmap.compress` theo chất lượng/độ phân giải từ màn Setting, ghi lại ID vào Room để không nén lại.

**Ý tưởng:** biến ảnh lớn thành ảnh nhỏ hơn mà vẫn xem được → "lấy lại GB" mà không xoá ảnh (giá trị cao với người sợ xoá).

**Rủi ro:** thay đổi/ghi đè ảnh gốc, mất EXIF, chất lượng. **Cho SpaceSense:** nén theo preset (An toàn/Cân bằng/Tối đa), xem trước tiết kiệm bao nhiêu, giữ EXIF, lưu bản nén vào album mới và chỉ xoá bản gốc khi người dùng xác nhận (qua `createDeleteRequest`), ghi lịch sử bằng Room hoặc DataStore.

---

### A3. Quét rác – CleanMax **[CT + một phần XM]**

**Phân loại rác `[XM]`:** enum `GarbageType` = `AD_FILES`, `APK_FILES`, `APP_CACHE`, `EMPTY_FOLDERS`, `OTHER_SYSTEM_GARBAGE`, `THUMBNAILS`. 19 class tham chiếu tới enum này (gồm `ScanGarbageActivity.scanFile$2`, `cleanGarbage$1`, `com.cleanmax.inner.f`).
**Workflow `[CT]`:** `ScanGarbageActivity` → `scanFile` (coroutine, `HashMap<GarbageType,…>`, cập nhật Lottie + `ValueAnimator` + RecyclerView theo nhóm) → người dùng chọn nhóm (checkbox "chọn tất cả" – `r()`/`universal_select`) → `cleanGarbage` (coroutine xoá) → `CustomResultView`.
`com.cleanmax.inner.f` có 4 helper: `d(HashMap,long)`, `l(int,long)`, `o(GarbageType,int,long)` (cập nhật số lượng/dung lượng theo loại), `u(File)` (xoá file) `[XM]` (chữ ký method).
**Chưa xác minh:** quy tắc nhận diện từng loại (đường dẫn, đuôi file, danh sách quảng cáo); smali của `scanFile$2` không đọc được logic duyệt file. `[HYP]` duyệt cây thư mục `/storage/emulated/0` theo tên/đuôi (`.apk`, `.thumbnails`, `cache`, thư mục rỗng).

**Ý tưởng:** gom "rác" thành 6 nhóm dễ hiểu, 1 nút xoá, hiện kết quả GB.
**Thực tế (Nhận định):** trên Android hiện đại, rác thật sự (cache của app khác) không xoá được nếu không có quyền hệ thống; giá trị chủ yếu từ `APK_FILES`, `EMPTY_FOLDERS`, `THUMBNAILS`, file quảng cáo. → **Giá trị thật thấp hơn nhiều so với cảm giác UI.**
**Cho SpaceSense:** không làm rác hệ thống; chỉ làm các thứ có thể đo thật (APK tải về, thumbnail dư, ảnh chụp màn hình cũ).

---

### A4. File lớn / Media / Quản lý app / Process – CleanMax **[CT]**

- File lớn: `LargeFileCleanActivity`, `LargeFileDataBean`, `FileListActivity`/`FileSingleListActivity`. `[HYP]` quét file > ngưỡng, sắp theo dung lượng, chọn rồi xoá.
- Media: `MediaCleanActivity`, `MediaDataBean{title,_size,_data}`; `ha.a` `case 7` `[XM]`: query `MediaStore.Audio.Media [_data,title,_size]`, phát tiến trình theo `i/count*100`, trả danh sách âm thanh. → Tính năng "dọn nhạc/âm thanh".
- Quản lý app: `AppManagerActivity`, `AppInfoDataBean`, `MyApplication.cacheInstallAppList`, `PackageReceiver` (cập nhật khi cài/gỡ), `QUERY_ALL_PACKAGES`, `REQUEST_DELETE_PACKAGES` `[CT]`. Workflow `[HYP]`: liệt kê app + dung lượng/lần dùng → gỡ qua Intent hệ thống.
- Process manager: `ProcessManagerActivity` + `ForceProcessDialogActivity` + `ExtralPermissionTipDialogActivity` → app khuyên người dùng vào Settings để "force stop" (không tự kill được) `[HYP]`. **Giá trị thấp**, nên bỏ.

---

### A5. Dọn thông báo – CleanMax **[CT]**

`NotificationCleanService` (NotificationListenerService), `NotificationDataBean`, `NotificationCleanUpActivity`, `NotificationSwitchActivity`, `NotificationSettingActivity`, `NotificationDeleteReceiver` (action `com.cleanmax.pro.action.NOTIFICATION_DELETED`). Workflow `[HYP]`: lắng nghe notification → lưu vào Room → gom hiển thị/xoá hàng loạt + bật tắt theo app. Có `startNotificationUpdateJob`, `NotifyHelper.updateNotification` (notification thường trực). Rủi ro quyền nhạy cảm; không đưa vào MVP.

---

### A6. Pin & thông tin thiết bị – CleanMax **[CT]**

`BatteryInformationActivity` + `BatteryInfoView` + `BatteryInfoDataBean`, `PowerConnectionReceiver` (cắm sạc), `BatteryWidget`; `EquipmentInfoActivity` (+adapter) – hiển thị thông tin hệ thống/thiết bị. Chủ yếu *hiển thị* (không tối ưu pin thật) `[HYP]`.

---

### A7. Onboarding, quyền, quảng cáo, cấu hình – CleanMax **[XM một phần]**

- Luồng: `WelcomeActivity` (splash + `googleUmp` consent EU, `splashJob`, `startProgress` thanh tiến trình giả) → `NewUserGuideActivity`/`GuideActivity` (`initStep`, `storageStateDeferred`) → `MainActivity` (`storageStateInfo`, `lastCleanTime`, `observerData` Flow).
- `PermissionHelper` hỗ trợ: storage (`goManagerStoragePermissionSettings`), notification listener, post-notification, usage stats; `PermissionDialogUtils` hiện dialog giải thích + `ExtralPermissionTipDialogActivity`.
- Ads: `AdManagerHelper` (`showFull`, `awaitStartAd`, `bindView`), `AdLoadingDialogKt.awaitAdLoadingDialog` (dialog "đang tải quảng cáo" chặn luồng), `AdContainer`, `SceneConstants` (quảng cáo theo kịch bản), `AdReport.trackAdjustAdValueEvent`.
- Cấu hình từ xa: `ConfigManager.fetchConfigInternal/tryReloadLocalConfig` → `AppConfigDataBean`, `AdOuterBean`, `InAdsBean` (+ Moshi JsonAdapter), `AppCommonFunctionDataBean`, `AppOptionItemDataBean`. → app điều khiển **tính năng/quảng cáo/thứ tự menu bằng JSON từ server** `[CT]`.
- Push nội bộ: `Notifications.showIntervalGenericsPushNotification`, `showUnlockGenericsPushNotification` (khi mở khoá), `showFunctionIntervalPushNotification`, `showNotifyCleanNotificationAsync` → nhắc quay lại định kỳ/khi mở khoá máy.
- `RateAppUtil.showInAppReview` (Play In-App Review), `FeedBackViewModel.sendFeedback` (gửi feedback), `UninstallSelfActivity` (gợi ý gỡ chính app dựa trên dung lượng/RAM/file lớn – ý tưởng lạ).
- **Bài học UX:** loading giả + quảng cáo xen + nhắc push quá nhiều → ngắn hạn tăng doanh thu, dài hạn giảm tin cậy `[HYP]`.

---

### A8. Auto Clean theo lịch – Avast/CCleaner **[CT sâu + XM cấu trúc]**

**Thành phần `[XM]`:** `AutoCleanUtil` nhận (Context, **Scanner** `cleanercore.scanner`, **Cleaner** `cleanercore2`, `AutoCleanResultsSerializer`, `AutoCleanSettings`, `OnboardingSettings`, `AutoCleanSettingsUtil`, `NotificationCenterService`, `ShepherdHelper`, **`PremiumService`**, `TrackingManager`). `AutoCleanFrequency` enum: `EVERY_DAY`, `EVERY_3_DAYS`, `EVERY_WEEK`, `EVERY_2_WEEKS`, `EVERY_MONTH`, mỗi giá trị có `key`, `title`, `nextRunTimestamp` và `nextRunTimestampShortened` (lambda tính thời điểm chạy kế). Method `AutoCleanUtil` (tên bị obfuscate `m14403…m14409`): một hàm trả `FilteringSequence` theo (`Class` nhóm, `AutoCleanSettingsAgeItem`, `FileType`, int) → **lọc file theo tuổi**; các hàm suspend khác (`doAutoClean`, `doAutoCleanIfNeeded`, `schedule`, `scheduleNext`, `isAutoCleanAllowed`, `getAutoCleanGroups` – lấy từ tên lớp lồng nhau).
**Workflow `[CT]`:**
1. Người dùng vào `AutoCleanSettingsActivity` → chọn tần suất, bật các nhóm: Junk, Ảnh (ảnh cũ/screenshot theo tuổi `getPhotosAge/getScreenshotsAge`), Download (tuổi `getDownloadsAge`), App data (từng app), bật thông báo dung lượng (`getSizeNotification`).
2. `schedule/scheduleNext` đặt lịch (`AutoCleanWorker` – WorkManager).
3. Worker chạy: kiểm tra `isAutoCleanAllowed` (có liên quan `PremiumService`/onboarding) → Scanner quét nhóm đã bật → lọc theo tuổi → Cleaner xoá → `AutoCleanResultsSerializer` lưu kết quả (`SerializedAutoCleanResult*` – Moshi) → `AutoCleanSizeNotification` thông báo "đã dọn X MB".
4. `AutoCleanFragment` hiển thị lịch sử/kết quả; `AutoCleanViewModel.scheduleCleaning/updateFrequency/updateSizeNotification`.
**Chưa xác minh:** thứ tự chính xác, điều kiện Pro, có dùng thùng rác hay xoá thẳng. Giả thuyết `[HYP]`: tính năng này chỉ cho Pro (có `PremiumService`).
**Ý tưởng:** "đặt và quên" → vừa tạo giá trị, vừa là hook giữ chân & thông báo định kỳ. **Rủi ro:** xoá tự động không hỏi → cần thùng rác/xác nhận.
**Cho SpaceSense (Pro):** rule "Ảnh chụp màn hình > N ngày → chuyển thùng rác"; chạy bằng WorkManager; thông báo tóm tắt, luôn có Undo 30 ngày.

---

### A9. Thùng rác, Photo analyzer, Phân tích pin – Avast **[CT]**

- `TrashBinDemoActivity`, `DebugPhotoAnalyzerActivity`, `DebugCollectionsRunnerActivity`, `DebugAnalysisFlowsActivity` (màn **debug** – chứng tỏ hệ thống có Trash Bin, Photo Analyzer, "Collections/Analysis flows", nhưng REA chưa thấy UI thật).
- Phân tích pin: `BatteryDrainService`/`Receiver`; `BatteryForegroundDrainProvider` (`calculateAppFgValues`, `provideRelativeDrainForApp`), `BatteryBackgroundDrainProvider` (`calculateAppWifiDrain`, `calculateAppCellularDrain`, `getTotalBackgroundDrainWeighted`) `[XM]` tên class/method. Workflow `[HYP]`: foreground service ghi nhận dung lượng pin định kỳ + usage stats (PACKAGE_USAGE_STATS) + traffic stats → ước lượng % pin mỗi app, chia foreground/background, WiFi/cellular. **Độ phức tạp cao, cần quyền usage; khó dựng lại chính xác** → bỏ qua cho indie.

---

### A10. Nhóm monetization/tài khoản – Avast/CCleaner **[CT]**

`billing.impl.*` (NativePurchase, CampaignsPurchase, ExitOverlay, UpsellFallback, CampaignRouter, SignIn), `ProForFreeVideoAdActivity` (xem video quảng cáo → mở Pro tạm thời), `SharedLicenseApiService` (chia sẻ licence giữa các app Gen), `account.*` (đăng nhập), `PurchaseFromFeedActivity` (mua từ feed gợi ý – `DebugFeedActivity`, `DebugAdviserActivity` cho thấy có **Adviser/feed gợi ý hành động**). Workflow `[HYP]`: phát hiện vấn đề → card gợi ý trên feed → bấm → vào tính năng; tính năng Pro → paywall/campaign → mua hoặc xem video để dùng thử.
**Bài học:** Adviser/feed (gợi ý "bạn có 2GB ảnh trùng") là cơ chế chuyển đổi tốt; nhưng nhiều lớp upsell/overlay là quá nặng cho indie.

---

### A11. Tổng hợp: ý tưởng đáng giữ lại

| Ý tưởng (APK) | Giá trị | Cách làm trong SpaceSense |
|---|---|---|
| Hash cảm nhận để nhóm ảnh giống (CleanMax) | Cao | dHash/pHash + prefilter trùng 100%, bucket theo thời gian |
| Hiển thị "GB lấy lại" ngay trong nhóm | Cao | Tổng dung lượng nhóm + tổng toàn bộ |
| Tách "đã nén/chưa nén" bằng bảng lưu ID (CleanMax) | TB | Room/DataStore lưu ID đã xử lý |
| Auto Clean theo tuổi file + tần suất (Avast) | Cao (giữ chân) | Pro: rule screenshot cũ, chạy WorkManager, có Undo |
| Adviser/feed gợi ý (Avast) | Cao | 1 card trên Home: "Bạn có N nhóm ảnh trùng – X MB" |
| Thùng rác (Avast, debug) | Cao (an toàn) | Thùng rác 30 ngày, mặc định bật |
| Loading giả/ép xem quảng cáo (CleanMax) | **Xấu** | Không dùng |
| Quyền rộng + notification listener + accessibility | Rủi ro | Không dùng |
| Cấu hình JSON từ server điều khiển UI/ads | Rủi ro vận hành | Không dùng ở MVP |

### A12. Phạm vi và giới hạn của phụ lục này

- Đã đọc code thật: nhánh quét ảnh trùng (aHash + Hamming ≤ 10 + O(n²)), nhánh quét danh sách nén ảnh (Room + 3s sleep), nhánh quét audio, `DuplicatePhotoActivity.onCreate`, `GarbageType` enum, cấu trúc `AutoCleanUtil/AutoCleanFrequency`.
- **Chưa** đọc: thuật toán nén ảnh thật, quy tắc quét rác, quét file lớn, xoá (`cleanGarbage`), logic Auto Clean (thân các hàm `m14403–m14409` và `AutoCleanWorker`), billing, battery tính toán. Chúng là `[CT]`/`[HYP]`.
- Lý do: mã CleanMax bị obfuscate (tên 1 chữ cái, switch khổng lồ trong `ha.a`), một số method JADX trả smali (không đọc được logic); Avast/CCleaner rất lớn (68k class).
- Evidence ID liên quan: `ev_ce5f3156…` (DuplicatePhotoActivity.onCreate), `ev_8f6dfdfe…` (ha.a), `ev_32e6e118…` (GarbageType), `ev_7ec2cb5b…` (AutoCleanFrequency), `ev_445df738…` (AutoCleanUtil).

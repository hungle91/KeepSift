# KeepSift – System Design

Ngày: 2026-12-04. Nguồn gốc: `APK_FEATURE_ANALYSIS.md` (mục 11–16, Phụ lục A) và các phân tích đi kèm.
Nhãn: `[REA]` đã xác minh bằng REA trên APK tham khảo · `[HYP]` giả thuyết cần kiểm chứng trước khi dựa vào · `[DECISION]` quyết định thiết kế (có lý do, đổi được nếu có bằng chứng mới).

## 1. Mục tiêu và phạm vi

**Sản phẩm.** KeepSift là ứng dụng Android giúp người dùng *hiểu* điện thoại đầy vì cái gì (ảnh, video, âm thanh), tìm ảnh trùng/tương tự, xem trước số GB sẽ giải phóng (What-if), rồi mới xoá, kèm lý do cho mỗi đề xuất. Offline-first, một nhà phát triển, không backend, không đăng nhập. Pro mua đứt.

**Trong phạm vi MVP** (khớp mục 13 của báo cáo):
- Home: tổng/trống bộ nhớ, phân loại theo danh mục (ảnh, video, âm thanh, khác).
- Quét ảnh trùng 100% và ảnh tương tự; nhóm, xem trước, chọn, What-if, xoá/chuyển thùng rác.
- Thùng rác khôi phục được.
- Pro lifetime (bỏ ads, ảnh tương tự nâng cao, nén ảnh, quy tắc tự dọn).
- Ads nhẹ (AdMob + UMP) cho bản Free.
- Đa ngôn ngữ: 20 ngôn ngữ, mặc định tiếng Anh, hỗ trợ RTL (tiếng Ả Rập) – xem §16.

**Ngoài phạm vi** (mục 12 báo cáo): đăng nhập, cloud, sync, AI, treemap toàn file, cache/app ít dùng, process killer, dọn thông báo, accessibility, đo pin, iOS (sản phẩm riêng, dùng PhotoKit).

**Ràng buộc.** Một người làm; chi phí vận hành thấp; ảnh người dùng không rời thiết bị; qua được rà soát quyền của Google Play.

## 2. Bài học từ APK tham khảo → quyết định thiết kế

| Quan sát `[REA]` (Phụ lục A) | Hệ quả thiết kế |
|---|---|
| CleanMax tìm ảnh trùng bằng average-hash 8×8, Hamming ≤ 10, so sánh mọi cặp O(n²), đọc cột `_data` | Pipeline 2 tầng: trùng chính xác (size + checksum) rồi ảnh tương tự bằng dHash với ngưỡng chặt: Quét chuẩn chỉ so trong cửa sổ thời gian, Quét toàn thư viện so mọi cặp bằng XOR + popcount trên hash đã lưu (§5.3); chỉ dùng MediaStore ID + `Uri`, không dùng đường dẫn file |
| CleanMax kéo dài thời gian quét tối thiểu ~3 giây bằng `Thread.sleep` và có dialog quảng cáo chặn luồng | Không loading giả; tiến trình là số thật; ads không chặn tác vụ |
| CleanMax lưu ID ảnh đã nén trong Room để tách "đã nén/chưa nén" | Giữ ý tưởng: bảng chỉ mục cục bộ + log tác vụ |
| Avast: `AutoCleanFrequency` (ngày/3 ngày/tuần/2 tuần/tháng), lọc theo tuổi file, thông báo dung lượng đã dọn, `PremiumService` quyết định cho phép chạy | Quy tắc tự dọn (Pro) theo WorkManager; luôn chuyển thùng rác, không xoá thẳng |
| Avast/CCleaner/CleanMax: 30–46 permission, 5–6 mạng ads, tài khoản, cấu hình điều khiển từ server | Quyền tối thiểu, 1 mạng ads, không tài khoản, không cấu hình từ xa |
| `GarbageType` của CleanMax (6 loại rác); giá trị thật trên Android hiện đại thấp `[HYP]` | Không làm quét rác hệ thống/cache |

## 3. Quyết định chính

| # | Quyết định | Lý do | Đánh đổi / điều kiện đổi |
|---|---|---|---|
| D1 `[DECISION]` | **Flutter (UI) + lõi Kotlin native** (MediaStore, quét, hash, WorkManager), giao tiếp bằng Pigeon + EventChannel | Phần nặng và phụ thuộc API Android nằm ở native; Flutter cho UI nhanh, dễ dùng lại nếu làm iOS sau; công cụ Dart/Flutter đã có sẵn trong môi trường | Hai ngôn ngữ, thêm lớp cầu nối. Nếu chỉ Android và không bao giờ iOS: Kotlin + Compose đơn giản hơn |
| D2 | **minSdk 30**, targetSdk 36 (APK tham khảo cũng target 36 `[REA]`) | Cần `MediaStore.createTrashRequest/createDeleteRequest` (API 30), thùng rác hệ thống, `IS_FAVORITE`, Scoped Storage đầy đủ | Bỏ thiết bị Android 10 trở xuống; cần kiểm tra tỉ lệ thiết bị thật trong thị trường mục tiêu `[HYP]` |
| D3 | **Chỉ MediaStore**, không `MANAGE_EXTERNAL_STORAGE` | Quyền đó bị Google Play kiểm soát chặt; báo cáo đã chọn tránh | Không thấy file ngoài MediaStore (APK, tài liệu, thư mục tuỳ ý) – chấp nhận ở MVP |
| D4 | **Chỉ mục cục bộ bằng Room (native)**; kết quả quét lưu bền | Quét lại ảnh chưa đổi sẽ bỏ qua hash; app dùng thưa nên quét tăng dần là then chốt trải nghiệm | Thêm migration schema |
| D5 | **Xoá = chuyển thùng rác hệ thống** (`createTrashRequest`), có tuỳ chọn "xoá vĩnh viễn ngay" | Hoàn tác được (mặc định 30 ngày), không tự xây thùng rác riêng | **File trong thùng rác vẫn chiếm dung lượng** cho đến khi hết hạn hoặc xoá vĩnh viễn → What-if và Home phải tách rõ "giải phóng ngay" và "sau khi dọn thùng rác" (xem §7.5) |
| D6 | Không backend; chỉ mạng cho: AdMob, UMP, Play Billing, Firebase (analytics/crash tối thiểu, có consent) | Chi phí vận hành thấp, ảnh không rời máy | Không có cấu hình từ xa; đổi giá/paywall phải phát bản mới hoặc dùng Play Console |
| D7 | Pro = **một sản phẩm one-time** (`pro_lifetime`), kiểm tra bằng Play Billing (`in_app_purchase`), lưu cục bộ, khôi phục bằng `queryPurchases` (§7.6) | Không cần server; khớp mô hình mua đứt | Dễ bị bẻ khoá trên máy root; chấp nhận ở quy mô indie |
| D8 `[DECISION]` | **20 ngôn ngữ, mặc định `en`**; chuỗi nằm trong ARB (Flutter `gen_l10n`) + một tập nhỏ `strings.xml` native sinh từ ARB; **không** tách ngôn ngữ trong AAB (`enableSplit=false`) để chọn ngôn ngữ trong app luôn dùng được | App ít chuỗi (khoảng vài trăm) nên chi phí dịch thấp; Avast cũng gửi nhiều gói ngôn ngữ riêng và khai báo `AppLocalesMetadataHolderService` cho chọn ngôn ngữ từng app `[REA]` | APK/AAB lớn thêm vài trăm KB `[HYP]`; chất lượng dịch cần quy trình (§16.7) |

## 4. Kiến trúc tổng quan

```
┌──────────────────────────── Flutter (Dart) ─────────────────────────────┐
│ UI:   Home · ScanResult · GroupDetail · Trash · Settings · Paywall        │
│ Logic: ViewModels (ChangeNotifier) · WhatIfCalculator · PaywallGate        │
│ Data:  StorageRepository · DuplicateRepository · TrashRepository ·         │
│        EntitlementRepository · AdsService (google_mobile_ads, UMP)        │
└───────────────▲──────────────────────────────────────────────────────────┘
                │ Pigeon (gọi 1 lần) + EventChannel (stream tiến trình/kết quả)
┌───────────────┴──────────────── Kotlin native core ──────────────────────┐
│ MediaIndexer ── ContentResolver query ──► MediaStore                     │
│ StorageStatsProvider ── StorageStatsManager (tổng/trống)                  │
│ DuplicateEngine: ExactStage → SimilarStage → GroupBuilder → Recommender   │
│ ActionExecutor: createTrashRequest / createDeleteRequest / restore         │
│ CompressEngine (Pro): ImageDecoder → JPEG → MediaStore.insert + EXIF       │
│ RuleWorker (Pro): WorkManager periodic                                    │
│ Scanner: một lần quét mỗi tiến trình → StandardScan → scanEvents           │
│ Room DB: media_index · hash_cache · dup_group · scan_summary ·             │
│          cleanup_log · rule                                                │
└───────────────────────────────────────────────────────────────────────────┘
        Play Billing · AdMob/UMP · Firebase (qua plugin Flutter)
```

**Phân lớp (UI → Logic → Data).** UI chỉ hiển thị trạng thái; ViewModel giữ trạng thái và gọi repository; repository che toàn bộ cầu nối native. Lõi native không biết gì về UI.

**Luồng dữ liệu một lần quét.** UI gọi `startScan(mode)` → `Scanner` (`core/scan/`, một đối tượng cho cả tiến trình để lần quét sống lâu hơn Activity) chạy `StandardScan` hoặc `FullLibraryScan` (theo `mode`) trên luồng riêng và phát qua `scanEvents` các `ScanProgress{mode, stage, done, total}`, rồi đúng một sự kiện kết thúc: `ScanResult{groups, bytesReclaimable, scannedCount, skippedCount}`, `ScanCancelled` hoặc `ScanFailed{reason}` (`noAccess`: thiếu quyền ảnh/video, chỉ mục giữ nguyên; `failed`: lỗi khác). Native ghi kết quả vào Room (`dup_group` và `scan_summary` trong một transaction) trước khi phát `ScanResult`; các nhóm sắp theo dung lượng lấy lại được giảm dần, bằng nhau thì theo id đầu tiên. `lastResult()` đọc lại lần quét xong gần nhất khi mở app: null là chưa quét lần nào; nhóm có thành viên không còn trong `media_index` bị bỏ để không hiện số cũ. `ScanRepository` che cầu nối; `ScanViewModel` (một cho cả app, ở gốc cây widget) chỉ coi lần quét đã kết thúc khi nhận sự kiện kết thúc, nên theo được cả lần quét bị huỷ từ nơi khác.

- Giai đoạn (`ScanStage`, đúng thứ tự S03): Quét chuẩn chạy `indexing`, `quickHash` (hash nhanh), `fullHash` (SHA-1 toàn file), `burst` (ảnh nhỏ cho chụp liên tiếp); Quét toàn thư viện chạy `indexing`, `quickHash`, `fullHash`, `analyze` (ảnh nhỏ cho mọi ảnh so được), `compare` (so mọi cặp). `ScanProgress.mode` cho S03 biết lần quét đang chạy thuộc chế độ nào, kể cả khi S03 mở từ thông báo N01, nên S03 chọn danh sách dòng theo nó. `compare` đếm ảnh ở lượt đầu, là phần gần như toàn bộ việc; các lượt theo mức Hamming nhỏ hơn nên thanh đứng ở 100% chốc lát. Gộp nhóm, chọn ảnh giữ và ghi DB nhanh nên không có giai đoạn riêng. Mỗi giai đoạn phát `(stage, 0, total)` khi bắt đầu, kể cả khi `total = 0` vì mọi thứ đã có trong cache, tối đa một lần mỗi 100 ms trong giai đoạn, và `(stage, total, total)` khi xong. Trước sự kiện đầu tiên S03 hiện "Đang chuẩn bị". Người nghe mới nhận ngay tiến trình gần nhất của lần quét đang chạy.
- Chi tiết ảnh của nhóm không nằm trong `ScanResult`: `mediaItems(ids)` đọc `media_index` hiện tại và trả `MediaItem{id, uri, sizeBytes, dateMillis, folder, width, height}` (`dateMillis` là ngày chụp, thiếu thì lấy ngày sửa; `folder` là `bucket`, có thể null); id không còn trong chỉ mục bị bỏ, nên nhóm thiếu một ảnh không hiện. `thumbnail(mediaId, size)` trả JPEG từ `ContentResolver.loadThumbnail`, null nếu hệ thống không tạo được; Dart không vẽ được `content://`, nên `MediaRepository` giữ tối đa 200 ảnh nhỏ gần nhất trong bộ nhớ và không nhớ kết quả null. `ResultsViewModel` (gốc cây widget, cạnh `ScanViewModel`) gọi `mediaItems` một lần cho mọi thành viên của nhóm `exact` và `burst` (kể cả nhóm `similar` của quét toàn thư viện: S04 chỉ liệt kê `exact` và `burst`, danh sách "Ảnh tương tự" liệt kê `similar`), giữ tập ảnh đang chọn và bộ lọc để S05, S07 dùng chung. Lựa chọn tính theo từng danh sách (`ResultsScope`): thanh What-if và hai nút dọn của một danh sách chỉ tính và chỉ dọn ảnh đã chọn trong danh sách đó, để ảnh trùng 100% chọn sẵn ở S04 không bị xoá từ danh sách tương tự mà người dùng không thấy.
- Danh sách của S07 (#57) đọc thẳng MediaStore, không qua `media_index`: `categoryPage(kind, afterSize, afterId, limit)` trả `CategoryPage{items: [CategoryItem{media: MediaItem, name?}], totalCount?, totalBytes?}` xếp `_size` giảm dần rồi `_id`, sau con trỏ `(afterSize, afterId)` (cả hai null là trang đầu). Hai tổng chỉ có ở trang đầu. `openMedia(id, video)` mở mục bằng `ACTION_VIEW` kèm quyền đọc URI và trả false khi không app nào mở được.
- `cancelScan()` trả về ngay; lần quét kết thúc bằng `ScanCancelled`. Huỷ hay lỗi không đổi `dup_group` và `scan_summary`; hash đã tính vẫn ở lại `hash_cache`; `media_index` chỉ đổi nếu bước lập chỉ mục đã xong. `startScan` khi lần trước chưa kết thúc, hoặc khi đang nén ảnh (§5.5), báo lỗi `busy`; `ScanRepository` coi lỗi này như đã bắt đầu, vì sự kiện của lần quét đang chạy vẫn tới.
- `mode` là `standard` (Quét chuẩn, Free: trùng 100% + chụp liên tiếp) hoặc `fullLibrary` (Quét toàn thư viện, Pro: trùng 100% + ảnh tương tự trên toàn thư viện; `FullLibraryScan`, #89). Kết quả chỉ gồm nhóm `exact` và `similar` và thay toàn bộ `dup_group`, vì mọi cặp chụp liên tiếp cũng là cặp tương tự: ghi cả hai loại sẽ cho một ảnh nằm trong hai nhóm. Hệ quả `[DECISION]`: nhóm chụp liên tiếp của lần quét chuẩn trước biến mất cho đến lần quét chuẩn kế, và lần quét chuẩn đó lại thay các nhóm `similar`; hash đã nằm trong `hash_cache` nên quét lại chủ yếu tốn bước `compare`. Chỉ Dart chặn Pro (`EntitlementViewModel.isPro`); native không kiểm tra, vì app không có backend để xác thực.

## 5. Thành phần native chi tiết

### 5.1 MediaIndexer
- Truy vấn `MediaStore.Images` và `MediaStore.Video` bằng cột: `_ID`, `SIZE`, `WIDTH`, `HEIGHT`, `DATE_TAKEN`, `DATE_MODIFIED`, `BUCKET_DISPLAY_NAME`, `RELATIVE_PATH`, `DISPLAY_NAME`, `IS_FAVORITE`. Không đọc `_data`. `DISPLAY_NAME` chỉ dùng để tính `is_screenshot` (chứa "screenshot" trong `RELATIVE_PATH` hoặc `DISPLAY_NAME`, không phân biệt hoa thường; quy tắc theo hãng mở rộng ở §5.6), không lưu.
- `[DECISION]` Chỉ volume `VOLUME_EXTERNAL_PRIMARY`, khớp tổng/trống theo `UUID_DEFAULT` ở §5.2; dọn ảnh trên thẻ SD không giải phóng bộ nhớ máy.
- Làm mới tăng dần: đọc toàn bộ cursor, so cả dòng với `media_index` (không chỉ `(media_id, date_modified, size)`, vì đổi yêu thích hay album có thể giữ nguyên `date_modified`); chỉ ghi dòng mới/đổi; xoá dòng không còn trong MediaStore cùng dòng `hash_cache` của nó. Hash vẫn chỉ tính lại khi `(date_modified, size)` đổi (§6). Mọi thay đổi ghi trong một transaction.
- Dòng có `SIZE` null hoặc ≤ 0, hoặc `DATE_MODIFIED` null bị bỏ qua; `refresh` trả số dòng bỏ qua theo từng loại, và Quét chuẩn chỉ cộng số dòng ảnh vào `skippedCount` (§10). Dòng cũ của nó bị xoá khỏi index. `WIDTH/HEIGHT` null ghi 0. Thiếu quyền, lỗi cả truy vấn hoặc huỷ: không ghi gì và báo lỗi lên người gọi, để index không bị xoá sạch. Quyền được kiểm trước khi truy vấn, vì khi mất quyền MediaStore không ném lỗi mà chỉ trả file của chính app (§5.4). Quyền một phần (Android 14): index chỉ giữ các mục app thấy. Mục trong thùng rác hoặc đang `IS_PENDING` không có trong truy vấn mặc định nên bị coi là đã mất; khôi phục từ thùng rác thì phải tính lại hash.
- Âm thanh (`READ_MEDIA_AUDIO`; Android 11–12 là `READ_EXTERNAL_STORAGE`) chỉ lập chỉ mục khi người dùng chủ động mở danh mục đó (riêng việc cộng `SIZE` cho tổng danh mục thì xem §5.2); nếu từ chối vẫn dùng được các phần khác. `MediaIndexer.refreshAudio` tách khỏi `refresh`: cùng cột, cùng quy tắc bỏ qua, chỉ thay các dòng `AUDIO`, `is_screenshot` luôn là false. Chưa cấp quyền thì không truy vấn, không ghi gì và báo `SecurityException`. Hiện chưa gọi `refreshAudio`: S07 âm thanh đọc thẳng từ MediaStore, và chưa có gì dùng các dòng `AUDIO` trong `media_index` (sẽ gọi khi có quy tắc tự dọn hoặc dọn âm thanh cần đến).

### 5.2 StorageStatsProvider
- `StorageStatsManager.getTotalBytes/getFreeBytes(StorageManager.UUID_DEFAULT)` cho tổng/trống (không cần quyền đặc biệt).
- Danh mục: ảnh/video/âm thanh = tổng `SIZE` từ MediaStore; **"Khác" = đã dùng − tổng danh mục đã biết**, gắn nhãn rõ "Ứng dụng, hệ thống và tệp khác" (không phân rã – không cần `PACKAGE_USAGE_STATS`).
- `StorageStatsProvider` cộng `SIZE` trực tiếp từ MediaStore trên `VOLUME_EXTERNAL_PRIMARY`, không từ `media_index`. Đã có quyền âm thanh thì cộng luôn (chỉ đọc `SIZE`, khác với lập chỉ mục ở §5.1; trên Android 11–12 quyền bộ nhớ cấp cho ảnh cũng gồm âm thanh); chưa có thì `audioBytes` là null. Thiếu quyền ảnh/video hoặc quyền một phần thì tổng chỉ gồm mục app thấy. Mục trong thùng rác và `IS_PENDING` không được cộng nên nằm trong "Khác".
- "Khác" tính ở Dart (`lib/logic/other_bytes.dart`), chặn dưới ở 0 vì các số đọc ở thời điểm khác nhau; `audioBytes` null thì phần âm thanh nằm trong "Khác".

### 5.3 DuplicateEngine

Hai chế độ quét (`ScanMode`) đều chạy tầng 1; chúng chỉ khác cách tạo ứng viên ở tầng 2 (bước 3).

**Tầng 1 – Trùng chính xác**
`ExactGroupFinder` (`core/duplicate/`) chạy tầng này sau khi `MediaIndexer.refresh` đã cập nhật `media_index`.
1. Chỉ xét ảnh (`IMAGE`), kể cả ảnh chụp màn hình và ảnh yêu thích. Nhóm ứng viên theo `(SIZE, WIDTH, HEIGHT)`; nhóm ≥ 2 mới xét. `WIDTH/HEIGHT` bằng 0 (MediaStore trả null) là giá trị thường, nên hai bản sao mà chỉ một bản có kích thước sẽ không vào cùng nhóm: mất recall, không bao giờ nhóm sai.
2. Hash nhanh: SHA-1 của 64 KB đầu + 64 KB cuối + size (8 byte big-endian), để loại sớm. File ≤ 128 KB được đọc một lần, hash nhanh bằng SHA-1 toàn file. Chỉ ảnh trùng hash nhanh mới tính SHA-1 toàn file để xác nhận. Hash lưu dạng hex chữ thường.
3. Mở file bằng `openFileDescriptor(uri, "r")`. Kích thước file khác `size` trong `media_index`, số byte đọc khác `size`, hoặc lỗi đọc (`IOException`, `SecurityException`): bỏ qua mục, đếm vào số bỏ qua, không ghi hash mới cho mục đó (hash nhanh đã ghi ở lô trước thì giữ). Nhóm còn dưới 2 ảnh thì bị loại.
4. Chạy tuần tự (giới hạn bởi I/O). Mọi hash nhanh được tính trước SHA-1 toàn file; tiến trình báo riêng hai bước (`quickHash`, `fullHash`), mỗi bước đếm số file cần đọc. Kết quả trả về tập id bị bỏ qua. Hash đã tính được ghi vào `hash_cache` theo lô 200 dòng ngay lúc đọc, nên được giữ cả khi bị huỷ hay tiến trình bị giết.
5. Kết quả: nhóm "Trùng 100%" (danh sách `media_id` sắp tăng dần), an toàn để tự chọn giữ 1.

**Tầng 2 – Ảnh tương tự**
1. Ảnh được xét: `IMAGE`, trừ ảnh chụp màn hình (nhận diện như §5.6); mỗi nhóm trùng 100% chỉ giữ một đại diện (id nhỏ nhất), vì các bản giống từng byte cho cùng ảnh nhỏ, và loại cả nhóm thì bản sao A' làm A không bao giờ ghép được với ảnh chụp liên tiếp B. Không lọc theo `DATE_TAKEN` ở bước này (ảnh không có `DATE_TAKEN` vẫn cần cho quét toàn thư viện). Người gọi chọn danh sách này: Quét toàn thư viện đưa vào mọi ảnh như trên, có hay không `DATE_TAKEN` (`similarCandidates`); Quét chuẩn chỉ đưa vào ảnh có `DATE_TAKEN`, `WIDTH` và `HEIGHT` khác 0, không bị bỏ qua ở tầng 1, và có ít nhất một ảnh như vậy chụp cách ≤ W, vì ảnh khác không thể vào nhóm chụp liên tiếp nên không cần ảnh nhỏ (`burstCandidates`, `core/scan/StandardScan.kt`). Lấy ảnh nhỏ bằng `ContentResolver.loadThumbnail(uri, Size(256, 256), signal)` (không giải mã ảnh gốc). Ảnh tối chỉ biết được sau khi có ảnh nhỏ, nên được loại ở bước 4 bằng `brightness` dưới một ngưỡng `[HYP]` (việc của #24, đo bằng phân bố độ sáng ảnh `dark` trong `DHashCalibrationTest`).
2. `ThumbnailHasher` (`core/duplicate/`) tính từ cùng một mảng pixel của ảnh nhỏ và lưu vào `hash_cache` kèm `hash_version`:
   - **dHash 64-bit** (lưới xám 9×8, so sánh pixel liền kề). Hàm `dHash` (`core/duplicate/DHash.kt`) tự thu ảnh về 9×8 bằng trung bình vùng, để app và công cụ hiệu chỉnh trên JVM cho cùng một hash.
   - **Độ nét** `sharpness` (`Sharpness.kt`): luma như `dHash`, thu về cạnh dài 128 px bằng trung bình vùng, phương sai Laplacian 4 lân cận trên các pixel bên trong. Chỉ so trong một nhóm nên không có đơn vị.
   - **Độ sáng** `brightness`: luma trung bình 0–255. Lưu giá trị thô để đổi ngưỡng ảnh tối không phải tính lại.
   - Đổi cách tính bất kỳ giá trị nào thì tăng `HASH_VERSION`. Ảnh nhỏ lỗi (`IOException`, `SecurityException`) hoặc kích thước 0: bỏ qua, đếm vào số bỏ qua, không ghi cache.
3. Tạo ứng viên:
   - **Quét chuẩn** (`standard`, Free), tìm nhóm chụp liên tiếp (`BurstGroupFinder`): sắp theo `DATE_TAKEN`; chỉ so sánh các cặp cách nhau ≤ W → O(n·k). Ảnh không có `DATE_TAKEN` không được xét ở chế độ này.
   - **Quét toàn thư viện** (`fullLibrary`, Pro), tìm nhóm ảnh tương tự (`FullLibraryScan` gọi `SimilarGroupFinder`, #88, #89): so mọi cặp bằng XOR + popcount, không cửa sổ thời gian, nên ảnh không có `DATE_TAKEN` cũng được xét. Không dùng BK-tree `[DECISION]`: với T = 6 trên hash 64 bit nó vẫn phải thăm 18–49% số cặp và chậm hơn vét cạn 20–80 lần ở 20 000 ảnh ([DHASH_CALIBRATION.md](DHASH_CALIBRATION.md)). Không lưu danh sách cặp, vì một cụm 3 000 ảnh gần giống nhau cho 4,5 triệu cặp: lượt đầu ghi cho mỗi ảnh các mức Hamming mà nó có cặp ghép được; sau đó mỗi mức từ 0 đến T có một lượt theo id tăng dần trên các ảnh có cặp ở mức đó, gộp ngay. Thứ tự này bằng thứ tự sắp ở bước 5, nên kết quả bằng kết quả gộp trên danh sách mọi cặp. Huỷ được ở mỗi ảnh của mỗi lượt; tiến trình đếm ảnh ở lượt đầu (`compare`, §4). Không còn cửa sổ thời gian chặn, ảnh ít chi tiết (tài liệu, bầu trời, tường) có thể có dHash gần nhau dù khác nhau `[HYP]`: bộ ảnh thử không có loại này, cần kiểm trên ảnh thật (#120); nhóm ảnh tương tự không được chọn sẵn.
4. Điều kiện nhóm (`SimilarGroups.kt`, dùng chung cho hai chế độ): Hamming ≤ T; cùng hướng theo `sign(WIDTH − HEIGHT)` của `media_index`, ảnh vuông chỉ ghép với ảnh vuông; tỉ lệ khung `max(r1, r2) / min(r1, r2) ≤ 1,1` `[DECISION]` (4:3 không ghép với 3:2 hay 16:9). Ảnh có `WIDTH` hoặc `HEIGHT` bằng 0, chưa có đủ giá trị tầng 2, hoặc tối (`brightness < 40`, `[HYP]`: trên bộ ảnh thử ảnh tối sáng nhất là 31,9, ảnh thường tối nhất là 57,3, xem [DHASH_CALIBRATION.md](DHASH_CALIBRATION.md)) không được ghép và không tính là bỏ qua. `WIDTH/HEIGHT` của MediaStore không tính EXIF orientation, nhưng hai ảnh lệch hướng như vậy gần như không có dHash gần nhau, nên chỉ mất recall. `T`, `W` là hằng cấu hình, hiệu chỉnh bằng bộ ảnh thử (§11, [DHASH_CALIBRATION.md](DHASH_CALIBRATION.md)): **T=6, W=30 phút**, T lớn nhất không nhầm cặp ảnh thường nào trên 5 seed. Pro chỉnh T xuống 4 hoặc 5 ở S17 (F27, #90; không lên trên 6): Dart gửi T trong `startScan(mode, maxHamming)`, native giữ T trong `[MIN_HAMMING=4, MAX_HAMMING=6]`, Free luôn gửi 6; đường kính nhóm `2T` đổi theo T. Ảnh tối cùng cảnh và ảnh chụp màn hình cùng app trùng hash ở mọi T, nên bị loại khỏi tầng 2 (ảnh chụp màn hình ở bước 1, ảnh tối theo `brightness` dưới ngưỡng `[HYP]` ở bước này) và chỉ được xét ở tầng 1. Hai giá trị mới chỉ đo trên ảnh tổng hợp; cần kiểm lại trên ảnh thật (§11 mục 4, #120). Ngưỡng lỏng (CleanMax dùng 10/64 với aHash `[REA]`) là nguyên nhân nhầm ảnh tối/ảnh chụp màn hình.
5. Gộp nhóm bằng liên kết thành phần, xét các cặp theo Hamming tăng dần rồi theo id (tất định, liên kết mạnh vào trước). Hai cụm chỉ gộp khi nhóm sau khi gộp có ≤ 30 ảnh và mọi cặp trong nhóm có Hamming ≤ 2T, cùng hướng và tỉ lệ khung gần nhau như bước 4, để cắt "chuỗi" ảnh khác dần nhau và không để một ảnh ở giữa kéo 4:3 và 3:2 vào chung nhóm `[DECISION]`. Kết quả: nhóm từ 2 ảnh, `media_id` sắp tăng dần, các nhóm sắp theo id đầu tiên. Đại diện của một nhóm trùng 100% có thể nằm thêm trong một nhóm chụp liên tiếp. Khi đó cả nhóm trùng 100% được nhập vào nhóm chụp liên tiếp đó (loại `burst`, không chọn sẵn); Quét toàn thư viện làm đúng vậy với nhóm tương tự (loại `similar`, không chọn sẵn) và các bản sao dùng `sharpness` của đại diện, để mỗi mục thuộc tối đa một nhóm: không ảnh nào vừa là ảnh giữ ở nhóm này vừa bị đề xuất xoá ở nhóm khác, và dung lượng lấy lại được không bị đếm hai lần `[DECISION]` (`scanGroups`, `core/scan/StandardScan.kt`). Một ảnh gốc và bản nén của nó (`compressed.pair_id`, §6, §5.5) không bao giờ là một cặp ở bước 4, ở cả hai chế độ: bản nén giữ ngày chụp và gần trùng ảnh gốc, nên nếu ghép thì quét sẽ giữ ảnh gốc và đề xuất dọn bản nén `[DECISION]`. Nhóm gộp có thể quá 30 ảnh vì cộng thêm bản sao, và tham số `count` của lý do tính cả bản sao. Trước khi gộp, ảnh của nhóm trùng 100% đã rời `media_index` trong lúc quét (ví dụ bị xoá khỏi thùng rác ở S10) bị bỏ ra, nhóm còn dưới 2 ảnh thì bỏ. Ảnh mất là đại diện thì phần còn lại của nhóm giữ loại `exact`, không gộp vào nhóm chụp liên tiếp ở lần quét này.
6. Bước 2 chạy song song bằng pool nhỏ (số lõi − 1). Chỉ luồng gọi ghi DB, theo lô 200 dòng mỗi transaction, và gọi `onProgress`. Huỷ được: signal được truyền vào `loadThumbnail`, các dòng đã xong được ghi, mỗi dòng có đủ ba giá trị hoặc không có.

**GroupBuilder + Recommender (tất định, không AI)**
`recommend(type, members)` (`core/duplicate/Recommender.kt`) là hàm thuần, không đọc DB. Mỗi thành viên là dòng `media_index` kèm `sharpness` (null nếu tầng 2 chưa tính, như các bản không phải đại diện của nhóm trùng 100%). Hàm trả `keepId`, `reason` (enum `ReasonCode`, chuỗi `code` của nó là giá trị lưu vào `dup_group.reason_code` và gửi qua bridge) và `reasonParams`. Cùng đầu vào, theo bất kỳ thứ tự nào, cho cùng kết quả.

- **Chọn ảnh giữ theo thứ bậc, không cộng điểm** `[DECISION]`: điểm cộng có trọng số không giải thích trung thực được (ảnh thắng nhờ dung lượng nhưng lý do lại nói "nét nhất"). Các bước xét lần lượt, mỗi bước giữ lại các ảnh tốt nhất ở bước đó cho bước sau:
  1. Ảnh yêu thích (`is_favorite`).
  2. Bản gốc: `relative_path` bắt đầu bằng `DCIM/`. Chưa nhận ra ảnh đã chỉnh sửa theo tên vì `media_index` không lưu `DISPLAY_NAME`; nếu cần thì thêm cờ lúc lập chỉ mục như `is_screenshot`.
  3. Độ phân giải (`width × height`, cạnh 0 tính 0 pixel).
  4. Độ nét. Bỏ qua bước này nếu ảnh nào còn lại chưa có `sharpness`.
  5. Dung lượng lớn nhất.
  6. `DATE_TAKEN` sớm nhất (ảnh không có ngày xếp sau), rồi id nhỏ nhất.
- Bước 3 và 4 chỉ loại ảnh khi giá trị lớn nhất ≥ 1,1 × giá trị đứng sau (giá trị lớn nhất trong các giá trị nhỏ hơn nó) `[DECISION]`; ngược lại bước đó bị bỏ qua, vì chênh dưới 10% không đủ chắc. Độ phân giải đứng trước độ nét để bản gốc thắng bản đã bị nén lại khi gửi qua app chat.
- Nhóm trùng 100% chỉ xét bước 1, 2, 6: các bản giống từng byte có cùng độ phân giải, độ nét và dung lượng, và chỉ đại diện có `sharpness`.
- **Mã lý do** là bước đầu tiên loại được ít nhất một ảnh. Bước đó xét cả nhóm và ảnh giữ có giá trị tốt nhất ở bước đó, nên câu lý do đúng với cả nhóm. Không bước 1–5 nào loại được ảnh thì mã là `earliest`.
- Tham số là chuỗi; Flutter định dạng theo locale. `count` (số ảnh) và `size` (byte của ảnh giữ) luôn có. Nhóm chụp liên tiếp có thêm `seconds = max(1, ⌈(DATE_TAKEN muộn nhất − sớm nhất) / 1000⌉)`. Mã `original` có thêm `bucket` (tên thư mục của ảnh giữ, null thì `"DCIM"`).

| Mã lý do | Bước | Tham số riêng | Khoá ARB |
|---|---|---|---|
| `favorite` | 1 | | `reasonKeepFavorite` |
| `original` | 2 | `bucket` | `reasonKeepOriginal{bucket}` |
| `highest_resolution` | 3 | | `reasonKeepHighestResolution` |
| `sharpest` | 4 | | `reasonKeepSharpest{size}` |
| `largest` | 5 | | `reasonKeepLargest{size}` |
| `earliest` | 6, hoặc không bước nào loại được ảnh | | `reasonKeepEarliest` |

**Lý do** gồm hai câu độc lập, ghép bằng `reasonLine{group, keeper}` (tiếng Nhật, Trung không có dấu cách giữa hai câu). Câu về nhóm: `reasonGroupExact`, `reasonGroupSimilar{count}`, và với nhóm chụp liên tiếp một trong `reasonGroupBurstSeconds{count, seconds}`, `reasonGroupBurstMinutes{count, minutes}`, `reasonGroupBurstHours{count, hours}`: `seconds` dưới 60 giữ nguyên, dưới 3600 đổi ra phút, còn lại ra giờ, làm tròn lên. Mỗi đơn vị là một câu trọn vẹn có hai `plural`, để người dịch chia cả câu (số đếm ảnh và thời gian) thay vì ghép một cụm thời gian dịch riêng. Câu về ảnh giữ theo bảng trên. `reasonText` (`lib/logic/reason_text.dart`) dựng câu: mã lạ, hoặc thiếu hay sai tham số của câu ảnh giữ (`bucket`, `size`), thì chỉ có câu về nhóm; thiếu `count` (hay `seconds` với nhóm chụp liên tiếp) thì trả null, không hiện dòng lý do. `size` định dạng bằng `formatSize` (§16.4). Ví dụ: "3 ảnh chụp trong 2 giây. Ảnh được giữ nét nhất, 4,1 MB."

### 5.4 ActionExecutor
- **Chuyển thùng rác**: `MediaStore.createTrashRequest(resolver, uris, true)` → `PendingIntent` do Flutter/Activity chạy; hệ thống hiện hộp thoại xác nhận một lần cho cả lô.
- **Xoá vĩnh viễn ngay**: `createDeleteRequest`.
- **Khôi phục**: `createTrashRequest(..., false)`.
- Đọc danh sách thùng rác bằng truy vấn với `QUERY_ARG_MATCH_TRASHED`; chỉ thấy mục app có quyền xem. Đã thử (#10) trên emulator Android 17 và Xiaomi 13T Android 16: không có quyền ảnh chỉ thấy mục của app; có quyền ảnh và video thấy cả mục Google Photos và Thư viện Xiaomi chuyển vào; đọc được `DATE_EXPIRES` (30 ngày). `OWNER_PACKAGE_NAME` là app tạo tệp, không phải app đã chuyển. `RELATIVE_PATH` đổi thành `.trash-storage/...` trên Android 17, không đổi trên Android 16. Quyền một phần và hãng khác chưa thử `[HYP]`.
- Ghi `cleanup_log(ts, action, count, bytes)` sau khi người dùng xác nhận.
  - S11 đọc qua `cleanupHistory` (`readHistory`): mọi dòng mới nhất trước, và tổng `bytes` của các dòng `DELETE_PERMANENTLY`; thùng rác không tính vì tệp còn chiếm chỗ (#55).
- Mỗi yêu cầu tối đa **2000 URI**, quá số này ném `IllegalArgumentException` (đo trên emulator Android 17, máy hãng chưa thử, #119). `[DECISION]` Chia lô 2000, mỗi lô một hộp thoại. Người dùng huỷ (`RESULT_CANCELED`): giữ nguyên lựa chọn, không ghi log cho lô bị huỷ và dừng các lô sau. Kết quả từng máy: [TRASH_DEVICE_TEST.md](TRASH_DEVICE_TEST.md).
- **Chuyển thùng rác đã làm** (#49). S04 và S05 chỉ gửi ảnh; từ #53 `ActionExecutor` tra mục qua `MediaStore.Files` nên nhận cả video:
  - Dart chia lô: `CleanupViewModel` (`lib/logic/`) gọi `CoreHostApi.trash` cho từng lô 2000 id. Mỗi lần gọi `ActionExecutor` (`core/action/`) mở đúng một hộp thoại qua `startIntentSenderForResult`, và `MainActivity` chuyển `onActivityResult` về nó.
  - Trước hộp thoại, native truy vấn `MATCH_INCLUDE`. Mục đã mất hoặc đã ở thùng rác bị bỏ ra, không báo; không còn mục nào thì không mở hộp thoại.
  - Hộp thoại trả lời cho cả lô, nên sau `RESULT_OK` native đọc lại `IS_TRASHED` từng mục. Kết quả là `CleanupOutcome`: `doneIds` (đã vào thùng rác), `failedIds` (vẫn ở chỗ cũ), `doneBytes`. `null` là người dùng huỷ.
  - Trong một transaction (`forget`, `core/action/CleanupStore.kt`), mục đã chuyển và mục đã mất bị xoá khỏi `media_index`, `hash_cache` và `dup_group`, như lần quét sau sẽ làm. Nhóm còn dưới 2 ảnh, hoặc mất ảnh giữ, bị bỏ; nhóm còn lại tính lại `bytes_reclaimable` và tham số `count` của lý do. Lô có mục đã chuyển ghi một dòng `cleanup_log` `TRASH`. `bytes` của cả ba thao tác là `SIZE` MediaStore trả trước hộp thoại, không lấy từ `media_index`: mục đang ở thùng rác không còn trong index (#53).
  - Huỷ hoặc lỗi ở hộp thoại đầu: ở lại S04, giữ lựa chọn; lỗi thì có `SnackBar`. Đồng ý lô đầu thì mở S09. Lô sau bị huỷ thì nó và các lô còn lại tính là không chuyển được; lô sau lỗi thì chỉ lô đó.
  - Rủi ro chấp nhận `[HYP]`:
    - Process bị tắt khi hộp thoại đang mở: mục có thể đã vào thùng rác mà app không biết. Không có dòng log; lần quét sau bỏ các mục đó.
    - Chuyển vào thùng rác khi đang quét không bị chặn. Mục rời `media_index` trước khi quét gộp nhóm thì bị bỏ khỏi nhóm của nó (nhóm còn dưới 2 ảnh thì bỏ), quét vẫn ra kết quả. Mục rời sau đó, nếu bản quét ghi đè `dup_group`, thì `lastResult` bỏ cả nhóm có ảnh đã mất, nên có thể mất vài nhóm đến lần quét sau.
    - Ảnh giữ người dùng đổi ở S05 không lưu xuống DB. Nếu ảnh giữ gốc bị chuyển, nhóm vẫn hiện ở S04 trong phiên, nhưng thẻ S02 (đọc lại từ DB) và S04 sau khi mở lại app không còn nhóm đó.
    - Lỗi native sau khi người dùng đã đồng ý (đọc lại `IS_TRASHED` hay transaction `forget` hỏng) vẫn báo như lỗi trước hộp thoại: S04 báo chưa chuyển mục nào, dù có thể đã chuyển. Mục vẫn khôi phục được từ thùng rác; lần quét sau sửa kết quả.
    - Lô được đồng ý mà không mục nào chuyển được không ghi `cleanup_log`, vì dòng log không mục nào không có gì để hiện ở S11 `[DECISION]`.
- **Xoá vĩnh viễn đã làm** (#50), từ nút phụ của `WhatIfBar` ở S04 và S05, và cho cả ảnh lẫn video từ S10 (#53, xem dưới). Chạy chung đường với chuyển thùng rác ở trên (`ActionExecutor.perform`, cùng `CleanupViewModel` với `CleanupAction.deletePermanently`). Chỗ khác:
  - Mục được hỏi là mọi mục MediaStore còn giữ, kể cả mục đang ở thùng rác, vì nó vẫn chiếm chỗ. Mục đã mất bị bỏ ra, không báo.
  - Sau `RESULT_OK`, mục không còn trong truy vấn `MATCH_INCLUDE` là đã xoá, mục còn (ở thùng rác hay không) là không xoá được. Hàm thuần `asks` và `settle` (`ActionExecutor.kt`) giữ hai quy tắc này cho cả hai thao tác.
  - Lô có mục đã xoá ghi `cleanup_log` `DELETE_PERMANENTLY`. Khi lô cuối, hay một lần thử lại, xong, `CleanupViewModel` đọc lại `getStorageSummary` trước khi S09 thôi loading, để hiện dung lượng trống mới; không tự cộng `doneBytes` vào. Đọc lỗi thì S09 bỏ dòng đó.
  - Rủi ro chấp nhận `[HYP]`: lỗi native sau khi người dùng đã đồng ý có thể xảy ra khi ảnh đã bị xoá, và lần này không khôi phục được. Vì vậy thông báo lỗi (`cleanupDeleteFailed`) không nói "chưa xoá mục nào", mà bảo quét lại để cập nhật danh sách. Lỗi như vậy ở lô sau hay khi thử lại thì S09 vẫn tính lô đó là không xoá được, dù có thể đã xoá; "Thử lại" bỏ qua mục đã mất nên vẫn đúng.

- **Âm thanh** (#126): `ActionExecutor`, `trashItems` và S10 nhận cả âm thanh. Tra mục và liệt kê thùng rác dùng chung `CLEANABLE_TYPES` (`MEDIA_TYPE` ảnh, video, âm thanh, `core/index/MediaItems.kt`); `TrashItem.kind` là `CategoryKind`. Âm thanh khôi phục không quay lại `media_index`, vì âm thanh chưa được lập chỉ mục (§5.1); `cleanup_log` vẫn ghi nó.
- **Liệt kê thùng rác đã làm** (#52): `CoreHostApi.trashItems` truy vấn `MediaStore.Files` của bộ nhớ trong với `MATCH_ONLY`, lọc ảnh, video và (từ #126) âm thanh (`MEDIA_TYPE`, `CLEANABLE_TYPES`). Mỗi mục có `id`, `kind` (`CategoryKind`), `SIZE`, `DATE_EXPIRES` (đổi ra mili giây) và `DISPLAY_NAME` đã bỏ tiền tố `.trashed-<số>-` nếu có `[HYP]`; tên chỉ để hiện, không lưu. Chỉ bộ nhớ trong `[DECISION]`, như §5.1. Không kiểm quyền trước; thiếu quyền thì MediaStore chỉ trả tệp app tự tạo, không có ảnh người dùng đã chuyển vào, nên S10 hiện `StateView` xin quyền thay cho danh sách. Truy vấn trả null thì báo lỗi, không coi là thùng rác trống. `thumbnail` nhận thêm `video` để dựng URI video; `loadThumbnail` trên mục trong thùng rác chưa thử trên máy thật `[HYP]`.
- **Khôi phục đã làm** (#51), từ "Hoàn tác" ở S09, và cho cả ảnh lẫn video từ S10 (#53, xem dưới). Chạy chung `ActionExecutor.perform` với `CleanupAction.RESTORE`. Chỗ khác:
  - Dart chia lô 2000 trong `CleanupViewModel.undo`, khôi phục `doneIds` của lần dọn. Huỷ hoặc lỗi ở lô đầu không đổi gì; sau lô đầu, lô bị huỷ và các lô còn lại ở trong thùng rác, lô lỗi chỉ giữ chính nó.
  - Mục được hỏi là mục đang ở thùng rác. Mục đã ra khỏi thùng rác trước hộp thoại (người dùng khôi phục ở app thư viện) tính là đã khôi phục; mục đã mất bị bỏ ra, không báo. Sau `RESULT_OK`, mục không còn ở thùng rác là đã khôi phục, mục còn ở đó là không khôi phục được.
  - Trong một transaction (`reinstate`, `CleanupStore.kt`), mục đã khôi phục được đọc lại từ MediaStore và ghi vào `media_index`, không ghi `hash_cache` (lần quét sau tính lại, §5.1). Lô có mục khôi phục qua hộp thoại ghi `cleanup_log` `RESTORE`; mục tự ra khỏi thùng rác không được ghi.
  - Đưa nhóm trở lại: `forget` giữ trong bộ nhớ của `ActionExecutor` một `Removals` gồm `dup_group` trước lần dọn đầu tiên kể từ lần quét gần nhất, và kích thước của mọi mục đã bỏ ra từ đó. Khi khôi phục, `dup_group` được dựng lại từ bản đó, bỏ các mục vẫn chưa về (`without`). Bản này chỉ dùng khi `scan_summary.completed_at` chưa đổi, nên nhiều lần dọn liên tiếp, kể cả xoá vĩnh viễn, vẫn đúng.
  - Dart: `runCleanup` chụp `ResultsViewModel` (nhóm, ảnh giữ, lựa chọn) trước lô đầu (`snapshot`); sau khi khôi phục, `restore` quay về bản chụp rồi bỏ các mục chưa về, nên ảnh giữ người dùng đổi ở S05 cũng trở lại. Bản chụp bị bỏ qua nếu đã đọc kết quả của một lần quét mới hơn.
  - Rủi ro chấp nhận `[HYP]`:
    - Một lần quét xong trong lúc S09 đang mở: "Hoàn tác" vẫn khôi phục file, nhưng nhóm không trở lại; S04 hiện kết quả mới, ảnh đã khôi phục vào nhóm ở lần quét sau.
    - Bản chụp chỉ nằm trong bộ nhớ. Process bị tắt thì mất, nhưng S09 cũng mất theo nên không còn "Hoàn tác". Khôi phục từ S10 không có bản chụp ở Dart, nên S04 đọc lại kết quả đã lưu (xem #53 dưới).
    - `DATE_MODIFIED` của mục có thể đổi khi ra khỏi thùng rác; lần quét sau cập nhật index và tính lại hash.

- **Khôi phục và xoá vĩnh viễn từ S10 đã làm** (#53), cho ảnh và video, cùng `CoreHostApi.restore` và `deletePermanently`:
  - `ActionExecutor` tự tra từng id qua `MediaStore.Files` với `MATCH_INCLUDE` (`IS_TRASHED`, `MEDIA_TYPE`, `SIZE`), lấy ảnh, video và (từ #126) âm thanh, rồi dựng URI theo loại (`uriOf(id, kind)`) cho hộp thoại. Bridge vẫn nhận `List<int>`: id là duy nhất trong bảng `files` của một volume. Hộp thoại hệ thống cho video và cho ảnh do app khác tạo chưa thử trên máy thật `[HYP]` (`docs/TRASH_DEVICE_TEST.md`).
  - Mục khôi phục được ghi lại vào `media_index` theo loại của nó (ảnh hoặc video), như `MediaIndexer` làm. `forget` giữ kích thước một mục đã có trong `Removals` khi mục đó bị xoá từ thùng rác (lúc này nó không còn trong index), để nhóm dựng lại sau đó vẫn trừ đúng.
  - Dart (`TrashViewModel`): trước hộp thoại đầu, thùng rác được đọc lại và chỉ mục còn ở đó mới được hỏi. Native xoá mọi mục MediaStore còn giữ, nên mục app khác vừa khôi phục mà còn trong lựa chọn sẽ bị xoá khỏi thư viện. Đọc lỗi thì không mở hộp thoại, tính cả lựa chọn là chưa xong. Lựa chọn chia lô 2000 theo thứ tự trên màn hình. Hộp thoại bị huỷ hoặc lô bị lỗi thì dừng các lô sau; mục đã xong rời lựa chọn, mục còn lại vẫn được chọn. Sau đó thùng rác được đọc lại; lần đọc bắt đầu khi hộp thoại còn mở (do app trở lại) không được tính là lần cuối.
  - Sau khi khôi phục, `reinstate` dựng lại `dup_group` như với "Hoàn tác", nên `ResultsViewModel.reload` đọc lại kết quả đã lưu: nhóm quay lại ở S02 và S04, còn ảnh giữ và lựa chọn người dùng đã đổi ở S04 trở về mặc định `[DECISION]`, kể cả khi mục khôi phục không thuộc nhóm nào. Sau khi xoá vĩnh viễn, `ResultsViewModel.removeItems` bỏ các mục đã xoá: ảnh do app khác chuyển vào thùng rác có thể vẫn nằm trong một nhóm.
  - Rủi ro chấp nhận `[HYP]`: như xoá vĩnh viễn ở trên, lô bị lỗi sau khi người dùng đồng ý có thể đã xoá. S10 khi đó báo `trashDeleteFailed` ("Danh sách đã được đọc lại"), hoặc tính lô đó là "còn M mục" nếu lô trước đã xong; danh sách đọc lại từ hệ thống nên vẫn đúng. Quét đang chạy không chặn thao tác ở S10, cùng rủi ro với "Hoàn tác" ở S09.

### 5.5 CompressEngine (Pro, giai đoạn 1.5)
- Đọc ảnh bằng `ImageDecoder`, thu nhỏ theo preset (An toàn/Cân bằng/Tối đa), nén JPEG, **giữ EXIF** (`ExifInterface`), ghi bản mới vào `Pictures/KeepSift/` bằng `MediaStore.insert` (`IS_PENDING`).
- Ước tính tiết kiệm trước khi làm (nén thử mẫu vài ảnh).
- Chỉ sau khi người dùng xác nhận mới chuyển ảnh gốc vào thùng rác (D5). Không bao giờ ghi đè ảnh gốc.
- Không nằm trong tham chiếu từ APK (chưa đọc được thuật toán nén của CleanMax `[REA]`): tự thiết kế.

Chi tiết (chốt ở #92):

- **Ảnh nhận nén:** chỉ `image/jpeg`, từ 300 KB trở lên, không phải motion photo (XMP có `MotionPhoto` hoặc `MicroVideo`, đọc qua `ExifInterface`), không nằm trong `Pictures/KeepSift/`. HEIC/HEIF (JPEG thường lớn hơn), PNG (nhoè chữ, mất nền trong suốt), WebP và GIF bị loại `[DECISION]`.
- **Ba mức** `[DECISION]`: An toàn giữ độ phân giải, chất lượng 90; Cân bằng thu cạnh dài về tối đa 3072 px, chất lượng 85; Tối đa thu cạnh dài về tối đa 2048 px, chất lượng 75. Không bao giờ phóng to. Ảnh trên 50 MP thu về tối đa 50 MP ở mọi mức để không hết RAM. Giữ hệ màu (ICC) của ảnh gốc.
- **Không nhỏ đi thì bỏ:** bản nén lớn hơn 90% ảnh gốc thì không ghi tệp, ảnh được đếm là "nén không lợi" (`noGain`), tách khỏi "không đọc được" (`unreadable`).
- **EXIF:** `ImageDecoder` đã xoay pixel theo EXIF, nên bản nén ghi `Orientation = 1`; test so hướng hiển thị, không so giá trị thẻ. Các thẻ khác chép đủ (ngày giờ kèm `OffsetTime`, máy ảnh, phơi sáng, GPS); không chép các thẻ tả pixel của ảnh gốc (kích thước, strip, thumbnail EXIF, thẻ của ảnh RAW), XMP (có thể tả motion photo hay gain map mà bản nén không có) và MakerNote (offset nhị phân hỏng khi chép) (`COPIED_EXIF_TAGS`). Vị trí chỉ đọc được khi có `ACCESS_MEDIA_LOCATION` và đọc qua `MediaStore.setRequireOriginal` (chỉ gọi khi đã có quyền, vì thiếu quyền nó ném lỗi); thiếu quyền thì vẫn nén, bản nén không có vị trí (§9).
- **Tệp ra:** phẳng trong `Pictures/KeepSift/`, tên `<tên gốc bỏ đuôi>_ks.jpg` từ `DISPLAY_NAME` (MediaStore tự thêm số khi trùng), ngày chụp lấy từ ảnh gốc để bản nén nằm cạnh ảnh gốc trong thư viện.
- **Từng ảnh một, không song song.** Trước mỗi ảnh đọc lại cỡ và `date_modified` từ MediaStore; ảnh đã mất hoặc không đọc được (giải mã hay EXIF lỗi) thì bỏ qua (`unreadable`), ảnh đã bị sửa thì nén bản hiện tại. Lỗi khi ghi bản nén (không phải hết chỗ) dừng với `failed`; mọi lý do dừng đều trả về các cặp đã ghi.
- **Huỷ và tiến trình bị tắt:** huỷ được kiểm giữa các ảnh và trong lúc ghi. Ảnh đang ghi dở thì xoá dòng `IS_PENDING` của nó; các bản đã xong giữ lại. Lần nén sau xoá trước mọi dòng `IS_PENDING` của app trong `Pictures/KeepSift/` (hệ thống cũng tự dọn dòng pending quá 7 ngày, ở lần bảo trì kế tiếp).
- **Hết chỗ:** trước mỗi ảnh kiểm `StatFs` của bộ nhớ chung (không tính cache dọn được) còn ít nhất cỡ ảnh gốc cộng 50 MB; lỗi `ENOSPC` khi ghi thì xoá bản dở. Cả hai dừng với `noSpace`, giữ các bản đã xong.
- **Ước tính:** tối đa 5 ảnh mẫu rải đều theo dung lượng trong lựa chọn, nén trong bộ nhớ, không ghi tệp; ước tính = (Σ bản nén / Σ gốc của mẫu) × tổng cỡ lựa chọn. Kết quả nén thử lưu đệm theo (id, mức). Mỗi lần gọi chỉ ước tính một mức. Native không huỷ lần ước tính đang chạy; Dart bỏ kết quả của lần gọi cũ.
- **Chạy nền:** `Compressor`, `CompressService` (`dataSync`, Android 15 hết giờ thì huỷ) và `CompressNotification` (N04, kênh `compress`, chuỗi đánh `x-native` như N01) theo mẫu `Scanner`/`ScanService`/`ScanNotification` (§10). Quét và nén không chạy cùng lúc: bên này đang chạy thì bên kia báo `busy`.
- **Bridge:** `compressCandidates(cursor)` (lớn trước, 100 mỗi trang, keyset theo size và id như `categoryPage`), `compressedItems(afterId, limit)` (ảnh gốc và bản nén còn đánh dấu hiệu lực, id lớn trước, S12 mục "Đã nén", #94), `compressEstimate(ids, level)`, `startCompress(ids, level)`, `cancelCompress()`, event channel `compressEvents` với `CompressProgress(done, total)` và `CompressFinished(pairs, noGain, unreadable, stop)`, `stop` ∈ `completed`, `cancelled`, `noSpace`, `noAccess`, `failed`. Mỗi cặp có id, cỡ và `date_modified` của ảnh gốc và bản nén. `PermissionHostApi` thêm `mediaLocationPermission` và `requestMediaLocationPermission`. `CompressEngine` không kiểm Pro và không ghi Room; `Compressor.get` ghi hai dòng `compressed` (§6) cho mỗi cặp của `CompressFinished` ngay sau mỗi lần chạy rồi làm mới `media_index` (dấu chỉ có hiệu lực với ảnh đã nằm trong index, mà ảnh chưa quét thì chưa có), và `compressCandidates` loại ảnh có dòng còn hiệu lực (cỡ và `date_modified` khớp `media_index`). Quét chỉ bỏ qua một cặp khi cả hai nửa còn hiệu lực (`CompressedDao.pairs`, `SimilarPhoto.pairId`, `canPair`). Bản nén gần trùng ảnh gốc; cách quét bỏ qua cặp này ở §5.3.
- **Kết quả và ảnh gốc (S13, #95):** `CompressFinished` tới lúc không có listener (activity đã bị huỷ) thì `Compressor` giữ lại và gửi một lần cho listener kế tiếp; lần nén mới bỏ nó. Dart giữ kết quả ở `CompressRunViewModel` (gốc app) cho đến khi người dùng chọn. Trước khi chuyển ảnh gốc vào thùng rác, `compressedOriginals(pairs)` trả các ảnh gốc mà cặp còn đúng như lúc ghi: bản nén và ảnh gốc đều còn trong MediaStore (truy vấn mặc định đã loại dòng `IS_PENDING` và dòng trong thùng rác), cỡ và `date_modified` của cả hai khớp cặp, và bản nén có `date_modified` (cặp MediaStore không trả lại bản nén thì không tính) (`originalsStillPaired`). Chỉ các ảnh gốc đó vào hộp thoại thùng rác của §5.4.

### 5.6 RuleWorker (Pro)
- WorkManager periodic (tần suất người dùng chọn: ngày/tuần/tháng, lấy cảm hứng từ `AutoCleanFrequency` `[REA]`).
- Quy tắc MVP: "Ảnh chụp màn hình cũ hơn N ngày" (nhận diện bằng `RELATIVE_PATH`/`DISPLAY_NAME` chứa "Screenshot", khác nhau theo hãng máy `[HYP]`).
- Hành vi: tìm ứng viên → **chuyển thùng rác** (không xoá vĩnh viễn) → thông báo tóm tắt kèm nút hoàn tác.
- Hai chế độ theo quyền:
  1. Có `MANAGE_MEDIA` (người dùng cấp trong cài đặt đặc biệt) → thực hiện không cần hộp thoại `[HYP]` (cần kiểm chứng điều kiện và chính sách Play).
  2. Không có → thông báo "N ảnh sẵn sàng dọn", chạm để xác nhận bằng hộp thoại hệ thống.

## 6. Mô hình dữ liệu (Room)

| Bảng | Khoá | Cột chính | Ghi chú |
|---|---|---|---|
| `media_index` | `media_id` | `kind`, `size`, `width`, `height`, `date_taken`, `date_modified`, `bucket`, `relative_path`, `is_favorite`, `is_screenshot` | Bản sao tối thiểu của MediaStore để quét tăng dần |
| `hash_cache` | `media_id` | `sha1_quick?`, `sha1_full?`, `dhash?`, `sharpness?`, `brightness?`, `date_modified`, `size`, `hash_version`, `computed_at` | `date_modified/size` là của file lúc tính hash; vô hiệu khi khác `media_index` hoặc `hash_version` đổi. Giá trị hash để trống đến khi tầng cần nó chạy |
| `dup_group` | `group_id` | `type(exact/burst/similar)`, `member_ids`, `keep_id`, `reason_code`, `reason_params`, `bytes_reclaimable` | Có thể tính lại; lưu để mở app nhanh. Đọc theo `bytes_reclaimable` giảm dần, rồi `group_id` |
| `scan_summary` | `id` (luôn 0) | `completed_at`, `scanned_count`, `skipped_count` | Lần quét xong gần nhất. Ghi cùng transaction với `dup_group`, nên hai bảng luôn là kết quả của cùng một lần quét; không có dòng là chưa quét lần nào |
| `cleanup_log` | `id` | `ts`, `action`, `count`, `bytes` | Hiển thị lịch sử và tổng đã giải phóng |
| `rule` | `id` | `type`, `params_json`, `enabled`, `last_run` | Pro |
| `compressed` | `media_id` | `pair_id`, `size`, `date_modified`, `ts` | Một dòng cho ảnh gốc đã nén và một dòng cho bản nén của nó, `pair_id` là `media_id` của nửa kia: để không nén lại và để quét không ghép hai ảnh này (§5.3). Bỏ đánh dấu khi `size/date_modified` đổi. Pro, GĐ 1.5 |

`hash_cache` dùng một `HASH_VERSION` chung cho cả dòng (`core/db/Entities.kt`): đổi cách tính bất kỳ hash nào thì tăng version, mọi hash của dòng cũ được tính lại. Mỗi tầng ghi gộp: dòng còn hiệu lực thì giữ hash của tầng khác và chỉ điền hash còn thiếu; dòng cũ hoặc chưa có thì tạo mới với `date_modified/size` lấy từ `media_index` (`MediaEntry.blankHashes()`). Một dòng đã xong tầng 2 khi `dhash`, `sharpness` và `brightness` đều có; thiếu giá trị nào thì tính lại cả ba.

Cài đặt đơn giản (ngưỡng, đã xem onboarding, trạng thái consent, cache Pro) dùng DataStore/SharedPreferences. Không lưu bản sao nội dung ảnh; chỉ lưu `media_id` và số liệu suy ra.

File DB nằm trong `noBackupFilesDir` nên Auto Backup không đưa hash ra khỏi máy (§9). Schema xuất ở `android/app/schemas/`, commit cùng code; đổi schema thì tăng version và viết migration. Đang ở version 4 (v2 thêm `brightness`, v3 thêm `scan_summary`, v4 thêm `compressed`, đều bằng `@AutoMigration`; `MigrationTest` chạy từ schema v1 lên v4). Bảng `rule` chưa tạo.

## 7. Luồng người dùng chính

### 7.1 Lần đầu
Splash tối thiểu → onboarding 1 màn (vì sao cần quyền ảnh/video, "ảnh không rời máy") → xin `READ_MEDIA_IMAGES/VIDEO` (Android 14+ chấp nhận cả `READ_MEDIA_VISUAL_USER_SELECTED`) → Home → UMP (EU/UK) trên Home. UMP chạy sau khi Home hiện ở mỗi lần mở app, kể cả khi từ chối quyền hay bấm "Để sau", để biểu mẫu không chồng lên màn xin quyền.
Truy cập một phần (người dùng chỉ chọn vài ảnh): hiển thị chế độ giới hạn và nút "Cho phép tất cả" thay vì chặn.

### 7.2 Home
Thanh dung lượng + danh mục (ảnh/video/âm thanh/khác) + 1–2 thẻ gợi ý thật ("N nhóm ảnh trùng – X MB") + nút Quét. Thẻ gợi ý lấy từ `dup_group` đã lưu, không bịa số.

### 7.3 Quét và kết quả
Quét (tiến trình thật theo `stage`) → danh sách nhóm sắp theo dung lượng có thể lấy lại. Mỗi nhóm có ảnh được đề xuất giữ, **lý do**, và chọn xoá các ảnh còn lại bằng một chạm. Chạm ảnh để xem trước, so sánh cạnh nhau.

### 7.4 What-if
Thanh cố định cuối màn hình: `Đã chọn N ảnh · X MB`. `WhatIfCalculator` (Dart thuần) chỉ cộng `size` các mục chọn, nên tức thì và kiểm thử được.

### 7.5 Xoá và thùng rác (điểm quan trọng)
Thùng rác hệ thống giữ file đến 30 ngày và **vẫn chiếm dung lượng**. UI phải nói thật:
- Nút chính: "Chuyển vào thùng rác (hoàn tác trong 30 ngày)".
- Nút phụ: "Xoá vĩnh viễn và giải phóng ngay".
- What-if (C04) nói X MB đang chọn sẽ đi đâu theo từng nút, không cộng gộp: nút phụ ghi "giải phóng ngay X MB" (nếu xoá vĩnh viễn), và một dòng ghi "trong thùng rác, X MB vẫn chiếm chỗ đến khi xoá hẳn" (nếu chuyển vào thùng rác). Dung lượng thùng rác đang giữ hiện ở thẻ Home và S10, không ở What-if.
- Home có thẻ "Thùng rác đang giữ Y GB – Xoá hẳn".

### 7.6 Paywall
Mở khi người dùng chạm tính năng Pro (nén ảnh, quy tắc tự dọn, quét toàn thư viện, bỏ ads). Một màn so sánh Free/Pro, giá từ Play Billing, nút khôi phục mua. Không overlay khi thoát app, không chặn tác vụ cơ bản.

Quyền Pro (D7, #66): `EntitlementRepository` (Dart, `in_app_purchase`) và `EntitlementViewModel` ở gốc app, không có máy chủ.

- Khởi động đọc cờ `pro_owned` trong SharedPreferences trước frame đầu, rồi hỏi Play bằng `queryPastPurchases` (`queryPurchasesAsync`); hỏi lại mỗi lần app trở lại và nghe `purchaseStream` suốt vòng đời app.
- Play trả lời được mà không còn `pro_lifetime` ở trạng thái đã mua (ví dụ đã hoàn tiền) thì xoá cờ. Play không trả lời được (offline, không có Play Store) thì giữ cờ. Câu trả lời của lần hỏi mà trong lúc chờ có giao dịch mới hay giao dịch chờ đến qua `purchaseStream` thì bỏ qua. `queryPastPurchases` hỏi cả `inapp` lẫn `subs`; một trong hai lỗi là coi như Play không trả lời được `[HYP]` chưa thử máy nào lỗi riêng `subs`.
- Giao dịch đang chờ không mở khoá và không lưu; Play trả lại nó ở lần hỏi sau. Giao dịch đã mua mở khoá ngay, kể cả khi chưa xác nhận được; mỗi lần hỏi thử xác nhận lại, vì Play tự hoàn tiền giao dịch chưa xác nhận sau 3 ngày.
- Mua: huỷ thì không báo lỗi; lỗi khi tài khoản đã có `pro_lifetime` thì hỏi Play rồi mở khoá; không có Play Billing thì không có giá; lỗi khác báo lỗi chung. Khôi phục giao dịch mua trả về đã khôi phục, không tìm thấy hoặc lỗi.
- Không kiểm chữ ký giao dịch: khoá công khai nằm trong APK, D7 đã chấp nhận rủi ro bẻ khoá.

## 8. Kiếm tiền và quyền hạn tính năng

| Tính năng | Free | Pro |
|---|---|---|
| Phân tích dung lượng, What-if, lý do đề xuất | ✔ không giới hạn | ✔ |
| Trùng chính xác + ảnh chụp liên tiếp (cửa sổ thời gian) | ✔ không giới hạn số ảnh | ✔ |
| Ảnh tương tự toàn thư viện, chọn giữ 1 nâng cao, ngưỡng tuỳ chỉnh | – | ✔ |
| Nén ảnh | – | ✔ |
| Quy tắc tự dọn (screenshot cũ…) | – | ✔ |
| Quảng cáo | Banner ở màn kết quả; ≤ 1 interstitial/phiên sau khi hoàn tất dọn | Không |

Quy tắc ads: không hiển thị khi đang quét/xoá, không ở màn xin quyền, không dialog chặn chờ ads. Ads chỉ khởi tạo sau UMP. Pro: `EntitlementRepository` chặn tải ads. Giá và mức chuyển đổi giữ nguyên là giả thuyết `[HYP]` (xem mục 14 báo cáo).

## 9. Quyền, quyền riêng tư, chính sách Play

| Quyền | Dùng cho | Ghi chú |
|---|---|---|
| `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO` (API 33+) | quét ảnh/video | Phải khai báo đúng mục đích với chính sách quyền ảnh/video của Play; chuẩn bị giải trình "chức năng cốt lõi" và chế độ giới hạn `[HYP]` |
| `READ_MEDIA_VISUAL_USER_SELECTED` (API 34+) | truy cập một phần | Hỗ trợ giảm cấp |
| `READ_MEDIA_AUDIO` | danh mục âm thanh | Xin khi cần |
| `READ_EXTERNAL_STORAGE` (`maxSdkVersion=32`) | quét media trên Android 11–12 | Các bản này không có `READ_MEDIA_*` |
| `ACCESS_MEDIA_LOCATION` | giữ vị trí chụp trên bản nén (§5.5) | Chỉ xin khi mở màn nén ảnh (S12, Pro); quét không dùng. Thiếu quyền thì MediaStore xoá vị trí khỏi EXIF đọc được, nên bản nén không có vị trí; vẫn cho nén và báo rõ. Vị trí không rời máy. Có quyền ảnh đầy đủ thì xin là được cấp ngay, không hộp thoại (emulator API 30, 37 và Xiaomi Android 16). Không có quyền ảnh: Android 16 từ chối ngay, API 30 hiện hộp thoại của hệ thống; quyền giới hạn (Android 16) bị từ chối ngay ([INSTRUMENTED_TEST.md](INSTRUMENTED_TEST.md)). API 33–35 chưa kiểm `[HYP]` |
| `POST_NOTIFICATIONS` | thông báo quy tắc tự dọn, nhắc hằng tháng, tiến trình quét và nén | Xin khi bật quy tắc hoặc nhắc hằng tháng; khi quét chỉ xin nếu người dùng bấm nút ở màn quét, không chặn quét `[DECISION]`; nén không tự xin, N04 chỉ hiện khi đã có quyền. Chưa cấp thì quét vẫn chạy, thông báo tiến trình không hiện trong khay `[HYP]` |
| `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_DATA_SYNC` | giữ quét và nén chạy khi app ra nền (§5.5, §10) | Loại `dataSync` ("local file processing"); `shortService` chỉ khoảng 3 phút, `mediaProcessing` chỉ có từ API 35. Phải khai loại service trên Play Console |
| `MANAGE_MEDIA` | quy tắc tự dọn không hộp thoại | Tuỳ chọn, người dùng tự cấp; `[HYP]` kiểm chứng |
| `INTERNET`, `ACCESS_NETWORK_STATE`, `AD_ID` | ads/billing/analytics | Khai báo trong Data safety |

**Không dùng:** `MANAGE_EXTERNAL_STORAGE`, `QUERY_ALL_PACKAGES`, `PACKAGE_USAGE_STATS`, Accessibility, Notification Listener, vị trí thiết bị (`ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`), danh bạ, tài khoản (khác biệt có chủ đích với 30–46 quyền của đối thủ `[REA]`).
**Quyền riêng tư:** ảnh và hash không rời thiết bị; Firebase chỉ gửi sự kiện ẩn danh có consent; Data safety form phải trùng thực tế.

## 10. Hiệu năng và độ tin cậy

Mục tiêu (cần đo, đều là `[HYP]`): quét ban đầu 20.000 ảnh ≤ vài phút trên máy tầm trung; quét lại ảnh đã lập chỉ mục ≤ 10 giây; không làm đơ UI (mọi việc nặng ngoài luồng chính); RAM ổn định (quét chỉ giải mã thumbnail; nén giải mã nguyên ảnh, từng ảnh một, tối đa 50 MP, §5.5).

Đo `loadThumbnail` 256 px, 1.000 ảnh JPEG 12 MP tổng hợp không có thumbnail EXIF, **chỉ trên emulator** (API 37, 4 lõi; máy tầm trung chưa đo, mục tiêu vẫn là `[HYP]`): lần đầu 62 ms/ảnh với 1 luồng và 27 ms/ảnh với 3 luồng; khi thumbnail đã có sẵn là 12 và 6 ms/ảnh; RAM app 33–47 MB, không tăng theo số ảnh. Nếu ngoại suy tuyến tính, 20.000 ảnh lần đầu mất khoảng 9 phút (3 luồng; 1 luồng khoảng 21 phút) chỉ riêng thumbnail trên emulator này. Bộ nhớ tiến trình MediaProvider chưa đo đỉnh. Chi tiết: [THUMBNAIL_BENCHMARK.md](THUMBNAIL_BENCHMARK.md).

Quét chuẩn trên máy thật (#20, 2026-12-07): Xiaomi 13T `2306EPN60G`, Android 16, 8 lõi, thư viện 604 ảnh và 200 video. Lần đầu khoảng 5 giây (4 ảnh qua tầng 1, 398 ảnh nhỏ ở tầng 2 trong khoảng 4,5 giây), quét lại có cache dưới 3,2 giây; 12 nhóm (10 chụp liên tiếp, 2 trùng 100%), 0 mục bỏ qua, 0 ảnh dưới ngưỡng tối. Chủ dự án xem cả 12 nhóm: không nhóm nào gộp ảnh khác cảnh. Quét chạy tiếp khi app ra nền (`dataSync`); `kill -9` sau lô 200 dòng thì lần quét sau giữ các dòng đó và ra kết quả giống hệt lần quét liền mạch. Chưa thử trên máy thật: Huỷ (quét xong trước khi kịp bấm), N01, thư viện lớn và máy tầm trung (#82).

- Quét chạy trong foreground service `dataSync` (`ScanService`) từ lúc bắt đầu tới khi kết thúc, kể cả khi app đang mở, vì từ Android 12 app ở nền không bật được foreground service. `Scanner` bật và tắt nó qua `ScanForeground`; N01 hiện giai đoạn, số đã xử lý và nút Huỷ, cập nhật tối đa 1 lần/giây. Không bật được service thì quét vẫn chạy. Quét xong trước khi service kịp gọi `startForeground` thì `ScanNotification` không dừng service, vì dừng sớm làm app crash trên Android 15; service tự dừng ngay sau `startForeground` (#81). Android 15 hết thời lượng `dataSync` trong ngày thì huỷ quét (`onTimeout`). Điểm tiếp tục chính là `hash_cache` (#116): tầng 1 và tầng 2 ghi theo lô 200 dòng ngay lúc chạy, nên tiến trình bị giết chỉ mất lô dở. Lần quét sau chỉ bắt đầu khi người dùng bấm Quét, bỏ qua mục có hash còn hợp lệ (§6), và tiến trình đếm phần còn phải đọc. Không có bảng lưu giai đoạn hay vị trí.
- `hash_version` để đổi thuật toán mà không sai dữ liệu cũ.
- Xử lý lỗi: file bị xoá giữa lúc quét, thumbnail lỗi, lỗi ở một mục → bỏ qua mục và báo tổng số bỏ qua; không bao giờ coi lỗi là "trùng". `skippedCount` = số dòng ảnh bỏ qua khi lập chỉ mục (dòng video không tính, như `scannedCount` chỉ đếm ảnh) + số mục khác nhau bị bỏ qua ở tầng 1 hoặc tầng 2; mục bị bỏ qua ở tầng 1 không được đưa vào tầng 2. Mất quyền hoặc lỗi cả truy vấn thì dừng lần quét, không xoá chỉ mục (§5.1).
- Không bao giờ xoá khi chưa có xác nhận hệ thống hoặc quyền `MANAGE_MEDIA` đã cấp.

## 11. Kiểm thử và hiệu chỉnh (kiểm chứng giả thuyết 2 của báo cáo)

1. **Bộ ảnh thử tổng hợp**: sinh ảnh gốc + biến thể (đổi kích thước, JPEG chất lượng khác, cắt viền, đổi sáng, xoay 90°, ảnh chụp liên tiếp, ảnh chụp màn hình giống nhau) kèm nhãn đúng/sai. Công cụ: `dart run tool/gen_testset.dart [seed] [thư mục]`, mặc định ghi vào `build/testset/` (không commit): `images/`, `images.csv` (kích thước, nhóm, loại biến thể, thời điểm chụp giả lập) và `pairs.csv` (mọi cặp; `same` = 1 khi cùng nhóm). Cùng nhóm là cùng một cảnh, gồm cả bản xoay 90°, nên khi đo recall cần tách theo loại biến thể.
2. **Đo precision/recall** của dHash theo T và W; chọn ngưỡng theo mục tiêu **precision cao** (nhầm ảnh khác nhau là rủi ro xoá nhầm, nghiêm trọng hơn bỏ sót). Công cụ và kết quả: [DHASH_CALIBRATION.md](DHASH_CALIBRATION.md).
3. Unit test: dHash, nhóm exact, union-find giới hạn nhóm, Recommender (điểm và mã lý do), `WhatIfCalculator`, quy tắc screenshot.
4. Instrumented test trên thiết bị/emulator: MediaStore thật, trash/restore, rút quyền giữa chừng, Android 11/13/14 (#81). Cách chạy và kết quả: [INSTRUMENTED_TEST.md](INSTRUMENTED_TEST.md). Kiểm lại T, W và ngưỡng ảnh tối trên ảnh thật (#120).
5. Benchmark: 5k/20k/50k ảnh; đo thời gian, RAM, pin.
6. Thử hộp thoại trash trên ít nhất 2 hãng máy (hành vi OEM khác nhau `[HYP]`). Đã thử emulator Android 17 và một phần trên Xiaomi 13T ([TRASH_DEVICE_TEST.md](TRASH_DEVICE_TEST.md)); hãng thứ hai và Android 11: #119.

## 12. Cấu trúc dự án và build

```
keepsift/
  lib/
    ui/            (screens, widgets)
    logic/         (view models, what_if, paywall_gate)
    data/          (repositories, pigeon-generated api)
    l10n/          (ARB: app_en.arb là nguồn + 19 ngôn ngữ còn lại, xem §16)
  pigeons/         (định nghĩa API cầu nối)
  android/app/src/main/kotlin/.../core/
    index/ stats/ duplicate/ action/ compress/ rule/ db/
  test/ · integration_test/ · android/app/src/test/ (JVM) · android/app/src/androidTest/
```
Phụ thuộc chính (cố ý ít): `google_mobile_ads`, `in_app_purchase`, `firebase_core/analytics/crashlytics`, `pigeon`, `provider`. Không dùng router riêng (3 màn dùng Navigator). Native: Room, WorkManager, AndroidX ExifInterface. Mục tiêu kích thước APK/AAB nhỏ (có R8, tách ABI) `[HYP]`.

## 13. Quan sát (analytics) tối thiểu

Chỉ sự kiện cần ra quyết định: `scan_started/completed(mode, count, duration_bucket)`, `groups_found(n_bucket)`, `selection_whatif(bytes_bucket)`, `delete_confirmed(action, count_bucket)`, `trash_restore`, `paywall_view(source)`, `purchase_success`, `ad_impression(type)`, `compress_completed(level, count_bucket, saved_ratio_bucket)` (GĐ 1.5, đo tiết kiệm thật ở §14; gửi khi một lần nén bắt đầu trong phiên kết thúc với ít nhất một bản nén, mọi lý do dừng; `saved_ratio_bucket` là 1 − Σ bản nén / Σ ảnh gốc, bậc 10%). Không gửi tên file, đường dẫn, hash, vị trí. Crashlytics bật khi có consent. Mục đích: đo giữ chân D1/D7, tỷ lệ Pro và eCPM thật để thay các giả thuyết ở mục 14 báo cáo.

## 14. Lộ trình triển khai (khớp mục 16 báo cáo)

| Giai đoạn | Nội dung | Tiêu chí hoàn thành |
|---|---|---|
| 0. Tiền kiểm chứng (1–2 tuần) | Bộ ảnh thử, hiệu chỉnh dHash, thử `createTrashRequest/loadThumbnail` trên 2 máy thật, thử khả năng liệt kê thùng rác; dựng hạ tầng l10n (ARB, pseudo-locale, CI kiểm tra khoá) | Precision đạt mục tiêu; xác nhận hành vi trash/OEM; giao diện chạy được ở `en` và `ar` (RTL) |
| 1. MVP (khoảng 6–8 tuần `[HYP]`) | Home, MediaIndexer, trùng chính xác, chụp liên tiếp, What-if, lý do, xoá/thùng rác, onboarding, quyền, ads + UMP, billing Pro (bỏ ads), 20 ngôn ngữ (§16) | Phát hành Play (Closed rồi Production) |
| 1.5 | Nén ảnh (Pro), ảnh tương tự toàn thư viện (Pro) | Đo tiết kiệm thật trên ảnh người dùng |
| 2 | Quy tắc tự dọn (Pro), widget, nhắc theo tháng, treemap theo album/thư mục MediaStore | D7 đủ để biện minh |
| 3 | Thử giá, vị trí ads, A/B paywall | Đủ dữ liệu cài đặt/chuyển đổi |
| 4 | Video trùng; ngôn ngữ ngoài 20 ngôn ngữ ban đầu; cân nhắc iOS (PhotoKit, sản phẩm riêng) | Có bằng chứng giữ chân/Pro |

## 15. Rủi ro và việc cần xác minh

| Rủi ro / giả thuyết | Tác động | Cách giảm / xác minh |
|---|---|---|
| Thùng rác vẫn chiếm dung lượng nên người dùng thấy "chưa giải phóng" | Mất lòng tin, đánh giá thấp | Thông điệp rõ (§7.5), nút xoá vĩnh viễn, thẻ Home theo dõi dung lượng thùng rác |
| Google Play từ chối/siết quyền ảnh-video | Không phát hành được | Chuẩn bị giải trình, chế độ giới hạn, thử photo picker làm phương án dự phòng |
| `MANAGE_MEDIA` và liệt kê thùng rác không như dự kiến | Quy tắc tự dọn kém tiện | Kiểm chứng ở giai đoạn 0; luôn có phương án xác nhận qua thông báo |
| Nhầm ảnh khác nhau là trùng | Xoá nhầm | Ngưỡng ưu tiên precision, thùng rác, so sánh cạnh nhau, không tự chọn nhóm "tương tự" khi độ tin cậy thấp |
| Quét chậm/ngốn pin | Gỡ app | Quét tăng dần, thumbnail, foreground service khi quét, benchmark |
| Cạnh tranh miễn phí (Google Photos, Files by Google) | Khó thu hút | Khác biệt ở minh bạch + What-if + lý do + mua đứt; kiểm chứng bằng bản beta |
| Số liệu thị trường/doanh thu chưa xác minh | Quyết định sai | Chỉ dùng sau khi có dữ liệu thật; bản nháp ý tưởng đã đánh dấu chưa kiểm chứng |
| Tên KeepSift chưa tra đủ cơ sở dữ liệu nhãn hiệu (§15.1) | Phải đổi tên | Tra WIPO, USPTO, EUIPO, Cục SHTT trước khi phát hành |
| Bảo trì khi Android đổi quy tắc media | Chi phí thường xuyên | Giữ lớp truy cập MediaStore mỏng, test theo từng bản Android |
| Bản dịch sai/gượng ở các ngôn ngữ ít kiểm soát; vỡ giao diện do chuỗi dài hoặc RTL | Đánh giá thấp, mất tin cậy ở màn xoá | Quy trình §16.7, kiểm thử pseudo-locale/golden, nút "Báo lỗi bản dịch", ưu tiên rà soát bản dịch ở màn xoá/thùng rác/paywall |

### 15.1 Tên sản phẩm và package

**Đã chốt (2026-12-05): tên `KeepSift`, package `com.xocami.keepsift`.** Tên không dịch.

Chủ dự án đã tra `KeepSift` trên Google Play, Apple App Store và Google Search, chưa thấy ai dùng. Tìm nhanh trên web cũng không thấy trùng tên. WIPO Global Brand Database, USPTO, EUIPO và Cục Sở hữu trí tuệ Việt Nam: chủ dự án đã tra (2026-12-08, 20:00), chưa thấy ai dùng tên `KeepSift` (#121).

Tên tạm trước đó, `SpaceSense`, bị bỏ vì:

- Signify (Philips/WiZ) dùng "SpaceSense™" ([thông cáo](https://www.signify.com/en-us/our-company/news/press-releases/2022/20220916-surprisingly-thoughtful-lighting-for-everyone-signify-brings-to-light-motion-detection-technology-spacesense)).
- Có đơn nhãn hiệu Mỹ `SPACESENSE` số 79356436, nhóm 9 và 11, gồm cả ứng dụng di động cho chiếu sáng ([Justia](https://trademarks.justia.com/793/56/spacesense-79356436.html), đọc qua trích đoạn tìm kiếm, trạng thái hiện tại chưa rõ).
- Google Play đã có app tên "SpaceSense" (`com.bbxspacesense`).

## 16. Đa ngôn ngữ (i18n/l10n)

Ghi chú nguồn: danh sách 20 ngôn ngữ do người dùng cung cấp ban đầu viết cho web; ở đây áp dụng cho ứng dụng Android. Ngôn ngữ mặc định (khi không khớp locale nào): **tiếng Anh `en`**.

### 16.1 Danh sách và ánh xạ locale

| # | Ngôn ngữ | Tên bản địa (hiển thị trong bộ chọn) | Locale yêu cầu | Flutter `Locale` | File ARB | Android (`locales_config` / native `values-*`) | Hướng | Dạng số nhiều (CLDR) |
|---|---|---|---|---|---|---|---|---|
| 1 | Tiếng Việt | Tiếng Việt | `vi` | `vi` | `app_vi.arb` | `vi` / `values-vi` | LTR | other |
| 2 | Tiếng Anh | English | `en` | `en` (mặc định) | `app_en.arb` (nguồn) | `en` / `values` | LTR | one, other |
| 3 | Tiếng Trung giản thể | 简体中文 | `zh` | `zh` (script Hans) | `app_zh.arb` | `zh-Hans` / `values-b+zh+Hans` | LTR | other |
| 4 | Tiếng Trung phồn thể | 繁體中文 | `zh_TW` | `zh_Hant_TW` | `app_zh_Hant_TW.arb` | `zh-Hant-TW` / `values-b+zh+Hant+TW` | LTR | other |
| 5 | Tiếng Nhật | 日本語 | `ja` | `ja` | `app_ja.arb` | `ja` / `values-ja` | LTR | other |
| 6 | Tiếng Hàn | 한국어 | `ko` | `ko` | `app_ko.arb` | `ko` / `values-ko` | LTR | other |
| 7 | Tiếng Tây Ban Nha | Español | `es` | `es` | `app_es.arb` | `es` / `values-es` | LTR | one, many, other |
| 8 | Tiếng Pháp | Français | `fr` | `fr` | `app_fr.arb` | `fr` / `values-fr` | LTR | one, many, other |
| 9 | Tiếng Đức | Deutsch | `de` | `de` | `app_de.arb` | `de` / `values-de` | LTR | one, other |
| 10 | Tiếng Bồ Đào Nha | Português | `pt` | `pt` | `app_pt.arb` | `pt` / `values-pt` | LTR | one, many, other |
| 11 | Tiếng Nga | Русский | `ru` | `ru` | `app_ru.arb` | `ru` / `values-ru` | LTR | one, few, many, other |
| 12 | Tiếng Ả Rập | العربية | `ar` | `ar` | `app_ar.arb` | `ar` / `values-ar` | **RTL** | zero, one, two, few, many, other |
| 13 | Tiếng Hindi | हिन्दी | `hi` | `hi` | `app_hi.arb` | `hi` / `values-hi` | LTR | one, other |
| 14 | Tiếng Indonesia | Bahasa Indonesia | `id` | `id` | `app_id.arb` | `id` / `values-in` (mã cũ của Android) | LTR | other |
| 15 | Tiếng Thái | ไทย | `th` | `th` | `app_th.arb` | `th` / `values-th` | LTR | other |
| 16 | Tiếng Mã Lai | Bahasa Melayu | `ms` | `ms` | `app_ms.arb` | `ms` / `values-ms` | LTR | other |
| 17 | Tiếng Ý | Italiano | `it` | `it` | `app_it.arb` | `it` / `values-it` | LTR | one, many, other |
| 18 | Tiếng Thổ Nhĩ Kỳ | Türkçe | `tr` | `tr` | `app_tr.arb` | `tr` / `values-tr` | LTR | one, other |
| 19 | Tiếng Ba Lan | Polski | `pl` | `pl` | `app_pl.arb` | `pl` / `values-pl` | LTR | one, few, many, other |
| 20 | Tiếng Hà Lan | Nederlands | `nl` | `nl` | `app_nl.arb` | `nl` / `values-nl` | LTR | one, other |

Chọn bản dịch (kiểm trên emulator API 37, đặt ngôn ngữ theo từng app bằng `cmd locale set-app-locales`; máy hãng, Android 11–14 và danh sách nhiều ngôn ngữ ở native chưa thử `[HYP]`):

| Locale hệ thống đưa xuống | Flutter | Native `values-*` |
|---|---|---|
| `zh-Hant`, `zh-Hant-TW`, `zh-Hant-HK`, `zh-Hant-MO`, `zh-TW` | `zh_Hant_TW` | `values-b+zh+Hant+TW` |
| `zh-HK`, `zh-MO` (không có script) | `zh_Hant_TW` (nhờ `lib/logic/app_languages.dart`) | `values-b+zh+Hant+TW` |
| `zh`, `zh-CN`, `zh-Hans-CN` | `zh` | `values-b+zh+Hans` |
| `id-ID`, `in-ID` (Android đổi thành `id-ID`) | `id` | `values-in` |

Riêng `zh-HK` và `zh-MO`, Flutter mặc định chọn giản thể, lệch với native; `resolveLocale` trong `lib/logic/app_languages.dart` thêm script `Hant` trước khi chọn, chỉ cho mục tiếng Trung đầu tiên trong danh sách ngôn ngữ.

### 16.2 Cơ chế chọn ngôn ngữ

- Mặc định theo ngôn ngữ hệ thống; nếu hệ thống không thuộc 20 ngôn ngữ → **`en`**. Thứ tự dự phòng: khớp đầy đủ → khớp ngôn ngữ (+script) → `en`.
- Settings → **Ngôn ngữ**: danh sách 20 ngôn ngữ hiển thị bằng *tên bản địa* (cột 4), mục đầu "Theo hệ thống". Chọn xong áp dụng ngay, không khởi động lại thủ công.
- Android 13+: khai báo `android:localeConfig` (`res/xml/locales_config.xml`) để hệ thống hiện KeepSift trong "Ngôn ngữ ứng dụng" của Cài đặt. Lựa chọn trong app và trong hệ thống đồng bộ một nguồn: `LocaleManager.applicationLocales` là nguồn sự thật, Flutter đọc từ đó.
- Android 11–12 không có `LocaleManager`. `MainActivity` là `FlutterActivity`, không phải `AppCompatActivity`, nên `AppCompatDelegate.setApplicationLocales` chỉ lưu mà không áp dụng; app không dùng appcompat mà tự lưu tag trong `SharedPreferences` (`app_locale`). Khi máy lên Android 13, lần đọc đầu chuyển tag đó sang `LocaleManager` (nếu hệ thống chưa có lựa chọn) rồi xoá.
- Cài đặt nằm ở `core/locale/AppLocale.kt`; cầu là `CoreHostApi.appLocale`/`setAppLocale` với tag BCP-47 như trong `locales_config.xml`, null là theo hệ thống. `main()` đọc tag trước khung hình đầu; `LocaleViewModel` đặt `MaterialApp.locale` và đọc lại khi locale đổi hoặc app resume (người dùng đổi trong Cài đặt hệ thống). Manifest khai `configChanges` có `locale|layoutDirection` nên đổi ngôn ngữ không tạo lại activity.
- Đã thử trên emulator API 33 và API 30 (bản debug, ngôn ngữ hệ thống `en-US`), cùng một `ActivityRecord` và pid trước và sau mỗi lần đổi:
  - API 33, chọn `ar` trong S18: `cmd locale get-app-locales` cho `[ar]`, app ở lại S18 và chuyển RTL.
  - API 33, đổi trong Cài đặt → Ngôn ngữ ứng dụng sang `Deutsch (Belgien)`: app nhận `de-BE`, S18 đánh dấu Deutsch.
  - API 33, đổi trong Cài đặt sang `English (United States)` rồi "System default" (cấu hình không đổi, chỉ resume đọc lại): S18 lần lượt đánh dấu English rồi "Theo hệ thống".
  - API 33, khởi động nguội với `ja`: khung hình đầu đã là tiếng Nhật.
  - API 33, giả lập lên đời bằng prefs `app_locale` chứa `fr` và `LocaleManager` rỗng: lần mở đầu chuyển sang `[fr]`, xoá prefs.
  - API 30, chọn `ar`: prefs `app_locale` chứa `ar`, app chuyển RTL, khởi động nguội vẫn tiếng Ả Rập, N01 khi quét hiện tiếng Ả Rập. Chọn "Theo hệ thống" xoá tag.
  - Xiaomi 13T, HyperOS 3.0, Android 16 (bản debug, ngôn ngữ hệ thống `vi-VN`), cùng pid và `ActivityRecord` suốt các lần đổi: chọn `ar` trong S18 cho `[ar]` và RTL; KeepSift có trong Cài đặt → Ngôn ngữ ứng dụng của HyperOS, chọn `Deutsch (Österreich)` ở đó thì S18 đánh dấu Deutsch, "Theo chế độ mặc định của hệ thống" thì đánh dấu "Theo hệ thống"; `sw`, `zh-Hant-HK`, `fr-CA` đặt bằng `cmd locale` đánh dấu English, 繁體中文, Français; khởi động nguội với `ja` ra tiếng Nhật; `ar` ở cỡ chữ 2.0 không tràn trên S17, S18.
  - Chưa thử Android 12 `[HYP]`.
- Chuỗi native (thông báo N01) trên Android 11–12 lấy từ context đã đặt locale (`AppLocale.localized`); Android 13+ tự theo ngôn ngữ app.
- **AAB: tắt tách gói theo ngôn ngữ** (`bundle { language { enableSplit = false } }`) để người dùng chọn được ngôn ngữ không có trên danh sách ngôn ngữ thiết bị. Đánh đổi: tăng kích thước tải vài trăm KB `[HYP]`.
- Tên thương hiệu **KeepSift không dịch**; tiêu đề và mô tả trên Play có bản địa hoá riêng (§16.6).

### 16.3 Nguồn chuỗi và cấu trúc

- **Flutter**: `l10n.yaml` + `flutter gen_l10n`; `app_en.arb` là nguồn, mỗi khoá có `@mô tả` (ngữ cảnh, nơi hiển thị, giới hạn độ dài) và khai báo kiểu cho placeholder. Không hardcode chuỗi trong widget.
- **Chuỗi sinh từ logic**: lõi native chỉ trả **mã lý do + tham số** (ví dụ `sharpest` với `{count, size, seconds}`), Flutter ghép chuỗi qua ARB. Nhờ vậy lý do đề xuất xoá (§5.3) dịch được mà native không chứa văn bản.
- **Native (Kotlin)**: chỉ phần chạy không có Flutter engine, như thông báo quét N01, thông báo của `RuleWorker` (khoảng 5–8 chuỗi) và chuỗi hộp thoại hệ thống do app tự đặt. Lưu trong `res/values*/strings.xml`, **sinh tự động từ một tập con ARB** bằng script để không có hai nguồn sự thật. Đánh dấu khoá bằng `"x-native": true` trong `@khoá` của `app_en.arb`, rồi chạy `dart run tool/gen_native_strings.dart`. Kotlin truyền tham số theo thứ tự `placeholders` khai báo ở `en`; kiểu `int` thành `%d`, còn lại `%s` (giá trị đã định dạng sẵn). Chỉ hỗ trợ một `plural` mỗi chuỗi, không hỗ trợ `select`, `date`, `time`, và dùng `one`/`two` thay cho `=1`/`=2`.
- Chuỗi số nhiều bằng cú pháp ICU `plural` trong ARB; mỗi ngôn ngữ phải có đủ dạng số nhiều bắt buộc theo cột cuối bảng §16.1 (CI kiểm tra).
- Không ghép câu bằng cách nối chuỗi; truyền cả câu có placeholder để dịch đúng thứ tự từ.

### 16.4 Định dạng theo vùng

- **Dung lượng**: dùng cơ số 1000 (GB/MB) để khớp trang Lưu trữ của hệ thống `[HYP]` (kiểm tra trên máy thật); ký hiệu đơn vị nằm trong ARB để địa phương hoá (ví dụ tiếng Nga/Ả Rập dùng ký hiệu riêng). Số thập phân và phân cách dùng `intl` `NumberFormat` theo locale. `formatSize` (`lib/logic/format_size.dart`): B, kB, MB, GB (`sizeBytes/Kilobytes/Megabytes/Gigabytes{value}`, số và đơn vị nối bằng dấu cách không ngắt dòng), tối đa 1 chữ số thập phân; làm tròn ra 1000 thì lên đơn vị lớn hơn (999 950 B là "1 MB").
- **Ngày giờ**: `DateFormat` theo locale; "ngày chụp", "đã xoá lúc" không tự ghép chuỗi.
- **Chữ số**: theo locale do `intl` trả về; với `ar` và `hi` kiểm tra bằng mắt và quyết định ép chữ số Latin nếu giao diện lệch `[HYP]`.
- **Sắp xếp/so sánh chuỗi**: dùng so sánh theo locale cho tên album hiển thị; không áp dụng cho khoá nội bộ.

### 16.5 Giao diện: RTL, chữ, độ dài

- **RTL (`ar`)**: dùng `Directionality` của Flutter; mọi lề, căn, biểu tượng dùng `EdgeInsetsDirectional`, `AlignmentDirectional`, `start/end` thay vì `left/right`; biểu tượng có hướng (mũi tên, quay lại) tự lật; biểu đồ dung lượng và thanh What-if vẫn đúng ý nghĩa khi lật; số và đường dẫn giữ chiều LTR nội bộ.
- **Chữ và font**: dùng font hệ thống cho CJK, Thái, Ả Rập, Devanagari (không đóng gói font để giữ kích thước nhỏ); kiểm tra chiều cao dòng và cắt dòng với tiếng Thái (không có khoảng trắng giữa từ) và Hindi.
- **Độ dài**: tiếng Đức, Nga, Pháp, Ba Lan thường dài hơn tiếng Anh khoảng 30% `[HYP]`; không đặt chiều rộng/cao cố định, cho phép xuống dòng; nút hành động quan trọng ("Chuyển vào thùng rác", "Xoá vĩnh viễn") không được cắt chữ. Hỗ trợ cỡ chữ hệ thống lớn.
- Thông điệp quan trọng về thùng rác (§7.5) phải được kiểm duyệt bản dịch kỹ vì sai nghĩa dẫn đến xoá nhầm hoặc hiểu nhầm dung lượng.

### 16.6 Store listing

- Bản địa hoá trên Google Play cho cả 20 ngôn ngữ: tiêu đề (≤ 30 ký tự), mô tả ngắn (≤ 80), mô tả đầy đủ, ảnh chụp màn hình. Tiêu đề kiểu `KeepSift: Storage Analyzer` được dịch phần mô tả, giữ nguyên thương hiệu; kiểm tra độ dài từng ngôn ngữ (đặc biệt Đức, Nga).
- Ảnh chụp màn hình: ưu tiên nhóm ngôn ngữ chính (§16.7); các ngôn ngữ còn lại có thể dùng ảnh tiếng Anh lúc đầu `[HYP]`.
- Chính sách quyền riêng tư và Data safety: bản tiếng Anh bắt buộc; bản địa hoá khuyến nghị cho các ngôn ngữ chính. Hộp thoại đồng ý (UMP) do Google đã dịch sẵn.

### 16.7 Quy trình dịch và kiểm soát chất lượng

1. Viết `app_en.arb` hoàn chỉnh (khoảng vài trăm chuỗi `[HYP]`), có mô tả ngữ cảnh (cả placeholder) và bảng thuật ngữ (thùng rác, nhóm ảnh, giữ, xoá vĩnh viễn, giải phóng…, xem [TRANSLATION_GLOSSARY.md](TRANSLATION_GLOSSARY.md)).
2. Dịch máy 19 ngôn ngữ còn lại, giữ nhất quán thuật ngữ bằng bảng thuật ngữ.
3. **Nhóm ưu tiên** (thị trường mục tiêu của báo cáo: Mỹ, Anh, Canada, Úc, châu Âu): `en, es, fr, de, pt, it, nl, pl` cộng `vi` (thị trường nhà phát triển) – thuê hoặc nhờ người bản ngữ rà soát trước khi phát hành, đặc biệt các màn xoá, thùng rác, quyền, paywall. `[DECISION]` Không có người bản ngữ: rà bằng AI (dịch ngược từng chuỗi, đối chiếu thuật ngữ), ghi kết quả ở [TRANSLATION_GLOSSARY.md](TRANSLATION_GLOSSARY.md); người bản ngữ rà sau phát hành qua nút "Báo lỗi bản dịch".
4. Nhóm còn lại (`zh, zh_TW, ja, ko, ru, ar, hi, id, th, ms, tr`): dịch máy + kiểm tra tự động; rà soát bản ngữ sau phát hành theo dữ liệu người dùng. Ghi nhận đây là rủi ro chất lượng có chủ đích `[HYP]`.
5. Nút "Báo lỗi bản dịch" trong Settings (mở email có sẵn ngôn ngữ app và phiên bản; người dùng tự ghi màn hình và chữ sai, không kèm khoá chuỗi, SCREENS S17) để thu thập sửa lỗi. Địa chỉ nhận: `support@xocami.com` (`supportEmail`, `lib/data/support.dart`).
6. **CI**: kiểm tra mọi ARB có đủ khoá của `en`, placeholder khớp, đủ dạng số nhiều bắt buộc, không còn chuỗi thừa; cảnh báo chuỗi vượt giới hạn độ dài khai báo; chặn merge nếu thiếu.

### 16.8 Kiểm thử

- **Pseudo-locale** (chuỗi kéo dài + ký tự có dấu) để phát hiện cắt chữ và chuỗi hardcode. `tool/gen_pseudo.dart` sinh `app_en_XA.arb` từ `app_en.arb`; chỉ bản debug dùng được. Bật bằng `flutter run --dart-define=PSEUDO_LOCALE=true`: chữ nào của app không nằm trong `[...]` là hardcode (chữ có sẵn của Material vẫn là tiếng Anh thường), mất dấu `]` là bị cắt.
- **Golden/screenshot test** cho các màn chính ở `en`, `de` (dài), `ru` (dài, cyrillic), `ar` (RTL), `ja` (CJK), `th` (không khoảng trắng), `hi` (Devanagari), `zh_Hant_TW`. Đã làm (`test/golden/screens_golden_test.dart`, #78): S02, S04, S05, S09, S10, S16 × 8 locale × cỡ chữ 1× và 2× trên màn 360×760, ảnh ở `test/golden/goldens/`, chạy trong `flutter test` của CI; sai khác dưới 3% điểm ảnh được bỏ qua vì Windows và Linux vẽ lệch nhau tới 2,3% (đo trên CI), nên ảnh chỉ bắt được khối bị dời chỗ; lỗi tràn chữ và lật RTL do các khẳng định còn lại bắt. Chữ trong test là font Ahem (một ô vuông mỗi ký tự, rộng hơn mọi font thật) nên ảnh kiểm bố cục, tràn chữ và lật RTL, không kiểm hình chữ; bộ kiểm còn khẳng định không có lỗi tràn và, ở `ar`, thanh dung lượng bắt đầu từ bên phải và chữ của thanh What-if chạy phải sang trái. Sau khi đổi giao diện hay ARB làm màn đổi, chạy `flutter test test/golden --update-goldens`, xem ảnh khác, rồi commit.
- Kiểm tra thủ công: đổi ngôn ngữ ngay trong app, đổi từ Cài đặt hệ thống, thiết bị có ngôn ngữ ngoài 20 ngôn ngữ (phải về `en`), cỡ chữ lớn nhất, thông báo của `RuleWorker` đúng ngôn ngữ app.
- Kiểm tra unit: định dạng dung lượng, số nhiều của ru/pl/ar tại các giá trị biên (1, 2, 5, 11, 21, 100). Đã làm (#79): `test/logic/plural_test.dart` lấy 10 chuỗi chỉ gồm một `plural` ở `ru`, `pl`, `ar` tại 0, 1, 2, 5, 11, 21, 100, đối chiếu nhánh được chọn với dạng CLDR của từng số và đòi đủ các dạng; `test/logic/format_size_test.dart` có thêm `ru` và `pl`.

### 16.9 Phân tích (analytics) và vận hành

- Chỉ ghi thuộc tính ngôn ngữ ở dạng gộp (ngôn ngữ ứng dụng hiện tại), không ghi chuỗi người dùng; dùng để biết ngôn ngữ nào cần ưu tiên rà soát lại.
- Thêm ngôn ngữ mới sau này: thêm ARB + `locales_config` + bản địa hoá store; không cần đổi kiến trúc.

## 17. Việc cần làm ngay

1. Dựng dự án Flutter + module Kotlin, sinh cầu Pigeon cho `startScan/cancelScan/getStorageSummary/trash/restore`. (Xong.)
2. Viết bộ ảnh thử và hiệu chỉnh ngưỡng (giai đoạn 0). (Xong trên ảnh tổng hợp, [DHASH_CALIBRATION.md](DHASH_CALIBRATION.md); ảnh thật: #120.)
3. Thử trash/restore/liệt kê thùng rác trên máy thật. (Emulator Android 17 và Xiaomi 13T, [TRASH_DEVICE_TEST.md](TRASH_DEVICE_TEST.md); hãng thứ hai và Android 11: #119.)
4. Chốt tên sản phẩm và package. (Xong, §15.1; tra nhãn hiệu: #121.)
5. Chuẩn bị bản nháp Data safety và giải trình quyền ảnh/video. (Bản nháp: [PLAY_DATA_SAFETY.md](PLAY_DATA_SAFETY.md).)
6. Dựng hạ tầng l10n: `l10n.yaml`, `app_en.arb` đầu tiên, 19 ARB rỗng, `locales_config.xml`, script sinh `strings.xml` native, CI kiểm tra ARB. (Xong.)

# Instrumented test với MediaStore thật (#81)

Test Kotlin trong `android/app/src/androidTest/` chạy phần lõi native trên emulator hoặc máy thật, với MediaStore thật (§11 mục 4). Không đi qua giao diện Flutter.

## Test có gì

| Test | Quyền ảnh lúc chạy | Kiểm gì |
|---|---|---|
| `ScanTest.findsExactAndBurstGroupsAndSkipsNothing` | Đủ | Quét qua `Scanner` như app: một cặp ảnh giống hệt thành nhóm trùng 100% (`EXACT`), hai ảnh chụp liên tiếp thành nhóm chụp liên tiếp (`BURST`), ảnh lẻ không vào nhóm nào và ảnh thử không vào nhóm nào khác, `scannedCount` tăng 5, `skippedCount` không tăng, `ScanService` dừng sau khi quét xong |
| `ScanTest.photoAccessLostAfterIndexingSkipsWhatItCannotRead` | Đủ, mất sau giai đoạn INDEXING | Quét chạy tới cuối, `skippedCount` tăng đúng 2 (cặp ảnh của shell), cặp ảnh của app vẫn thành nhóm trùng 100% |
| `CleanupTest` | Đủ | `ActionExecutor` chuyển 2 ảnh vào thùng rác, khôi phục 1, xoá vĩnh viễn cả 2, mỗi lần qua hộp thoại hệ thống; kiểm `trashItems`, `media_index` và MediaStore sau mỗi bước |
| `NoAccessTest` | Không có | `startScan` kết thúc bằng `ScanFailed(NO_ACCESS)`, kết quả cũ còn nguyên, `ScanService` đã dừng, không crash |
| `LimitedAccessTest` | Một phần, chưa chọn ảnh nào (Android 14+) | Chỉ ảnh của app vào `media_index`, ảnh của shell không bị đếm là bỏ qua; nén được ảnh của app |
| `CompressTest` | Đủ | `CompressEngine` (§5.5): mỗi mức tạo bản nén nhỏ hơn đúng cỡ trong `Pictures/KeepSift/`, ảnh gốc giữ nguyên SHA-1; bản nén giữ ngày chụp, máy ảnh, `DATE_TAKEN`, hiện đúng chiều với `Orientation = 1`; giữ Display P3; bản nén không lợi (`noGain`) không được ghi, ảnh đã mất là `unreadable`; huỷ giữa hai ảnh giữ bản đã ghi, huỷ giữa lúc ghi xoá bản đang ghi, không còn dòng pending; dòng pending sót lại bị xoá ở lần sau; hết chỗ dừng với `noSpace` và giữ bản đã ghi, cả khi bộ nhớ đầy ngay lúc ghi (shell `fallocate` lấp gần hết `/data`, test bỏ qua nếu không lấp được); danh sách ứng viên bỏ ảnh nhỏ, PNG, motion photo và bản nén; ước tính; `originalsStillPaired` (S13, #95) bỏ ảnh gốc có bản nén đã xoá hoặc đã vào thùng rác (chưa chạy trên máy nào) |
| `CompressLocationTest` | Đủ, có hoặc không có `ACCESS_MEDIA_LOCATION` | Ảnh của shell có GPS: không có quyền thì bản nén không có vị trí (không phải 0, 0); có quyền thì bản nén giữ vị trí |

Ảnh thử do test tự vẽ (JPEG 640×480, ngày chụp ghi trong EXIF) và nằm trong `Pictures/KeepSiftTest/`, xoá ở đầu và cuối mỗi test. Có hai loại:

- **Ảnh của app**: ghi qua `ContentResolver`, app đọc được kể cả khi không có quyền.
- **Ảnh của shell**: ghi bằng `UiAutomation.executeShellCommandRw("tee ...")`, chủ sở hữu là `com.android.shell`, nên app cần quyền mới đọc được.

`ActionTestActivity` (chỉ có trong bản debug) giữ `ActionExecutor` cho `CleanupTest`, và giữ app ở foreground để `ScanService` bật được.

## Cách chạy

Cần đúng một emulator hoặc máy đang nối `adb`. Trên Windows chạy bằng Git Bash.

```
bash tool/instrumented_test.sh
```

Script cài bản debug và APK test, rồi chạy ba lượt. Lượt 1 cần app đã có quyền ảnh và video đầy đủ (`pm grant`):

1. Đủ quyền: mọi test. `NoAccessTest` và `LimitedAccessTest` tự bỏ qua.
2. `pm revoke` quyền ảnh và video (và `READ_MEDIA_VISUAL_USER_SELECTED` từ Android 14), rồi chạy `NoAccessTest` với `-e access denied`.
3. Chỉ Android 14+: `pm grant READ_MEDIA_VISUAL_USER_SELECTED`, rồi chạy `LimitedAccessTest` với `-e access limited`.

Giữa lượt 1 và 2, script `pm grant ACCESS_MEDIA_LOCATION`, chạy `CompressLocationTest` với `-e location granted`, rồi `pm revoke` quyền đó. Ở lượt 1 quyền chưa cấp, nên chỉ nhánh "không có quyền" chạy.

Tham số `-e access` bắt test phải chạy: nếu quyền không đúng trạng thái đó thì test báo lỗi thay vì bỏ qua. `am instrument` luôn thoát với mã 0, nên script tự đọc dòng `OK (` để biết đạt hay không.

Chạy một lớp riêng sau khi đã cài:

```
adb shell am instrument -w -e class com.xocami.keepsift.core.CleanupTest com.xocami.keepsift.test/androidx.test.runner.AndroidJUnitRunner
```

Test ghi đè kết quả quét đã lưu và ghi thêm vào cache hash của app trên máy chạy test. Không chạy trên máy đang dùng thật.

## CI

`.github/workflows/instrumented.yml` chạy script trên emulator `google_apis` x86_64 API 30, 33 và 34, mỗi khi push lên `main` và khi chạy tay (`workflow_dispatch`). Workflow này không chặn PR.

## Vì sao test làm như vậy

- **Rút quyền giết tiến trình.** `pm revoke` hay rút quyền trong Cài đặt đều giết app, kể cả tiến trình đang chạy test. Vì vậy không có test nào rút quyền rồi xem app phản ứng thế nào: máy host đặt quyền trước mỗi lượt chạy.
- **Mất quyền giữa lúc quét** được giả lập bằng `appops set --uid com.xocami.keepsift <op> ignore`, với `<op>` là `READ_MEDIA_IMAGES` từ Android 13 và `READ_EXTERNAL_STORAGE` trên Android 11–12. Lệnh này không giết tiến trình. Nếu đặt theo package (không có `--uid`) thì quyền đặt lại chế độ `allow` ngay, nên lệnh không có tác dụng. Để trả lại quyền thì đặt `allow`: chế độ `default` không xoá được `ignore` theo uid, và cài lại app cũng không xoá. Test làm việc này ở `@After`, script làm lại trước khi chạy, phòng khi lần chạy trước crash giữa chừng.
- **Ảnh shell ghi bằng `cp`, `cat` hay `tee`** chỉ có một hàng rỗng trong MediaStore (`_size`, `width` là NULL) cho đến khi được quét. Test gửi broadcast `android.intent.action.MEDIA_SCANNER_SCAN_FILE` với đường dẫn file để ép quét. Cách này chạy được trên API 30, 33 và 35.
- **Ngày chụp trong EXIF** phải có `OffsetTimeOriginal`. Khi chỉ có `DateTimeOriginal`, hai ảnh chụp liên tiếp không thành nhóm trên API 33; thêm offset `+00:00` thì thành nhóm.
- **Hộp thoại trash, restore và delete** là `AlertDialog` của MediaProvider. Nút đồng ý có id `android:id/button1` trên API 30, 33 và 35. Test bấm theo id đó, và bấm theo chữ "Allow" (máy để tiếng Anh) nếu không tìm thấy id.

## Quyền vị trí trong ảnh

Thăm dò một lần (#92) bằng `requestPermissions(ACCESS_MEDIA_LOCATION)` từ `ActionTestActivity`, đợi 5 giây cửa sổ của `permissioncontroller`. Đoạn thăm dò không giữ lại trong repo.

| Máy | Quyền ảnh lúc xin | Hộp thoại | Kết quả |
|---|---|---|---|
| Emulator API 30 | Đủ | Không | Được cấp ngay |
| Emulator API 30 | Không có | Có (không bấm) | Chưa cấp |
| Emulator API 37 | Đủ | Không | Được cấp ngay |
| Emulator API 37 | Không có | Không | Bị từ chối ngay |
| Emulator API 37 | Giới hạn, chưa chọn ảnh nào | Không | Bị từ chối ngay |
| Xiaomi 2306EPN60G, Android 16 (API 36) | Đủ | Không | Được cấp ngay |
| Xiaomi 2306EPN60G, Android 16 (API 36) | Không có | Không | Bị từ chối ngay |
| Xiaomi 2306EPN60G, Android 16 (API 36) | Giới hạn, chưa chọn ảnh nào | Không | Bị từ chối ngay |

Nên S12 không thể xin riêng quyền này khi quyền ảnh đang giới hạn (SCREENS S12). API 33–35 chưa kiểm.

`ImageDecoder` xoay ảnh theo `Orientation` của EXIF, và `ImageInfo.size` đã là cỡ sau khi xoay: `CompressTest` xác nhận trên emulator API 30, 37 và trên Xiaomi 2306EPN60G (Android 16).

## Lỗi test đã tìm ra

Trên Android 15, quét kết thúc trước khi `ScanService` kịp gọi `startForeground` (ví dụ không có quyền ảnh, hoặc mọi hash đã có trong cache) làm app crash với `ForegroundServiceDidNotStartInTimeException`. Nguyên nhân: `ScanNotification.stop()` gọi `stopService` quá sớm. Đã sửa: `stop()` chỉ dừng service khi service đã lên foreground. Nếu chưa, service tự dừng ngay sau `startForeground` vì không còn quét nào chạy (§10).

## Kết quả

| Máy | Đủ quyền | Không có quyền | Quyền một phần | Ngày |
|---|---|---|---|---|
| Emulator `KeepSift_API_30`, Android 11 | Đạt | Đạt | Không áp dụng | 2026-12-08 |
| Emulator `KeepSift_API_33`, Android 13 | Đạt | Đạt | Không áp dụng | 2026-12-08 |
| Emulator `KeepSift_API_35`, Android 15 | Đạt | Đạt, sau khi sửa lỗi ở trên | Đạt | 2026-12-08 |
| Emulator API 34, Android 14 | Chưa chạy (CI) | Chưa chạy (CI) | Chưa chạy (CI) | |
| Emulator `KeepSift_API_30`, Android 11, gồm các test nén (#92) | Đạt | Đạt | Không áp dụng | 2026-12-09 |
| Emulator API 37, Android 16, gồm các test nén (#92) | Đạt | Đạt | Đạt | 2026-12-09 |
| Xiaomi 2306EPN60G, Android 16 (API 36), máy đang dùng | Chỉ 3 test của `CompressTest` (các mức, hướng ảnh, Display P3): Đạt | Không chạy | Không chạy | 2026-12-09 |

Ngoài phạm vi:

- Tiến trình bị giết khi người dùng rút quyền thật, rồi mở lại app.
- Chọn ảnh trong photo picker.
- Ảnh thật để kiểm ngưỡng dHash: #120.
- Máy hãng thứ hai: #119.

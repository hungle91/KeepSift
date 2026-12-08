# Thử thùng rác và xoá vĩnh viễn trên máy thật (#9, #10)

Công cụ `TrashProbeActivity` chỉ có trong bản debug. Nó chỉ tác động lên ảnh tên `probe_*` trong `Pictures/KeepSiftTrashTest/`. Riêng nút `List trash` đọc toàn bộ thùng rác hệ thống (chỉ đọc), và chỉ ghi tên tệp của ảnh `probe_*`; log vẫn chứa đường dẫn thư mục và app sở hữu, nên xem lại trước khi gửi.

## Cách chạy

```
flutter build apk --debug
adb install -r build/app/outputs/flutter-apk/app-debug.apk
adb shell am start -n com.xocami.keepsift/.TrashProbeActivity
adb logcat -s TrashProbe
```

Công cụ không có biểu tượng trên màn hình chính (để `flutter run` vẫn mở app), nên cần `adb`. Log cũng nằm ở `Android/data/com.xocami.keepsift/files/trash_probe.log`.

Mỗi máy làm đủ các bước sau, và chụp màn hình hộp thoại:

1. Trả lời "Không cho phép" ở hộp thoại quyền ảnh.
2. Lô nhỏ (3): `Seed`, rồi `Trash`, `Restore`, `Delete`. Mỗi thao tác thử cả từ chối và đồng ý.
3. Với hộp thoại đang mở, thử nút Back, vuốt Back và chạm ra ngoài.
4. Lô lớn: `Seed` 2001, rồi thử 500, 2000 và 2001 cho cả ba thao tác.
5. Mở app thư viện của hãng và Google Photos, xem thùng rác có hiện ảnh `probe_*` không.
6. Lấy file log về (gỡ app sẽ mất log). Gỡ app, cài lại, cho phép quyền ảnh, bấm `Count` để xem ảnh trong thùng rác có được đếm không.
7. Dọn: `Delete` đến khi `Count` báo 0. Ảnh đang trong thùng rác mà không được đếm thì xoá bằng app thư viện.

## Kết quả thao tác (#9)

| Mục | Emulator Google `sdk_gphone16k_x86_64`, Android 17 (API 37) | Xiaomi 13T `2306EPN60G`, Android 16 (API 36) | Hãng 2 |
|---|---|---|---|
| Hộp thoại trash | "Allow KeepSift to move N photos to trash?", Deny / Allow | chưa thử | chưa thử |
| Hộp thoại restore | "Allow KeepSift to move N photos out of trash?" | chưa thử | chưa thử |
| Hộp thoại delete | "Allow KeepSift to delete N photos?" | chưa thử | chưa thử |
| Đồng ý | `RESULT_OK` | `RESULT_OK` (trash) | chưa thử |
| Từ chối | `RESULT_CANCELED`, số mục thường không đổi | chưa thử | chưa thử |
| Nút Back | Hộp thoại không đóng (mới thử một lần, với trash) | chưa thử | chưa thử |
| Trash / restore | 3, 500, 2000: được | Trash 3: được; restore chưa thử | chưa thử |
| Delete | 3, 2000, 1: được (chưa thử 500) | chưa thử | chưa thử |
| Lô 2001 | `createTrashRequest` và `createDeleteRequest` ném `IllegalArgumentException: URI list restricted to 2000 per request` | chưa thử | chưa thử |
| Thùng rác khi không có quyền ảnh | Thấy ảnh app đã chuyển vào, và restore được (xem phần #10) | Thấy ảnh app đã chuyển vào (xem phần #10) | chưa thử |

Thời gian `after Nms` trong log gồm cả lúc người bấm, không phải thời gian hệ thống xử lý.

Chưa thử ở đâu: Android 11, restore lô 2001, delete lô 500. Thao tác trên video và trên ảnh do app khác tạo: xem phần #53.

## Liệt kê thùng rác (#10)

Thêm vào các bước trên:

- Chụp hai ảnh mới chỉ để thử (không dùng ảnh thật cần giữ, không dùng ảnh `probe_*` vì chủ sở hữu vẫn là app). Tắt sao lưu đám mây trước, vì xoá trong Google Photos có thể xoá cả bản trên đám mây.
- Chuyển một ảnh vào thùng rác bằng Google Photos và ảnh kia bằng app thư viện của hãng. Ghi lại giờ chuyển và dung lượng để đối chiếu với `id`, `size` trong log (tên tệp bị ẩn).
- Bấm `List trash` khi chưa cho quyền ảnh, rồi cho quyền ảnh và video (Cài đặt > Ứng dụng > KeepSift > Quyền) và bấm lại. Giờ trong `expires` là UTC. Thử cả "Cho phép một phần" (Android 14 trở lên).

| Mục trong thùng rác | Emulator Android 17 | Xiaomi 13T `2306EPN60G`, Android 16 (API 36) | Hãng 2 |
|---|---|---|---|
| App chuyển vào, không có quyền | Thấy; chủ sở hữu là app | Thấy; chủ sở hữu là app | chưa thử |
| App khác chuyển vào, không có quyền | Không thấy | Không thấy | chưa thử |
| App khác chuyển vào, có quyền ảnh và video | Thấy; chủ sở hữu `com.android.shell` | Thấy cả 113 mục (475 MB) | chưa thử |
| App chuyển vào trước khi gỡ cài đặt | Có quyền thì thấy, `OWNER_PACKAGE_NAME` = null | Có quyền thì thấy, `OWNER_PACKAGE_NAME` = null | chưa thử |
| Google Photos chuyển vào | chưa thử | Thấy khi có quyền | chưa thử |
| Thư viện của hãng chuyển vào | chưa thử | Thấy khi có quyền (Thư viện Xiaomi dùng thùng rác hệ thống) | chưa thử |
| Video | chưa thử | Thấy (`video/mp4`) | chưa thử |
| `DATE_EXPIRES` | Đọc được, 30 ngày sau lúc chuyển vào | Đọc được, 30 ngày sau lúc chuyển vào; mục quá hạn đã bị hệ thống xoá khi đọc lại 2 ngày sau | chưa thử |
| `RELATIVE_PATH` | Đổi thành `.trash-storage/<đường dẫn cũ>` | Không đổi | chưa thử |
| Quyền một phần | chưa thử | chưa thử | chưa thử |
| `DISPLAY_NAME` có tiền tố `.trashed-` (S10 bỏ đi) | chưa thử | S10 hiện tên gốc; chưa biết cột có tiền tố hay không | chưa thử |
| `loadThumbnail` cho ảnh trong thùng rác | Được (PNG do shell tạo, #53) | Được (PNG do shell tạo, qua S10, #48) | chưa thử |
| `loadThumbnail` cho video trong thùng rác | Được với video thật (3,3 giây, 965 kB, quay bằng `screenrecord` lúc màn hình đang cuộn), cả qua S10 lẫn `content read .../video/media/<id>/thumbnail`. Video quay màn hình tĩnh có `duration=0` thì không ra ảnh kể cả khi chưa vào thùng rác: MediaStore ném `NullPointerException` trong `ThumbnailUtils.createVideoThumbnail`; S10 hiện biểu tượng (#53) | Được (video `screenrecord` 3 giây, 1,5 MB, qua S10, #48) | chưa thử |

"App khác" trên emulator là `adb shell` (đặt `is_trashed=1` cho ảnh do shell tạo). Trên Xiaomi là Google Photos và Thư viện Xiaomi thật: ảnh A (1 806 839 byte) chuyển bằng Google Photos và ảnh B (1 786 395 byte) bằng Thư viện, nhận ra bằng `size` và giờ trong `expires`. Cả hai mang `OWNER_PACKAGE_NAME` = `com.android.camera`: cột này là app tạo tệp, không phải app đã chuyển vào thùng rác, nên không biết được mục nào do app nào chuyển. Chưa thử: quyền một phần, âm thanh, thẻ nhớ.

Lọc mục trong thùng rác theo thư mục cũ bằng `RELATIVE_PATH` sẽ bỏ sót trên Android 17, vì đường dẫn đã đổi.

## Khôi phục và xoá từ S10 (#53)

Thử trên màn S10 thật của bản debug, không qua `TrashProbeActivity`. Emulator `Pixel_10_Pro`, Android 17 (API 37), ngày 2026-12-07.

Cách tạo mục thử, đều do `adb shell` tạo nên chủ sở hữu là `com.android.shell`, tức "app khác":

```
adb shell screenrecord --time-limit 2 /sdcard/Movies/ks_other_a.mp4
adb shell screencap -p /sdcard/Pictures/ks_other_a.png
adb shell content query --uri content://media/external_primary/file --projection _id:_display_name:media_type:owner_package_name --where "_display_name LIKE 'ks_other%'"
adb shell content update --uri content://media/external_primary/video/media/<id> --bind is_trashed:i:1
adb shell content update --uri content://media/external_primary/images/media/<id> --bind is_trashed:i:1
```

Trên Git Bash đặt `MSYS_NO_PATHCONV=1` trước, nếu không `/sdcard/...` bị đổi thành đường dẫn Windows. Cấp quyền bằng `adb shell pm grant com.xocami.keepsift android.permission.READ_MEDIA_IMAGES` và `READ_MEDIA_VIDEO`. Đọc `cleanup_log` bằng cách chép `no_backup/keepsift.db` (cùng `-wal`, `-shm`) ra qua `adb exec-out run-as com.xocami.keepsift cat`.

Hai video (29 053 byte mỗi cái) và hai ảnh PNG (1 761 785 byte mỗi cái) trong thùng rác; mỗi thao tác chọn một video và một ảnh.

| Mục | Emulator `Pixel_10_Pro`, Android 17 (API 37) | Xiaomi 13T, Android 16 | Android 11 |
|---|---|---|---|
| Hộp thoại khôi phục, video lẫn ảnh | "Allow KeepSift to move 2 items out of trash?", Deny / Allow | "Cho phép KeepSift chuyển 2 mục ra khỏi thùng rác?", Từ chối / Cho phép | chưa thử |
| Hộp thoại xoá, video lẫn ảnh | "Allow KeepSift to delete 2 items?", Deny / Allow | Mới thử một ảnh: "Cho phép KeepSift xoá ảnh này?", Từ chối / Cho phép | chưa thử |
| Từ chối | Không đổi gì, lựa chọn giữ nguyên, không có `SnackBar` | Như emulator (khôi phục) | chưa thử |
| Khôi phục, đồng ý | Cả hai ra khỏi thùng rác (`is_trashed=0`); danh sách và tổng cập nhật; `SnackBar` "Restored 2 items" | Như emulator; `SnackBar` "Đã khôi phục 2 mục" | chưa thử |
| `media_index` sau khôi phục | Có cả hai, loại `VIDEO` và `IMAGE` | chưa thử | chưa thử |
| `cleanup_log` sau khôi phục | `RESTORE`, 2 mục, 1 790 838 byte (đúng tổng `SIZE`) | S11: "Đã khôi phục 2 mục", 1,5 MB (18 935 + 1 499 591 byte) | chưa thử |
| Xoá vĩnh viễn, đồng ý | Cả hai mất; S10 về trạng thái rỗng; `SnackBar` "Deleted 2 items permanently · freed 1.8 MB" | Một ảnh 23 068 489 byte mất; `SnackBar` "Đã xoá vĩnh viễn 1 mục · giải phóng 23,1 MB" | chưa thử |
| `cleanup_log` sau xoá | `DELETE_PERMANENTLY`, 2 mục, 1 790 838 byte, dù hai mục chưa từng nằm trong `media_index` | S11: "Đã xoá vĩnh viễn 1 mục", giải phóng 23,1 MB | chưa thử |

Xiaomi 13T (`2306EPN60G`, Android 16), ngày 2026-12-08 (#48): mục thử là một ảnh `screencap` và một video `screenrecord` do `adb shell` tạo, đưa vào thùng rác bằng `content update ... is_trashed:i:1` như trên; ảnh xoá là PNG 23 MB đẩy bằng `adb push`, chuyển vào thùng rác từ S07 rồi xoá ở S10. `media_index` không đọc trên máy này.

Chưa thử: lô trên 2000 mục từ S10, kết quả một phần, quyền một phần, mục do Google Photos hay thư viện của hãng chuyển vào, xoá video từ S10 trên máy thật, và Android 11.

## Cách xử lý đề xuất

- **Giới hạn lô:** chia lựa chọn thành các lô tối đa 2000 URI, mỗi lô một hộp thoại.
- **Người dùng huỷ:** giữ nguyên lựa chọn, không ghi `cleanup_log`, không báo lỗi. Nếu huỷ ở lô sau thì dừng, và chỉ ghi các lô đã đồng ý.

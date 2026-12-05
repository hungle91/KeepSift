# Thử thùng rác và xoá vĩnh viễn trên máy thật (#9, #10)

Công cụ `TrashProbeActivity` chỉ có trong bản debug. Nó chỉ tác động lên ảnh tên `probe_*` trong `Pictures/SpaceSenseTrashTest/`. Riêng nút `List trash` đọc toàn bộ thùng rác hệ thống (chỉ đọc), và chỉ ghi tên tệp của ảnh `probe_*`; log vẫn chứa đường dẫn thư mục và app sở hữu, nên xem lại trước khi gửi.

## Cách chạy

```
flutter build apk --debug
adb install -r build/app/outputs/flutter-apk/app-debug.apk
adb shell am start -n com.xocami.spacesense/.TrashProbeActivity
adb logcat -s TrashProbe
```

Công cụ không có biểu tượng trên màn hình chính (để `flutter run` vẫn mở app), nên cần `adb`. Log cũng nằm ở `Android/data/com.xocami.spacesense/files/trash_probe.log`.

Mỗi máy làm đủ các bước sau, và chụp màn hình hộp thoại:

1. Trả lời "Không cho phép" ở hộp thoại quyền ảnh.
2. Lô nhỏ (3): `Seed`, rồi `Trash`, `Restore`, `Delete`. Mỗi thao tác thử cả từ chối và đồng ý.
3. Với hộp thoại đang mở, thử nút Back, vuốt Back và chạm ra ngoài.
4. Lô lớn: `Seed` 2001, rồi thử 500, 2000 và 2001 cho cả ba thao tác.
5. Mở app thư viện của hãng và Google Photos, xem thùng rác có hiện ảnh `probe_*` không.
6. Lấy file log về (gỡ app sẽ mất log). Gỡ app, cài lại, cho phép quyền ảnh, bấm `Count` để xem ảnh trong thùng rác có được đếm không.
7. Dọn: `Delete` đến khi `Count` báo 0. Ảnh đang trong thùng rác mà không được đếm thì xoá bằng app thư viện.

## Kết quả thao tác (#9)

| Mục | Emulator Google `sdk_gphone16k_x86_64`, Android 17 (API 37) | Hãng 1 | Hãng 2 |
|---|---|---|---|
| Hộp thoại trash | "Allow SpaceSense to move N photos to trash?", Deny / Allow | chưa thử | chưa thử |
| Hộp thoại restore | "Allow SpaceSense to move N photos out of trash?" | chưa thử | chưa thử |
| Hộp thoại delete | "Allow SpaceSense to delete N photos?" | chưa thử | chưa thử |
| Đồng ý | `RESULT_OK` | chưa thử | chưa thử |
| Từ chối | `RESULT_CANCELED`, số mục thường không đổi | chưa thử | chưa thử |
| Nút Back | Hộp thoại không đóng (mới thử một lần, với trash) | chưa thử | chưa thử |
| Trash / restore | 3, 500, 2000: được | chưa thử | chưa thử |
| Delete | 3, 2000, 1: được (chưa thử 500) | chưa thử | chưa thử |
| Lô 2001 | `createTrashRequest` và `createDeleteRequest` ném `IllegalArgumentException: URI list restricted to 2000 per request` | chưa thử | chưa thử |
| Thùng rác khi không có quyền ảnh | Thấy ảnh app đã chuyển vào, và restore được (xem phần #10) | chưa thử | chưa thử |

Thời gian `after Nms` trong log gồm cả lúc người bấm, không phải thời gian hệ thống xử lý.

Chưa thử ở đâu: Android 11, restore lô 2001, delete lô 500, thùng rác của app thư viện, thao tác trên ảnh do app khác tạo.

## Liệt kê thùng rác (#10)

Thêm vào các bước trên:

- Chụp hai ảnh mới chỉ để thử (không dùng ảnh thật cần giữ, không dùng ảnh `probe_*` vì chủ sở hữu vẫn là app). Tắt sao lưu đám mây trước, vì xoá trong Google Photos có thể xoá cả bản trên đám mây.
- Chuyển một ảnh vào thùng rác bằng Google Photos và ảnh kia bằng app thư viện của hãng. Ghi lại giờ chuyển và dung lượng để đối chiếu với `id`, `size` trong log (tên tệp bị ẩn).
- Bấm `List trash` khi chưa cho quyền ảnh, rồi cho quyền ảnh và video (Cài đặt > Ứng dụng > SpaceSense > Quyền) và bấm lại. Giờ trong `expires` là UTC. Thử cả "Cho phép một phần" (Android 14 trở lên).

| Mục trong thùng rác | Emulator Android 17 | Hãng 1 | Hãng 2 |
|---|---|---|---|
| App chuyển vào, không có quyền | Thấy; chủ sở hữu là app | chưa thử | chưa thử |
| App khác chuyển vào, không có quyền | Không thấy | chưa thử | chưa thử |
| App khác chuyển vào, có quyền ảnh và video | Thấy; chủ sở hữu `com.android.shell` | chưa thử | chưa thử |
| App chuyển vào trước khi gỡ cài đặt | Có quyền thì thấy, `OWNER_PACKAGE_NAME` = null | chưa thử | chưa thử |
| Google Photos chuyển vào | chưa thử | chưa thử | chưa thử |
| Thư viện của hãng chuyển vào | chưa thử | chưa thử | chưa thử |
| `DATE_EXPIRES` | Đọc được, 30 ngày sau lúc chuyển vào | chưa thử | chưa thử |
| `RELATIVE_PATH` | Đổi thành `.trash-storage/<đường dẫn cũ>` | chưa thử | chưa thử |

"App khác" ở đây là `adb shell` (đặt `is_trashed=1` cho ảnh do shell tạo), chỉ thay tạm cho Google Photos và Thư viện hãng. Chưa thử: quyền một phần, video, âm thanh, thẻ nhớ.

Lọc mục trong thùng rác theo thư mục cũ bằng `RELATIVE_PATH` sẽ bỏ sót, vì đường dẫn đã đổi.

## Cách xử lý đề xuất

- **Giới hạn lô:** chia lựa chọn thành các lô tối đa 2000 URI, mỗi lô một hộp thoại.
- **Người dùng huỷ:** giữ nguyên lựa chọn, không ghi `cleanup_log`, không báo lỗi. Nếu huỷ ở lô sau thì dừng, và chỉ ghi các lô đã đồng ý.

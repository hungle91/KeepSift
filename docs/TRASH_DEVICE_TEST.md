# Thử thùng rác và xoá vĩnh viễn trên máy thật (#9)

Công cụ `TrashProbeActivity` chỉ có trong bản debug. Nó chỉ liệt kê và tác động lên ảnh tên `probe_*` trong `Pictures/SpaceSenseTrashTest/`.

## Cách chạy

```
flutter build apk --debug
adb install -r build/app/outputs/flutter-apk/app-debug.apk
adb shell am start -n com.xocamistudio.spacesense/.TrashProbeActivity
adb logcat -s TrashProbe
```

Công cụ không có biểu tượng trên màn hình chính (để `flutter run` vẫn mở app), nên cần `adb`. Log cũng nằm ở `Android/data/com.xocamistudio.spacesense/files/trash_probe.log`.

Mỗi máy làm đủ các bước sau, và chụp màn hình hộp thoại:

1. Trả lời "Không cho phép" ở hộp thoại quyền ảnh.
2. Lô nhỏ (3): `Seed`, rồi `Trash`, `Restore`, `Delete`. Mỗi thao tác thử cả từ chối và đồng ý.
3. Với hộp thoại đang mở, thử nút Back, vuốt Back và chạm ra ngoài.
4. Lô lớn: `Seed` 2001, rồi thử 500, 2000 và 2001 cho cả ba thao tác. Khi không có quyền ảnh, `Restore` chỉ biết lô trash gần nhất.
5. Mở app thư viện của hãng và Google Photos, xem thùng rác có hiện ảnh `probe_*` không.
6. Lấy file log về (gỡ app sẽ mất log). Gỡ app, cài lại, cho phép quyền ảnh, bấm `Count` để xem ảnh trong thùng rác có được đếm không.
7. Dọn: `Delete` đến khi `Count` báo 0. Ảnh đang trong thùng rác mà không được đếm thì xoá bằng app thư viện.

## Kết quả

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
| Thùng rác khi không có quyền ảnh | Truy vấn `MATCH_INCLUDE` không trả về ảnh app vừa chuyển vào; restore bằng URI đã nhớ vẫn được | chưa thử | chưa thử |

Thời gian `after Nms` trong log gồm cả lúc người bấm, không phải thời gian hệ thống xử lý.

Chưa thử ở đâu: Android 11, restore lô 2001, delete lô 500, thùng rác của app thư viện, trường hợp có quyền ảnh (bước 5, 6), ảnh do app khác tạo.

## Cách xử lý đề xuất

- **Giới hạn lô:** chia lựa chọn thành các lô tối đa 2000 URI, mỗi lô một hộp thoại.
- **Người dùng huỷ:** giữ nguyên lựa chọn, không ghi `cleanup_log`, không báo lỗi. Nếu huỷ ở lô sau thì dừng, và chỉ ghi các lô đã đồng ý.

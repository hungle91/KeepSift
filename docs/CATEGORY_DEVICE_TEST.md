# Kiểm tra S07 trên MediaStore thật

Truy vấn của `categoryPage` (`core/index/MediaItems.kt`) không có unit test: `ContentResolver` thật chỉ có trên máy. Phần thuần là việc dựng điều kiện con trỏ (`core/index/CategoryKeyset.kt`, `CategoryKeysetTest`) đã có test. Tài liệu này ghi cách kiểm bằng tay và kết quả đã thấy.

## Cách chạy

1. `flutter build apk --debug`, rồi `adb install -r build/app/outputs/flutter-apk/app-debug.apk`.
2. Cấp quyền ảnh và video: `adb shell pm grant com.xocami.keepsift android.permission.READ_MEDIA_IMAGES` và `...READ_MEDIA_VIDEO`.
3. Mở app, chạm hàng Ảnh hoặc Video trên S02.

## Kết quả

| Máy | Thấy gì | Việc chưa kiểm |
|---|---|---|
| Emulator API 35, 10 ảnh PNG 1,4 MB, không có video | Máy chạy tiếng Anh. Tiêu đề "Photos · 13.7 MB" khớp hàng Photos trên S02. Có ảnh nhỏ, tên tệp, dung lượng, ngày. Chạm ô chọn hiện `WhatIfBar` với số mục, 1,4 MB và hai nút dọn (lúc đó chuỗi còn ghi "photo", đã đổi thành "item" sau lần chạy này). Chạm hàng mở S06 với ảnh đó. Chưa bấm nút dọn. | Video và trình phát hệ thống; trang thứ hai (cần hơn 100 mục); quyền giới hạn; thiết bị thật. |

Chưa kiểm: thứ tự khi nhiều mục cùng dung lượng ở ranh giới hai trang (con trỏ `(size, id)` chặn việc bỏ sót, nhưng chỉ unit test dựng điều kiện chứng minh điều đó, chưa thấy trên máy).

# Kiểm tra S07 trên MediaStore thật

Truy vấn của `categoryPage` (`core/index/MediaItems.kt`) không có unit test: `ContentResolver` thật chỉ có trên máy. Phần thuần là việc dựng điều kiện con trỏ (`core/index/CategoryKeyset.kt`, `CategoryKeysetTest`) đã có test. Tài liệu này ghi cách kiểm bằng tay và kết quả đã thấy.

## Cách chạy

1. `flutter build apk --debug`, rồi `adb install -r build/app/outputs/flutter-apk/app-debug.apk`.
2. Cấp quyền ảnh và video: `adb shell pm grant com.xocami.keepsift android.permission.READ_MEDIA_IMAGES` và `...READ_MEDIA_VIDEO`.
3. Mở app, chạm hàng Ảnh hoặc Video trên S02.

## Kết quả

| Máy | Thấy gì | Việc chưa kiểm |
|---|---|---|
| Emulator API 35, 10 ảnh PNG 1,4 MB, không có video | Máy chạy tiếng Anh. Tiêu đề "Photos · 13.7 MB" khớp hàng Photos trên S02. Có ảnh nhỏ, tên tệp, dung lượng, ngày. Chạm ô chọn hiện `WhatIfBar` với số mục, 1,4 MB và hai nút dọn (lúc đó chuỗi còn ghi "photo", đã đổi thành "item" sau lần chạy này). Chạm hàng mở S06 với ảnh đó. Chưa bấm nút dọn. | Xem dòng dưới. |
| Xiaomi 13T (2306EPN60G), Android 16, màn 120 Hz, tiếng Việt, build debug; 1,8 GB ảnh, 17,2 GB video, 202 tệp video đọc được bằng `find` | Tiêu đề "Video · 17,2 GB" khớp hàng Video trên S02. Danh sách giảm dần từ 804,3 MB xuống vài MB, ảnh nhỏ của video hiện đủ, tên dài xuống 2 dòng rồi cắt `…`. 30 lần vuốt liền qua hết trang đầu (100 mục) mà không có khoảng trống hay lỗi; vuốt ngược lên rồi xuống lại cũng vậy. `logcat` trong lúc cuộn không có `Skipped N frames`, `FATAL` hay lỗi `flutter`. Chọn 2 hàng hiện `WhatIfBar` "Đã chọn 2 mục · 78,1 MB", dòng "vẫn chiếm chỗ", nút "Xoá vĩnh viễn" (chữ đỏ) và nút "Chuyển vào thùng rác" (filled), đúng thứ tự mockup. Chạm hàng video mở hộp chọn ứng dụng của hệ thống ("Mở bằng"). Chạm hàng ảnh mở S06 với ảnh đó. | Quyền giới hạn; ranh giới trang với nhiều mục cùng dung lượng; bấm nút dọn; chọn một ứng dụng trong hộp "Mở bằng" để xem video chạy. |

Cách kiểm độ mượt: `dumpsys gfxinfo` không thấy khung hình của Flutter (báo 0 khung) và `dumpsys SurfaceFlinger --latency` không trả số liệu trên máy này, nên chưa có số khung giật. Bằng chứng chỉ là cuộn liên tục không lỗi và không có `Skipped frames`, trên build debug (chậm hơn bản phát hành).

Chưa kiểm: thứ tự khi nhiều mục cùng dung lượng ở ranh giới hai trang (con trỏ `(size, id)` chặn việc bỏ sót, nhưng chỉ unit test dựng điều kiện chứng minh điều đó, chưa thấy trên máy).

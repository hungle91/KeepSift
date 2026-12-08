# Đo `loadThumbnail` (#11)

Công cụ `ThumbProbeActivity` chỉ có trong bản debug. Nó tạo ảnh `probe_*` 4000×3000 trong `Pictures/KeepSiftThumbTest/`, gọi `loadThumbnail(uri, Size(256, 256))` cho từng ảnh, rồi xoá được ảnh đã tạo.

## Cách chạy

```
flutter build apk --debug
adb install -r build/app/outputs/flutter-apk/app-debug.apk
adb logcat -s ThumbProbe
```

Ở cửa sổ khác, chạy lần lượt từng lệnh và đợi dòng `done` hoặc `result`. Máy cần trống khoảng 1,5 GB. Thay `3` bằng số lõi − 1 của máy (`adb shell nproc`). Mỗi lượt `load` phải chạy trên đủ 1.000 ảnh vừa `seed`; nếu `seed` dở dang thì `clean` rồi làm lại.

```
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run seed --ei n 1000
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run load --ei threads 1
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run load --ei threads 1
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run clean
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run seed --ei n 1000
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run load --ei threads 3
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run load --ei threads 3
adb shell am start -S -n com.xocami.keepsift/.ThumbProbeActivity --es run clean
```

Lần `load` đầu sau `seed` là **lạnh** (hệ thống phải tạo thumbnail); chạy `load` lần nữa là **ấm** (đã có sẵn). Bộ nhớ MediaProvider lấy bằng lệnh dưới, trước và sau mỗi lượt (tên gói trên máy hãng có thể khác):

```
adb shell dumpsys meminfo com.google.android.providers.media.module
```

Chạy `clean` trước khi gỡ app, vì gỡ rồi thì công cụ không còn xoá được ảnh đó mà không hỏi.

## Kết quả

Emulator `Pixel_10_Pro` (`sdk_gphone16k_x86_64`, API 37, 4 lõi, 4 GB RAM) trên máy tính, ngày 2026-12-05, 1.000 ảnh JPEG trung bình 1.194 KB, mỗi cấu hình đo một lần. **Chưa đo trên máy tầm trung** (không có máy).

| Lượt | Luồng | Tổng | Mỗi ảnh (tổng / 1000) | Một lần gọi: trung bình / P50 / P95 | Lỗi |
|---|---|---|---|---|---|
| Lạnh | 1 | 62,3 s | 62,3 ms | 61,9 / 49,2 / 133,4 ms | 0 |
| Ấm | 1 | 12,0 s | 12,0 ms | 11,6 / 10,8 / 17,0 ms | 0 |
| Lạnh | 3 | 26,6 s | 26,6 ms | 78,9 / 72,1 / 125,0 ms | 0 |
| Ấm | 3 | 6,2 s | 6,2 ms | 17,5 / 15,7 / 32,8 ms | 0 |

- **Bộ nhớ app:** PSS 33–47 MB trong cả bốn lượt, không tăng theo số ảnh (đo mỗi 100 ảnh).
- **Bộ nhớ MediaProvider** (tiến trình tạo thumbnail): chỉ lấy trước và sau mỗi lượt, 37–54 MB; chưa lấy đỉnh trong lúc chạy.
- **Kích thước trả về:** yêu cầu 256×256 cho ảnh 4000×3000 nhận được 333×250.
- **Máy thật Xiaomi 2306EPN60G, Android 16 (2026-12-08):** `loadThumbnail` trả 192×144 (ảnh dọc 144×192) cho ảnh máy ảnh 4096×3072, dù yêu cầu 256, 768 hay 2048. Vì vậy `MediaItems.thumbnail` giải mã ảnh gốc bằng `ImageDecoder` khi thumbnail hệ thống nhỏ hơn nửa cỡ yêu cầu (S05, S06); ảnh 256 px trong danh sách vẫn dùng thumbnail hệ thống. Chưa đo thời gian trên máy này.

## Giới hạn

- Ảnh tạo ra không có thumbnail EXIF nhúng sẵn, định dạng chỉ là JPEG. Ảnh máy ảnh thật, HEIC và ảnh trên thẻ nhớ có thể cho số khác.
- Tốc độ emulator phụ thuộc máy tính, không đại diện cho điện thoại.
- Chưa đo pin, nhiệt, và chưa tính thời gian dHash.
- Lần gọi lỗi vẫn được tính vào thời gian (các lượt trên không có lỗi).
- "Lạnh" là chưa có thumbnail; tệp gốc vừa ghi xong có thể vẫn nằm trong bộ đệm của hệ điều hành.

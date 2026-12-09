# KeepSift – Bảng tính năng

Ngày: 2026-12-04. Trạng thái: bước 1 **đã duyệt**. Ánh xạ màn hình ở mục 5 (bước 2), kết quả đối chiếu ở mục 6 (bước 5, đã bổ sung chỗ thiếu, **đã duyệt**).

Nguồn: **SD** = [SYSTEM_DESIGN.md](../SYSTEM_DESIGN.md), **BC** = [APK_FEATURE_ANALYSIS.md](../APK_FEATURE_ANALYSIS.md).
Ưu tiên: **Must / Should / Could** theo BC §13; **GĐ 1.5 / 2 / 4** theo SD §14; **?** = tài liệu chưa nêu hoặc mâu thuẫn. Khi hai tài liệu lệch nhau, cột ưu tiên ghi theo SD.

## 1. Người dùng mục tiêu `[HYP]`

Dùng Android 11 trở lên (SD D2). Thị trường: Mỹ, Anh, Canada, Úc, châu Âu và Việt Nam (SD §16.7). Chưa có dữ liệu người dùng thật (BC §8).

| Nhóm | Tình huống | Cần | Lo ngại |
|---|---|---|---|
| Máy báo đầy | Không cài hay chụp thêm được | Biết cái gì chiếm chỗ, lấy lại GB nhanh | Xoá nhầm |
| Chụp nhiều | Ảnh chụp liên tiếp, ảnh trùng, ảnh màn hình; dọn theo đợt | So sánh nhanh, giữ bản tốt nhất | Duyệt từng ảnh quá lâu |
| Không tin app "cleaner" | Đã gặp app đầy quảng cáo, quyền rộng | Minh bạch, ít quyền, mua một lần | Ảnh bị gửi đi |

## 2. Bảng tính năng

### Onboarding và quyền

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F01 | Onboarding 1 màn: vì sao cần quyền, ảnh không rời máy | Must | Free | SD §7.1, BC §13 |
| F02 | Xin quyền ảnh và video kèm giải thích | Must | Free | SD §9 |
| F03 | Chế độ truy cập một phần, nút "Cho phép tất cả" | Must | Free | SD §7.1 |
| F04 | Đồng ý quảng cáo (UMP, EU/UK) | Should | Free | SD §7.1, §8 |
| F05 | Xin quyền âm thanh chỉ khi mở danh mục âm thanh | Must | Free | SD §5.1 |
| F06 | Xin quyền thông báo khi bật quy tắc tự dọn | GĐ 2 | Pro | SD §9 |
| F07 | Cấp `MANAGE_MEDIA` (tuỳ chọn) để dọn không hộp thoại `[HYP]` | GĐ 2 | Pro | SD §5.6 |

### Home

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F10 | Tổng dung lượng và còn trống | Must | Free | SD §5.2 |
| F11 | Phân loại: ảnh, video, âm thanh, khác | Must | Free | SD §5.2, BC §13 |
| F12 | Thẻ gợi ý từ kết quả quét thật | Must | Free | SD §7.2 |
| F13 | Thẻ "Thùng rác đang giữ Y GB" | Must | Free | SD §7.5 |

### Quét

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F20 | Quét với tiến trình thật theo giai đoạn, huỷ được | Must | Free | SD §4, §5.3 |
| F21 | Tiếp tục quét khi app ra nền (foreground service) | Must | Free | SD §10 |
| F22 | Quét lại tăng dần | Must | Free | SD §5.1, D4 |
| F23 | Báo số mục bị bỏ qua do lỗi | Must | Free | SD §10 |
| F24 | Ảnh trùng 100% | Must | Free | SD §5.3 |
| F25 | Ảnh chụp liên tiếp (tương tự trong cửa sổ thời gian) | Must | Free | SD §5.3, §14 |
| F26 | Ảnh tương tự trên toàn thư viện | GĐ 1.5 | Pro | SD §5.3, §8 |
| F27 | Tuỳ chỉnh độ nhạy | GĐ 1.5 | Pro | SD §8 |

### Kết quả và What-if

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F30 | Danh sách nhóm, sắp theo dung lượng lấy lại được | Must | Free | SD §7.3 |
| F31 | Ảnh đề xuất giữ kèm lý do | Must | Free | SD §5.3, BC §12 |
| F32 | Chọn phần còn lại bằng một chạm, đổi ảnh giữ | Must | Free | SD §7.3 |
| F33 | Xem trước và so sánh cạnh nhau | Must | Free | SD §7.3 |
| F34 | Thanh What-if: số ảnh, dung lượng, giải phóng ngay và chờ trong thùng rác | Must | Free | SD §7.4, §7.5 |

### Xoá và thùng rác

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F40 | Chuyển vào thùng rác (hộp thoại hệ thống) | Must | Free | SD §5.4, §7.5 |
| F41 | Xoá vĩnh viễn, giải phóng ngay | Must | Free | SD §7.5 |
| F42 | Màn kết quả sau dọn | Must | Free | BC §15 |
| F43 | Danh sách thùng rác | Must | Free | SD §5.4 |
| F44 | Khôi phục | Must | Free | SD §5.4 |
| F45 | Xoá hẳn từ thùng rác | Must | Free | SD §7.5 |
| F46 | Lịch sử dọn và tổng đã giải phóng | ? | Free | SD §6 |

### Kiếm tiền

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F50 | Paywall so sánh Free/Pro | Should | – | SD §7.6 |
| F51 | Mua `pro_lifetime` | Should | Pro | SD D7 |
| F52 | Khôi phục giao dịch mua | Should | Pro | SD §7.6 |
| F53 | Banner ở màn kết quả | Should | Free | SD §8 |
| F54 | Interstitial tối đa 1 lần mỗi phiên, sau khi dọn xong | Should | Free | SD §8 |
| F55 | Bỏ quảng cáo | Should | Pro | SD §8 |

### Công cụ Pro

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F60 | Nén ảnh: chọn ảnh, mức nén, ước tính tiết kiệm | GĐ 1.5 | Pro | SD §5.5 |
| F61 | Giữ EXIF, ghi vào album mới, xác nhận rồi mới bỏ ảnh gốc vào thùng rác | GĐ 1.5 | Pro | SD §5.5 |
| F62 | Quy tắc tự dọn ảnh màn hình cũ hơn N ngày; tần suất ngày/tuần/tháng | GĐ 2 | Pro | SD §5.6 |
| F63 | Thông báo kết quả quy tắc, có hoàn tác hoặc xác nhận | GĐ 2 | Pro | SD §5.6 |
| F64 | Đánh dấu ảnh đã nén để không nén lại (thêm ở bước 5) | GĐ 1.5 | Pro | SD §2, BC phụ lục A11 |

### Cài đặt

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F70 | Chọn ngôn ngữ: theo hệ thống hoặc 1 trong 20 | Must | Free | SD §16.2 |
| F71 | RTL và cỡ chữ lớn | Must | Free | SD §16.5 |
| F72 | Báo lỗi bản dịch | Must | Free | SD §16.7 |
| F73 | Sáng/tối theo hệ thống | Must | Free | BC §12 |
| F74 | Chính sách quyền riêng tư, đổi lựa chọn đồng ý | Must | Free | SD §9, §16.6 |

### Giai đoạn sau

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F80 | Widget | GĐ 2 | Pro (BC §12); SD không nêu | SD §14, BC §12 |
| F81 | Nhắc dọn hàng tháng | GĐ 2 | ? | SD §14 |
| F82 | Treemap theo album/thư mục | GĐ 2 | ? | SD §14 |
| F83 | Video trùng | GĐ 4 | ? | SD §14 |

### Chưa chốt

| Mã | Mô tả | Ưu tiên | Free/Pro | Nguồn |
|---|---|---|---|---|
| F90 | Danh sách file/video lớn | Could, không có trong SD | Free | BC §13 |
| F91 | Danh mục Download | ?, SD thay bằng "Khác" | Free | BC §11, §12 |

### Loại trừ (không thiết kế)

Đăng nhập, cloud, sync, AI, treemap toàn bộ file, cache và app ít dùng, quản lý app, process killer, boost RAM, dọn thông báo, accessibility, đo pin, thông tin thiết bị, social, quét rác hệ thống (SD §1, BC §12).

## 3. Quyết định (duyệt 2026-12-04)

Phạm vi sau quyết định: chỉ Android; thiết kế MVP, GĐ 1.5 và 2; F83 chỉ ghi chú; F91 bỏ. SYSTEM_DESIGN chưa được sửa theo các quyết định này.

| # | Vấn đề | Đã quyết |
|---|---|---|
| Q1 | Yêu cầu thiết kế cả iOS. SD §1 để iOS ngoài phạm vi ("sản phẩm riêng"). Thiết kế hiện tại dựa trên MediaStore, thùng rác Android, `StorageStatsManager`; theo hiểu biết về PhotoKit `[HYP]`, app iOS không xoá vĩnh viễn được ảnh và không quản lý được âm thanh hay file. | Chỉ thiết kế Android (Material 3). |
| Q2 | "Bao phủ 100%" gồm cả GĐ 1.5, 2, 4? Ngoài ra SD §1 xếp nén ảnh và quy tắc tự dọn vào MVP, còn §14 xếp vào GĐ 1.5 và 2. Paywall bản MVP vì vậy chưa rõ được quảng cáo tính năng nào. | Thiết kế MVP, 1.5 và 2, gắn nhãn giai đoạn; GĐ 4 chỉ ghi chú. Theo lộ trình §14. |
| Q3 | Màn chi tiết khi chạm danh mục video, âm thanh, khác chưa được định nghĩa. F90 và F91 chỉ có ở BC. | Một màn danh mục dùng chung, sắp theo dung lượng (gồm F90). Bỏ Download. |
| Q4 | Đã có design system (Material 3, seed indigo, Roboto, chưa có logo), trong khi bước 3 yêu cầu 2–3 hướng phong cách và nhận diện riêng. | Giữ màu, chữ, khoảng cách của design system; 2–3 hướng chỉ khác ở bố cục, hình khối, cách vẽ dung lượng, và cách đặt tên bằng chữ. |
| Q5 | "Giữ 1 bản tốt nhất trong nhóm chụp liên tiếp": BC §12–13 xếp Pro, SD §8 cho nhóm chụp liên tiếp là Free. BC §14 có quảng cáo rewarded mở nén ảnh một lần, SD §8 không có. | Theo SD: chọn giữ 1 là Free; "nâng cao" Pro là toàn thư viện và độ nhạy. Không rewarded. |
| Q6 | Nhóm ảnh tương tự có được chọn sẵn để xoá không? SD §15 nói không tự chọn khi "độ tin cậy thấp" nhưng không định nghĩa độ tin cậy, cầu Pigeon cũng không trả giá trị này. | Chỉ chọn sẵn nhóm trùng 100%. Nhóm tương tự có đề xuất giữ, người dùng tự bấm chọn. |
| Q7 | Thùng rác hiển thị mục do KeepSift chuyển vào, hay mọi mục trong thùng rác hệ thống mà app đọc được (SD §5.4 `[HYP]`)? | Mọi mục đọc được, để con số "đang giữ Y GB" đúng thực tế. Đã xác nhận (#10) trên emulator Android 17 và Xiaomi 13T Android 16: có quyền ảnh và video thì thấy cả mục Google Photos và Thư viện Xiaomi chuyển vào; không có quyền thì chỉ đọc được mục của app, nên con số đó chỉ tính phần đọc được. `OWNER_PACKAGE_NAME` là app tạo tệp, không phải app đã chuyển, nên không lọc được "mục KeepSift chuyển vào" bằng cột này. Chưa thử quyền một phần và hãng thứ hai. |
| Q8 | Analytics và Crashlytics cần consent (SD §9, §13), nhưng chỉ có UMP cho quảng cáo ở EU/UK. | Thêm công tắc trong onboarding và Cài đặt, mặc định tắt. |

## 4. Điểm thiếu sẽ xử lý trong thiết kế (không cần quyết ngay)

- Truy cập một phần hoặc chưa cấp quyền âm thanh làm phần "Khác" phình ra: phải ghi chú ngay trên biểu đồ.
- `startScan` nhận một `ScanMode` mỗi lần: nút Quét chạy Quét chuẩn (`standard`, Free: trùng 100% + chụp liên tiếp); Quét toàn thư viện (`fullLibrary`, Pro, F26: trùng 100% + ảnh tương tự toàn thư viện) mở từ S04.
- Banner và thanh What-if cùng muốn nằm cuối màn kết quả.
- Nút "Tìm ảnh tương tự toàn thư viện" (F26, #89) chỉ có ở S04 trạng thái có kết quả, theo mockup. Người không có nhóm trùng 100% hay chụp liên tiếp (S04 rỗng) và S02 không có lối vào quét toàn thư viện: câu hỏi mở, chưa quyết có thêm nút ở S04 rỗng hay một thẻ ở S02 không.
- Trạng thái "offline" chỉ ảnh hưởng quảng cáo, giá trong paywall và mua hàng; phần quét và xoá chạy bình thường.
- Giao diện mẫu bằng tiếng Việt; ngôn ngữ dự phòng của app vẫn là tiếng Anh (SD §16).
- Phần "Khác" không liệt kê được file (SD §5.2), nên chỉ có lời giải thích (S08), không có danh sách như Q3 đề xuất ban đầu.

## 5. Màn hình ↔ tính năng

Mã màn hình xem [USER_FLOWS.md](USER_FLOWS.md).

| Màn hình | Tính năng |
|---|---|
| S01 Onboarding | F01, F02, F04, F74 |
| S02 Trang chủ | F03, F10, F11, F12, F13 |
| S03 Đang quét, N01 | F20, F21, F22 |
| S04 Kết quả quét | F03, F23, F24, F25, F26, F30, F31, F32, F34, F40, F41, F53 |
| S05 Chi tiết nhóm | F31, F32, F34, F40, F41 |
| S06 So sánh ảnh | F33 |
| S07 Danh mục | F05, F34, F40, F41, F90 |
| S08 Phần "Khác" | F11 |
| S09 Kết quả dọn | F42, F44, F54 |
| S10 Thùng rác | F43, F44, F45 |
| S11 Lịch sử dọn | F46 |
| S12, S13 Nén ảnh, N04 | F60, F61, F64 |
| S14 Tự dọn, N02 | F06, F07, F62, F63 |
| S15 Theo album | F82 |
| S16 Pro | F50, F51, F52, F55 |
| S17 Cài đặt, N03 | F27, F52, F72, F74, F81 |
| S18 Ngôn ngữ | F70 |
| W01 Widget | F80 |
| Mọi màn | F71, F73 |
| Không thiết kế | F83 (GĐ 4), F91 (đã bỏ) |

## 6. Đối chiếu ở bước 5 (2026-12-05)

Cách làm: đọc lại SD và BC, so chữ trong các khung của [prototype](prototype/index.html) với bảng trên và [SCREENS.md](SCREENS.md).

### 6.1 Tổng kết

Trong phạm vi có 51 tính năng (50 mã ban đầu và F64 thêm ở bước này). Cả 51 đã được thiết kế. F83 và F91 không thiết kế theo quyết định ở mục 3.

Không có màn riêng là đúng chủ ý: F22 (quét tăng dần, chạy ngầm), biểu mẫu UMP của F04, interstitial F54, hộp thoại hệ thống của F40, F41, F44, F45.

### 6.2 Chỗ thiếu đã bổ sung

| # | Mã | Đã bổ sung |
|---|---|---|
| G1 | F21, F81 | Xin quyền thông báo ở S03 (tuỳ chọn) và khi bật nhắc hằng tháng ở S17; SD §9 đã sửa |
| G2 | F64 | S12 tách "Chưa nén" và "Đã nén"; SD §6 thêm bảng `compressed` |
| G3 | F26 | Nút ở S04, biến thể quét ở S03, kết quả và trạng thái rỗng |
| G4 | F60, F62, F82 | Thẻ "Công cụ" ở S02 |
| G5 | F03 | Banner quyền giới hạn ở S04, S07 |
| G6 | F32, F33 | Ô "+N" ở S04; "Ảnh trước", "Ảnh sau" ở S06 |
| G7 | F82 | S07 lọc theo album |
| – | Trạng thái | Lỗi ở S05; bộ lọc rỗng và offline ở S04; xoá vĩnh viễn (loading, lỗi một phần) ở S09; thành công ở S10; huỷ nén ở S13 |
| – | Chữ lớn | Sheet cuộn được (S08); thanh hành động thu gọn (C04) |

Giữ nguyên: F82 ghi treemap, thiết kế dùng danh sách có thanh tỉ lệ `[DECISION]`. Ý "vuốt để giữ hoặc xoá" (BC §9, ý tưởng A) không vào SD và không thiết kế.

### 6.3 Yêu cầu thiết kế

Đo bằng Edge headless trên HTML mockup; không thay cho thử trên máy thật.

| Yêu cầu | Kết quả |
|---|---|
| Vùng chạm ≥ 48dp | Đạt trong mockup, trừ `FilterChip` ở S04, S12 cao 32px (khi code giữ vùng chạm 48dp mặc định của Material) và nút trong khung thông báo do hệ thống vẽ |
| Rộng 390 và 320dp, RTL, chữ 200% | Không tràn ngang. RTL mới đo tràn, chưa xem bằng mắt |
| Chữ 200% | Không còn nội dung bị cắt. Ở 320dp thanh đầy đủ vẫn cao quá nửa màn, lúc đó app dùng bản thu gọn (C04) |
| Tương phản chữ (sáng, tối) | Các cặp màu chữ đã tính đều ≥ 4,5:1 |
| Tương phản biểu đồ | Màu video, khác, trống ở chế độ sáng và trống ở chế độ tối dưới 3:1; số liệu có kèm chữ |
| Bàn phím | App không có ô nhập |
| Safe area, tablet, xoay ngang | Chỉ có quy tắc ở DESIGN_SYSTEM.md mục 9, chưa có mockup |
| iOS | Ngoài phạm vi (Q1) |

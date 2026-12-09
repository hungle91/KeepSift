# KeepSift – Design system (bước 3)

Ngày: 2026-12-05. Trạng thái: **đã duyệt**. Hướng đã chọn: **A – Thước dung lượng**. Mockup token và component (sáng, tối) trên [canvas](https://claude.ai/artifact/BFohtYCRoYWHAGd4Yu4hc7).

Tài liệu này mở rộng [DESIGN_TOKENS.md](DESIGN_TOKENS.md). Bảng màu theo role, thang chữ, khoảng cách và bo góc gốc nằm ở đó, không chép lại.

## 1. Nguyên tắc của hướng A

- Thấy máy đầy vì gì trước, hành động sau: số lớn, thanh chia đoạn, danh sách danh mục.
- Thanh chia đoạn chỉ là minh hoạ. Mọi số liệu đều có trong danh sách chữ bên dưới.
- Nội dung xếp một cột. Hàng cao theo nội dung, chịu được chữ dài, cỡ chữ lớn và RTL.
- Tên "KeepSift" viết bằng `title-large`, màu `on-surface`. Chưa có logo.

## 2. Màu

Dùng role của `ColorScheme` (seed `Colors.indigo`), sáng/tối theo hệ thống.

### 2.1 Màu danh mục

Token mới. Trong Flutter đặt ở một `ThemeExtension` `CategoryColors`.

| Token | Sáng | Tối | Nguồn |
|---|---|---|---|
| `category-image` | `#515b92` | `#bac3ff` | `primary` |
| `category-video` | `#e6bad7` | `#e6bad7` | sắc `tertiary` |
| `category-audio` | `#5d3c55` | `#906b85` | sắc `tertiary` (giá trị tối là xấp xỉ) |
| `category-other` | `#c7c5d0` | `#90909a` | `outline-variant` / `outline` |
| `category-free` | `#e9e7ef` | `#34343a` | `surface-container-high` / `highest` |

Chế độ sáng: `category-video`, `category-other` và `category-free` tương phản với nền dưới 3:1 (1,2–1,6). Chấp nhận được vì thanh không mang thông tin riêng: đoạn cách nhau 2dp và mỗi danh mục có nhãn cùng số trong danh sách.

### 2.2 Màu theo ngữ nghĩa

| Ngữ nghĩa | Role |
|---|---|
| Nút chính, mục đang chọn | `primary` / `on-primary` |
| Gợi ý có số liệu thật | `primary-container` / `on-primary-container` |
| Mục điều hướng đang mở, chip lọc đang chọn | `secondary-container` |
| Nhãn "Giữ" trên ảnh | `tertiary-container` / `on-tertiary-container` |
| Xoá vĩnh viễn, lỗi | `error`, `error-container` |
| Thẻ danh sách | `surface-container-low` |
| Thanh What-if, thanh điều hướng | `surface-container` |

Thành công không có màu xanh riêng: dùng biểu tượng `check_circle` màu `primary` kèm chữ.

Tương phản chữ đã tính cho các cặp chính ở cả hai chế độ: thấp nhất 5,55:1 (đạt AA 4,5:1).

## 3. Chữ

Font hệ thống, thang Material 3. Dấu tiếng Việt giữ nguyên line height của thang, không ép nhỏ hơn.

| Dùng cho | Style |
|---|---|
| Số lớn (dung lượng trống, đã giải phóng) | `display-small` |
| Tiêu đề app bar, tên app | `title-large` |
| Tiêu đề thẻ, tiêu đề mục, nút Quét lớn | `title-medium` |
| Tên hàng danh sách | `body-large` |
| Mô tả, lý do, dòng phụ | `body-medium` |
| Nút thường | `label-large` |
| Nhãn điều hướng, nhãn trên ảnh | `label-medium` |

- Không dùng chữ dưới 12sp (`label-small` không dùng).
- Cột số dùng `FontFeature.tabularFigures()`.
- Hỗ trợ cỡ chữ hệ thống tới 200%: không đặt chiều cao cố định; hàng hẹp thì số xuống dòng dưới nhãn.

## 4. Khoảng cách, kích thước, bo góc

| Vị trí | Giá trị |
|---|---|
| Lề màn hình | `space-16` |
| Giữa các khối | `space-16` |
| Giữa các mục lớn | `space-24` |
| Trong thẻ | `space-16`; giữa hai dòng chữ `space-4` |
| Giữa hai vùng chạm | tối thiểu `space-8` |
| Vùng chạm | tối thiểu 48 × 48dp |
| Hàng danh sách | cao tối thiểu 56dp |
| Nút chính cuối màn | cao tối thiểu 56dp, rộng hết lề |
| Thanh chia đoạn | cao 16dp, khe 2dp |

| Thành phần | Bo góc |
|---|---|
| Ô màu chú giải | `radius-xs` |
| Ảnh thu nhỏ, chip | `radius-sm` |
| Thẻ, banner | `radius-md` |
| Bottom sheet, hộp thoại | `radius-xl` |
| Nút, thanh chia đoạn | `radius-full` |

Độ nổi: phân lớp bằng màu `surface-container*`, không đổ bóng tự vẽ.

## 5. Biểu tượng

Material Icons (`Icons.*`), cỡ 24dp. Biểu tượng có hướng phải lật trong RTL. Biểu tượng đứng một mình phải có `tooltip` hoặc nhãn ngữ nghĩa.

| Ý nghĩa | Biểu tượng |
|---|---|
| Trang chủ | `home` |
| Thùng rác | `delete` |
| Cài đặt | `tune` |
| Ảnh, video, âm thanh | `image`, `videocam`, `audiotrack` |
| Phần "Khác" | `info_outlined` |
| Trùng 100%, chụp liên tiếp | `content_copy`, `burst_mode` |
| Khôi phục, xoá vĩnh viễn | `restore_from_trash`, `delete_forever` |
| Lịch sử, nén, tự dọn | `history`, `compress`, `auto_awesome` |
| Pro | `workspace_premium` |
| Thành công, cảnh báo, lỗi, offline | `check_circle`, `warning`, `error`, `cloud_off` |

## 6. Component

### 6.1 Dùng thẳng Material

`NavigationBar`, `NavigationRail`, `AppBar`, `FilledButton`, `OutlinedButton`, `TextButton`, `Card`, `ListTile`, `Checkbox`, `Switch`, `RadioListTile`, `SegmentedButton`, `FilterChip`, `Slider`, `BottomSheet`, `SnackBar`, `MaterialBanner`, `LinearProgressIndicator`, `CircularProgressIndicator`.

Mỗi màn một `FilledButton`.

### 6.2 Component dùng chung (ghép từ Material)

| Mã | Tên | Nội dung | Quy tắc | Màn |
|---|---|---|---|---|
| C01 | `StorageRuler` | Thanh chia đoạn theo danh mục | Một nhãn ngữ nghĩa đọc đủ số; đoạn có số lớn hơn 0 rộng tối thiểu 4dp | S02 |
| C02 | `CategoryRow` | Ô màu, tên, dung lượng, mũi tên | "Khác" dùng `info_outlined` thay mũi tên, mở S08 | S02, S15 |
| C03 | `SuggestionCard` | Tiêu đề có số, một dòng giải thích | Chỉ hiện số thật; biến thể tonal (kết quả quét) và viền (thùng rác) | S02 |
| C04 | `WhatIfBar` | "Đã chọn N ảnh · X MB", dòng "trong thùng rác vẫn chiếm chỗ", nút "Chuyển vào thùng rác · hoàn tác trong 30 ngày" (filled), nút "Xoá vĩnh viễn · giải phóng ngay X MB" (text, `error`) (SD §7.4–7.5) | Cố định cuối màn trên vùng an toàn; nút chính nằm dưới cùng; chữ nút được xuống dòng; ẩn khi chưa chọn gì. Chữ rất lớn: nếu thanh cao quá nửa màn thì thu còn dòng tổng và nút "Dọn N mục", mở bottom sheet cuộn được chứa dòng giải thích và hai nút `[DECISION]`; áp dụng cả thanh hành động của S10. Biến thể thùng rác (S10, `WhatIfBar.inTrash`): "Đã chọn N mục · X MB", không có dòng giải thích, nút chính "Khôi phục", nút thu gọn "Xoá hoặc khôi phục" | S04, S05, S07, S10 |
| C05 | `DupGroupCard` | Lý do, ảnh thu nhỏ, dung lượng lấy lại được, ô chọn | Chỉ nhóm trùng 100% được chọn sẵn | S04 |
| C06 | `MediaThumb` | Ảnh, dấu chọn, nhãn "Giữ", dung lượng | Chọn thể hiện bằng dấu kiểm và viền, không chỉ bằng màu | S04–S07, S10, S12 |
| C07 | `ReasonLine` | Biểu tượng và câu lý do từ `reasonCode` | Chuỗi dựng từ ARB, không nối chuỗi | S04, S05, S09, S11 |
| C08 | `StateView` | Biểu tượng, tiêu đề, một câu, tối đa một nút | Dùng cho rỗng, lỗi, offline, thiếu quyền | Mọi màn |
| C09 | `ScanProgress` | Tên giai đoạn, thanh tiến trình, số đã xử lý, nút Huỷ | Tiến trình thật; không biết tổng thì dùng thanh bất định | S03, S13 |
| C10 | `ResultSummary` | Hai số kèm nhãn: "Đã giải phóng ngay" và "Đang giữ trong thùng rác" (S09); "Ảnh gốc, còn nguyên" và "Bản nén mới" (S13) | Hai số tách riêng; không cộng gộp. Chữ trên 150% thì xếp dọc | S09, S13 |
| C11 | `AdSlot` | Banner quảng cáo có nhãn | Giữ sẵn chiều cao; nằm trong danh sách, xa nút xoá; ẩn với Pro và khi không tải được | S04 |

## 7. Trạng thái

| Trạng thái | Cách thể hiện |
|---|---|
| Loading | Khung xám theo bố cục thật; dưới 1 giây thì không hiện gì. Quét và nén dùng `ScanProgress` |
| Rỗng | `StateView`: nói vì sao rỗng và việc làm tiếp |
| Lỗi | `StateView` cả màn, hoặc `MaterialBanner` khi còn dữ liệu cũ; luôn có "Thử lại" |
| Offline | Chỉ ảnh hưởng mua Pro và quảng cáo. S16 dùng `StateView`; quảng cáo tự ẩn; các màn khác không đổi |
| Thành công | `SnackBar` cho việc nhỏ; màn S09 cho việc dọn |
| Thiếu quyền, quyền giới hạn | `StateView` hoặc `MaterialBanner` kèm nút cấp quyền |

## 8. Chuyển động

Dùng chuyển cảnh mặc định của Material 3. Không thêm trì hoãn hay hiệu ứng "đang dọn". Tắt hiệu ứng khi hệ thống yêu cầu giảm chuyển động.

Khi hệ thống tắt hiệu ứng (`disableAnimations`), Flutter tự chạy mọi `AnimationController` mặc định (chuyển màn, chỉ báo tab, đổi theme) ở 5% thời lượng. Hiệu ứng tự viết dùng `AnimationController` thường, không đặt `AnimationBehavior.preserve`; ngoại lệ là chỉ báo tiến trình lặp. Test: `test/app_shell_test.dart`.

## 9. Responsive, vùng an toàn, trợ năng

- Dưới 600dp: một cột, `NavigationBar`.
- Từ 600dp: `NavigationRail`, nội dung rộng tối đa 640dp, căn giữa. Lưới ảnh theo `maxCrossAxisExtent` 120dp.
- Vẽ tràn viền, bọc `SafeArea`; thanh cuối màn cộng thêm inset hệ thống. Bàn phím: nội dung cuộn được, không che nút.
- Bottom sheet cuộn được (`isScrollControlled` và vùng cuộn), để chữ lớn không bị cắt.
- Dùng `start`/`end`, `EdgeInsetsDirectional` cho tiếng Ả Rập.
- TalkBack: mỗi ảnh đọc được ngày, dung lượng, trạng thái chọn và "Giữ"; thanh What-if thông báo khi tổng đổi.

## Phụ lục: các hướng đã cân nhắc

| | A – Thước dung lượng (chọn) | B – Khối dung lượng | C – Việc nên làm |
|---|---|---|---|
| Ý chính | Thấy máy đầy vì gì, rồi mới hành động | Nhìn kích thước khối là biết cái gì lớn | Đưa việc nên làm lên đầu |
| Mạnh | Chịu được chữ dài, cỡ chữ lớn, RTL | Khác biệt nhất về thị giác | Ít bước nhất tới việc xoá |
| Yếu | Ít cá tính | Khối nhỏ phải phóng to; dễ vỡ khi chữ lớn | Trống trước lần quét đầu |

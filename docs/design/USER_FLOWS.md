# KeepSift – Kiến trúc thông tin và luồng người dùng (bước 2)

Ngày: 2026-12-04. Trạng thái: **đã duyệt**. Nền tảng: Android (Material 3). Mã `F..` xem [FEATURE_MATRIX.md](FEATURE_MATRIX.md).

## 1. Cấu trúc điều hướng

- Thanh điều hướng dưới (M3 `NavigationBar`), 3 mục: **Trang chủ**, **Thùng rác**, **Cài đặt**.
- Màn con mở chồng bằng `Navigator`, che thanh điều hướng để nhường chỗ cho thanh What-if.
- Nút chính nằm nửa dưới màn hình (dùng một tay).
- Nén ảnh và Tự dọn là thẻ công cụ trên Trang chủ, không thêm tab.
- Mục chưa phát hành ở giai đoạn hiện tại thì không hiện (không có "sắp ra mắt").

## 2. Danh sách màn hình

| Mã | Màn hình | Loại | Giai đoạn |
|---|---|---|---|
| S01 | Onboarding | Toàn màn, một lần | MVP |
| S02 | Trang chủ | Tab | MVP |
| S03 | Đang quét | Màn con | MVP |
| S04 | Kết quả quét | Màn con | MVP |
| S05 | Chi tiết nhóm | Màn con | MVP |
| S06 | Xem và so sánh ảnh | Toàn màn | MVP |
| S07 | Danh mục (ảnh, video, âm thanh), sắp theo dung lượng | Màn con | MVP |
| S08 | Giải thích phần "Khác" | Bottom sheet | MVP |
| S09 | Kết quả dọn | Màn con | MVP |
| S10 | Thùng rác | Tab | MVP |
| S11 | Lịch sử dọn | Màn con | MVP |
| S12 | Nén ảnh: chọn ảnh và mức nén | Màn con | 1.5 |
| S13 | Nén ảnh: tiến trình và kết quả | Màn con | 1.5 |
| S14 | Tự dọn | Màn con | 2 |
| S15 | Dung lượng theo album | Màn con | 2 |
| S16 | Pro (paywall) | Hộp thoại toàn màn | MVP |
| S17 | Cài đặt | Tab | MVP |
| S18 | Ngôn ngữ | Màn con | MVP |
| N01 | Thông báo đang quét | Thông báo | MVP |
| N02 | Thông báo kết quả tự dọn | Thông báo | 2 |
| N03 | Nhắc dọn hàng tháng | Thông báo | 2 |
| N04 | Thông báo đang nén | Thông báo | 1.5 |
| W01 | Widget dung lượng | Màn hình chính máy | 2 |

Giao diện hệ thống (không tự vẽ): hộp thoại quyền, biểu mẫu UMP, hộp thoại chuyển thùng rác/xoá, bảng thanh toán Google Play.

## 3. Sơ đồ màn hình

```mermaid
flowchart TD
  S01[S01 Onboarding] --> S02
  subgraph NAV[Thanh điều hướng dưới]
    S02[S02 Trang chủ]
    S10[S10 Thùng rác]
    S17[S17 Cài đặt]
  end
  S02 --> S03[S03 Đang quét] --> S04[S04 Kết quả quét]
  S02 --> S04
  S04 --> S05[S05 Chi tiết nhóm] --> S06[S06 So sánh ảnh]
  S02 --> S07[S07 Danh mục]
  S07 --> S06
  S02 --> S08[S08 Phần Khác]
  S02 --> S12[S12 Nén ảnh] --> S13[S13 Kết quả nén]
  S02 --> S14[S14 Tự dọn]
  S02 --> S15[S15 Theo album] --> S07
  S04 --> S09[S09 Kết quả dọn]
  S05 --> S09
  S07 --> S09
  S10 --> S11[S11 Lịch sử dọn]
  S17 --> S11
  S17 --> S18[S18 Ngôn ngữ]
  S17 --> S16[S16 Pro]
  S04 -. tính năng Pro .-> S16
  S02 -. tính năng Pro .-> S16
```

## 4. Luồng chính

### 4.1 Lần đầu mở app (F01–F04, F74)

```mermaid
flowchart TD
  A[Mở app] --> B["S01: lý do cần quyền, ảnh không rời máy<br/>công tắc gửi dữ liệu ẩn danh (mặc định tắt)"]
  B --> C[Hộp thoại quyền ảnh và video]
  B -->|Để sau| F
  C -->|Cho phép tất cả| I[S02 Trang chủ]
  C -->|Chỉ chọn vài ảnh| D[Chế độ giới hạn] --> I
  C -->|Từ chối| F[S02 trạng thái chưa có quyền]
  F -->|Cấp quyền| C
  F -->|Bị từ chối hẳn| G[Mở cài đặt hệ thống]
  I --> E{UMP cần biểu mẫu?<br/>EU/UK, chưa chọn}
  F --> E
  E -->|Có| H[Biểu mẫu UMP trên S02] --> J[Khởi tạo ads nếu UMP cho phép]
  E -->|Không| J
```

UMP chạy sau khi S02 hiện, ở mỗi lần mở app, không bao giờ trên S01 hay khi hộp thoại quyền đang mở (#65).

Chế độ giới hạn: S02 và S04 có dải thông báo kèm nút "Cho phép tất cả". Người dùng từ chối quyền vẫn xem được tổng và dung lượng trống.

### 4.2 Quét, xem lại, xoá (F12, F20–F25, F30–F34, F40–F42, F53, F54)

```mermaid
flowchart TD
  A[S02: bấm Quét] --> B["S03: tiến trình thật theo giai đoạn"]
  B -->|Huỷ| A
  B -->|Rời màn hoặc ra nền| N["Quét tiếp (N01 hiện suốt lúc quét nếu đã có quyền thông báo), S02 hiện thẻ tiến trình"]
  N -->|Chạm N01 hoặc mở lại S03| B
  B -->|Không tìm thấy nhóm nào| Z[S04 trạng thái rỗng]
  B -->|Xong| C["S04: nhóm sắp theo dung lượng<br/>chỉ chọn sẵn nhóm trùng 100%"]
  C --> D[S05: ảnh nên giữ và lý do] --> E[S06: so sánh]
  C -->|"Tìm ảnh tương tự toàn thư viện (Pro)"| B
  B -->|"Xong (quét toàn thư viện)"| SIM["Ảnh tương tự: không chọn sẵn<br/>Back về S04"]
  SIM --> D
  SIM --> F
  C --> F{Thanh What-if}
  D --> F
  F -->|Chuyển vào thùng rác| G[Hộp thoại hệ thống]
  F -->|Xoá vĩnh viễn| H[Hộp thoại hệ thống]
  G -->|Huỷ| C
  H -->|Huỷ| C
  G -->|Đồng ý| I["S09: chờ trong thùng rác Y MB<br/>Hoàn tác / Dọn thùng rác"]
  H -->|Đồng ý| J["S09: đã giải phóng ngay X MB"]
  I -->|Xong| K["Interstitial (Free, tối đa 1 lần mỗi phiên)"] --> A
  J -->|Xong| K
```

- Một nút Quét chạy cả trùng 100% và chụp liên tiếp.
- Chưa có quyền thông báo (Android 13+): S03 có nút "Báo tiến trình ở thông báo", không hỏi tự động.
- Thanh What-if có sẵn cả hai nút xoá, không qua bảng xác nhận trung gian (trừ khi chữ quá lớn, xem C04). Từ kết quả đến xoá: 2 chạm (nút xoá, đồng ý ở hộp thoại hệ thống).
- Banner nằm trong danh sách S04, xa hai nút xoá để tránh chạm nhầm.
- S04 báo số mục bị bỏ qua (F23).
- Bản Pro (#89): S04 có nút "Tìm ảnh tương tự toàn thư viện" (F26), chạy quét riêng qua S03 (năm giai đoạn), xong mở danh sách "Ảnh tương tự" (không chọn sẵn, dọn như S04; Hoàn tác ở S09 về danh sách này). Free chạm nút thì mở S16 và mua xong chỉ về S04.

### 4.3 Dọn theo danh mục (F05, F11, F90)

```mermaid
flowchart TD
  A[S02: chạm danh mục] --> B{Danh mục}
  B -->|Ảnh hoặc video| C["S07: sắp theo dung lượng"]
  B -->|Âm thanh| D{"S07 mở, đã có quyền?"}
  D -->|Chưa| E[Hộp thoại quyền âm thanh]
  E -->|Đồng ý| K["S07: âm thanh, sắp theo dung lượng<br/>chạm hàng mở trình phát"]
  E -->|Từ chối| F[S07 giải thích và nút cấp quyền]
  F -->|Cấp quyền| E
  D -->|Rồi| K
  B -->|Khác| G["S08: ứng dụng, hệ thống và tệp khác<br/>không liệt kê được"]
  C --> H[Chọn mục, thanh What-if] --> I[Xoá như mục 4.2] --> J[S09]
  K --> H
  J -->|Hoàn tác| L["S07 cùng danh mục, đọc lại"]
```

### 4.4 Thùng rác (F13, F43–F46)

```mermaid
flowchart TD
  A[Tab Thùng rác hoặc thẻ trên S02] --> B["S10: dung lượng đang giữ, ngày hết hạn"]
  B --> C[Chọn mục]
  C -->|Khôi phục| D[Hộp thoại hệ thống] --> B
  C -->|Xoá vĩnh viễn| E[Hộp thoại hệ thống] --> B
  B -->|Chọn tất cả| C
  B --> F[S11 Lịch sử dọn]
```

S10 hiện mọi mục trong thùng rác hệ thống mà app đọc được `[HYP]` (cần thử trên máy thật).

### 4.5 Mua Pro (F50–F52, F55)

```mermaid
flowchart TD
  A[Chạm tính năng Pro hoặc mục Pro trong S17] --> B{Lấy được giá?}
  B -->|Không, offline| C[S16: báo lỗi, nút thử lại] --> B
  B -->|Được| D[S16: so sánh Free và Pro, giá]
  D -->|Mua| E[Bảng thanh toán Google Play]
  E -->|Thành công| F[Mở khoá, tắt quảng cáo, quay lại chỗ cũ]
  E -->|Huỷ| D
  E -->|Đang chờ| G[S16: giao dịch đang chờ]
  D -->|Khôi phục| H{Có giao dịch?}
  H -->|Có| F
  H -->|Không| I[Báo không tìm thấy]
```

S16 chỉ liệt kê tính năng đã phát hành: MVP là bỏ quảng cáo; 1.5 thêm nén ảnh và ảnh tương tự toàn thư viện; 2 thêm tự dọn và widget.

### 4.6 Nén ảnh, GĐ 1.5 (F60, F61)

```mermaid
flowchart TD
  A[S02: Nén ảnh] --> L{"Đã cho phép đọc vị trí trong ảnh?"}
  L -->|Chưa| LP["Xin quyền: có quyền ảnh đầy đủ thì cấp ngay, không hộp thoại"] --> B
  L -->|Rồi| B
  B["S12: chọn ảnh, mức An toàn / Cân bằng / Tối đa<br/>ước tính tiết kiệm; banner nếu thiếu quyền vị trí"]
  B --> C["S13: tiến trình, huỷ được"]
  C -->|Rời màn hoặc ra nền| N["Nén tiếp, N04 hiện suốt lúc nén nếu đã có quyền thông báo"]
  N -->|Chạm N04| C
  C --> D["S13: bản nén ở Pictures/KeepSift, ảnh gốc còn nguyên"]
  D -->|Giữ ảnh gốc| E[S02]
  D -->|Chuyển ảnh gốc vào thùng rác| F[Hộp thoại hệ thống] --> G[S09]
```

### 4.7 Tự dọn, GĐ 2 (F06, F07, F62, F63)

```mermaid
flowchart TD
  A["S14: bật quy tắc, chọn N ngày và tần suất"] --> B[Xin quyền thông báo]
  B --> C{Cấp MANAGE_MEDIA?}
  C --> D[Đến lịch chạy]
  D --> E{Có MANAGE_MEDIA?}
  E -->|Có| F["Chuyển vào thùng rác, N02 kèm nút Hoàn tác"]
  E -->|Không| G["N02: N ảnh sẵn sàng dọn"] --> H[Danh sách xem lại] --> I[Hộp thoại hệ thống]
```

Nhắc dọn hằng tháng ở S17 cũng xin quyền thông báo khi bật; từ chối thì công tắc vẫn tắt.

Từ chối quyền thông báo: quy tắc vẫn lưu, S14 cảnh báo sẽ không có nhắc. Quy tắc không bao giờ xoá vĩnh viễn.

### 4.8 Cài đặt (F27, F70, F72, F74, F81)

S17 gồm: Pro và khôi phục mua; Ngôn ngữ (S18, áp dụng ngay); Độ nhạy ảnh tương tự (Pro); Nhắc dọn hàng tháng (GĐ 2); Gửi dữ liệu ẩn danh; Lựa chọn quảng cáo (UMP, chỉ khi bắt buộc); Chính sách quyền riêng tư; Báo lỗi bản dịch; Lịch sử dọn.

## 5. Quy tắc quay lại

- Nút Back của hệ thống đi lên đúng một cấp, giữ vị trí cuộn và lựa chọn.
- Back ở tab Thùng rác hoặc Cài đặt về Trang chủ; Back ở Trang chủ thoát app.
- Rời S03 không huỷ quét; chỉ nút "Huỷ" mới huỷ.
- Rời S04 hoặc S07 khi đang chọn: giữ lựa chọn trong phiên, không hỏi lại.
- Từ S09 bấm Back về Trang chủ, không quay về danh sách đã xoá.

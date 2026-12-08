# KeepSift

Ứng dụng Android giúp người dùng hiểu bộ nhớ máy bị chiếm bởi gì, tìm ảnh trùng và ảnh tương tự, xem trước dung lượng sẽ giải phóng, rồi mới dọn.

## Language

### Bộ nhớ

**Mục** (media item):
Một ảnh, video hoặc tệp âm thanh mà app đọc được qua thư viện media của hệ thống.
_Avoid_: file, tệp (khi nói chung)

**Danh mục** (category):
Một trong bốn phần chia dung lượng đã dùng: Ảnh, Video, Âm thanh, Khác.
_Avoid_: loại, thư mục

**Phần "Khác"** (other):
Dung lượng đã dùng trừ tổng các danh mục đã biết; gồm ứng dụng, hệ thống và tệp khác, không liệt kê được.
_Avoid_: rác, hệ thống

### Quét

**Quét** (scan):
Một lần app đọc thư viện và tìm nhóm. Có hai chế độ quét: chuẩn và toàn thư viện.
_Avoid_: phân tích, dò

**Quét chuẩn** (standard scan):
Chế độ quét miễn phí, tìm nhóm trùng 100% và nhóm chụp liên tiếp.

**Quét toàn thư viện** (full-library scan):
Chế độ quét Pro, tìm nhóm trùng 100% và nhóm ảnh tương tự trên toàn thư viện.

**Mục bị bỏ qua** (skipped item):
Mục không đọc được trong một lần quét; được đếm riêng và không bao giờ được coi là trùng.
_Avoid_: lỗi, mục hỏng

### Nhóm

**Nhóm** (group):
Tập từ hai ảnh trở lên mà app coi là giống nhau, luôn có đúng một ảnh giữ.

**Nhóm trùng 100%** (exact group):
Nhóm mà mọi ảnh giống nhau từng byte. Là loại nhóm duy nhất được chọn sẵn để dọn.
_Avoid_: ảnh trùng (khi nói chung về mọi loại nhóm)

**Nhóm chụp liên tiếp** (burst group):
Nhóm ảnh trông gần giống nhau và chụp cách nhau trong một khoảng thời gian ngắn.
_Avoid_: burst, ảnh liên hoàn

**Nhóm ảnh tương tự** (similar group):
Nhóm ảnh trông gần giống nhau, tìm trên toàn thư viện, không giới hạn thời gian chụp.
_Avoid_: ảnh giống, ảnh na ná

**Ảnh giữ** (keeper):
Ảnh trong nhóm được đề xuất hoặc được người dùng đặt để giữ lại; không thể bị chọn để dọn.
_Avoid_: ảnh gốc, ảnh tốt nhất

**Bản gốc** (camera original):
Ảnh trong nhóm nằm trong thư mục máy ảnh (`DCIM/`), khác với bản sao do app khác lưu ở Download, Pictures hay thư mục app chat.
_Avoid_: ảnh gốc (chỉ dùng cho nén ảnh)

**Lý do** (reason):
Câu giải thích vì sao một ảnh là ảnh giữ, dựng từ mã lý do và tham số.
_Avoid_: gợi ý, giải thích AI

**Dung lượng lấy lại được** (reclaimable bytes):
Tổng dung lượng các ảnh không phải ảnh giữ trong một hoặc nhiều nhóm.

### Dọn

**Lựa chọn** (selection):
Các mục người dùng đang chọn để dọn, giữ nguyên khi đổi bộ lọc hay rời màn trong phiên.

**What-if**:
Con số xem trước từ lựa chọn hiện tại: số mục, dung lượng, giải phóng ngay và đang giữ trong thùng rác.
_Avoid_: ước tính, dự đoán

**Dọn** (cleanup):
Một lần người dùng xác nhận chuyển vào thùng rác hoặc xoá vĩnh viễn một lựa chọn.
_Avoid_: xoá (khi chưa rõ là chuyển thùng rác hay xoá vĩnh viễn), clean

**Thùng rác** (trash):
Thùng rác của hệ thống, giữ mục tối đa 30 ngày; app không có thùng rác riêng.

**Chuyển vào thùng rác** (move to trash):
Đưa mục vào thùng rác; hoàn tác được và chưa giải phóng dung lượng.
_Avoid_: xoá

**Xoá vĩnh viễn** (delete permanently):
Xoá mục khỏi máy ngay, không hoàn tác được, giải phóng dung lượng ngay.
_Avoid_: xoá hẳn, xoá luôn

**Khôi phục** (restore):
Đưa mục từ thùng rác về chỗ cũ.
_Avoid_: hoàn tác (khi nói về thao tác trên thùng rác)

**Giải phóng ngay** (freed now):
Dung lượng máy trống thêm ngay sau một lần dọn; chỉ đến từ xoá vĩnh viễn.

**Đang giữ trong thùng rác** (held in trash):
Dung lượng của các mục trong thùng rác; vẫn chiếm bộ nhớ máy. Không bao giờ cộng gộp với giải phóng ngay.

**Lịch sử dọn** (cleanup history):
Danh sách các lần dọn đã xác nhận qua app.

### Pro

**Pro**:
Gói mua một lần mở khoá quét toàn thư viện, nén ảnh, quy tắc tự dọn và bỏ quảng cáo.
_Avoid_: premium, gói thuê bao

**Khôi phục giao dịch mua** (restore purchase):
Hỏi lại Google Play để mở khoá Pro đã mua trên cùng tài khoản, ví dụ sau khi cài lại app. Khác **Khôi phục** mục trong thùng rác.

**Nén ảnh** (compression):
Tạo bản nén mới của ảnh; ảnh gốc giữ nguyên cho đến khi người dùng tự chuyển vào thùng rác.

**Ảnh gốc** (original):
Ảnh có trước khi nén. Chỉ dùng trong ngữ cảnh nén ảnh.

**Bản nén** (compressed copy):
Ảnh mới do nén ảnh tạo ra.

**Quy tắc tự dọn** (auto-clean rule):
Điều kiện người dùng bật để app định kỳ tìm mục và chuyển vào thùng rác, ví dụ ảnh chụp màn hình cũ hơn N ngày. Không bao giờ xoá vĩnh viễn.
_Avoid_: tự động xoá, lịch dọn

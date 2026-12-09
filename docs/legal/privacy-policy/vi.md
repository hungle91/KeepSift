# Chính sách quyền riêng tư của KeepSift

[English](en.md) · **Tiếng Việt** · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Cập nhật lần cuối: ngày 9 tháng 12 năm 2026

KeepSift là ứng dụng Android cho bạn biết bộ nhớ điện thoại đầy vì những gì, tìm ảnh trùng và ảnh tương tự, và giúp bạn giải phóng dung lượng. Chính sách này giải thích ứng dụng xử lý những dữ liệu nào, dữ liệu nào rời khỏi điện thoại của bạn, và bạn có những lựa chọn gì. Đây là bản dịch của [bản tiếng Anh](en.md). Nếu hai bản khác nhau, bản tiếng Anh được ưu tiên.

## Tóm tắt

- Ảnh, video, tệp âm thanh của bạn và mã băm (hash) của chúng được phân tích ngay trên điện thoại và không bao giờ được tải lên.
- Không có tài khoản, không cần đăng nhập. Chúng tôi không vận hành máy chủ nào của riêng mình.
- Dữ liệu chỉ rời khỏi điện thoại qua các dịch vụ của Google: quảng cáo ở bản miễn phí, giao dịch mua trên Google Play, và thống kê sử dụng cùng báo cáo sự cố, chỉ khi bạn bật "Gửi dữ liệu ẩn danh".
- Bạn có thể tắt "Gửi dữ liệu ẩn danh" bất cứ lúc nào trong Cài đặt, và đổi lựa chọn về quảng cáo trong Cài đặt › "Lựa chọn quyền riêng tư về quảng cáo" khi mục này hiện.

## 1. Chúng tôi là ai

KeepSift do Xocami Studio phát hành. Xocami Studio là tên thương mại của Lê Viết Hùng, một nhà phát triển cá nhân tại Việt Nam. Lê Viết Hùng là bên kiểm soát dữ liệu cá nhân được mô tả trong chính sách này ("chúng tôi").

Liên hệ: [support@xocami.com](mailto:support@xocami.com)

## 2. Dữ liệu ở lại trên điện thoại

### 2.1 Quyền truy cập

- **Ảnh và video.** Cần để đo dung lượng chúng chiếm, liệt kê video theo kích thước, và tìm ảnh trùng và ảnh tương tự. Từ Android 14, bạn có thể chỉ cho phép một số ảnh đã chọn; khi đó ứng dụng chỉ làm việc với những ảnh đó. Trên Android 11 và 12, ứng dụng xin quyền truy cập bộ nhớ thay thế, và chỉ dùng quyền này cho tệp đa phương tiện.
- **Âm thanh.** Chỉ xin khi bạn mở danh mục Âm thanh.
- **Thông báo.** Chỉ xin khi bạn bấm nút trên màn hình quét, để hiện tiến trình quét.
- **Vị trí ảnh.** Chỉ xin khi bạn mở màn hình nén ảnh. Ứng dụng chỉ dùng quyền này để chép nơi chụp ảnh từ ảnh gốc sang bản nén. Vị trí ở lại trên điện thoại và không bao giờ được gửi đi đâu. Quyền này là tuỳ chọn: nếu bạn từ chối, bản nén không có vị trí và việc nén vẫn hoạt động.

Ứng dụng chỉ đọc tệp qua thư viện đa phương tiện của Android (MediaStore). Ứng dụng không xin quyền truy cập mọi tệp, vị trí thiết bị của bạn, danh bạ hay tài khoản của bạn.

### 2.2 Ứng dụng lưu gì trên điện thoại

- Chỉ mục đa phương tiện: ID trong thư viện đa phương tiện, loại, kích thước, chiều rộng và chiều cao, ngày tháng, tên album và thư mục, và mục đó có phải mục yêu thích hay ảnh chụp màn hình không.
- Mã băm của ảnh (tổng kiểm SHA-1 và mã băm cảm nhận), kèm giá trị độ nét và độ sáng, dùng để tìm ảnh trùng và ảnh tương tự.
- Các nhóm ảnh trùng, ảnh được đề xuất giữ, và lý do đề xuất.
- Lịch sử dọn: ngày, thao tác, số mục và dung lượng.
- Bản ghi nén: mỗi bản nén được tạo từ ảnh gốc nào, để ứng dụng không đề xuất ảnh gốc và bản nén của nó là ảnh trùng, và có thể đề nghị chuyển ảnh gốc vào thùng rác. Bản nén là ảnh thông thường lưu trong `Pictures/KeepSift/`; gỡ ứng dụng không xoá chúng.
- Cài đặt: bạn đã xem màn hình chào mừng chưa, công tắc "Gửi dữ liệu ẩn danh", KeepSift Pro đã mở khoá chưa, ngôn ngữ bạn chọn, và các lựa chọn đồng ý do biểu mẫu đồng ý của Google lưu.

Không dữ liệu nào trong số này được gửi cho chúng tôi hay bất kỳ ai. Chỉ mục, mã băm, nhóm ảnh và lịch sử dọn không nằm trong bản sao lưu Android. Nếu máy bạn bật sao lưu, Android có thể sao lưu phần cài đặt vào tài khoản Google của bạn theo điều khoản của Google.

### 2.3 Xoá tệp

"Chuyển vào thùng rác" chuyển tệp vào thùng rác của hệ thống Android, nơi giữ tệp tối đa 30 ngày; ở đó tệp vẫn chiếm dung lượng. "Xoá vĩnh viễn" xoá tệp hẳn. Cả hai thao tác đều cần bạn xác nhận trong hộp thoại của Android.

Gỡ ứng dụng, hoặc xoá bộ nhớ của ứng dụng trong cài đặt Android, sẽ xoá mọi dữ liệu ứng dụng lưu trên điện thoại. Việc này không xoá ảnh, video hay tệp âm thanh của bạn.

## 3. Dữ liệu rời khỏi điện thoại

### 3.1 Quảng cáo ở bản miễn phí (Google AdMob)

Bản miễn phí hiện quảng cáo biểu ngữ trên một số màn hình, như kết quả quét, và tối đa một quảng cáo toàn màn hình mỗi phiên, sau khi bạn dọn xong. Quảng cáo không bao giờ hiện khi đang quét hay đang dọn. Với KeepSift Pro, ứng dụng không tải quảng cáo.

Để hiện quảng cáo, Google AdMob thu thập dữ liệu từ thiết bị của bạn: địa chỉ IP (từ đó có thể suy ra vị trí gần đúng), ID quảng cáo và ID nhóm ứng dụng (app set ID), tương tác với quảng cáo, và dữ liệu chẩn đoán và sự cố của phần mềm quảng cáo. Google dùng dữ liệu này để hiện và đo lường quảng cáo, chống gian lận, và, nếu bạn cho phép, cá nhân hoá quảng cáo. Google là bên kiểm soát độc lập đối với dữ liệu này. Xem [cách Google sử dụng thông tin từ các ứng dụng dùng dịch vụ của Google](https://policies.google.com/technologies/partner-sites).

Lựa chọn của bạn:

- **Khu vực Kinh tế Châu Âu, Vương quốc Anh và Thuỵ Sĩ.** Biểu mẫu đồng ý của Google hỏi lựa chọn của bạn trước khi quảng cáo dùng dữ liệu của bạn. Nếu bạn không đồng ý, Google có thể hiện quảng cáo hạn chế hoặc không cá nhân hoá. Bạn có thể đổi lựa chọn trong Cài đặt › "Lựa chọn quyền riêng tư về quảng cáo".
- **Các bang của Hoa Kỳ có luật về quyền riêng tư.** Biểu mẫu của Google cho phép bạn từ chối việc "bán" hoặc "chia sẻ" dữ liệu của bạn cho quảng cáo cá nhân hoá. Mở biểu mẫu trong Cài đặt › "Lựa chọn quyền riêng tư về quảng cáo".
- **Ở mọi nơi.** Trong cài đặt Android của điện thoại, bạn có thể xoá hoặc đặt lại ID quảng cáo, việc này dừng cá nhân hoá quảng cáo dựa trên ID đó.

Ứng dụng chỉ khởi động dịch vụ quảng cáo sau khi đã kiểm tra trạng thái đồng ý của bạn.

### 3.2 Giao dịch mua (Google Play)

KeepSift Pro được bán qua Google Play. Google xử lý thanh toán và thông tin tài khoản Google của bạn theo [Chính sách quyền riêng tư của Google](https://policies.google.com/privacy); chúng tôi không bao giờ nhận thông tin thẻ thanh toán của bạn. Ứng dụng hỏi Google Play ngay trên điện thoại xem bạn đã có Pro chưa và lưu câu trả lời trên điện thoại. Google chỉ cung cấp cho chúng tôi một phần thông tin đơn hàng, như mã đơn hàng, ngày, giá và quốc gia, mà chúng tôi chỉ dùng để xử lý hoàn tiền và lưu sổ sách kế toán.

### 3.3 Thống kê sử dụng và báo cáo sự cố (Google Firebase), chỉ khi bạn bật

Công tắc "Gửi dữ liệu ẩn danh" mặc định tắt. Bạn có thể bật hoặc tắt nó trên màn hình chào mừng và trong Cài đặt. Khi công tắc tắt, ứng dụng không gửi thống kê sử dụng hay báo cáo sự cố nào.

Khi công tắc bật, ứng dụng gửi:

- **Sự kiện sử dụng (Google Analytics for Firebase):** bắt đầu và kết thúc quét (số mục và thời gian theo khoảng), số nhóm ảnh trùng tìm thấy (theo khoảng), dung lượng của lựa chọn (theo khoảng), xác nhận dọn (thao tác và số mục theo khoảng), khôi phục từ thùng rác, nén ảnh (mức nén, số bản nén và tỷ lệ dung lượng tiết kiệm được, theo khoảng), mở màn hình KeepSift Pro (mở từ đâu), mua thành công, quảng cáo đã hiện (loại), và ngôn ngữ của ứng dụng. Analytics cũng tự ghi các sự kiện như lần mở đầu tiên, bắt đầu phiên, cập nhật ứng dụng, mua trong ứng dụng và thời gian sử dụng, kèm dòng máy, phiên bản Android, phiên bản ứng dụng và quốc gia hoặc khu vực.
- **Báo cáo sự cố (Firebase Crashlytics):** lỗi gì đã xảy ra trong mã, dòng máy, phiên bản Android, phiên bản ứng dụng, bộ nhớ và dung lượng trống, và thời điểm xảy ra sự cố.

Cả hai dịch vụ dùng ID ngẫu nhiên tạo cho mỗi lần cài ứng dụng. Dữ liệu không gắn với tên hay địa chỉ email của bạn, nhưng vì có các ID này nên đây là dữ liệu bút danh (pseudonymous), không hoàn toàn ẩn danh. Ứng dụng không bao giờ gửi tên tệp, đường dẫn thư mục, ảnh, mã băm, vị trí hay ID quảng cáo của bạn qua các dịch vụ này.

Google xử lý dữ liệu này với tư cách nhà cung cấp dịch vụ cho chúng tôi. Chúng tôi đã tắt các cài đặt của Google Analytics cho phép Google dùng dữ liệu cho mục đích riêng của Google, và tắt Google signals. Tắt công tắc sẽ dừng gửi từ lúc đó.

### 3.4 Email bạn gửi cho chúng tôi

Nếu bạn gửi email cho chúng tôi, ví dụ bằng "Báo lỗi bản dịch" (tự điền ngôn ngữ và phiên bản của ứng dụng), chúng tôi nhận địa chỉ email của bạn và nội dung bạn viết. Chúng tôi chỉ dùng chúng để trả lời bạn và sửa lỗi.

## 4. Cơ sở pháp lý (Khu vực Kinh tế Châu Âu, Vương quốc Anh và Thuỵ Sĩ)

- **Sự đồng ý:** thống kê sử dụng và báo cáo sự cố; quảng cáo cá nhân hoá và việc lưu hoặc đọc dữ liệu quảng cáo trên thiết bị của bạn, qua biểu mẫu đồng ý của Google. Bạn có thể rút lại sự đồng ý bất cứ lúc nào, như mô tả ở trên.
- **Lợi ích hợp pháp:** hiện quảng cáo hạn chế hoặc không cá nhân hoá để có kinh phí duy trì bản miễn phí, chống gian lận quảng cáo, và trả lời email của bạn.
- **Hợp đồng:** bán KeepSift Pro và khôi phục giao dịch mua của bạn.
- **Nghĩa vụ pháp lý:** lưu sổ sách kế toán về các giao dịch mua.

## 5. Ai nhận dữ liệu

Chúng tôi không bán dữ liệu của bạn để lấy tiền. Dữ liệu chỉ rời khỏi điện thoại để đến Google, cho các mục đích ở mục 3: Google AdMob và Google Play là bên kiểm soát độc lập, còn Google Firebase là nhà cung cấp dịch vụ cho chúng tôi. Chúng tôi có thể tiết lộ dữ liệu nếu pháp luật yêu cầu.

## 6. Chuyển dữ liệu ra nước ngoài

Google xử lý dữ liệu trên máy chủ ở Hoa Kỳ và các quốc gia khác. Khi pháp luật yêu cầu, việc chuyển dữ liệu này dựa trên các biện pháp bảo vệ như điều khoản hợp đồng mẫu. Email bạn gửi cho chúng tôi được xử lý tại Việt Nam.

## 7. Dữ liệu được lưu bao lâu

| Dữ liệu | Thời gian lưu |
|---|---|
| Dữ liệu trên điện thoại (mục 2) | Đến khi bạn xoá, xoá bộ nhớ của ứng dụng hoặc gỡ ứng dụng |
| Sự kiện sử dụng (Analytics) | 2 tháng; báo cáo tổng hợp không có ID có thể được lưu lâu hơn |
| Báo cáo sự cố (Crashlytics) | 90 ngày |
| Dữ liệu quảng cáo (AdMob) | Theo chính sách của Google |
| Thông tin đơn hàng | Theo thời hạn luật kế toán và thuế yêu cầu |
| Email | Trong thời gian cần để xử lý yêu cầu của bạn |

## 8. Quyền của bạn

Tuỳ nơi bạn sống, bạn có thể có quyền truy cập, chỉnh sửa hoặc xoá dữ liệu cá nhân của mình, hạn chế hoặc phản đối việc xử lý, yêu cầu chuyển dữ liệu, và rút lại sự đồng ý. Để thực hiện các quyền này, hãy gửi email cho chúng tôi.

Vì ứng dụng không có tài khoản, chúng tôi gần như không giữ gì xác định được bạn, và có thể không tìm được dữ liệu liên quan đến bạn trong các dịch vụ của Google. Những cách kiểm soát có tác dụng ngay nằm trên điện thoại của bạn: công tắc "Gửi dữ liệu ẩn danh", "Lựa chọn quyền riêng tư về quảng cáo", cài đặt ID quảng cáo của Android, và gỡ ứng dụng.

Chúng tôi trả lời trong thời hạn pháp luật áp dụng quy định.

### Khu vực Kinh tế Châu Âu, Vương quốc Anh và Thuỵ Sĩ

Bạn cũng có quyền khiếu nại với cơ quan bảo vệ dữ liệu nơi bạn sống.

### Các bang của Hoa Kỳ có luật về quyền riêng tư

Cư dân California và các bang khác có luật về quyền riêng tư có thể có quyền biết thông tin cá nhân nào được thu thập, quyền xoá và chỉnh sửa thông tin đó, và quyền từ chối việc "bán" (sale), "chia sẻ" (sharing) hoặc dùng thông tin đó cho quảng cáo nhắm mục tiêu (targeted advertising). Chúng tôi không bán thông tin cá nhân để lấy tiền, nhưng quảng cáo cá nhân hoá ở bản miễn phí có thể bị coi là "bán", "chia sẻ" hoặc quảng cáo nhắm mục tiêu theo các luật này. Để từ chối, hãy dùng Cài đặt › "Lựa chọn quyền riêng tư về quảng cáo" khi mục này hiện, hoặc xoá ID quảng cáo trong cài đặt Android. Chúng tôi sẽ không đối xử khác với bạn vì bạn dùng các quyền này. Bạn có thể dùng người đại diện được uỷ quyền.

Trong 12 tháng qua, các loại thông tin cá nhân được thu thập qua ứng dụng là: định danh (ID quảng cáo, ID nhóm ứng dụng, ID cài đặt, địa chỉ IP); hoạt động trên internet hoặc mạng khác (tương tác với ứng dụng và với quảng cáo); vị trí gần đúng (từ địa chỉ IP); và thông tin thương mại (giao dịch mua KeepSift Pro). Chúng đến từ thiết bị của bạn và từ Google Play, cho các mục đích ở mục 3. Chúng tôi không cố ý bán hay chia sẻ thông tin cá nhân của người dưới 16 tuổi.

### Việt Nam

Theo Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15 và Nghị định số 356/2025/NĐ-CP, bạn có quyền được biết, đồng ý và rút lại sự đồng ý, truy cập, chỉnh sửa và xoá dữ liệu, hạn chế và phản đối việc xử lý, khiếu nại và yêu cầu khắc phục.

### Các quốc gia khác

Bạn có thể có các quyền theo luật nơi bạn sống. Hãy gửi email, chúng tôi sẽ hỗ trợ.

## 9. Trẻ em

KeepSift không dành cho trẻ em. Chúng tôi không cố ý thu thập dữ liệu cá nhân của trẻ dưới 13 tuổi (dưới 16 tuổi ở Khu vực Kinh tế Châu Âu). Nếu bạn cho rằng một đứa trẻ đã gửi dữ liệu cho chúng tôi, hãy gửi email và chúng tôi sẽ xoá dữ liệu đó.

## 10. Bảo mật

Việc phân tích ảnh chạy trên điện thoại của bạn, trong môi trường cách ly ứng dụng (sandbox) của Android. Dữ liệu gửi đến Google đi qua kết nối được mã hoá. Chúng tôi không vận hành máy chủ riêng nào có thể bị xâm nhập. Không hệ thống nào an toàn tuyệt đối, nhưng chúng tôi giữ dữ liệu rời khỏi điện thoại ở mức tối thiểu như mô tả ở đây.

## 11. Thay đổi chính sách này

Khi thay đổi chính sách này, chúng tôi đăng bản mới tại cùng địa chỉ với ngày mới. Nếu một thay đổi cần sự đồng ý mới của bạn, ví dụ vì ứng dụng sẽ bắt đầu thu thập một loại dữ liệu mới, ứng dụng sẽ hỏi bạn trước khi thu thập.

## 12. Liên hệ

Câu hỏi hoặc yêu cầu: [support@xocami.com](mailto:support@xocami.com)

Xem thêm [Điều khoản sử dụng](../terms-of-use/vi.md).

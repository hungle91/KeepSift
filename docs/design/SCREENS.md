# KeepSift – Mô tả màn hình (bước 4)

Ngày: 2026-12-05. Trạng thái: **đã duyệt**; gồm cả phần bổ sung sau bước 5 (xem [FEATURE_MATRIX.md](FEATURE_MATRIX.md) mục 6).

Quy ước chung cho mọi màn: offline không đổi gì trừ khi ghi khác; thành công của thao tác nhỏ báo bằng `SnackBar`; nút Back của hệ thống đi lên một cấp. Bottom sheet cuộn được khi nội dung cao hơn màn. Thanh hành động cuối màn theo quy tắc chữ lớn ở C04 ([DESIGN_SYSTEM.md](DESIGN_SYSTEM.md)).

Mockup: [prototype/index.html](prototype/index.html), số liệu mẫu. Mã component `C..` xem [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md), mã `F..` xem [FEATURE_MATRIX.md](FEATURE_MATRIX.md), luồng xem [USER_FLOWS.md](USER_FLOWS.md).

Chuỗi trong mockup là bản tiếng Việt mẫu; code lấy từ ARB.

## S02 – Trang chủ

Tính năng: F03, F10, F11, F12, F13. Mockup: [s02-home.html](prototype/s02-home.html).

**Bố cục** (trên xuống):

1. App bar: "KeepSift".
2. Số lớn "Còn trống X GB", dòng "Đã dùng … trong …".
3. `StorageRuler` (C01).
4. Thẻ danh sách 4 `CategoryRow` (C02).
5. Tối đa 2 `SuggestionCard` (C03): kết quả quét (tonal), thùng rác (viền).
6. Nút "Quét" (filled, 56dp) cố định trên `NavigationBar`.

Nội dung 2–5 cuộn được; nút và thanh điều hướng đứng yên.

Thẻ kết quả đọc từ kết quả quét đã lưu (số nhóm và dung lượng lấy lại được), phụ đề "Kết quả lần quét gần nhất" vì kết quả chưa có thời điểm quét `[DECISION]`. Chưa biết kết quả (đang đọc hay đọc lỗi) thì không hiện thẻ; lần quét không có nhóm nào hiện thẻ "Không có ảnh trùng" (không bấm được); thẻ có nhóm mở S04. Số liệu đọc khi mở màn, khi bấm "Thử lại" và khi app trở lại foreground; số liệu lần trước chỉ giữ trong bộ nhớ, và vẫn hiện trong lúc đọc lại. Hàng danh mục chưa mở màn nào cho đến khi S07 và S08 xong; nút Quét vô hiệu cho đến khi S03 xong. Từ 600dp thanh điều hướng thành `NavigationRail` ở cạnh đầu, nội dung rộng tối đa 640dp (áp dụng cho cả S10, S17).

**Trạng thái**

| Trạng thái | Hiển thị |
|---|---|
| Thành công | Như trên |
| Rỗng (chưa quét) | Thẻ "Chưa quét lần nào" thay thẻ kết quả quét; quét xong mà không có nhóm thì thẻ "Không có ảnh trùng". Thẻ thùng rác (viền) vẫn hiện dưới đó khi thùng rác có mục, kể cả chưa quét; ẩn khi thùng rác trống |
| Loading | Khung xám theo bố cục, chỉ hiện sau 1 giây; giữ nút Quét ẩn đến khi biết quyền; đọc quyền lỗi lần đầu thì tính là chưa có quyền `[DECISION]` |
| Đang quét | Thẻ tiến trình trên cùng; nút đổi thành "Xem tiến trình" |
| Chưa có quyền | Vẫn hiện tổng và dung lượng trống; `StateView` kèm "Cấp quyền" thay danh mục và nút Quét |
| Quyền giới hạn | Banner kèm "Cho phép tất cả": mở hộp thoại hệ thống; khi hệ thống chỉ còn đưa bộ chọn ảnh (Android 14+, sau lần thứ hai người dùng không chọn "Cho phép tất cả") thì mở trang cài đặt của app `[DECISION]` |
| Chưa có quyền âm thanh | Hàng âm thanh ghi "Chưa cấp quyền", kèm chú thích phần này đang tính vào "Khác" |
| Lỗi | Banner kèm "Thử lại", giữ số liệu lần trước. Chưa có số liệu lần trước (lần đọc đầu lỗi): `StateView` thay nội dung và nút Quét, "Thử lại" là nút filled duy nhất |
| Offline | Không đổi |

**Tương tác**

- "Quét": mở S03, chạy cả trùng 100% và chụp liên tiếp.
- Hàng Ảnh, Video, Âm thanh: S07. Hàng "Khác": sheet S08.
- Thẻ kết quả: S04. Thẻ thùng rác: S10.
- Thẻ "Công cụ" sau các thẻ gợi ý: Nén ảnh (GĐ 1.5) mở S12, Tự dọn (GĐ 2) mở S14, Theo album (GĐ 2) mở S15. Hai mục đầu ghi "Pro" và mở S16 khi chưa mua. Bản MVP không có thẻ này. **Từ #94:** thẻ chỉ có mục Nén ảnh (S14, S15 chưa có nên không có mục trống hay "sắp có"), nằm sau thẻ thùng rác, ẩn khi quyền ảnh bị từ chối (cùng chỗ với danh mục); đang quét vẫn mở S12 được. Free chạm thì mở S16; S16 trả `true` (đã mua) thì mở tiếp S12.

## S04 – Kết quả quét

Tính năng: F03, F23, F24, F25, F30, F31, F32, F34, F40, F41, F53. Mockup: [s04-results.html](prototype/s04-results.html).

**Bố cục**

1. App bar có nút quay lại.
2. Số lớn dung lượng có thể lấy lại, dòng số nhóm và số mục bị bỏ qua.
3. `FilterChip`: Tất cả, Trùng 100%, Chụp liên tiếp.
4. Danh sách `DupGroupCard` (C05), sắp theo dung lượng lấy lại được.
5. `AdSlot` (C11) sau nhóm thứ hai (chỉ Free).
6. `WhatIfBar` (C04) cố định cuối màn khi có mục được chọn.

**Trạng thái**

| Trạng thái | Hiển thị |
|---|---|
| Thành công | Nhóm trùng 100% được chọn sẵn; nhóm chụp liên tiếp không |
| Chưa chọn gì | Ẩn `WhatIfBar` |
| Loading | Khung xám |
| Rỗng | "Không tìm thấy ảnh trùng", số ảnh đã xem và bỏ qua, "Về Trang chủ" |
| Lỗi | "Quét bị dừng", nói rõ chưa xoá gì, "Quét lại" |
| Quyền giới hạn | Banner như S02, trên số lớn |
| Bộ lọc rỗng | "Không còn nhóm …", "Xem tất cả" |
| Chữ rất lớn | Thanh thu gọn và sheet dọn (C04) |
| Offline | `AdSlot` ẩn, còn lại không đổi |

**Tương tác**

- Ô chọn của thẻ: chọn hoặc bỏ mọi ảnh trừ ảnh "Giữ" (một chạm). Ô có hai trạng thái: đánh dấu khi mọi ảnh trừ ảnh "Giữ" đang được chọn, còn lại bỏ dấu; trạng thái "chọn một phần" chưa vẽ cho đến khi S05 cho chọn từng ảnh `[DECISION]`. Ảnh "Giữ" của bất kỳ nhóm nào không bao giờ vào lựa chọn, kể cả khi nó còn nằm trong nhóm khác.
- Chạm thẻ: S05 (đổi ảnh giữ, chọn từng ảnh). Chạm ảnh: S06.
- Nhóm nhiều hơn 3 ảnh: hiện 2 ảnh, ô thứ ba ghi "+N", mở S05.
- Hai nút xoá mở thẳng hộp thoại hệ thống. Đồng ý thì sang S09; huỷ thì ở lại, giữ lựa chọn.
- "Tìm ảnh tương tự toàn thư viện" (F26, #89): nút `outlined` dưới số lớn, trên các chip, chỉ ở trạng thái có kết quả; trạng thái rỗng không có nút `[DECISION]` (câu hỏi mở trong FEATURE_MATRIX). Free ghi thêm "· Pro" và mở S16; mua xong thì chỉ về S04, không tự quét (quét kéo dài, người dùng bấm lại). Pro bấm thì chạy `startScan(fullLibrary)` qua S03; xong S03 thay chính nó bằng danh sách "Ảnh tương tự" (xem dưới), nên Back về S04. Nút tắt khi đang có lần quét chạy. Mỗi lần bấm là một lần quét mới: nhóm `similar` chỉ sống đến lần quét kế, và lần quét toàn thư viện thay cả nhóm chụp liên tiếp đã lưu (SD §4).
- Dòng phụ dưới số lớn bỏ phần "bỏ qua N mục" khi không có mục nào bị bỏ qua. Nhóm "tương tự" (chỉ của quét toàn thư viện) không hiện ở màn này `[DECISION]`. Khi bộ lọc không còn nhóm, số lớn ẩn như mockup.
- `AdSlot` (C11, #68) nằm sau nhóm thứ hai của danh sách đang hiển thị `[DECISION]`; dưới hai nhóm thì không chèn. Banner 320×50 trong khung cao 64dp, viền nét đứt và nhãn "Quảng cáo" ở giữa khung (banner phủ lên khi đã tải). Chỉ tải khi `AdsService.adsReady` (sau UMP) và không phải Pro; khung giữ chiều cao từ lúc bắt đầu tải nên danh sách không nhảy. Tải lỗi (kể cả offline) thì thu về 0 và không thử lại trong lần mở này; quét đang chạy hoặc hộp thoại dọn đang mở (`ResultsViewModel.cleaning`) thì ẩn và giải phóng banner; đóng hộp thoại mà chưa đồng ý thì tải lại. Sau hộp thoại đầu tiên được đồng ý S09 thay S04 nên banner bị huỷ theo. Trong lúc hộp thoại hệ thống đang mở, cả hai nút vô hiệu. Lỗi trước hộp thoại đầu khi xoá vĩnh viễn hiện `SnackBar` không khẳng định đã xoá hay chưa, chỉ bảo quét lại (§5.4).
- Mở lại từ "Hoàn tác" ở S09: nhóm, ảnh giữ và lựa chọn như trước lần dọn, kèm `SnackBar` nói số mục đã khôi phục và số mục vẫn ở thùng rác (xem S09).
- Nhóm có một ảnh không còn trong chỉ mục (đã xoá ngoài app) bị bỏ cả nhóm khỏi danh sách và khỏi số tổng, không báo gì `[DECISION]`.
- Chạm thẻ hoặc ô "+N" mở S05 với id nhóm. Chạm ảnh mở S06 với các ảnh của nhóm, ảnh giữ đầu tiên.
- Đổi bộ lọc giữ nguyên lựa chọn; `WhatIfBar` luôn tính cả mục đang bị ẩn `[DECISION]`.
- Bộ lọc không còn nhóm: thông báo và "Xem tất cả".

### Danh sách "Ảnh tương tự" (F26, #89)

Mockup: [s04-results.html](prototype/s04-results.html), hai khung "Kết quả toàn thư viện" và "không tìm thấy". `ui/similar_screen.dart`, dùng chung `ResultsViewModel` với S04.

- **Bố cục:** app bar "Ảnh tương tự"; số lớn dung lượng lấy lại được của các nhóm `similar`, dòng "có thể lấy lại từ N nhóm. Không chọn sẵn."; danh sách `DupGroupCard` (C05) sắp theo dung lượng; `WhatIfBar` khi có chọn. Không chip lọc, không `AdSlot`, không `LimitedAccessBanner`, vì mockup không vẽ `[DECISION]`.
- **Trạng thái:** loading khung xám; rỗng "Không tìm thấy ảnh tương tự", "Đã xem N ảnh" và "Về kết quả" (về S04; khi mở từ Hoàn tác thì về S02); lỗi đọc nhóm "Thử lại".
- **Chọn:** không nhóm nào chọn sẵn. Lựa chọn tính riêng cho danh sách này (`ResultsScope.similar`): thanh What-if và hai nút dọn chỉ tính ảnh của nhóm `similar` đã chọn, không tính ảnh trùng 100% chọn sẵn ở S04 `[DECISION]`; ngược lại S04 không tính ảnh tương tự đã chọn. Nhóm tương tự mở S05 và S06 như nhóm khác, tiêu đề S05 "Tương tự · N ảnh".
- **Dọn:** như S04 (hộp thoại hệ thống, S09). Hoàn tác ở S09 về danh sách này, thay mọi màn trên S02, như S07.
- **Chỉ mở từ S03** khi quét toàn thư viện xong; không có lối mở lại kết quả đã lưu ngoài việc quét lại.

## S09 – Kết quả dọn

Tính năng: F42, F44, F54. Mockup: [s09-cleanup-result.html](prototype/s09-cleanup-result.html).

**Bố cục**: biểu tượng, tiêu đề nói đã làm gì, `ResultSummary` (C10), các nút ở cuối màn với "Xong" (filled) dưới cùng. Không có app bar.

**Trạng thái**

| Trạng thái | Hiển thị | Nút |
|---|---|---|
| Chuyển vào thùng rác | 0 MB giải phóng ngay, X MB chờ; nói rõ máy chưa trống thêm | Xong, Hoàn tác, Dọn thùng rác |
| Xoá vĩnh viễn | X MB giải phóng ngay; dung lượng trống mới | Xong |
| Lỗi một phần | Số ảnh làm được và không làm được | Xong, Thử lại, Hoàn tác |
| Loading | "Đang chuyển vào thùng rác", "Đang xoá", hoặc "Đang khôi phục" khi hoàn tác | Không |
| Lỗi một phần khi xoá vĩnh viễn | Số ảnh đã xoá và còn lại, X MB giải phóng ngay | Xong, Thử lại |
| Rỗng | Không có: huỷ ở hộp thoại hệ thống thì không mở S09 | – |
| Offline | Không đổi | – |

**Tương tác**

- "Xong": interstitial (Free, tối đa 1 lần mỗi phiên, bỏ qua nếu chưa tải được) rồi về S02. Quảng cáo bắt đầu tải khi người dùng đồng ý hộp thoại đầu (`AdsService.preloadInterstitial`, chỉ khi UMP cho phép và không phải Pro); "Xong" chỉ hiện quảng cáo đã tải xong, không chờ; hiện xong (đóng hoặc lỗi hiện) mới về S02 `[DECISION]`. "Phiên" là một lần chạy tiến trình app.
- "Hoàn tác": hộp thoại hệ thống khôi phục mọi mục đã chuyển ở lần dọn này (mọi lô và mọi lần "Thử lại"), rồi về danh sách lần dọn bắt đầu, thay mọi màn trên S02: S04 (kể cả khi lần dọn bắt đầu từ S05), hoặc S07 cùng danh mục khi lần dọn bắt đầu từ S07 (#56). Mục không chuyển được thì không đụng tới.
  - S04 trở lại như trước khi dọn (về S07 thì xem S07): nhóm có lại ảnh đã khôi phục, giữ ảnh "Giữ" người dùng đã chọn, và các ảnh đó được chọn lại. S04 hiện `SnackBar` "Đã khôi phục N mục", hoặc "Đã khôi phục X mục, Y mục vẫn ở thùng rác" khi thiếu; không còn mục nào để khôi phục thì không hiện gì.
  - Huỷ hộp thoại đầu: ở lại S09, không báo gì. Lỗi ở lô đầu: ở lại S09 với `SnackBar` "Không khôi phục được. Các mục vẫn ở thùng rác.", bấm lại được.
  - Trên 2000 mục: mỗi lô một hộp thoại; sau lô đầu, loading "Đang khôi phục" và Back chờ đến khi xong. Huỷ một lô sau thì nó và các lô còn lại ở trong thùng rác; lỗi ở lô sau chỉ giữ lô đó. Cả hai vẫn sang S04 (hoặc S07) với thông báo thiếu.
  - Mục đã tự ra khỏi thùng rác (khôi phục ở app thư viện) tính là đã khôi phục; mục đã mất bị bỏ qua, không báo. Không có interstitial.
- "Dọn thùng rác": S10.
- Nút Back của hệ thống: về S02, không quảng cáo.
- Dung lượng trống mới sau khi xoá vĩnh viễn đọc lại từ hệ thống khi lô cuối xong; đọc lỗi thì bỏ dòng đó, không báo lỗi.
- S09 mở khi người dùng đồng ý hộp thoại đầu tiên và thay mọi màn trên S02, nên Back không về danh sách cũ. Loading là thanh bất định, chỉ hiện khi còn lô sau (lựa chọn trên 2000 mục, §5.4).
- Lỗi một phần gồm mục hệ thống không chuyển được và các lô sau bị huỷ. "Thử lại N mục" mở lại hộp thoại cho đúng các mục đó; số liệu cộng dồn, hết lỗi thì sang trạng thái thành công, huỷ thì giữ nguyên.
- Chuỗi dùng "mục" thay cho "ảnh" vì S07 và S13 dùng lại màn này `[DECISION]`; `whatIfSelected` và `whatIfCleanButton` đã đổi theo ở #57.
- Chữ trên 150%: hai số của `ResultSummary` xếp dọc thay vì cạnh nhau, để số dung lượng không bị cắt `[DECISION]`.
- Hiện trạng: "Dọn thùng rác" mở tab Thùng rác, chưa có nội dung (#52).

## S01 – Onboarding

Tính năng: F01, F02, F04, F74. Mockup: [s01-onboarding.html](prototype/s01-onboarding.html).

- **Bố cục:** biểu tượng và tiêu đề; thẻ 3 ý (vì sao cần quyền, ảnh không rời máy, người dùng quyết định xoá gì); công tắc "Gửi dữ liệu ẩn danh" mặc định tắt; liên kết chính sách; cuối màn "Để sau" và "Cho phép xem ảnh và video".
- **Trạng thái:** một trạng thái. Loading là hộp thoại hệ thống; từ chối thì sang S02 "chưa có quyền"; không có trạng thái rỗng hay lỗi.
- **Tương tác:** đồng ý quyền rồi sang S02; biểu mẫu UMP (EU/UK, giao diện của Google) hiện trên S02, không trên S01. "Để sau": S02 chưa có quyền.
- **Lưu trữ** `[DECISION]`: công tắc lưu ngay khi gạt; cờ "đã xem onboarding" chỉ đặt khi bấm một trong hai nút, nên thoát app giữa chừng thì lần sau vẫn hiện S01. Hộp thoại quyền bị từ chối hay lỗi vẫn sang S02. S01 thay S02 làm màn đầu (`pushReplacement`), nên Back từ S02 không về S01. UMP không chạy trên S01: `AdsService.start` chạy sau khung đầu của `AppShell` (S02), sau cả "Cho phép" lẫn "Để sau", và ở mỗi lần mở app (#65); link chính sách mở `privacyPolicyUri(localeName)`, tức `https://keepsift.xocami.com/privacy/?lang=<ngôn ngữ app>` (docs/WEBSITE.md).

## S03 – Đang quét

Tính năng: F20, F21, F22. Mockup: [s03-scanning.html](prototype/s03-scanning.html).

- **Bố cục:** số đã xử lý, thanh tiến trình, danh sách 4 giai đoạn (`ScanProgress`, C09), chú thích quét tiếp khi rời màn, nút "Huỷ".
- **Trạng thái:** loading là thanh bất định kèm "Đang chuẩn bị" khi chưa biết tổng; số và thanh theo giai đoạn đang chạy, về 0 khi sang giai đoạn sau. Lỗi dùng `StateView`, nói rõ nguyên nhân và chưa xoá gì: mất quyền xem ảnh có "Cấp lại quyền" (hộp thoại quyền của hệ thống, hoặc cài đặt của app khi hệ thống không hiện hộp thoại nữa); có lại quyền, kể cả giới hạn, thì quét tự chạy lại, lỗi khác có "Thử lại". Thành công tự chuyển sang S04; rỗng nằm ở S04.
- **Tương tác:** "Huỷ" vô hiệu ngay, rồi về S02 khi native báo đã dừng. Back chỉ rời màn, quét vẫn chạy (N01). Chú thích nhắc "thông báo" chỉ khi đã có quyền hoặc Android dưới 13.
- **Quyền thông báo** (Android 13+) `[DECISION]`: chưa có quyền thì không hứa thông báo; nút "Báo tiến trình ở thông báo" mở hộp thoại hệ thống. Không hỏi tự động, không chặn quét. Từ chối thì giữ nguyên màn; bị từ chối hẳn thì ẩn nút.
- **Quét toàn thư viện** (F26, #89): cùng màn, năm dòng: lập chỉ mục, so sánh nội dung, xác nhận ảnh trùng (tầng 1 vẫn chạy), "Phân tích từng ảnh" (`analyze`), "So sánh toàn thư viện" (`compare`). Quét chuẩn vẫn bốn dòng. S03 chọn danh sách dòng theo `ScanProgress.mode` và xong thì mở danh sách "Ảnh tương tự" thay vì S04; "Thử lại" sau lỗi chạy lại cùng chế độ.

## S05 – Chi tiết nhóm

Tính năng: F31, F32, F34, F40, F41. Mockup: [s05-group.html](prototype/s05-group.html).

- **Bố cục:** app bar ghi loại và số ảnh; `ReasonLine`; mỗi ảnh một thẻ (ảnh lớn, ngày, dung lượng, thư mục, ô chọn, "Giữ ảnh này"); `WhatIfBar` khi có chọn.
- **Trạng thái:** loading khung xám; rỗng khi nhóm không còn; lỗi đọc nhóm có "Thử lại"; ảnh thu nhỏ lỗi thì hiện biểu tượng, vẫn giữ thông tin chữ.
- **Tương tác:** "Giữ ảnh này" chuyển nhãn "Giữ", bỏ chọn ảnh đó. Ảnh đang "Giữ" không có ô chọn nên không thể xoá cả nhóm. Chạm ảnh: S06.
- **Đã dựng** `[DECISION]`: màn đọc nhóm từ `ResultsViewModel` theo id nên dùng chung lựa chọn với S04. Ảnh giữ luôn đứng đầu; đổi ảnh giữ thì ảnh cũ xuống dưới, vẫn không chọn cho đến khi người dùng chọn, và `bytesReclaimable` của nhóm tính lại từ các ảnh còn lại. Sau khi đổi, dòng lý do bỏ câu về ảnh giữ vì nó mô tả ảnh giữ cũ. Ảnh lớn là thumbnail 768 px (đệm cùng `MediaRepository.thumbnail`), hiện vừa khung 280 dp trên nền xám, không cắt; danh sách dựng lười. Khi hệ thống trả thumbnail nhỏ hơn nửa cỡ đã xin (Xiaomi Android 16 luôn trả 192×144), native giải mã ảnh gốc thu nhỏ về cỡ đó (xem [THUMBNAIL_BENCHMARK.md](../THUMBNAIL_BENCHMARK.md)). Lỗi đọc nhóm: "Thử lại" đọc lại kết quả. Nhóm không còn trong kết quả (id không có) hiện trạng thái rỗng.

## S06 – Xem và so sánh ảnh

Tính năng: F33. Mockup: [s06-compare.html](prototype/s06-compare.html).

- **Bố cục:** từ nhóm thì hai ảnh xếp trên dưới, kèm độ phân giải, dung lượng, giờ chụp; từ danh mục thì một ảnh.
- **Trạng thái:** loading khung xám; lỗi "Không mở được ảnh". Không có trạng thái rỗng.
- **Tương tác:** vuốt ngang đổi ảnh so với ảnh "Giữ"; chụm để phóng to, hai ảnh phóng cùng vị trí `[HYP]`. Mọi thao tác vuốt có nút thay thế: "Ảnh trước", "Ảnh sau" ở cuối màn.
- **Đã dựng** `[DECISION]`: nhận danh sách ảnh (ảnh giữ đầu tiên) và ảnh mở đầu; ảnh trên là ảnh giữ, ảnh dưới đổi bằng vuốt hoặc hai nút (tắt ở hai đầu); một ảnh thì không có nút. Tiêu đề "So sánh · vị trí / tổng"; một ảnh thì tiêu đề "Ảnh" vì chỉ mục chưa có tên tệp. Dòng thông tin: giờ khi so sánh, ngày khi xem một ảnh. Ảnh lớn lấy qua `thumbnail` cỡ 2048 px, không lưu đệm; như S05, thumbnail hệ thống quá nhỏ thì giải mã ảnh gốc thu nhỏ. Mỗi ảnh phóng riêng (chưa đồng bộ vị trí) `[HYP]`. Lỗi đọc một ảnh hiện `StateView` ngay trong ô ảnh đó.
- **Chọn và đổi ảnh giữ** `[DECISION]`: mở từ nhóm (S04, S05) thì ảnh dưới có ô "Chọn ảnh này" và có nút "Giữ ảnh dưới thay thế", cùng `ResultsViewModel` với S04 và S05. Bấm nút thì ảnh dưới thành ảnh giữ, ảnh giữ cũ xuống làm ảnh dưới (trang đầu) và không được chọn. Mở một ảnh không qua nhóm thì chưa có ô chọn; S07 (#57) mở S06 theo cách này và cũng chưa thêm ô chọn. Tiêu đề một ảnh là "Ảnh", không phải tên tệp, vì chỉ mục chưa lưu tên tệp.

## S07 – Danh mục

Tính năng: F05, F34, F40, F41, F90. Mockup: [s07-category.html](prototype/s07-category.html).

- **Bố cục:** app bar tên danh mục và tổng; danh sách sắp theo dung lượng (ảnh nhỏ, tên, dung lượng, ngày, ô chọn); `WhatIfBar` khi có chọn. Không chọn sẵn.
- **Trạng thái:** loading, rỗng, lỗi, chưa có quyền âm thanh (xin quyền khi mở). Quyền giới hạn: banner như S02.
- **Lọc theo album** (từ S15, GĐ 2): app bar ghi tên album và dung lượng.
- **Tương tác:** chạm hàng mở S06 hoặc trình phát của hệ thống (video, âm thanh); chạm ô chọn để chọn.

- **Đã dựng (#57)** `[DECISION]`:
  - Mở từ hàng Ảnh, Video hoặc Âm thanh trên S02 (`ui/category_screen.dart`). Lọc theo album chưa có.
  - Danh sách đọc thẳng từ MediaStore bộ nhớ trong (`CoreHostApi.categoryPage`, `core/index/MediaItems.kt`), không qua `media_index`: có tên tệp, luôn tươi và dùng được trước lần quét đầu. Xếp `_size` giảm dần rồi `_id`, phân trang con trỏ `(size, id)`, 100 mục một trang; nạp trang kế khi còn 20 hàng nữa tới cuối. Trang đầu trả thêm tổng số mục và tổng dung lượng của mọi mục app đọc được, nên khi quyền giới hạn con số trên app bar nhỏ hơn hàng danh mục trên S02. Tiêu đề chỉ hiện tổng khi danh sách sẵn sàng.
  - Một `CategoryViewModel` mỗi loại ở gốc app (`CategoryViewModels`) giữ danh sách và lựa chọn, nên rời màn rồi quay lại vẫn còn chọn. Mỗi lần mở, khi app trở lại và khi quyền ảnh đổi thì đọc lại từ đầu, đủ số mục đã tải, và lựa chọn chỉ giữ các id còn trong lần đọc đó; mục mới không tự được chọn. Đọc lại lỗi thì giữ danh sách cũ.
  - Hàng: ảnh nhỏ 56 dp (lỗi thì hiện biểu tượng), tên tối đa 2 dòng (bọc LTR để dấu chấm của phần đuôi không đảo trong `ar`; chưa có tên thì "Ảnh" hoặc "Video"), dòng "dung lượng · ngày" tự xuống dòng, cao tối thiểu 72 dp. Chạm hàng mở S06 một ảnh (chỉ xem, chưa có ô chọn trong S06) hoặc, với video, trình phát hệ thống qua `openMedia` (`ACTION_VIEW`); không app nào mở được thì `SnackBar`. Chạm ô chọn chỉ đổi lựa chọn. Không có "Chọn tất cả" vì chỉ chọn được mục đã tải.
  - Ba trạng thái ngoài mockup gốc, đã thêm vào mockup: chưa cho phép ảnh và video (`StateView` như S10, không có danh sách), hàng vòng tải ở cuối khi đang nạp trang kế, và hàng "Không tải thêm được" kèm "Thử lại" khi trang kế lỗi.
  - Âm thanh (#58): quyền âm thanh chỉ xin ở đây. Mỗi lần mở, S07 đọc quyền; còn từ chối thường thì hiện hộp thoại hệ thống một lần (Android 13+ `READ_MEDIA_AUDIO`, Android 11–12 `READ_EXTERNAL_STORAGE`, đã có cùng quyền ảnh). Từ chối hoặc từ chối vĩnh viễn thì hiện `StateView` "chưa cho phép âm thanh"; nút xin lại, hoặc mở cài đặt app khi hệ thống không còn hiện hộp thoại. App trở lại thì chỉ đọc lại quyền, không tự xin. Hàng có biểu tượng `audiotrack` (DESIGN_SYSTEM) thay ảnh nhỏ (không lấy ảnh bìa, `ListThumb`), ngày là `DATE_MODIFIED`, chưa có tên thì "Tệp âm thanh"; chạm hàng mở trình phát hệ thống qua `openMedia`. Chọn, `WhatIfBar` và hai nút dọn như ảnh và video (#126). Không có banner quyền giới hạn (chỉ áp cho ảnh và video). Không đọc được quyền âm thanh thì hiện như chưa cho phép, không để khung xám mãi. Khi quyền (ảnh, video hoặc âm thanh) bị thu hồi, S07 không đọc lại danh sách cho đến khi được cho phép lại. Về S02 thì S02 đọc lại số liệu, nên dung lượng âm thanh hiện ngay khi vừa cấp quyền.
  - Dọn: `WhatIfBar` và hai nút như S04, qua `runCategoryCleanup`. Mục chuyển đi hoặc xoá bị bỏ khỏi danh sách, khỏi lựa chọn và khỏi tổng, và S04 bỏ cùng các ảnh đó khỏi nhóm. Undo ở S09 mở lại S07 cùng danh mục (thay mọi màn trên S02, kèm `SnackBar` như S04), S07 đọc lại từ MediaStore và mục vừa khôi phục không được chọn lại; S04 đọc lại kết quả đã lưu như sau khôi phục ở S10 (#56). Hộp thoại bị huỷ thì giữ nguyên danh sách và lựa chọn.

## S08 – Phần "Khác"

Tính năng: F11. Mockup: [s08-other.html](prototype/s08-other.html).

- **Bố cục:** bottom sheet: tổng, cách tính, gồm những gì, vì sao không liệt kê được.
- **Trạng thái:** thêm đoạn cảnh báo và "Cho phép tất cả" khi quyền giới hạn hoặc thiếu quyền âm thanh. Không có loading hay lỗi (số liệu đã có từ S02).
- **Đã dựng** `[DECISION]`: "Cho phép tất cả" chỉ hiện khi quyền ảnh giới hạn. Chỉ thiếu quyền âm thanh thì sheet có đoạn cảnh báo và "Đã hiểu", không có nút xin quyền: quyền âm thanh chỉ xin khi mở mục Âm thanh ở S07 (#58). Câu cảnh báo nói đúng phần app chưa thấy: ảnh và video (quyền ảnh giới hạn), âm thanh (thiếu quyền âm thanh), hoặc ảnh và âm thanh (cả hai). Các nút xếp cột, rộng hết sheet, cao tối thiểu 48dp; lề sheet 24 trên, 16 hai bên và dưới.
- **Tương tác:** vuốt xuống, chạm nền hoặc "Đã hiểu" để đóng.

## S10 – Thùng rác

Tính năng: F43, F44, F45. Mockup: [s10-trash.html](prototype/s10-trash.html).

- **Bố cục:** dung lượng đang giữ và nói rõ vẫn chiếm chỗ; "Lịch sử dọn"; "Chọn tất cả"; danh sách kèm số ngày còn lại; khi có chọn thì thanh hành động trên `NavigationBar`: "Xoá vĩnh viễn" và "Khôi phục" (nút chính).
- **Trạng thái:** loading, rỗng, lỗi; thành công báo bằng `SnackBar` và cập nhật tổng.
- **Chữ rất lớn:** thanh hành động thu gọn theo C04.
- **Tương tác:** cả hai hành động mở hộp thoại hệ thống; huỷ thì giữ lựa chọn.
- **Đã dựng (#52)** `[DECISION]`:
  - Danh sách là mọi ảnh, video và âm thanh app đọc được trong thùng rác hệ thống (FEATURE_MATRIX Q7). Mục chuyển vào sau cùng đứng đầu: `DATE_EXPIRES` giảm dần, trùng thì theo id, mục không có hạn xuống cuối. Tổng "đang giữ" là tổng dung lượng các mục đó.
  - Từ #126 danh sách gồm cả âm thanh, khi đã có quyền âm thanh (S10 không xin quyền này; chưa có thì MediaStore chỉ trả âm thanh do KeepSift tạo). Hàng âm thanh có biểu tượng `audiotrack` thay ảnh nhỏ. Khôi phục và xoá vĩnh viễn chạy chung đường với ảnh và video; khôi phục chỉ âm thanh thì S04 không đọc lại kết quả đã lưu, vì âm thanh không nằm trong nhóm nào. Chưa có quyền âm thanh thì tổng "đang giữ" thiếu phần âm thanh của app khác `[DECISION]`, và cấp quyền ở S07 chỉ hiện ở S10 khi tab được mở lại.
  - Mỗi hàng có ảnh nhỏ 56 dp (lỗi thì hiện biểu tượng), tên tệp, dung lượng và "còn N ngày". Số ngày được làm tròn lên và thấp nhất là 1; mục không có hạn chỉ hiện dung lượng. Không có tên thì hiện "Ảnh", "Video" hoặc "Tệp âm thanh".
  - Đọc lại khi tab được mở, mỗi lần chọn lại tab, khi app trở lại trong lúc tab đang hiện, và khi quyền ảnh đổi. Chỉ lần đọc đầu hiện khung xám; đọc lại lỗi thì giữ danh sách cũ, không báo gì. Không có kéo để làm mới.
  - Chưa cho phép xem ảnh: `StateView` "Chưa cho phép xem ảnh và video" với nút "Cấp quyền", không có danh sách hay tổng. Khi đó MediaStore chỉ trả tệp do KeepSift tạo ra, không có ảnh người dùng đã chuyển vào, nên danh sách và tổng sẽ sai. Quyền giới hạn: `LimitedAccessBanner` trên danh sách, và cả ở trạng thái rỗng.
  - Chỉ đọc bộ nhớ trong, như số liệu S02 và chỉ mục (§5.1): thùng rác trên thẻ nhớ không chiếm chỗ của máy.
  - "Lịch sử dọn" mở S11 (#55).
- **Đã dựng (#53)** `[DECISION]`:
  - Chọn: chạm cả hàng để đổi ô chọn; trình đọc màn hình đọc tên, chi tiết và ô chọn là một mục. "Chọn tất cả" hiện mỗi khi danh sách có mục, chỉ đánh dấu khi mọi mục được chọn, và bấm khi đã chọn hết thì bỏ hết.
  - Lựa chọn nằm ở gốc app nên chuyển tab vẫn giữ. Mỗi lần đọc lại, mục đã rời thùng rác bị bỏ khỏi lựa chọn; mục mới không tự được chọn, kể cả sau "Chọn tất cả", để không mục nào bị xoá khi người dùng chưa thấy.
  - Thanh hành động là `WhatIfBar` (C04) biến thể thùng rác: "Đã chọn N mục · X", "Xoá vĩnh viễn · giải phóng ngay X", "Khôi phục"; không có dòng "vẫn chiếm chỗ". Chữ rất lớn: còn dòng tổng và nút "Xoá hoặc khôi phục" mở sheet chứa hai nút; bấm một nút thì sheet đóng trước khi hộp thoại mở.
  - Không có hộp xác nhận của app; hộp thoại hệ thống là bước xác nhận, như S04. Trên 2000 mục thì mỗi lô 2000 một hộp thoại (§5.4). Trong lúc hộp thoại mở hoặc các lô đang chạy, ô chọn và hai nút bị khoá.
  - Kết quả báo bằng `SnackBar`, không mở S09 và không có "Hoàn tác":
    - Xong hết: "Đã khôi phục N mục", hoặc "Đã xoá vĩnh viễn N mục · giải phóng X" (X do native trả về, là số ghi vào `cleanup_log`).
    - Một phần: "Đã khôi phục N mục, M mục vẫn ở thùng rác", hoặc "Đã xoá N mục, còn M mục". Mục chưa xong vẫn được chọn.
    - Chưa mục nào xong: "Không khôi phục được. Các mục vẫn ở thùng rác.", hoặc "Không xoá được. Danh sách đã được đọc lại." Câu sau không nói "chưa xoá gì" vì lô bị lỗi có thể đã xoá (§5.4).
    - Huỷ hộp thoại đầu: không báo gì, giữ lựa chọn. Huỷ ở lô sau: dừng, chỉ báo số đã xong, mục chưa làm vẫn được chọn. Lô bị lỗi cũng dừng các lô sau nó.
  - Trước hộp thoại đầu, thùng rác được đọc lại: mục app khác đã khôi phục từ lần đọc trước không bị hỏi. Đọc lỗi thì không mở hộp thoại và báo như "chưa mục nào xong". Sau mỗi thao tác, danh sách và tổng được đọc lại từ hệ thống.
  - Ảnh hưởng tới S04 và S02: sau khi khôi phục, S04 đọc lại kết quả quét đã lưu (nhóm của ảnh vừa khôi phục quay lại nếu chưa có lần quét mới), nên ảnh giữ và lựa chọn người dùng đã đổi ở S04 trở về mặc định. Sau khi xoá vĩnh viễn, mục đã xoá chỉ bị bỏ khỏi các nhóm, lựa chọn ở S04 giữ nguyên.

## S11 – Lịch sử dọn

Tính năng: F46. Mockup: [s11-history.html](prototype/s11-history.html).

- **Bố cục:** tổng đã giải phóng (chỉ tính xoá vĩnh viễn qua app), danh sách mới nhất trước.
- **Trạng thái:** loading, rỗng, lỗi.
- **Tương tác:** chỉ xem. Mục hệ thống tự xoá sau 30 ngày không được ghi `[HYP]`.
- **Đã dựng (#55)** `[DECISION]`:
  - `CoreHostApi.cleanupHistory` trả mọi dòng `cleanup_log`, mới nhất trước, kèm tổng `bytes` của các dòng `DELETE_PERMANENTLY`. Không phân trang. `HistoryViewModel` do màn tạo và đọc một lần khi mở; "Thử lại" đọc lại, không đọc lại khi app trở lại.
  - Dòng ghi không biết ảnh hay video nên nói "mục": tiêu đề dùng lại `cleanupTrashedTitle`, `cleanupDeletedTitle`, `cleanupRestored`. Dòng phụ là ngày theo ngôn ngữ đang chọn và dung lượng, thêm "giải phóng" cho xoá vĩnh viễn.
  - Có ít nhất một dòng thì luôn hiện khối tổng, kể cả "0 B". Chưa có dòng nào thì hiện trạng thái rỗng, không có tổng.
  - Lối vào từ S17 thuộc issue của S17.

## S12 – Nén ảnh (GĐ 1.5)

Tính năng: F60, F64. Mockup: [s12-compress.html](prototype/s12-compress.html).

- **Bố cục:** `SegmentedButton` 3 mức, mô tả mức, `FilterChip` "Chưa nén" và "Đã nén", lưới ảnh, ước tính trước và sau, nút "Nén N ảnh".
- **Trạng thái:** chưa chọn (nút tắt), đang ước tính, rỗng, lỗi. Người dùng Free chạm thẻ Nén ảnh thì mở S16.
- **Tương tác:** đổi mức hoặc lựa chọn thì ước tính lại.
- **Bản dựng (#94):** `CompressViewModel` theo từng lần mở màn, lựa chọn không giữ sau khi rời. Chưa chọn gì là mặc định, không có "Chọn tất cả"; mức mặc định Cân bằng. Ước tính hỏi lại sau 400 ms yên lặng và bỏ câu trả lời của lần hỏi cũ; lỗi ước tính hiện `StatusBanner` "Thử lại" và nút "Nén N ảnh" tắt (nút chỉ bật khi có ước tính). Hai chip chỉ hiện khi đã có ảnh nén (không có ảnh nén thì mục "Đã nén" chỉ là danh sách rỗng, mockup không vẽ nên bỏ chip, như khung "Rỗng"). Chuyển chip giữ lựa chọn và mức; "Đã nén" ẩn công tắc mức, thanh ước tính và nút. Danh sách "Đã nén" đọc từ `compressedItems` (SD §5.5), ảnh có nhãn "Đã nén" và không chạm được. Danh sách tải trang kế khi cuộn (100 ảnh một trang). Đang quét: nút tắt và thêm một dòng "Đang quét. Nén được sau khi quét xong." (mockup không vẽ). Nút "Nén N ảnh" bắt đầu nén qua `CompressRunViewModel` rồi mở S13; `busy` hiện SnackBar. Mỗi khi một lần nén kết thúc, S12 đọc lại danh sách, ảnh vừa nén sang "Đã nén". Banner quyền vị trí đọc lại mỗi lần app resume. Mockup có thêm khung "Đang quét" và "Lỗi ước tính"; khung "Rỗng" cũng là trạng thái không chip.
- **Ảnh đã nén** (F64) `[DECISION]`: cả ảnh gốc đã nén lẫn bản nén nằm ở "Đã nén", có nhãn, không chọn được. Tệp bị sửa (đổi dung lượng hoặc ngày sửa) thì mất đánh dấu. Mọi ảnh đã nén: trạng thái rỗng kèm "Xem ảnh đã nén".
- **Ảnh được liệt kê** (SD §5.5): chỉ JPEG từ 300 KB, không phải motion photo, không phải bản nén. Không còn ảnh nào như vậy thì trạng thái rỗng "Ảnh đã đủ nhỏ".
- **Quyền vị trí** `[DECISION]`: mỗi lần mở S12 mà chưa có `ACCESS_MEDIA_LOCATION` thì xin (`requestMediaLocationPermission`). Có quyền ảnh đầy đủ thì hệ thống cấp ngay, không hộp thoại; quyền ảnh giới hạn thì từ chối ngay (SD §9). Không có quyền vị trí thì vẫn cho nén, kèm banner "bản nén sẽ không giữ vị trí chụp" có nút "Cho phép": khi quyền ảnh đang giới hạn, nút xin quyền ảnh đầy đủ (`MediaPermissionViewModel.grant`) rồi xin lại quyền vị trí; còn lại mở cài đặt app. Mockup: khung "Thiếu quyền vị trí".

## S13 – Tiến trình và kết quả nén (GĐ 1.5)

Tính năng: F61. Mockup: [s13-compress-result.html](prototype/s13-compress-result.html).

- **Bố cục:** tiến trình huỷ được; kết quả gồm hai số (ảnh gốc, bản nén), nói rõ máy đang dùng thêm chỗ; "Giữ ảnh gốc" (nút chính) và "Chuyển ảnh gốc vào thùng rác".
- **Trạng thái:** đang nén, xong, lỗi một phần, hết chỗ. Huỷ giữa chừng thì giữ các bản đã tạo, báo số lượng và cho cùng hai lựa chọn như khi xong.
- **Tương tác:** chuyển ảnh gốc qua hộp thoại hệ thống rồi sang S09. Chỉ chuyển ảnh gốc đã nén thành công.
- **Theo `CompressFinished`** (SD §5.5) `[DECISION]`: đã có ít nhất một bản nén thì luôn hiện màn kết quả với hai lựa chọn, kể cả khi dừng vì hết chỗ (khung "Hết chỗ khi đã có bản nén": chuyển ảnh gốc vào thùng rác rồi xoá hẳn là cách lấy lại chỗ), mất quyền hay lỗi. Ảnh bị bỏ qua chia hai lý do: không đọc được (`unreadable`) và nén không lợi (`noGain`, bản nén không nhỏ hơn 90%). Chưa có bản nén nào thì hiện `StateView`: hết chỗ như khung "Lỗi hết chỗ"; mất quyền có "Cấp lại quyền" như S03; lỗi khác có "Thử lại"; mọi ảnh đều nén không lợi thì nói ảnh đã đủ nhỏ. Back khi đang nén chỉ rời màn, nén vẫn chạy (N04).
- **Bản dựng (#95)** `[DECISION]`: `CompressRunViewModel` ở gốc app theo dõi lần nén (như `ScanViewModel` với quét) và giữ kết quả cuối cho đến khi người dùng chọn "Giữ ảnh gốc" hoặc đồng ý hộp thoại chuyển đầu tiên; lần nén mới thay kết quả cũ. Kết quả tới khi app không nghe (activity bị huỷ) được native giữ lại và gửi một lần khi Flutter nghe lại.
  - **Điều hướng:** S12 mở S13 lên trên. Back khi đang nén về S12; Back ở màn kết quả chỉ rời màn, kết quả vẫn giữ. "Giữ ảnh gốc" về màn dưới (thường là S12, đọc lại danh sách). "Về Trang chủ" về S02. Thẻ Tools trên S02 khi đang nén hoặc còn kết quả mở S12 rồi S13 lên trên; chạm N04 mở S13 lên màn đang ở trên cùng (`AppShell`).
  - **Đang nén:** chưa có tiến trình thì thanh bất định. "Huỷ" tắt ngay; chưa có bản nén nào thì về S12, không báo gì; có thì khung "Đã huỷ giữa chừng".
  - **Kết quả:** xong, không bỏ qua ảnh nào: khung "Xong"; xong, có ảnh bỏ qua: "Lỗi một phần". Huỷ, hết chỗ, mất quyền hay lỗi khi đã có bản nén: "Đã dừng sau N ảnh" hoặc "Hết chỗ sau N ảnh", mất quyền hay lỗi thêm câu lý do (khung "Dừng vì mất quyền hoặc lỗi"), và các câu ảnh bỏ qua nếu có. Hai số là tổng cỡ ảnh gốc và bản nén của các cặp. Mọi ảnh nén không lợi: khung "Mọi ảnh đã đủ nhỏ". Xong mà chưa có bản nén vì có ảnh không đọc được: khung "Lỗi, chưa có bản nén" kèm số ảnh không đọc được (và số ảnh đã đủ nhỏ), nút "Về Trang chủ" vì đọc lại cũng lỗi như vậy. Lỗi chưa có bản nén: "Thử lại" chạy lại cùng ảnh và mức; kết quả native gửi lại sau khi app quay về thì không còn biết ảnh và mức, nên nút là "Về Trang chủ"; mất quyền: "Cấp lại quyền", có lại quyền (kể cả giới hạn) thì tự chạy lại. Đang quét thì "Thử lại" hiện `SnackBar`.
  - **Chuyển ảnh gốc:** trước hộp thoại, native kiểm lại từng cặp (`compressedOriginals`, SD §5.5): bản nén còn, không chờ ghi, không ở thùng rác, cỡ như lúc ghi; ảnh gốc còn, cỡ và ngày sửa không đổi. Chỉ ảnh gốc qua được kiểm mới vào hộp thoại; không còn ảnh nào thì ở lại S13 với `SnackBar`. Rồi như dọn ở S04 (§5.4, S09) nhưng chỉ chuyển vào thùng rác; "Hoàn tác" ở S09 về S12.

## S14 – Tự dọn (GĐ 2)

Tính năng: F06, F07, F62, F63. Mockup: [s14-auto-clean.html](prototype/s14-auto-clean.html).

- **Bố cục:** công tắc quy tắc; số ngày 30, 60, 90 `[DECISION]`; tần suất; công tắc "Dọn không cần hỏi lại" (`MANAGE_MEDIA`); số ảnh đang khớp.
- **Trạng thái:** tắt, bật, thiếu quyền thông báo, không ảnh nào khớp, loading, lỗi lưu. Màn "xem lại trước khi dọn" mở từ N02 hoặc "Xem danh sách".
- **Tương tác:** thay đổi lưu ngay. Bật lần đầu xin quyền thông báo. Công tắc `MANAGE_MEDIA` mở cài đặt hệ thống.

## S15 – Dung lượng theo album (GĐ 2)

Tính năng: F82. Mockup: [s15-albums.html](prototype/s15-albums.html).

- `[DECISION]` F82 ghi là treemap; thiết kế dùng danh sách có thanh tỉ lệ cho đúng hướng A (chữ lớn, tên album dài, TalkBack).
- **Trạng thái:** loading, rỗng, lỗi, quyền giới hạn.
- **Tương tác:** chạm album mở S07 đã lọc theo album (có mockup ở S07).

## S16 – Pro

Tính năng: F50, F51, F52, F55. Mockup: [s16-pro.html](prototype/s16-pro.html).

- **Bố cục:** hộp thoại toàn màn có nút đóng; bảng Free/Pro chỉ gồm tính năng đã phát hành; "Khôi phục giao dịch mua" và nút mua kèm giá từ Play Billing. Giá trong mockup là giá mẫu.
- **Trạng thái:** loading giá, offline hoặc lỗi giá (không hiện nút mua), đang chờ, không tìm thấy giao dịch, mua không thành công, thành công. Không có trạng thái rỗng.
- **Bản MVP (#67, #89):** bảng gồm năm dòng (phân tích dung lượng, ảnh trùng và chụp liên tiếp, ảnh tương tự toàn thư viện, nén ảnh (#94; hai dòng này Free ghi "–", Pro dấu tích), quảng cáo); bản "Đủ tính năng" chưa dựng. `S16.page()` là hộp thoại toàn màn trả `bool`: trả `true` nếu lúc rời đi Pro đã mở (mua hoặc khôi phục), ngược lại `false`; GĐ sau dùng giá trị đó để làm tiếp việc đang dở. Từ #89 S04 cũng mở S16 qua nút quét toàn thư viện (không tự quét sau khi mua); S17 vẫn mở. `PriceState.unavailable` và `failed` dùng chung một banner "Không lấy được giá" với "Thử lại" gọi lại `loadPrice`. Giao dịch đang chờ ẩn nút mua và hiện banner; "Khôi phục" không thấy giao dịch hiện banner trong S16 (không SnackBar), Play không trả lời hiện banner riêng "Không kết nối được Google Play" kèm "Thử lại" khôi phục lại; mua lỗi hiện banner "Thử lại" (`buyFailed`). Banner mất khi bấm mua hoặc khôi phục lại. Mở S16 khi đã Pro, hoặc Pro mở khi S16 đang hiện, thì hiện màn thành công.
- **Tương tác:** huỷ ở bảng thanh toán thì ở lại; "Tiếp tục" quay lại chỗ đã mở paywall.

## S17 – Cài đặt

Tính năng: F27, F52, F72, F74, F81. Mockup: [s17-settings.html](prototype/s17-settings.html).

- **Bố cục:** Pro và khôi phục mua; Ngôn ngữ; Độ nhạy (Pro, GĐ 1.5); Nhắc dọn (GĐ 2); Lịch sử dọn; Gửi dữ liệu ẩn danh; Lựa chọn quảng cáo (chỉ khi UMP yêu cầu, ẩn với Pro); Chính sách; Báo lỗi bản dịch.
- **Trạng thái:** offline khi mở liên kết thì hiện banner. Không có loading, rỗng.
- **Độ nhạy (F27, #90):** dòng "Độ nhạy ảnh tương tự" nằm giữa Ngôn ngữ và Lịch sử dọn. Pro: thanh trượt 3 mức, T = 4, 5, 6, lưu khi nhả tay và áp dụng cho lần quét sau (cả quét chuẩn và quét toàn thư viện); đầu thanh (phía bắt đầu, phải trong RTL) là chặt hơn, mặc định ở mức cuối (T=6) vì đó là mức lỏng nhất không nhầm ảnh thường trên bộ ảnh thử (SD §5.3, DHASH_CALIBRATION), nên không có mức lỏng hơn. Free: dòng có dòng phụ "Pro" kèm mũi tên, mở S16, không có thanh trượt; Free luôn quét bằng T=6 dù giá trị đã lưu. Ghi lỗi thì thanh trượt về giá trị đã lưu. Mockup `value=2` cũ đã đổi thành 4–6, mặc định 6.
- **Bản MVP (#60, #61, #62, #65, #67):** chỉ hiện các mục đã phát hành: "KeepSift Pro" (dòng phụ "Bỏ quảng cáo, mua một lần", mở S16; "Đang chờ Google Play xác nhận" khi đang chờ; "Đã mở. Không quảng cáo." và không mở S16 khi đã Pro) và "Khôi phục giao dịch mua" (chạy ngay, kết quả hiện bằng SnackBar; ẩn khi đã Pro), Ngôn ngữ, Lịch sử dọn, Gửi dữ liệu ẩn danh, Lựa chọn quảng cáo (chỉ khi UMP báo `required`), Chính sách, Báo lỗi bản dịch. Mục của giai đoạn sau không hiện, không có "sắp ra mắt". Dòng Ngôn ngữ có dòng phụ "Theo hệ thống" hoặc tên bản địa của ngôn ngữ đang chọn, mở S18. Công tắc dùng chung giá trị với S01. Offline: không mở liên kết, hiện banner với "Thử lại"; banner mất khi mở được hoặc khi app resume mà đã có mạng. "Lựa chọn quảng cáo" mở biểu mẫu quyền riêng tư của UMP (cập nhật trạng thái UMP trước, vì lần cập nhật lúc mở app có thể đã lỗi do offline), không dòng phụ; offline thì hiện banner riêng như Chính sách (mockup "Offline: lựa chọn quảng cáo"). Đóng biểu mẫu thì đọc lại trạng thái UMP, nên đồng ý ở đó sẽ khởi tạo ads. Ẩn với Pro; Pro lúc mở app thì không chạy UMP, không khởi tạo ads.
- **Tương tác:** "Báo lỗi bản dịch" mở app email (`mailto:`) soạn sẵn tiêu đề và thân thư: ba dòng để người dùng điền (màn hình, chữ bị sai, nên sửa thành) rồi ngôn ngữ app (bản dịch đang hiện, như `vi`, `zh_Hant_TW`) và phiên bản (`versionName (versionCode)`). Không cần mạng nên không có banner offline; máy không có app email thì không có gì xảy ra. `[DECISION]` Không gửi khoá chuỗi: app không biết chuỗi người dùng đang thấy ứng với khoá ARB nào, muốn biết phải bọc mọi `Text`; người dùng chép chữ sai hoặc đính ảnh chụp màn hình là đủ để tìm khoá (#62).
- **Nhắc dọn** (GĐ 2): bật lần đầu xin quyền thông báo. Từ chối thì công tắc vẫn tắt, banner kèm "Mở cài đặt".

## S18 – Ngôn ngữ

Tính năng: F70. Mockup: [s18-language.html](prototype/s18-language.html).

- **Bố cục:** "Theo hệ thống" rồi 20 ngôn ngữ bằng tên bản địa.
- **Trạng thái:** một trạng thái (dữ liệu nằm trong app).
- **Tương tác:** chọn là áp dụng ngay và ở lại S18 (tiêu đề đổi ngôn ngữ, Back về S17); tiếng Ả Rập đổi sang RTL. Ghi lỗi thì radio về lựa chọn cũ, không thông báo. Locale do Cài đặt hệ thống đặt mà không trùng một dòng (`fr-CA`, `zh-Hant-HK`) thì đánh dấu dòng có bản dịch đang hiện; ngoài 20 ngôn ngữ thì English.

## N01–N04 – Thông báo

Tính năng: F21, F61, F63, F81. Mockup: [n01-notifications.html](prototype/n01-notifications.html). Khung thông báo do hệ thống vẽ; mockup chỉ chốt nội dung và nút.

| Mã | Khi nào | Nút | Chạm thông báo |
|---|---|---|---|
| N01 | Suốt lúc quét, kể cả khi app đang mở (foreground service, SD §10), đã có quyền thông báo | Huỷ | S03 (không mở chồng nếu S03 đang ở trên cùng) |
| N02 đã dọn | Quy tắc chạy, có `MANAGE_MEDIA` | Hoàn tác | S10 |
| N02 chờ xác nhận | Quy tắc chạy, không có quyền | Xem lại | Danh sách xem lại (S14) |
| N03 (GĐ 2) | Nhắc hằng tháng | Mở | S02 |
| N04 (GĐ 1.5) | Suốt lúc nén ảnh (foreground service, SD §5.5), đã có quyền thông báo; nén không tự xin quyền | Huỷ | S13 (không mở chồng nếu S13 đang ở trên cùng) |

Chuỗi thông báo không có engine Flutter nằm ở tài nguyên Android, sinh từ ARB (SD §16.3).

## W01 – Widget (GĐ 2)

Tính năng: F80. Mockup: [w01-widget.html](prototype/w01-widget.html).

- **Bố cục:** dung lượng trống, thanh đã dùng, dòng đã dùng trên tổng.
- **Trạng thái:** loading, khoá khi chưa có Pro `[DECISION]` (BC §12 xếp Pro, SD không nêu), lỗi.
- **Tương tác:** chạm mở S02; bản khoá mở S16.

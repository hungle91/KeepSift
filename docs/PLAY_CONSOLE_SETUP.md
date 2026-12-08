# Thiết lập Play Console và AdMob (#64)

Tham chiếu: [SYSTEM_DESIGN.md](SYSTEM_DESIGN.md) §7.6, §8, D7. Phạm vi: tạo app, sản phẩm `pro_lifetime`, app và ad unit AdMob, thông điệp UMP. Data safety, chính sách riêng tư và giải trình quyền thuộc #85 (xem [PLAY_DATA_SAFETY.md](PLAY_DATA_SAFETY.md)); release đầy đủ (R8, tách ABI) thuộc #83.

## Quyết định đã chốt

| Mục | Giá trị |
|---|---|
| Package | `com.xocami.keepsift` (không đổi được sau khi tạo app) |
| Tên hiển thị | KeepSift (đổi được sau, chờ #121) |
| Tài khoản | Một Google account cho cả Play Console và AdMob |
| Sản phẩm | `pro_lifetime`, one-time product, một purchase option "Buy", không consume (D7) |
| Giá khởi điểm | 4,99 USD `[HYP]`, thử giá ở #109 |
| Ad unit | `banner_results`, `interstitial_after_cleanup` |
| UMP | GDPR message (EU/UK), bật "Manage options"; US state regulations message cho mọi bang được hỗ trợ (chính sách quyền riêng tư §3.1, §8 dựa vào nó) |
| Ký | Play App Signing; upload keystore tạo ở bước 2 |
| Tester | 1–3 tài khoản, vừa là internal tester vừa là license tester; email chỉ nằm trong Play Console |

## Bước 1. Tài khoản

1. Đăng ký Play Console (phí 25 USD một lần) và AdMob bằng cùng một Google account.
2. Tài khoản cá nhân mới tạo phải qua closed test với tối thiểu 12 tester trong 14 ngày liên tục trước khi xin Production (#86). Bắt đầu đếm sớm.

## Bước 2. Upload keystore (làm trên máy, ngoài git)

```powershell
keytool -genkeypair -v -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias upload -keystore D:\Keys\keepsift-upload.jks
```

Tạo `android/key.properties` (đã nằm trong `.gitignore`, như `*.jks`):

```
storeFile=D:/Keys/keepsift-upload.jks
storePassword=<mật khẩu bạn đặt>
keyAlias=upload
keyPassword=<mật khẩu bạn đặt>
```

- Cất keystore và mật khẩu ngoài repo, sao lưu ở hai nơi. Mất upload key thì phải xin Google đặt lại.
- `android/app/build.gradle.kts` dùng `key.properties` cho build `release`. Thiếu file, build release rơi về khoá debug (cho `flutter run --release`), và Play từ chối bundle đó.

## Bước 3. Build AAB

```powershell
flutter build appbundle --release
```

Kết quả: `build/app/outputs/bundle/release/app-release.aab`. Mỗi lần upload phải tăng `version` trong `pubspec.yaml` (phần sau dấu `+` là version code).

## Bước 4. Tạo app trên Play Console

1. All apps → Create app. Tên "KeepSift", ngôn ngữ mặc định English, loại App, miễn phí (Free).
2. Khai báo tại Dashboard → Set up your app: **Contains ads = Có**, **Target audience = 18+** (không vào chương trình Families), nhóm ứng dụng và liên hệ. Các mục còn lại (Data safety, privacy policy, quyền ảnh/video) để #85.
3. Thử nghiệm → Thử nghiệm nội bộ (Internal testing, không phải thử nghiệm kín: track kín bắt buộc hoàn thành mọi khai báo, như dịch vụ trên nền trước dataSync, tính năng tài chính, sức khoẻ, quyền ảnh/video) → Tạo bản phát hành mới. Chọn Play App Signing (mặc định), upload `app-release.aab`, lưu và phát hành.
4. Testers → tạo danh sách email, gán vào track Internal testing. Giữ link opt-in để cài thử.

## Bước 5. Sản phẩm `pro_lifetime`

Chỉ tạo được khi AAB đã upload có quyền `com.android.vending.BILLING` (do `in_app_purchase` thêm vào manifest).

1. Monetize with Play → Products → One-time products → Create.
2. Product ID: `pro_lifetime` (không đổi được).
3. Name: "KeepSift Pro", mô tả ngắn nêu rõ mua một lần, dùng mãi.
4. Purchase option: kiểu "Buy", đặt giá 4,99 USD và để Play quy đổi các nước. Không tạo offer, không bật consume.
5. Activate cho purchase option.
6. Cài đặt tài khoản (trang chủ Console, ngoài app) → Cài đặt ứng dụng Play → Kiểm thử giấy phép: thêm email tester, giữ RESPOND_NORMALLY. Người này mua thử không bị tính tiền. Danh sách này khác danh sách tester của track.
7. Mã khuyến mãi (Kiếm tiền bằng Play → Mã khuyến mãi), loại "Sản phẩm tính phí một lần", chọn `pro_lifetime`: tạo vài mã cho người xét duyệt khi nộp Production (#86). Chỉ tạo được khi sản phẩm đã có.

Kiểm tra: cài từ link Internal testing bằng tài khoản tester, `ProductDetails` của `pro_lifetime` trả về giá.

### Thử mua bằng license tester (#66)

Billing chỉ chạy với bản cài từ Play (link Internal testing), đúng `applicationId` và chữ ký upload, trên máy đăng nhập tài khoản license tester. Bản `flutter run` hay emulator không có Play Store không lấy được giá. Mở S16 từ Cài đặt, mục "KeepSift Pro" (#67), để lấy giá, mua và khôi phục.

| Bước | Kỳ vọng |
|---|---|
| Mua bằng thẻ thử "luôn thành công" | Mở khoá ngay, không cần khởi động lại; Order management thấy giao dịch đã xác nhận |
| Huỷ ở bảng thanh toán | Ở lại, không báo lỗi |
| Mua bằng thẻ thử "chậm, sau vài phút thành công" | Trạng thái đang chờ, chưa mở khoá; khi Play hoàn tất (app mở hoặc lần mở sau) thì mở khoá |
| Thẻ thử "chậm, sau vài phút từ chối" | Đang chờ rồi về Free |
| Gỡ app, cài lại, mở app hoặc chạm "Khôi phục giao dịch mua" | Pro trở lại |
| Hoàn tiền trong Order management, mở lại app có mạng | Về Free |
| Tắt mạng, mở app đã mua | Vẫn Pro |

Chưa chạy các bước này `[HYP]`.

## Bước 6. AdMob

Menu AdMob có thể hiển thị tiếng Việt; tên tiếng Anh để đối chiếu. Làm bằng đúng Google account của Play Console.

### 6.1 Lần đầu vào AdMob

Chấp nhận điều khoản, chọn quốc gia và múi giờ báo cáo (không đổi được sau), tiền tệ báo cáo (USD). Hồ sơ thanh toán và PIN địa chỉ chỉ cần khi doanh thu chạm ngưỡng thanh toán, không phải bây giờ.

### 6.2 Tạo app AdMob

1. Menu trái → **Ứng dụng** (Apps) → **Thêm ứng dụng** (Add app).
2. Nền tảng: **Android**.
3. "Ứng dụng đã được liệt kê trên cửa hàng ứng dụng chưa?": **Không** (No). Sau khi app lên Play, vào cài đặt app trong AdMob và liên kết lại với Google Play.
4. Tên ứng dụng: `KeepSift`.
5. "Bật chỉ số người dùng" (User metrics): để mặc định; chỉ liên quan đến số liệu AdMob, không thêm SDK vào app.
6. Bấm **Thêm ứng dụng**.
7. Màn kế tiếp hiện **App ID** dạng `ca-app-pub-…~…`. Chép vào bảng ID. Bấm **Xong**, chưa cần thêm ad unit ở màn này.

### 6.3 Tạo hai ad unit

Vào app KeepSift → **Đơn vị quảng cáo** (Ad units) → **Thêm đơn vị quảng cáo** (Add ad unit).

1. Banner:
   - Chọn định dạng **Biểu ngữ** (Banner).
   - Tên đơn vị quảng cáo: `banner_results`.
   - Để mặc định các tuỳ chọn còn lại (không đặt giá sàn eCPM, không bật mediation).
   - **Tạo đơn vị quảng cáo**, chép **Ad unit ID** dạng `ca-app-pub-…/…`.
2. Interstitial:
   - Lặp lại: **Thêm đơn vị quảng cáo** → **Trung gian** (Interstitial). Không chọn "Quảng cáo xen kẽ có tặng thưởng" (rewarded interstitial).
   - Tên: `interstitial_after_cleanup`.
   - Nếu có mục giới hạn tần suất hoặc phần thưởng (rewarded), bỏ qua. Tần suất ≤ 1 lần mỗi phiên do code quyết định (§8), không do AdMob.
   - **Tạo đơn vị quảng cáo**, chép ID.
3. Điền ba ID (App ID, hai ad unit) vào bảng cuối tài liệu.

### 6.4 Thông điệp UMP (GDPR)

1. Menu trái → **Quyền riêng tư và nhắn tin** (Privacy & messaging).
2. Thẻ **Quy định của Châu Âu** (European regulations) → **Tạo thông báo** (Create message).
3. Chọn app **KeepSift**.
4. Loại thông báo: **Thông báo về sự đồng ý** (Consent) với các nút Đồng ý, Quản lý tuỳ chọn (Manage options), Không đồng ý (Do not consent). Trong thẻ Thiết lập: Sự đồng ý và Quản lý các lựa chọn **Đang bật**, Không đồng ý chọn phương án bật (không để trống), Đóng (không đồng ý) **Tắt**.
5. Mục nhà cung cấp quảng cáo (ad partners): để danh sách mặc định của Google.
6. Mục ngôn ngữ: giữ mặc định (Google đã dịch sẵn).
7. **Xuất bản** (Publish). Trạng thái phải là **Đang hoạt động** (Published).
8. Bỏ qua IDFA (iOS). Thông báo cho các bang Hoa Kỳ ở mục 6.5.

### 6.5 Thông điệp UMP (các bang Hoa Kỳ)

Quảng cáo cá nhân hoá có thể bị luật các bang (CCPA/CPRA và các luật tương tự) coi là "bán" hoặc "chia sẻ" dữ liệu; chính sách quyền riêng tư (`docs/legal/privacy-policy/`, §3.1, §8) hứa người dùng ở đó từ chối được qua "Ad privacy choices". Code không cần đổi: dòng đó trên S17 hiện khi UMP báo `privacyOptionsRequired`.

1. **Quyền riêng tư và nhắn tin** → thẻ **Các quy định của tiểu bang Hoa Kỳ** (US state regulations) → **Tạo thông báo**.
2. Chọn app **KeepSift**.
3. Chọn áp dụng cho mọi tiểu bang được hỗ trợ, hiện tại và sau này, thay vì chọn từng bang.
4. Giữ chữ mặc định "Do Not Sell or Share My Personal Information" và ngôn ngữ mặc định.
5. **Xuất bản**. Trạng thái phải là **Đang hoạt động**.

Tên nút và thẻ ở trên viết theo tài liệu trợ giúp của AdMob, chưa đối chiếu với giao diện thật `[HYP]`. Cả hai thông báo có thể đòi URL chính sách quyền riêng tư của app, nên phải deploy trang web trước (#85): URL dự kiến `https://keepsift.xocami.com/privacy/` (docs/WEBSITE.md).

### 6.6 Kiểm tra

- Thẻ Ứng dụng liệt kê KeepSift với hai ad unit.
- Thẻ Quyền riêng tư và nhắn tin cho thấy thông báo GDPR và thông báo các bang Hoa Kỳ đang hoạt động.
- Bảng ID cuối tài liệu đã điền đủ ba ID.

`google_mobile_ads`, AdMob app ID trong manifest và luồng UMP đã có (#65). App ID đi qua `manifestPlaceholders["admobAppId"]` trong `android/app/build.gradle.kts`: debug dùng test App ID của Google `ca-app-pub-3940256099942544~3347511713`, release dùng ID thật. Thiếu AdMob app ID trong manifest thì app crash lúc khởi động. Ad unit luôn là test ID khi dev; ID thật chỉ vào build release (#68, #69, #83). Đã thử trên emulator Pixel 10 Pro (2026-12-08) với `--dart-define=UMP_EEA=true`: test App ID hiện biểu mẫu GDPR "Publisher Test Ads" trên S02 (không trên S01), emulator tự là máy test nên không cần `UMP_TEST_DEVICE`, Mobile Ads khởi tạo sau khi bấm Consent, và dòng "Ad privacy choices" trên S17 mở lại biểu mẫu.

## ID đã tạo (điền sau khi tạo xong)

ID của app và ad unit không bí mật (nằm trong APK).

| Mục | ID |
|---|---|
| AdMob app ID | `ca-app-pub-6788084596628041~4586015095` |
| `banner_results` | `ca-app-pub-6788084596628041/7500273848` |
| `interstitial_after_cleanup` | `ca-app-pub-6788084596628041/8166167458` |
| Product ID | `pro_lifetime` |

Không ghi email tester, mật khẩu hay đường dẫn keystore vào đây.

## Tiêu chí hoàn thành (#64)

- [x] `pro_lifetime` active (lựa chọn mua `buy`, 174 quốc gia/khu vực), đã thêm license tester. Mua thử thật chỉ kiểm được khi có code billing
- [x] Có AdMob app ID và hai ad unit ID (bảng trên đã điền)
- [x] GDPR message đã publish (Quy định của Châu Âu: 1 đang hoạt động)

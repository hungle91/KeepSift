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
| UMP | Chỉ GDPR message (EU/UK), bật "Manage options" |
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
3. Test and release → Testing → Internal testing → Create new release. Chọn Play App Signing (mặc định), upload `app-release.aab`, lưu và phát hành.
4. Testers → tạo danh sách email, gán vào track Internal testing. Giữ link opt-in để cài thử.

## Bước 5. Sản phẩm `pro_lifetime`

Chỉ tạo được khi AAB đã upload có quyền `com.android.vending.BILLING` (do `in_app_purchase` thêm vào manifest).

1. Monetize with Play → Products → One-time products → Create.
2. Product ID: `pro_lifetime` (không đổi được).
3. Name: "KeepSift Pro", mô tả ngắn nêu rõ mua một lần, dùng mãi.
4. Purchase option: kiểu "Buy", đặt giá 4,99 USD và để Play quy đổi các nước. Không tạo offer, không bật consume.
5. Activate cho purchase option.
6. Settings → License testing: thêm email tester. Người này mua thử không bị tính tiền.

Kiểm tra: cài từ link Internal testing bằng tài khoản tester, `ProductDetails` của `pro_lifetime` trả về giá (kiểm khi có code billing, #65 trở đi).

## Bước 6. AdMob

1. AdMob → Apps → Add app → Android, chọn "No, the app isn't listed" (chưa có trên store). Tên "KeepSift". Sau khi app lên Play thì liên kết lại.
2. Ad units → Banner, tên `banner_results`. Ad units → Interstitial, tên `interstitial_after_cleanup`.
3. Ghi lại bốn ID bên dưới.
4. Privacy & messaging → European regulations → Create message → GDPR (loại "Consent / Manage options / Do not consent"), áp cho app KeepSift, publish. Chỉ GDPR; bỏ qua US states.

Code dev luôn dùng test ID của Google. ID thật chỉ vào build release (#83), và `google_mobile_ads` cùng AdMob app ID trong manifest thuộc issue ads sau; thiếu AdMob app ID trong manifest thì app crash lúc khởi động.

## ID đã tạo (điền sau khi tạo xong)

ID của app và ad unit không bí mật (nằm trong APK).

| Mục | ID |
|---|---|
| AdMob app ID | `ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX` |
| `banner_results` | `ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX` |
| `interstitial_after_cleanup` | `ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX` |
| Product ID | `pro_lifetime` |

Không ghi email tester, mật khẩu hay đường dẫn keystore vào đây.

## Tiêu chí hoàn thành (#64)

- [ ] `pro_lifetime` active, mua thử được từ track Internal testing
- [ ] Có AdMob app ID và hai ad unit ID (bảng trên đã điền)
- [ ] GDPR message đã publish

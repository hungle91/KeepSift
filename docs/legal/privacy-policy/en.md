# KeepSift Privacy Policy

**English** · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Last updated: 9 December 2026

KeepSift is an Android app that shows what fills your phone's storage, finds duplicate and similar photos, and helps you free space. This policy explains what data the app handles, what leaves your phone, and the choices you have. It is available in 20 languages; the English version is the authoritative one.

## Short version

- Your photos, videos, audio files and their hashes are analyzed on your phone and are never uploaded.
- There is no account and no sign-in. We run no servers of our own.
- Data leaves your phone only through Google services: ads in the free version, Google Play purchases, and, only if you turn on "Send anonymous data", usage statistics and crash reports.
- You can turn "Send anonymous data" off at any time in Settings, and change your ad choices in Settings › "Ad privacy choices" where it is shown.

## 1. Who we are

KeepSift is published by Xocami Studio, the trading name of Lê Viết Hùng, an individual developer based in Vietnam. Lê Viết Hùng is the controller of the personal data described in this policy ("we", "us").

Contact: [support@xocami.com](mailto:support@xocami.com)

## 2. Data that stays on your phone

### 2.1 Permissions

- **Photos and videos.** Needed to measure the space they take, list videos by size, and find duplicate and similar photos. On Android 14 and later you can allow only selected photos; the app then works with those only. On Android 11 and 12 the app asks for storage access instead, which it uses only for media files.
- **Audio.** Asked only when you open the Audio category.
- **Notifications.** Asked only when you tap the button on the scan screen, to show scan progress.
- **Photo location.** Asked only when you open the photo compression screen. The app uses it only to copy the place where a photo was taken from the original photo to its compressed copy. The location stays on your phone and is never sent anywhere. It is optional: if you refuse, the compressed copies have no location and compression still works.

The app reads files only through Android's media library (MediaStore). It does not ask for access to all files, your device location, your contacts or your accounts.

### 2.2 What the app stores on your phone

- An index of your media: the media library ID, type, size, width and height, dates, album and folder name, and whether an item is a favorite or a screenshot.
- Hashes of photos (SHA-1 checksums and perceptual hashes), with sharpness and brightness values, used to find duplicate and similar photos.
- Groups of duplicate photos, the photo suggested to keep, and the reason for the suggestion.
- Cleanup history: date, action, number of items and size.
- Compression records: which original photo each compressed copy came from, so that the app does not suggest an original and its copy as duplicates and can offer to move the originals to the trash. The compressed copies are ordinary photos saved in `Pictures/KeepSift/`; uninstalling the app does not delete them.
- Settings: whether you have seen the welcome screen, the "Send anonymous data" switch, whether KeepSift Pro is unlocked, your language choice, and the consent choices kept by Google's consent form.

None of this is sent to us or to anyone else. The index, hashes, groups and cleanup history are excluded from Android backup. If backup is on for your device, Android may back up the settings to your Google account under Google's terms.

### 2.3 Deleting files

"Move to trash" moves files to Android's system trash, which keeps them for up to 30 days; they still take space there. "Delete for good" deletes files permanently. Both actions need your confirmation in an Android dialog.

Uninstalling the app, or clearing its storage in Android settings, deletes all the data the app stores on your phone. It does not delete your photos, videos or audio files.

## 3. Data that leaves your phone

### 3.1 Ads in the free version (Google AdMob)

The free version shows banner ads on some screens, such as scan results, and at most one full-screen ad per session after you finish a cleanup. Ads never appear while a scan or cleanup is running. With KeepSift Pro the app does not load ads.

To show ads, Google AdMob collects data from your device: IP address (from which an approximate location can be inferred), advertising ID and app set ID, interactions with ads, and diagnostic and crash data of the ads software. Google uses this data to show and measure ads, to prevent fraud and, where you allow it, to personalize ads. Google acts as an independent controller of this data. See [how Google uses information from apps that use its services](https://policies.google.com/technologies/partner-sites).

Your choices:

- **European Economic Area, United Kingdom and Switzerland.** Google's consent form asks for your choice before ads use your data. If you do not consent, Google may show limited or non-personalized ads. You can change your choice in Settings › "Ad privacy choices".
- **US states with privacy laws.** Google's form lets you opt out of the "sale" or "sharing" of your data for personalized ads. Open it in Settings › "Ad privacy choices".
- **Everywhere.** In your phone's Android settings you can delete or reset your advertising ID, which stops ad personalization based on it.

The app starts the ads service only after it has checked your consent status.

### 3.2 Purchases (Google Play)

KeepSift Pro is sold through Google Play. Google processes the payment and your Google account details under the [Google Privacy Policy](https://policies.google.com/privacy); we never receive your payment card details. The app asks Google Play on your phone whether you own Pro and saves the answer on the phone. Google gives us limited order information, such as the order number, date, price and country, which we use only to handle refunds and keep accounting records.

### 3.3 Usage statistics and crash reports (Google Firebase), only if you turn them on

The "Send anonymous data" switch is off by default. You can turn it on or off on the welcome screen and in Settings. While it is off, the app sends no usage statistics or crash reports.

While it is on, the app sends:

- **Usage events (Google Analytics for Firebase):** scan started and finished (with item counts and duration in ranges), number of duplicate groups found (in ranges), size of a selection (in ranges), cleanup confirmed (action and item count in ranges), restore from trash, photos compressed (compression level, number of copies and share of space saved, in ranges), KeepSift Pro screen opened (from where), purchase completed, ad shown (type), and the app language. Analytics also records automatic events, such as first open, session start, app update, in-app purchase and engagement time, with device model, Android version, app version and country or region.
- **Crash reports (Firebase Crashlytics):** what went wrong in the code, device model, Android version, app version, free memory and storage, and the time of the crash.

Both services use random IDs created for each installation of the app. The data is not linked to your name or email address, but because of these IDs it is pseudonymous rather than fully anonymous. The app never sends file names, folder paths, photos, hashes, location or your advertising ID through these services.

Google processes this data as our service provider. We have turned off the Google Analytics settings that would let Google use the data for its own purposes, and turned off Google signals. Turning the switch off stops sending from that moment.

### 3.4 Emails you send us

If you email us, for example with "Report a translation error" (which fills in the app language and version), we receive your email address and what you write. We use it only to answer you and fix problems.

## 4. Legal bases (European Economic Area, United Kingdom and Switzerland)

- **Consent:** usage statistics and crash reports; personalized ads and storing or reading ad data on your device, through Google's consent form. You can withdraw consent at any time, as described above.
- **Legitimate interests:** showing limited or non-personalized ads to fund the free version, preventing ad fraud, and answering your emails.
- **Contract:** selling KeepSift Pro and restoring your purchase.
- **Legal obligation:** keeping accounting records of purchases.

## 5. Who receives data

We do not sell your data for money. Data leaves your phone only to Google, for the purposes in section 3: Google AdMob and Google Play as independent controllers, and Google Firebase as our service provider. We may disclose data if the law requires it.

## 6. International transfers

Google processes data on servers in the United States and other countries. Where the law requires, these transfers rely on safeguards such as standard contractual clauses. Emails you send us are processed in Vietnam.

## 7. How long data is kept

| Data | Kept |
|---|---|
| Data on your phone (section 2) | Until you delete it, clear the app's storage or uninstall the app |
| Usage events (Analytics) | 2 months; summary reports without IDs may be kept longer |
| Crash reports (Crashlytics) | 90 days |
| Ad data (AdMob) | Under Google's policies |
| Order information | As long as accounting and tax law requires |
| Emails | As long as needed to handle your request |

## 8. Your rights

Depending on where you live, you may have the right to access, correct or delete your personal data, to restrict or object to its processing, to data portability, and to withdraw consent. To use them, email us.

Because the app has no account, we hold almost nothing that identifies you, and we may not be able to find the data that relates to you in Google's services. The controls that work right away are on your phone: the "Send anonymous data" switch, "Ad privacy choices", your Android advertising ID settings, and uninstalling the app.

We answer within the time the applicable law sets.

### European Economic Area, United Kingdom and Switzerland

You also have the right to lodge a complaint with your data protection authority.

### US states with privacy laws

Residents of California and other states with privacy laws may have the right to know what personal information is collected, to delete and correct it, and to opt out of its "sale", "sharing" or use for targeted advertising. We do not sell personal information for money, but personalized ads in the free version may count as "selling", "sharing" or targeted advertising under these laws. To opt out, use Settings › "Ad privacy choices" where it is shown, or delete your advertising ID in Android settings. We will not treat you differently for using these rights. You may use an authorized agent.

In the last 12 months, the categories of personal information collected through the app were: identifiers (advertising ID, app set ID, installation IDs, IP address); internet or other network activity (interactions with the app and with ads); approximate location (from the IP address); and commercial information (purchase of KeepSift Pro). They come from your device and from Google Play, for the purposes in section 3. We do not knowingly sell or share the personal information of people under 16.

### Vietnam

Under the Law on Personal Data Protection No. 91/2025/QH15 and Decree No. 356/2025/ND-CP, you have the right to be informed, to give and withdraw consent, to access, correct and delete your data, to restrict and object to processing, and to complain and seek remedies.

### Other countries

You may have rights under your local law. Email us and we will help.

## 9. Children

KeepSift is not intended for children. We do not knowingly collect personal data from children under 13 (under 16 in the European Economic Area). If you believe a child has sent us data, email us and we will delete it.

## 10. Security

Photo analysis runs on your phone, inside Android's app sandbox. Data sent to Google travels over encrypted connections. We run no servers of our own that could be breached. No system is perfectly secure, but we keep the data that leaves your phone to the minimum described here.

## 11. Changes to this policy

When we change this policy, we post the new version at the same address with a new date. If a change needs your new consent, for example because the app would start collecting a new kind of data, the app will ask you before collecting it.

## 12. Contact

Questions or requests: [support@xocami.com](mailto:support@xocami.com)

See also the [Terms of Use](../terms-of-use/en.md).

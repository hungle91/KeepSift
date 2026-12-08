# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

KeepSift is an offline-first Android storage analyzer: show what fills the phone, find duplicate and similar photos, preview the space freed, then delete with a stated reason. One developer, no backend, no login, one-time Pro purchase. Flutter UI over a Kotlin native core.

## Working rules

- Talk to the user in Vietnamese. Use another language only when the user asks.
- Save every document you create in `docs/`. Ask the user before saving one anywhere else.
- Keep code comments to a minimum: only to explain a reason the code cannot show.
- When a code change alters logic that a document describes, update that document after the code.
- When you add a new `.md` document, add it to the list under Documents with what it is for.

## Documents

- [GLOSSARY.md](GLOSSARY.md): domain terms and the words to avoid (in Vietnamese). Use its terms in issues, code names and UI copy.
- [docs/SYSTEM_DESIGN.md](docs/SYSTEM_DESIGN.md): the spec (in Vietnamese). Code comments cite its sections as `§n`. Read the relevant section before implementing a feature. `[HYP]` marks unverified assumptions; `[DECISION]` marks changeable design choices.
- [docs/design/DESIGN_TOKENS.md](docs/design/DESIGN_TOKENS.md): color roles, type scale, spacing, radius and UI content, accessibility and brand rules (in Vietnamese). Read before building or changing screens.
- [docs/design/FEATURE_MATRIX.md](docs/design/FEATURE_MATRIX.md): feature codes, priorities, target users, screen mapping and open design questions (in Vietnamese). Read before designing or building a screen.
- [docs/design/USER_FLOWS.md](docs/design/USER_FLOWS.md): navigation structure, screen codes `S..` and user flows in Mermaid (in Vietnamese). Read before adding a screen or changing navigation.
- [docs/design/DESIGN_SYSTEM.md](docs/design/DESIGN_SYSTEM.md): chosen visual direction, token usage and shared components, extending DESIGN_TOKENS.md (in Vietnamese). Read before building a component.
- [docs/design/SCREENS.md](docs/design/SCREENS.md): per-screen layout, components, states and interactions, with HTML mockups in `docs/design/prototype/` (in Vietnamese). Read before building a screen.
- [docs/TRANSLATION_GLOSSARY.md](docs/TRANSLATION_GLOSSARY.md): the glossary terms in the 20 languages as they stand in the ARB files, with the rules for keeping one word per concept (in Vietnamese). Read before adding or reviewing a translation.
- [docs/DHASH_CALIBRATION.md](docs/DHASH_CALIBRATION.md): dHash precision/recall by T and W on the synthetic photo set, how to rerun it, the T, W choice for §5.3, and the cost of grouping every pair in a full-library scan against a BK-tree (in Vietnamese).
- [docs/TRASH_DEVICE_TEST.md](docs/TRASH_DEVICE_TEST.md): how to run the debug-only trash probe, per-device results for trash, restore, delete and trash listing, the batch limit, and restore and delete of videos and other apps' photos from S10 (in Vietnamese).
- [docs/CATEGORY_DEVICE_TEST.md](docs/CATEGORY_DEVICE_TEST.md): how S07 was checked against the real MediaStore and what was seen, emulator only so far (in Vietnamese).
- [docs/INSTRUMENTED_TEST.md](docs/INSTRUMENTED_TEST.md): what the instrumented tests on the real MediaStore cover, how to run them with `tool/instrumented_test.sh`, why the host sets each permission state, and per-API results (in Vietnamese).
- [docs/THUMBNAIL_BENCHMARK.md](docs/THUMBNAIL_BENCHMARK.md): how to run the debug-only `loadThumbnail` benchmark and its results, emulator only so far (in Vietnamese).
- [docs/PLAY_DATA_SAFETY.md](docs/PLAY_DATA_SAFETY.md): draft Data safety answers and the photo/video permission declaration for Play Console (in Vietnamese). Update when a permission, SDK or analytics event changes.
- [docs/PLAY_CONSOLE_SETUP.md](docs/PLAY_CONSOLE_SETUP.md): steps and decisions to create the Play Console app, the `pro_lifetime` product, the AdMob app and ad units, and the upload keystore signing (in Vietnamese). Holds the AdMob IDs once created.
- [docs/legal/privacy-policy/en.md](docs/legal/privacy-policy/en.md): the public privacy policy, one file per app language in `docs/legal/privacy-policy/` (`<code>.md` as in the ARB file names). `en.md` is authoritative; the other 19 are AI translations, back-translated and checked for es, fr, de, pt, it, nl, pl and vi only. Change `en.md` first, then every translation, when a permission, SDK, analytics event or console setting in PLAY_DATA_SAFETY.md changes. Rendered by the website at `/privacy/` (docs/WEBSITE.md), not deployed yet.
- [docs/legal/terms-of-use/en.md](docs/legal/terms-of-use/en.md): the Terms of Use, one file per app language in `docs/legal/terms-of-use/`, with the same translation rules. Rendered by the website at `/terms/`; not linked from the app yet.
- [docs/WEBSITE.md](docs/WEBSITE.md): the product website in `web/IntroductionPage` (plain HTML, CSS and JS; generated pages are committed): how `?lang=` picks one of the 20 languages, how `node tools/build.mjs` turns `docs/legal` into `/privacy/` and `/terms/`, commands, Cloudflare Pages settings, and how to update copy and screenshots (in Vietnamese).
- [docs/APK_FEATURE_ANALYSIS.md](docs/APK_FEATURE_ANALYSIS.md): background research on competitor APKs behind the product and scope choices (in Vietnamese).
- [docs/agents/issue-tracker.md](docs/agents/issue-tracker.md): how skills read and write GitHub issues.
- [docs/agents/triage-labels.md](docs/agents/triage-labels.md): triage role to label mapping.
- [docs/agents/domain.md](docs/agents/domain.md): how skills use the glossary and ADRs.

## Commands

```
flutter pub get
dart run pigeon --input pigeons/core_api.dart   # after editing the bridge definition
dart format lib/data/core_api.g.dart            # right after pigeon; CI compares the formatted file
dart run tool/gen_pseudo.dart                   # after editing app_en.arb, before gen-l10n
flutter gen-l10n                                # after editing ARB files
dart run tool/gen_native_strings.dart           # after editing ARB keys marked x-native
dart run tool/check_arb.dart                    # ARB keys, placeholders, plural forms; CI blocks on errors
dart run tool/gen_testset.dart [seed] [dir]     # labeled photo set for dHash tuning, in build/testset (§11)
cd android && ./gradlew :app:testDebugUnitTest  # Kotlin unit tests; gradlew appears after a flutter build
cd android && ./gradlew :app:testDebugUnitTest --tests "*DHashCalibration*" -Pdataset=../../build/testset --rerun   # dHash tables (docs/DHASH_CALIBRATION.md)
cd android && ./gradlew :app:testDebugUnitTest --tests "*SimilarGroupsBenchmark*" -Pbenchmark=true --rerun   # full-library grouping time (docs/DHASH_CALIBRATION.md)
bash tool/instrumented_test.sh                  # instrumented tests on the one connected emulator (docs/INSTRUMENTED_TEST.md)
flutter analyze                                 # excludes android/**
flutter test
flutter test test/logic/what_if_test.dart       # one file
flutter test test/golden --update-goldens       # after a UI or ARB change moves a screen; review the PNG diff, then commit (§16.8)
flutter test --plain-name "Arabic is right-to-left"   # one test
flutter run
flutter run --dart-define=PSEUDO_LOCALE=true    # debug only: pseudo-locale (§16.8)
flutter run --dart-define=UMP_EEA=true [--dart-define=UMP_TEST_DEVICE=<hash from logcat>]   # debug only: UMP as in the EEA
```

## Current state


Early. `MainActivity` registers `CoreHostApiImpl`, `PermissionHostApiImpl` (photo/video, audio and notification permission, app settings) and the `scanEvents` channel. Photo/video access has four states (granted, limited, denied, permanently denied, #34); `index/MediaAccess.kt` computes the first three for both the bridge and `MediaIndexer`. `getStorageSummary`, `startScan(standard)`, `cancelScan`, `takeOpenScanRequest`, `lastResult`, `mediaItems`, `thumbnail` (photo or video), `trash`, `deletePermanently`, `restore` and `trashItems` work; `startScan(fullLibrary)` throws `unimplemented`. `core/scan/` runs the standard scan end to end (`Scanner` once per process, `StandardScan`, §4), inside the `dataSync` foreground service `ScanService` that `ScanNotification` starts, stops and shows as N01 (#27, §10): `index/` (`MediaIndexer`, §5.1), `duplicate/` (stage 1 `ExactGroupFinder`, stage 2 `ThumbnailHasher`, `BurstGroupFinder` and `SimilarGroups.kt`, plus `SimilarGroupFinder` for the full-library scan, which no scan calls yet (#88), keeper and reason code in `Recommender.kt`, §5.3; `lib/logic/reason_text.dart` turns the code into text) and `db/` (Room for §6, schemas in `android/app/schemas/`); `stats/` (`StorageStatsProvider`, §5.2) serves `getStorageSummary`. In Dart, `ScanRepository` and `ScanViewModel` exist and the view model is provided at the app root, as is `MediaPermissionViewModel`, which reads photo/video access on launch and on every resume; its `grant()` asks the system, or opens app settings once permanently denied or, with limited access, once the system offers only its photo picker (`mediaNeedsSettings`). S02 Home shows the real storage figures and its Scan button opens S03 (`ui/scan_screen.dart`, #43), which follows the view model, cancels, and asks for the notification permission through `PermissionHostApi`. On a result S03 replaces itself with S04 (`ui/results_screen.dart`, #44), and a cancel pops back to S02. A tap on N01 reopens S03 through `AppShell`. S01 (`ui/onboarding_screen.dart`, #33) shows once, before S02: `SettingsRepository` (`shared_preferences`) keeps the seen flag and the anonymous-data switch (default off, no consumer yet); "Allow" calls `MediaPermissionViewModel.grant`. UMP never runs on S01: `AdsService` (provided with `SettingsRepository`, over `data/consent_client.dart` and `google_mobile_ads`) starts after `AppShell`'s first frame on each launch, updates consent, shows the form if required, then initializes Mobile Ads once `canRequestAds` holds; `AdsService.adsReady` turns on once Mobile Ads is initialized, and `AdSlot` (`ui/ad_slot.dart`, #68) after the second group on S04 loads a 320x50 banner then (`ConsentClient.loadBanner`; Pro, a running scan, an open cleanup dialog (`ResultsViewModel.cleaning`) or a failed load keep it away; `AdsService.preloadInterstitial` starts loading the interstitial when S09 opens and "Done" on S09 shows it through `showInterstitial` only if loaded and not yet shown this process, #69); with `EntitlementViewModel.isPro` at launch neither UMP nor Mobile Ads runs. Firebase (#71): `firebase_core`, `firebase_analytics` and `firebase_crashlytics` with the Gradle plugins `google-services` and `crashlytics`; `main()` calls `Firebase.initializeApp()` (reads `android/app/google-services.json`), and the manifest turns Analytics, Crashlytics and Analytics ad-ID collection off, so nothing is sent yet and debug never sends; `Analytics` (`logic/analytics.dart`, over `data/analytics_client.dart`, #73) logs the §13 events (`scan_started/completed`, `groups_found` from `ScanViewModel`; `selection_whatif`, `delete_confirmed` in `runCleanup`/`runCategoryCleanup`; `trash_restore` after an Undo on S09 or a restore on S10; `paywall_view` from S17; `purchase_success` from `EntitlementViewModel`; `ad_impression` from `AdsService`, banner by the SDK's impression callback and interstitial once `show` returns) with counts, bytes and durations as buckets only, and the resolved app language as the `app_language` user property from `MaterialApp.builder`. `TelemetryClient` (`data/telemetry_client.dart`, #72) turns Analytics and Crashlytics collection on or off: `main()` applies the saved anonymous-data value at launch and `SettingsViewModel.setAnalytics` applies it at once after each save (a failed save applies the saved value); debug builds always apply off. The AdMob app ID comes from `manifestPlaceholders["admobAppId"]` (Google's test ID in debug). S02 shows the last scan result as a `SuggestionCard` that opens S04, or a "never scanned" card, and under it an outlined `SuggestionCard` with what the trash holds while it holds anything (#54), which switches to the Trash tab (`AppShell.select`). S04 lists the duplicate and burst groups with filter chips, thumbnails and a selection (`ResultsViewModel` at the app root, exact groups pre-selected) and a `WhatIfBar`; S05 (`ui/group_screen.dart`, #46) lists one card per photo of a group, shares the selection with S04, and "Keep this photo" reorders the group in `ResultsViewModel.setKeeper`; S06 (`ui/compare_screen.dart`, #47) compares the kept photo with the others (swipe or Previous/Next, pinch zoom, 2048 px preview via `MediaRepository.photo`), with a select box and "keep the lower photo instead" when opened from a group, and `AdSlot` waits for ads. S02 and S04 show `LimitedAccessBanner` (G5) while access is limited. The "Khác" row on S02 opens the S08 sheet (`ui/other_sheet.dart`, #41); its "Cho phép tất cả" shows only while access is limited, since audio access is asked for only on S07 (#58). S02 also shows a `StateView` with "Allow" in place of categories and Scan while access is denied, a note under the categories while audio access is missing (#39), and, while a scan runs, a progress card on top with its button reading "View progress", which reopens S03 without starting a scan (#40). "Move to trash" (#49) and "Delete for good" (#50) on S04 and S05 (§5.4) run `CleanupViewModel` over `CleanupRepository`, with a `CleanupAction`: Dart splits the selection into batches of 2000, and `core/action/ActionExecutor` opens one system dialog per batch (`MainActivity` forwards `onActivityResult`), reads each item again (`asks`, `settle`), and in `CleanupStore.kt` drops the moved and vanished ids from `media_index`, `hash_cache` and `dup_group` and writes `cleanup_log`. `ResultsViewModel.removeItems` drops them in memory, keeping the user's keepers and selection, and `ScanViewModel.refresh` rereads the stored result for S02. S09 (`ui/cleanup_screen.dart`) replaces the screens above S02 after the first agreed dialog and shows loading, success or partial failure with `ResultSummary` (C10), and after a delete the free space read again; its Undo (#51) runs `CleanupViewModel.undo` over `restore`, which puts the items back in `media_index` and, from the `Removals` that `ActionExecutor` keeps since the last scan, their groups in `dup_group`; `ResultsViewModel.restore` brings S04 back to its snapshot taken before the cleanup, and S09 then opens S04, or S07 of the same kind when the cleanup started there. "Empty the trash" opens the Trash tab (`AppShell.page`). The Trash tab is S10 (`ui/trash_screen.dart`, #52, #53): `TrashViewModel` at the app root lists `trashItems` (every photo, video and audio file MediaStore shows the app in the system trash, latest moved first), sums what the trash holds and reads again whenever the tab shows, the app resumes on it, or photo access changes. It also holds the selection (a tap on a row, or "Select all"; a read drops ids that left the trash and never adds one) and runs `restoreSelected` and `deleteSelected` in batches of 2000 over `CleanupRepository`, for photos, videos and audio: `ActionExecutor` looks each id up in `MediaStore.Files` for its kind, trash state and size, so `cleanup_log` bytes come from MediaStore, not the index. S10 shows `WhatIfBar.inTrash` while something is selected and reports with a `SnackBar`, never S09; after a restore `ResultsViewModel.reload` reads the stored result again (the keepers and selection set on S04 go), after a delete `removeItems` drops the ids. Its "Cleanup history" opens S11 (`ui/history_screen.dart`, #55): `HistoryViewModel` over `HistoryRepository` reads `cleanupHistory` once on open (every `cleanup_log` row, newest first, and the bytes freed by permanent deletes) and shows loading, empty, error and the list, read only. The Photos and Videos rows on S02 open S07 (`ui/category_screen.dart`, #57): `CategoryViewModels` at the app root hold one list per kind, read from MediaStore through `categoryPage` (largest first, 100 per page, keyset on size and id) with a selection that outlives the screen, a `WhatIfBar` and the two cleanup buttons through `runCategoryCleanup`; a tap on a photo opens S06 and on a video the system player (`openMedia`). The Audio row opens S07 for audio (#58): `CategoryViewModels.audioAccess` (`MediaPermissionViewModel.audio` over `PermissionHostApi.audioPermission` and `requestAudioPermission`) asks once each time S07 opens while plainly denied, a refusal shows a `StateView` whose button asks again or, once permanently denied, opens app settings, and the list has the same selection and cleanup as photos and videos (#126), a tap opens the system player; S02 reads its summary again on the way back. `ActionExecutor`, `trashItems` and S10 take audio too (`CLEANABLE_TYPES`, `TrashItem.kind`); a restored audio file does not go back into `media_index`. The Settings tab is S17 (`ui/settings_screen.dart`, #60): five or six rows, "Language" (S18), "Cleanup history" (S11), the anonymous-data switch, "Ad privacy choices" (only while UMP reports privacy options required and not Pro, #65), "Privacy policy" and "Report a translation error" (#62), which opens a `mailto:` to `supportEmail` (support@xocami.com) with the shown translation (`localeName`) and `CoreHostApi.appVersion` filled in, no string key. `SettingsViewModel` at the app root holds the switch for S01 and S17 (a failed save puts it back) and `offline` (`OfflineLink`): `openPolicy` and `openAdChoices` check `connectivity_plus` first and, offline, show a `StatusBanner` instead of opening; "Try again" or a resume with a network clears it. Its first row, "Language", opens S18 (`ui/language_screen.dart`, #61): "System default" then the 20 languages by native name (`logic/app_languages.dart`), a tap applies at once and stays. `LocaleViewModel` at the app root mirrors the language Android keeps (`core/locale/AppLocale.kt`: `LocaleManager` on 13+, its own prefs on 11–12) through `CoreHostApi.appLocale`/`setAppLocale`, read in `main()` before the first frame and again on a locale change or resume, and sets `MaterialApp.locale`; N01 strings follow it on 11–12 too. Pro (#66, #67, §7.6): `EntitlementViewModel` at the app root (eager) over `EntitlementRepository` (`in_app_purchase`, Play Billing 9.1) starts from the `pro_owned` flag in `shared_preferences`, then asks Play (`queryPastPurchases`) on launch and on every resume and follows `purchaseStream`; it gives `status` (free, pending, pro), `loadPrice`, `buy` (with `buyFailed`) and `restorePurchase` (restored, not found, failed), and acknowledges purchases. S16 (`ui/pro_screen.dart`, #67) is a full-screen dialog opened by `ProScreen.page()`, which pops `true` when Pro is on as the user leaves: the Free/Pro table of what shipped (ads off), the price from Play, "Restore purchase" and the buy button, with banners for no price, pending, nothing to restore, a failed buy, and a success view; only S17 opens it, since no Pro feature has shipped. S17 shows "KeepSift Pro" and "Restore purchase" rows first, the latter answering with a `SnackBar`. `AdsService` and the S17 "Ad privacy choices" row read `isPro`. Instrumented tests (`android/app/src/androidTest/`, #81) run the scan, the cleanup actions and the no-access and limited-access cases on the real MediaStore through `tool/instrumented_test.sh`, locally and in `.github/workflows/instrumented.yml`; the debug-only `ActionTestActivity` hosts `ActionExecutor` for them. `compress/` and `rule/` under `android/app/src/main/kotlin/com/xocami/keepsift/core/` hold only a README naming their component and design section.

## Architecture

- **Layers:** `lib/ui` → `lib/logic` (`ChangeNotifier` view models via `provider`, plus pure Dart such as the What-if sum) → `lib/data` (repositories that hide the native bridge). No router package; use `Navigator`.
- **Bridge:** [pigeons/core_api.dart](pigeons/core_api.dart) is the only source. It generates `lib/data/core_api.g.dart` and `core/CoreApi.g.kt`; never edit those. One-shot calls go through `CoreHostApi`; scan progress and results stream through the `scanEvents` event channel as the sealed `ScanEvent`.
- **Native core:** MediaStore indexing, storage stats, two-stage duplicate detection (exact SHA-1, then dHash), trash/delete, Room cache, and later compression and WorkManager rules. It knows nothing about the UI.
- **No user-facing text from native:** it returns a reason code plus params (`DupGroup.reasonCode`, `reasonParams`) and Flutter builds the string from ARB. The exception is engine-less work such as notifications (§16.3): mark the key `"x-native": true` in `app_en.arb`; `res/values*/strings.xml` is generated, never edit it.

## Constraints that are easy to violate

- MediaStore only, addressed by ID and `Uri`. Never read `_data` or request `MANAGE_EXTERNAL_STORAGE`, `QUERY_ALL_PACKAGES`, `PACKAGE_USAGE_STATS` or `ACCESS_MEDIA_LOCATION` (§9).
- minSdk 30. `READ_MEDIA_AUDIO` is requested only when the user opens the audio category.
- Delete means move to system trash by default. Trashed files still occupy space, so the UI must separate "freed now" from "held in trash" (§7.5). Nothing is deleted without system confirmation.
- A scan error skips the item and counts it in `skippedCount`; it never makes the item a duplicate.
- Similar-photo thresholds favor precision over recall.
- Real progress only: no artificial delays. Ads never block a task and initialize only after UMP consent.
- Photos and hashes never leave the device; analytics carry no file names, paths or hashes.

## Screens follow the prototype

When you add or change a screen, match its mockup in `docs/design/prototype/` (one HTML file per screen code, listed in `index.html`).

- Before coding, read the mockup, that screen's section in `docs/design/SCREENS.md`, and the components it uses in `docs/design/DESIGN_SYSTEM.md`.
- Match layout, element order, components, button emphasis, and every state the mockup draws.
- Behavior comes from `SCREENS.md`; colors, type and spacing come from `docs/design/DESIGN_TOKENS.md` (category colors from `DESIGN_SYSTEM.md`), not from values copied out of the HTML.
- Sample numbers and Vietnamese strings in the mockup are placeholders; real strings come from ARB.
- If the screen or state has no mockup, or the mockup cannot be built as drawn or conflicts with the docs, ask the user before deviating. Once agreed, update the mockup and `SCREENS.md` too.

## UI and localization

- Import Material from `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`. For the same reason [lib/main.dart](lib/main.dart) builds `localizationsDelegates` by hand instead of using `AppLocalizations.localizationsDelegates`.
- `lib/l10n/app_en.arb` is the source; no hardcoded strings in widgets. Add each new key to every other ARB file (`app_en_XA.arb` is generated, never edit it), and commit the generated `app_localizations*.dart` files.
- English is the fallback locale (`preferred-supported-locales` in `l10n.yaml`).
- Arabic is RTL: use `start`/`end`, `EdgeInsetsDirectional` and `AlignmentDirectional`. Do not fix widths around translated text.
- A new language needs an ARB file and an entry in `android/app/src/main/res/xml/locales_config.xml`. Keep `bundle.language.enableSplit = false`.

## Agent skills

### Issue tracker

Issues and specs live in GitHub Issues of `hungle91/KeepSift` (`gh` CLI). See `docs/agents/issue-tracker.md`.

### Triage labels

The five default labels, unchanged. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

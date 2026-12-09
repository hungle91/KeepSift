# Bảng thuật ngữ dịch

Bảng thuật ngữ của SYSTEM_DESIGN §16.7 mục 1: mỗi thuật ngữ của [GLOSSARY.md](../GLOSSARY.md) ở 20 ngôn ngữ, để người dịch và người rà soát giữ một từ cho một khái niệm. Cột đầu của mỗi bảng là thuật ngữ tiếng Việt trong GLOSSARY; mỗi ô là bản dịch hiện có trong `lib/l10n/app_<mã>.arb` của khoá nguồn ghi dưới bảng. **Nguồn thật là ARB**: bảng chỉ là ảnh chụp ngày 2026-12-08; đổi bản dịch trong ARB thì sửa bảng theo.

## Quy tắc

- Một khái niệm, một từ, ở mọi khoá của một ngôn ngữ (cả câu dài như `cleanupTrashedBody`, `trashEmptyBody`, `historyEmptyBody`). Tìm bản dịch của thuật ngữ trong cột tương ứng rồi dùng đúng từ đó.
- **Khôi phục** (mục từ thùng rác) và **Hoàn tác** (`cleanupUndoButton`) là hai từ khác nhau trong mọi ngôn ngữ; **Khôi phục giao dịch mua** dùng từ của Khôi phục, thêm "giao dịch mua". Nếu một ngôn ngữ dễ dùng chung một từ cho cả hai thì phải chọn hai từ riêng: `zh_Hant_TW` từng dùng 復原 cho cả hai, nay 還原 là khôi phục và 復原 là hoàn tác.
- **Giải phóng ngay** chỉ nói về xoá vĩnh viễn; **Đang giữ trong thùng rác** không bao giờ gộp với nó (GLOSSARY, §7.5). Hai cụm này phải là hai từ khác nhau, không phải một từ với một phủ định.
- **Thùng rác** là thùng rác của hệ thống: dùng từ mà ngôn ngữ đó dùng cho thùng rác của hệ điều hành Android (ví dụ *Papelera*, *Corbeille*, *Papierkorb*), không dùng từ cho "rác" nói chung.
- **Ảnh giữ** (`Keep`) là hành động giữ ảnh trong nhóm, không phải "ảnh gốc"; **Bản gốc** (ảnh trong `DCIM/`) chỉ dùng ở `reasonKeepOriginal`.
- "Pro" và "KeepSift" không dịch. "What-if" không có bản dịch riêng: câu nói ra kết quả (`whatIfSelected`, `whatIfTrashNote`).
- Câu có placeholder giữ nguyên placeholder và thứ tự từ của ngôn ngữ đích; không nối chuỗi (SYSTEM_DESIGN §16.3).

## Bảng

### Thùng rác và khôi phục

| Ngôn ngữ | Thùng rác | Ảnh giữ | Khôi phục | Hoàn tác | Giải phóng ngay | Đang giữ trong thùng rác | Dọn thùng rác |
|---|---|---|---|---|---|---|---|
| `en` | Trash | Keep | Restore | Undo | Freed now | Held in the trash | Empty the trash |
| `vi` | Thùng rác | Giữ | Khôi phục | Hoàn tác | Đã giải phóng ngay | Đang giữ trong thùng rác | Dọn thùng rác |
| `es` | Papelera | Conservar | Restaurar | Deshacer | Liberado ya | Ocupado en la papelera | Vaciar la papelera |
| `fr` | Corbeille | Conserver | Restaurer | Annuler | Libéré maintenant | Occupé dans la corbeille | Vider la corbeille |
| `de` | Papierkorb | Behalten | Wiederherstellen | Rückgängig | Sofort frei | Im Papierkorb belegt | Papierkorb leeren |
| `pt` | Lixeira | Manter | Restaurar | Desfazer | Liberado agora | Ocupado na lixeira | Esvaziar a lixeira |
| `it` | Cestino | Tieni | Ripristina | Annulla | Liberato subito | Occupato nel cestino | Svuota il cestino |
| `nl` | Prullenbak | Bewaren | Terugzetten | Ongedaan maken | Nu vrijgemaakt | Bezet in prullenbak | Prullenbak legen |
| `pl` | Kosz | Zachowaj | Przywróć | Cofnij | Zwolnione od razu | Zajęte w koszu | Opróżnij kosz |
| `zh` | 回收站 | 保留 | 恢复 | 撤销 | 已立即释放 | 回收站中占用 | 清空回收站 |
| `zh_Hant_TW` | 垃圾桶 | 保留 | 還原 | 復原 | 已立即釋出 | 垃圾桶中佔用 | 清空垃圾桶 |
| `ja` | ゴミ箱 | 残す | 復元 | 元に戻す | すぐに解放 | ゴミ箱で保持中 | ゴミ箱を空にする |
| `ko` | 휴지통 | 유지 | 복원 | 실행취소 | 바로 확보됨 | 휴지통에 보관 중 | 휴지통 비우기 |
| `ru` | Корзина | Оставить | Восстановить | Отменить | Освобождено сразу | Занято в корзине | Очистить корзину |
| `ar` | المهملات | احتفاظ | استعادة | تراجع | تم تحريرها الآن | محفوظة في المهملات | إفراغ المهملات |
| `hi` | ट्रैश | रखें | वापस लाएँ | पहले जैसा करें | अभी खाली हुई जगह | ट्रैश में रखी जगह | ट्रैश खाली करें |
| `id` | Sampah | Simpan | Pulihkan | Urungkan | Langsung dibebaskan | Ditahan di sampah | Kosongkan sampah |
| `th` | ถังขยะ | เก็บไว้ | กู้คืน | เลิกทำ | ได้คืนทันที | ค้างอยู่ในถังขยะ | ล้างถังขยะ |
| `ms` | Sampah | Simpan | Pulihkan | Buat asal | Dibebaskan serta-merta | Ditahan dalam sampah | Kosongkan sampah |
| `tr` | Çöp kutusu | Sakla | Geri yükle | Geri al | Hemen boşaltılan | Çöp kutusunda tutulan | Çöp kutusunu boşalt |

Khoá nguồn: Thùng rác = `navTrash` ("Trash"), Ảnh giữ = `thumbKeep` ("Keep"), Khôi phục = `trashRestoreButton` ("Restore"), Hoàn tác = `cleanupUndoButton` ("Undo"), Giải phóng ngay = `cleanupFreedNow` ("Freed now"), Đang giữ trong thùng rác = `cleanupHeldInTrash` ("Held in the trash"), Dọn thùng rác = `cleanupEmptyTrashButton` ("Empty the trash").

### Quét, nhóm và danh mục

| Ngôn ngữ | Quét | Nhóm | Nhóm trùng 100% | Nhóm chụp liên tiếp | Ảnh | Video | Âm thanh | Khác |
|---|---|---|---|---|---|---|---|---|
| `en` | Scan | Photo group | 100% identical | Burst | Photos | Videos | Audio | Apps, system and other |
| `vi` | Quét | Nhóm ảnh | Trùng 100% | Chụp liên tiếp | Ảnh | Video | Âm thanh | Ứng dụng, hệ thống, khác |
| `es` | Analizar | Grupo de fotos | 100 % idénticas | Ráfagas | Fotos | Vídeos | Audio | Apps, sistema y otros |
| `fr` | Analyser | Groupe de photos | 100 % identiques | Rafales | Photos | Vidéos | Audio | Applis, système et autres |
| `de` | Scannen | Fotogruppe | 100 % identisch | Serienbilder | Fotos | Videos | Audio | Apps, System und Sonstiges |
| `pt` | Verificar | Grupo de fotos | 100% idênticas | Rajadas | Fotos | Vídeos | Áudio | Apps, sistema e outros |
| `it` | Scansiona | Gruppo di foto | Identiche al 100% | Scatti in sequenza | Foto | Video | Audio | App, sistema e altro |
| `nl` | Scannen | Fotogroep | 100% identiek | Serieopnamen | Foto’s | Video’s | Audio | Apps, systeem en overig |
| `pl` | Skanuj | Grupa zdjęć | 100% identyczne | Zdjęcia seryjne | Zdjęcia | Filmy | Dźwięk | Aplikacje, system i inne |
| `zh` | 扫描 | 照片组 | 100% 相同 | 连拍 | 照片 | 视频 | 音频 | 应用、系统和其他 |
| `zh_Hant_TW` | 掃描 | 相片群組 | 100% 相同 | 連拍 | 相片 | 影片 | 音訊 | 應用程式、系統及其他 |
| `ja` | スキャン | 写真グループ | 100% 同一 | 連続撮影 | 写真 | 動画 | 音声 | アプリ、システム、その他 |
| `ko` | 스캔 | 사진 그룹 | 100% 동일 | 연속 촬영 | 사진 | 동영상 | 오디오 | 앱, 시스템 및 기타 |
| `ru` | Сканировать | Группа фото | 100% одинаковые | Серийные снимки | Фото | Видео | Аудио | Приложения, система и другое |
| `ar` | فحص | مجموعة صور | متطابقة 100% | لقطات متتابعة | الصور | الفيديو | الصوت | التطبيقات والنظام وأخرى |
| `hi` | स्कैन करें | फ़ोटो समूह | 100% एक जैसी | लगातार खींची गई | फ़ोटो | वीडियो | ऑडियो | ऐप्स, सिस्टम और अन्य |
| `id` | Pindai | Grup foto | 100% identik | Foto berurutan | Foto | Video | Audio | Aplikasi, sistem, dan lainnya |
| `th` | สแกน | กลุ่มรูปภาพ | เหมือนกัน 100% | ถ่ายต่อเนื่อง | รูปภาพ | วิดีโอ | เสียง | แอป ระบบ และอื่น ๆ |
| `ms` | Imbas | Kumpulan foto | 100% serupa | Foto berturutan | Foto | Video | Audio | Aplikasi, sistem dan lain-lain |
| `tr` | Tara | Fotoğraf grubu | %100 aynı | Seri çekimler | Fotoğraflar | Videolar | Ses | Uygulamalar, sistem ve diğer |

Khoá nguồn: Quét = `scanButton` ("Scan"), Nhóm = `groupFallbackTitle` ("Photo group"), Nhóm trùng 100% = `filterExact` ("100% identical"), Nhóm chụp liên tiếp = `filterBurst` ("Burst"), Ảnh = `categoryImages` ("Photos"), Video = `categoryVideos` ("Videos"), Âm thanh = `categoryAudio` ("Audio"), Khác = `categoryOther` ("Apps, system and other").

### Dọn và Pro

| Ngôn ngữ | Chuyển vào thùng rác | Xoá vĩnh viễn | Lịch sử dọn | Pro | Khôi phục giao dịch mua |
|---|---|---|---|---|---|
| `en` | Move to trash · undo within 30 days | Delete for good · free {size} now | Cleanup history | KeepSift Pro | Restore purchase |
| `vi` | Chuyển vào thùng rác · hoàn tác trong 30 ngày | Xoá vĩnh viễn · giải phóng ngay {size} | Lịch sử dọn | KeepSift Pro | Khôi phục giao dịch mua |
| `es` | Mover a la papelera · deshacer en 30 días | Eliminar definitivamente · libera {size} ya | Historial de limpieza | KeepSift Pro | Restaurar compra |
| `fr` | Mettre à la corbeille · annulation sous 30 jours | Supprimer définitivement · libère {size} maintenant | Historique du nettoyage | KeepSift Pro | Restaurer l’achat |
| `de` | In den Papierkorb · 30 Tage rückgängig machbar | Endgültig löschen · {size} sofort frei | Bereinigungsverlauf | KeepSift Pro | Kauf wiederherstellen |
| `pt` | Mover para a lixeira · desfazer em até 30 dias | Excluir de vez · libera {size} agora | Histórico de limpeza | KeepSift Pro | Restaurar compra |
| `it` | Sposta nel cestino · annulla entro 30 giorni | Elimina definitivamente · libera {size} subito | Cronologia pulizia | KeepSift Pro | Ripristina acquisto |
| `nl` | Naar prullenbak · ongedaan maken binnen 30 dagen | Definitief verwijderen · maakt nu {size} vrij | Opschoongeschiedenis | KeepSift Pro | Aankoop herstellen |
| `pl` | Przenieś do kosza · cofnij w ciągu 30 dni | Usuń trwale · zwolnij {size} od razu | Historia czyszczenia | KeepSift Pro | Przywróć zakup |
| `zh` | 移至回收站 · 30 天内可撤销 | 彻底删除 · 立即释放 {size} | 清理记录 | KeepSift Pro | 恢复购买 |
| `zh_Hant_TW` | 移至垃圾桶 · 30 天內可復原 | 永久刪除 · 立即釋出 {size} | 清理紀錄 | KeepSift Pro | 還原購買 |
| `ja` | ゴミ箱へ移動 · 30日以内に元に戻せます | 完全に削除 · {size} をすぐに解放 | クリーンアップ履歴 | KeepSift Pro | 購入を復元 |
| `ko` | 휴지통으로 이동 · 30일 안에 실행취소 가능 | 완전히 삭제 · 지금 {size} 확보 | 정리 기록 | KeepSift Pro | 구매 복원 |
| `ru` | Переместить в корзину · отмена в течение 30 дней | Удалить навсегда · сразу освободить {size} | История очистки | KeepSift Pro | Восстановить покупку |
| `ar` | نقل إلى المهملات · تراجع خلال 30 يومًا | حذف نهائي · تحرير {size} الآن | سجل التنظيف | KeepSift Pro | استعادة عملية الشراء |
| `hi` | ट्रैश में भेजें · 30 दिन में वापस लाएँ | हमेशा के लिए हटाएँ · अभी {size} खाली करें | सफ़ाई का इतिहास | KeepSift Pro | खरीदारी बहाल करें |
| `id` | Pindahkan ke sampah · urungkan dalam 30 hari | Hapus permanen · bebaskan {size} sekarang | Riwayat pembersihan | KeepSift Pro | Pulihkan pembelian |
| `th` | ย้ายไปถังขยะ · เลิกทำได้ใน 30 วัน | ลบถาวร · ได้คืน {size} ทันที | ประวัติการล้าง | KeepSift Pro | กู้คืนการซื้อ |
| `ms` | Alih ke sampah · buat asal dalam 30 hari | Padam kekal · bebaskan {size} sekarang | Sejarah pembersihan | KeepSift Pro | Pulihkan pembelian |
| `tr` | Çöp kutusuna taşı · 30 gün içinde geri al | Kalıcı olarak sil · hemen {size} boşalt | Temizlik geçmişi | KeepSift Pro | Satın almayı geri yükle |

Khoá nguồn: Chuyển vào thùng rác = `whatIfTrashButton` ("Move to trash · undo within 30 days"), Xoá vĩnh viễn = `whatIfDeleteButton` ("Delete for good · free {size} now"), Lịch sử dọn = `historyTitle` ("Cleanup history"), Pro = `proTitle` ("KeepSift Pro"), Khôi phục giao dịch mua = `proRestoreButton` ("Restore purchase").

### Nén ảnh

| Ngôn ngữ | Đang nén ảnh | Tiến trình nén |
|---|---|---|
| `en` | Compressing photos | Compression progress |
| `vi` | Đang nén ảnh | Tiến trình nén |
| `es` | Comprimiendo fotos | Progreso de la compresión |
| `fr` | Compression des photos | Progression de la compression |
| `de` | Fotos werden komprimiert | Komprimierungsfortschritt |
| `pt` | Comprimindo fotos | Progresso da compressão |
| `it` | Compressione delle foto | Avanzamento della compressione |
| `nl` | Foto’s comprimeren | Compressievoortgang |
| `pl` | Kompresowanie zdjęć | Postęp kompresji |
| `zh` | 正在压缩照片 | 压缩进度 |
| `zh_Hant_TW` | 正在壓縮相片 | 壓縮進度 |
| `ja` | 写真を圧縮中 | 圧縮の進捗 |
| `ko` | 사진 압축 중 | 압축 진행률 |
| `ru` | Сжатие фото | Ход сжатия |
| `ar` | جارٍ ضغط الصور | تقدّم الضغط |
| `hi` | फ़ोटो कंप्रेस हो रही हैं | कंप्रेस होने की प्रगति |
| `id` | Mengompresi foto | Progres kompresi |
| `th` | กำลังบีบอัดรูปภาพ | ความคืบหน้าการบีบอัด |
| `ms` | Memampatkan foto | Kemajuan pemampatan |
| `tr` | Fotoğraflar sıkıştırılıyor | Sıkıştırma ilerlemesi |

Khoá nguồn: Đang nén ảnh = `compressNotificationTitle` ("Compressing photos"), Tiến trình nén = `compressNotificationChannel` ("Compression progress"). Chuỗi nén sau này (S12, S13) dùng cùng động từ "nén" của từng ngôn ngữ như trong hai cột này (#92).

## Ngôn ngữ đã rà soát

Không có người bản ngữ, nên nhóm ưu tiên của SYSTEM_DESIGN §16.7 mục 3 được **rà bằng AI** (một agent riêng cho mỗi ngôn ngữ) ngày 2026-12-08, không phải rà bản ngữ. Mỗi agent dịch ngược từng chuỗi về tiếng Anh để so với `app_en.arb`, kiểm tra thuật ngữ theo bảng trên, độ dài theo `@description` và dạng số nhiều, ưu tiên màn dọn, thùng rác, quyền và paywall. Rà bản ngữ thật vẫn chưa làm; lỗi sẽ đến từ nút "Báo lỗi bản dịch" (S17) sau phát hành.

| Ngôn ngữ | Cách rà | Số chuỗi sửa | Nội dung chính |
|---|---|---|---|
| `en` | AI | 0 (4 mô tả) | Không có lỗi trong chuỗi; sửa mô tả `categoryTitle`, `trashSelected`, `compareInfo*` |
| `es` | AI | 8 | Thống nhất *eliminar* thay cho *borrar* |
| `fr` | AI | 9 | Hợp số ít sau kích thước (`occupe`), khoảng trắng không ngắt trước dấu câu |
| `de` | AI | 3 | `Gratis` thay `Free`, `Pro wird aktiv`, "Versuche" |
| `pt` | AI | 9 | Thống nhất *excluir*, *celular*, *Próxima foto* (Brazil) |
| `it` | AI | 14 | `compareKeepLower` giữ "invece", `Acquisto unico`, dấu nháy cong |
| `nl` | AI | 25 | `de scherpste`, `de grootste`, dấu nháy cong |
| `pl` | AI | 4 | `onboardingControlBody` rõ là xoá, câu "Nie ma już grup…" |
| `vi` | AI | 5 | `Đang xoá vĩnh viễn`, `Xoá vĩnh viễn hoặc khôi phục`, quyền riêng tư về quảng cáo |

Các ngôn ngữ còn lại (`zh`, `zh_Hant_TW`, `ja`, `ko`, `ru`, `ar`, `hi`, `id`, `th`, `ms`, `tr`) chưa rà; riêng `zh_Hant_TW` đã sửa khôi phục và hoàn tác (#75).

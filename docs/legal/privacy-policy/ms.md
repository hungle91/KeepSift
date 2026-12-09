# Dasar Privasi KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · **Bahasa Melayu** · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Kemas kini terakhir: 9 Disember 2026

KeepSift ialah aplikasi Android yang menunjukkan perkara yang memenuhi storan telefon anda, mencari foto pendua dan foto hampir serupa, dan membantu anda membebaskan ruang. Dasar ini menerangkan data yang dikendalikan oleh aplikasi, data yang keluar dari telefon anda dan pilihan yang anda ada. Ini ialah terjemahan daripada [versi bahasa Inggeris](en.md). Jika terdapat perbezaan, versi bahasa Inggeris akan diguna pakai.

## Ringkasan

- Foto, video, fail audio anda dan cincangannya dianalisis pada telefon anda dan tidak pernah dimuat naik.
- Tiada akaun dan tiada log masuk. Kami tidak menjalankan pelayan kami sendiri.
- Data keluar dari telefon anda hanya melalui perkhidmatan Google: iklan dalam versi percuma, pembelian Google Play, dan, hanya jika anda menghidupkan “Hantar data tanpa nama”, statistik penggunaan dan laporan ranap.
- Anda boleh mematikan “Hantar data tanpa nama” pada bila-bila masa dalam Tetapan, dan menukar pilihan iklan anda dalam Tetapan › “Pilihan privasi iklan” jika pilihan itu dipaparkan.

## 1. Siapa kami

KeepSift diterbitkan oleh Xocami Studio, nama dagangan Lê Viết Hùng, seorang pembangun individu yang berpangkalan di Vietnam. Lê Viết Hùng ialah pengguna data bagi data peribadi yang diterangkan dalam dasar ini (“kami”).

Hubungi: [support@xocami.com](mailto:support@xocami.com)

## 2. Data yang kekal pada telefon anda

### 2.1 Kebenaran

- **Foto dan video.** Diperlukan untuk mengukur ruang yang digunakannya, menyenaraikan video mengikut saiz, dan mencari foto pendua dan foto hampir serupa. Pada Android 14 dan lebih baharu, anda boleh membenarkan foto yang dipilih sahaja; aplikasi kemudian hanya berfungsi dengan foto tersebut. Pada Android 11 dan 12, aplikasi meminta akses storan sebaliknya, dan menggunakannya untuk fail media sahaja.
- **Audio.** Diminta hanya apabila anda membuka kategori Audio.
- **Pemberitahuan.** Diminta hanya apabila anda mengetik butang pada skrin imbasan, untuk menunjukkan kemajuan imbasan.
- **Lokasi foto.** Diminta hanya apabila anda membuka skrin pemampatan foto. Aplikasi menggunakannya hanya untuk menyalin tempat foto diambil daripada foto asal ke salinan termampatnya. Lokasi kekal pada telefon anda dan tidak pernah dihantar ke mana-mana. Ia pilihan: jika anda menolak, salinan termampat tidak mempunyai lokasi dan pemampatan masih berfungsi.

Aplikasi membaca fail hanya melalui pustaka media Android (MediaStore). Aplikasi tidak meminta akses kepada semua fail, lokasi peranti anda, kenalan atau akaun anda.

### 2.2 Perkara yang disimpan oleh aplikasi pada telefon anda

- Indeks media anda: ID pustaka media, jenis, saiz, lebar dan tinggi, tarikh, nama album dan folder, dan sama ada sesuatu item ialah kegemaran atau tangkapan skrin.
- Cincangan foto (hasil tambah semak SHA-1 dan cincangan persepsi), berserta nilai ketajaman dan kecerahan, yang digunakan untuk mencari foto pendua dan foto hampir serupa.
- Kumpulan foto pendua, foto yang dicadangkan untuk disimpan, dan sebab cadangan itu.
- Sejarah pembersihan: tarikh, tindakan, bilangan item dan saiz.
- Rekod pemampatan: foto asal mana yang menjadi sumber setiap salinan termampat, supaya aplikasi tidak mencadangkan foto asal dan salinannya sebagai pendua dan boleh menawarkan untuk memindahkan foto asal ke tong sampah. Salinan termampat ialah foto biasa yang disimpan dalam `Pictures/KeepSift/`; menyahpasang aplikasi tidak memadamkannya.
- Tetapan: sama ada anda telah melihat skrin alu-aluan, suis “Hantar data tanpa nama”, sama ada KeepSift Pro telah dibuka kunci, pilihan bahasa anda, dan pilihan persetujuan yang disimpan oleh borang persetujuan Google.

Tiada satu pun daripada data ini dihantar kepada kami atau kepada sesiapa. Indeks, cincangan, kumpulan dan sejarah pembersihan dikecualikan daripada sandaran Android. Jika sandaran dihidupkan pada peranti anda, Android mungkin menyandarkan tetapan ke akaun Google anda di bawah terma Google.

### 2.3 Memadam fail

“Alih ke sampah” mengalihkan fail ke sampah sistem Android, yang menyimpannya sehingga 30 hari; fail itu masih menggunakan ruang di sana. “Padam kekal” memadam fail secara kekal. Kedua-dua tindakan memerlukan pengesahan anda dalam dialog Android.

Menyahpasang aplikasi, atau mengosongkan storannya dalam tetapan Android, memadam semua data yang disimpan oleh aplikasi pada telefon anda. Tindakan ini tidak memadam foto, video atau fail audio anda.

## 3. Data yang keluar dari telefon anda

### 3.1 Iklan dalam versi percuma (Google AdMob)

Versi percuma menunjukkan iklan sepanduk pada sesetengah skrin, seperti hasil imbasan, dan paling banyak satu iklan skrin penuh bagi setiap sesi selepas anda selesai membuat pembersihan. Iklan tidak pernah muncul semasa imbasan atau pembersihan sedang berjalan. Dengan KeepSift Pro, aplikasi tidak memuatkan iklan.

Untuk menunjukkan iklan, Google AdMob mengumpul data daripada peranti anda: alamat IP (yang daripadanya lokasi anggaran boleh disimpulkan), ID pengiklanan dan ID set aplikasi, interaksi dengan iklan, serta data diagnostik dan ranap perisian iklan. Google menggunakan data ini untuk menunjukkan dan mengukur iklan, mencegah penipuan dan, jika anda membenarkannya, memperibadikan iklan. Google bertindak sebagai pengguna data bebas bagi data ini. Lihat [cara Google menggunakan maklumat daripada aplikasi yang menggunakan perkhidmatannya](https://policies.google.com/technologies/partner-sites).

Pilihan anda:

- **Kawasan Ekonomi Eropah, United Kingdom dan Switzerland.** Borang persetujuan Google meminta pilihan anda sebelum iklan menggunakan data anda. Jika anda tidak memberikan persetujuan, Google mungkin menunjukkan iklan terhad atau iklan yang tidak diperibadikan. Anda boleh menukar pilihan anda dalam Tetapan › “Pilihan privasi iklan”.
- **Negeri di AS yang mempunyai undang-undang privasi.** Borang Google membolehkan anda menarik diri daripada “penjualan” (sale) atau “perkongsian” (sharing) data anda untuk iklan yang diperibadikan. Bukanya dalam Tetapan › “Pilihan privasi iklan”.
- **Di mana-mana sahaja.** Dalam tetapan Android telefon anda, anda boleh memadam atau menetapkan semula ID pengiklanan anda, yang menghentikan pemperibadian iklan berdasarkan ID tersebut.

Aplikasi memulakan perkhidmatan iklan hanya selepas memeriksa status persetujuan anda.

### 3.2 Pembelian (Google Play)

KeepSift Pro dijual melalui Google Play. Google memproses pembayaran dan butiran akaun Google anda di bawah [Dasar Privasi Google](https://policies.google.com/privacy); kami tidak pernah menerima butiran kad pembayaran anda. Aplikasi bertanya kepada Google Play pada telefon anda sama ada anda memiliki Pro dan menyimpan jawapannya pada telefon. Google memberi kami maklumat pesanan yang terhad, seperti nombor pesanan, tarikh, harga dan negara, yang kami gunakan hanya untuk mengendalikan bayaran balik dan menyimpan rekod perakaunan.

### 3.3 Statistik penggunaan dan laporan ranap (Google Firebase), hanya jika anda menghidupkannya

Suis “Hantar data tanpa nama” dimatikan secara lalai. Anda boleh menghidupkan atau mematikannya pada skrin alu-aluan dan dalam Tetapan. Semasa suis dimatikan, aplikasi tidak menghantar statistik penggunaan atau laporan ranap.

Semasa suis dihidupkan, aplikasi menghantar:

- **Peristiwa penggunaan (Google Analytics for Firebase):** imbasan dimulakan dan selesai (dengan bilangan item dan tempoh dalam julat), bilangan kumpulan pendua yang ditemui (dalam julat), saiz pilihan (dalam julat), pembersihan disahkan (tindakan dan bilangan item dalam julat), pemulihan daripada sampah, foto dimampatkan (tahap pemampatan, bilangan salinan dan bahagian ruang yang dijimatkan, dalam julat), skrin KeepSift Pro dibuka (dari mana), pembelian selesai, iklan ditunjukkan (jenis), dan bahasa aplikasi. Analytics juga merekodkan peristiwa automatik, seperti pembukaan pertama, permulaan sesi, kemas kini aplikasi, pembelian dalam aplikasi dan masa penglibatan, berserta model peranti, versi Android, versi aplikasi dan negara atau rantau.
- **Laporan ranap (Firebase Crashlytics):** perkara yang tidak kena dalam kod, model peranti, versi Android, versi aplikasi, memori dan storan yang kosong, dan masa ranap berlaku.

Kedua-dua perkhidmatan menggunakan ID rawak yang dicipta bagi setiap pemasangan aplikasi. Data tidak dikaitkan dengan nama atau alamat e-mel anda, tetapi disebabkan ID ini, data itu bernama samaran dan bukannya tanpa nama sepenuhnya. Aplikasi tidak pernah menghantar nama fail, laluan folder, foto, cincangan, lokasi atau ID pengiklanan anda melalui perkhidmatan ini.

Google memproses data ini sebagai pembekal perkhidmatan kami. Kami telah mematikan tetapan Google Analytics yang membolehkan Google menggunakan data itu untuk tujuannya sendiri, dan mematikan Google signals. Mematikan suis menghentikan penghantaran mulai saat itu.

### 3.4 E-mel yang anda hantar kepada kami

Jika anda menghantar e-mel kepada kami, contohnya dengan “Laporkan ralat terjemahan” (yang mengisi bahasa dan versi aplikasi), kami menerima alamat e-mel anda dan apa yang anda tulis. Kami menggunakannya hanya untuk menjawab anda dan membetulkan masalah.

## 4. Asas undang-undang (Kawasan Ekonomi Eropah, United Kingdom dan Switzerland)

- **Persetujuan:** statistik penggunaan dan laporan ranap; iklan yang diperibadikan serta penyimpanan atau pembacaan data iklan pada peranti anda, melalui borang persetujuan Google. Anda boleh menarik balik persetujuan pada bila-bila masa, seperti yang diterangkan di atas.
- **Kepentingan sah:** menunjukkan iklan terhad atau iklan yang tidak diperibadikan untuk membiayai versi percuma, mencegah penipuan iklan dan menjawab e-mel anda.
- **Kontrak:** menjual KeepSift Pro dan memulihkan pembelian anda.
- **Kewajipan undang-undang:** menyimpan rekod perakaunan pembelian.

## 5. Siapa yang menerima data

Kami tidak menjual data anda untuk wang. Data keluar dari telefon anda hanya kepada Google, bagi tujuan dalam seksyen 3: Google AdMob dan Google Play sebagai pengguna data bebas, dan Google Firebase sebagai pembekal perkhidmatan kami. Kami mungkin mendedahkan data jika dikehendaki oleh undang-undang.

## 6. Pemindahan antarabangsa

Google memproses data pada pelayan di Amerika Syarikat dan negara lain. Jika dikehendaki oleh undang-undang, pemindahan ini bergantung pada perlindungan seperti klausa kontrak standard. E-mel yang anda hantar kepada kami diproses di Vietnam.

## 7. Tempoh data disimpan

| Data | Disimpan |
|---|---|
| Data pada telefon anda (seksyen 2) | Sehingga anda memadamnya, mengosongkan storan aplikasi atau menyahpasang aplikasi |
| Peristiwa penggunaan (Analytics) | 2 bulan; laporan ringkasan tanpa ID mungkin disimpan lebih lama |
| Laporan ranap (Crashlytics) | 90 hari |
| Data iklan (AdMob) | Di bawah dasar Google |
| Maklumat pesanan | Selama yang dikehendaki oleh undang-undang perakaunan dan cukai |
| E-mel | Selama yang diperlukan untuk mengendalikan permintaan anda |

## 8. Hak anda

Bergantung pada tempat anda tinggal, anda mungkin mempunyai hak untuk mengakses, membetulkan atau memadam data peribadi anda, untuk menyekat atau membantah pemprosesannya, hak kemudahalihan data, dan hak untuk menarik balik persetujuan. Untuk menggunakan hak ini, hantar e-mel kepada kami.

Oleh sebab aplikasi tidak mempunyai akaun, kami hampir tidak menyimpan apa-apa yang mengenal pasti anda, dan kami mungkin tidak dapat mencari data yang berkaitan dengan anda dalam perkhidmatan Google. Kawalan yang berfungsi serta-merta ada pada telefon anda: suis “Hantar data tanpa nama”, “Pilihan privasi iklan”, tetapan ID pengiklanan Android anda dan menyahpasang aplikasi.

Kami menjawab dalam tempoh yang ditetapkan oleh undang-undang yang terpakai.

### Kawasan Ekonomi Eropah, United Kingdom dan Switzerland

Anda juga berhak membuat aduan kepada pihak berkuasa perlindungan data anda.

### Negeri di AS yang mempunyai undang-undang privasi

Penduduk California dan negeri lain yang mempunyai undang-undang privasi mungkin berhak mengetahui maklumat peribadi yang dikumpul, memadam dan membetulkannya, dan menarik diri daripada “penjualan”, “perkongsian” atau penggunaannya untuk pengiklanan bersasar (targeted advertising). Kami tidak menjual maklumat peribadi untuk wang, tetapi iklan yang diperibadikan dalam versi percuma mungkin dikira sebagai “penjualan”, “perkongsian” atau pengiklanan bersasar di bawah undang-undang ini. Untuk menarik diri, gunakan Tetapan › “Pilihan privasi iklan” jika pilihan itu dipaparkan, atau padam ID pengiklanan anda dalam tetapan Android. Kami tidak akan melayan anda secara berbeza kerana menggunakan hak ini. Anda boleh menggunakan ejen yang diberi kuasa.

Dalam 12 bulan yang lalu, kategori maklumat peribadi yang dikumpul melalui aplikasi ialah: pengecam (ID pengiklanan, ID set aplikasi, ID pemasangan, alamat IP); aktiviti internet atau rangkaian lain (interaksi dengan aplikasi dan dengan iklan); lokasi anggaran (daripada alamat IP); dan maklumat komersial (pembelian KeepSift Pro). Maklumat ini datang daripada peranti anda dan daripada Google Play, bagi tujuan dalam seksyen 3. Kami tidak dengan sengaja menjual atau berkongsi maklumat peribadi orang di bawah umur 16 tahun.

### Vietnam

Di bawah Undang-Undang Perlindungan Data Peribadi Bil. 91/2025/QH15 dan Dekri Bil. 356/2025/ND-CP, anda berhak untuk dimaklumkan, memberikan dan menarik balik persetujuan, mengakses, membetulkan dan memadam data anda, menyekat dan membantah pemprosesan, serta membuat aduan dan mendapatkan remedi.

### Negara lain

Anda mungkin mempunyai hak di bawah undang-undang tempatan anda. Hantar e-mel kepada kami dan kami akan membantu.

## 9. Kanak-kanak

KeepSift tidak bertujuan untuk kanak-kanak. Kami tidak dengan sengaja mengumpul data peribadi daripada kanak-kanak di bawah umur 13 tahun (di bawah umur 16 tahun di Kawasan Ekonomi Eropah). Jika anda percaya seorang kanak-kanak telah menghantar data kepada kami, hantar e-mel kepada kami dan kami akan memadamnya.

## 10. Keselamatan

Analisis foto berjalan pada telefon anda, di dalam kotak pasir aplikasi Android. Data yang dihantar kepada Google bergerak melalui sambungan yang disulitkan. Kami tidak menjalankan pelayan kami sendiri yang boleh dicerobohi. Tiada sistem yang selamat sepenuhnya, tetapi kami mengehadkan data yang keluar dari telefon anda kepada tahap minimum yang diterangkan di sini.

## 11. Perubahan pada dasar ini

Apabila kami mengubah dasar ini, kami menyiarkan versi baharu di alamat yang sama dengan tarikh baharu. Jika sesuatu perubahan memerlukan persetujuan baharu anda, contohnya kerana aplikasi akan mula mengumpul jenis data baharu, aplikasi akan bertanya kepada anda sebelum mengumpulnya.

## 12. Hubungi

Soalan atau permintaan: [support@xocami.com](mailto:support@xocami.com)

Lihat juga [Terma Penggunaan](../terms-of-use/ms.md).

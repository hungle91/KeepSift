# Kebijakan Privasi KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · **Bahasa Indonesia** · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Terakhir diperbarui: 9 Desember 2026

KeepSift adalah aplikasi Android yang menunjukkan apa saja yang memenuhi penyimpanan ponsel Anda, menemukan foto duplikat dan foto serupa, serta membantu Anda membebaskan ruang. Kebijakan ini menjelaskan data apa yang ditangani aplikasi, data apa yang keluar dari ponsel Anda, dan pilihan yang Anda miliki. Ini adalah terjemahan dari [versi bahasa Inggris](en.md). Jika keduanya berbeda, versi bahasa Inggris yang berlaku.

## Ringkasan

- Foto, video, file audio, dan hash-nya dianalisis di ponsel Anda dan tidak pernah diunggah.
- Tidak ada akun dan tidak perlu masuk. Kami tidak menjalankan server sendiri.
- Data keluar dari ponsel Anda hanya melalui layanan Google: iklan di versi gratis, pembelian di Google Play, serta statistik penggunaan dan laporan error, hanya jika Anda mengaktifkan “Kirim data anonim”.
- Anda dapat menonaktifkan “Kirim data anonim” kapan saja di Setelan, dan mengubah pilihan iklan Anda di Setelan › “Pilihan privasi iklan” jika opsi itu ditampilkan.

## 1. Siapa kami

KeepSift diterbitkan oleh Xocami Studio, nama dagang Lê Viết Hùng, pengembang perorangan yang berbasis di Vietnam. Lê Viết Hùng adalah pengendali data pribadi atas data pribadi yang dijelaskan dalam kebijakan ini (“kami”).

Kontak: [support@xocami.com](mailto:support@xocami.com)

## 2. Data yang tetap di ponsel Anda

### 2.1 Izin

- **Foto dan video.** Diperlukan untuk mengukur ruang yang dipakainya, menampilkan daftar video berdasarkan ukuran, serta menemukan foto duplikat dan foto serupa. Di Android 14 dan yang lebih baru, Anda dapat mengizinkan foto tertentu saja; aplikasi lalu hanya bekerja dengan foto tersebut. Di Android 11 dan 12, aplikasi meminta akses penyimpanan sebagai gantinya, dan hanya menggunakannya untuk file media.
- **Audio.** Hanya diminta saat Anda membuka kategori Audio.
- **Notifikasi.** Hanya diminta saat Anda mengetuk tombol di layar pemindaian, untuk menampilkan progres pemindaian.
- **Lokasi foto.** Hanya diminta saat Anda membuka layar kompresi foto. Aplikasi hanya menggunakannya untuk menyalin tempat foto diambil dari foto asli ke salinan terkompresinya. Lokasi tetap di ponsel Anda dan tidak pernah dikirim ke mana pun. Izin ini opsional: jika Anda menolak, salinan terkompresi tidak memiliki lokasi dan kompresi tetap berfungsi.

Aplikasi hanya membaca file melalui pustaka media Android (MediaStore). Aplikasi tidak meminta akses ke semua file, lokasi perangkat Anda, kontak, atau akun Anda.

### 2.2 Apa yang disimpan aplikasi di ponsel Anda

- Indeks media Anda: ID pustaka media, jenis, ukuran, lebar dan tinggi, tanggal, nama album dan folder, serta apakah item tersebut favorit atau tangkapan layar.
- Hash foto (checksum SHA-1 dan hash perseptual), beserta nilai ketajaman dan kecerahan, yang digunakan untuk menemukan foto duplikat dan foto serupa.
- Grup foto duplikat, foto yang disarankan untuk disimpan, dan alasan saran tersebut.
- Riwayat pembersihan: tanggal, tindakan, jumlah item, dan ukuran.
- Catatan kompresi: dari foto asli mana setiap salinan terkompresi berasal, agar aplikasi tidak menyarankan foto asli dan salinannya sebagai duplikat dan dapat menawarkan untuk memindahkan foto asli ke tempat sampah. Salinan terkompresi adalah foto biasa yang disimpan di `Pictures/KeepSift/`; menghapus aplikasi tidak menghapusnya.
- Setelan: apakah Anda sudah melihat layar sambutan, sakelar “Kirim data anonim”, apakah KeepSift Pro sudah aktif, pilihan bahasa Anda, dan pilihan persetujuan yang disimpan oleh formulir persetujuan Google.

Tidak satu pun data ini dikirim kepada kami atau kepada pihak lain. Indeks, hash, grup, dan riwayat pembersihan dikecualikan dari pencadangan Android. Jika pencadangan aktif di perangkat Anda, Android dapat mencadangkan setelan ke Akun Google Anda berdasarkan ketentuan Google.

### 2.3 Menghapus file

“Pindahkan ke sampah” memindahkan file ke sampah sistem Android, yang menyimpannya hingga 30 hari; di sana file tetap memakai ruang. “Hapus permanen” menghapus file secara permanen. Kedua tindakan memerlukan konfirmasi Anda dalam dialog Android.

Mencopot pemasangan aplikasi, atau menghapus penyimpanannya di setelan Android, akan menghapus semua data yang disimpan aplikasi di ponsel Anda. Tindakan ini tidak menghapus foto, video, atau file audio Anda.

## 3. Data yang keluar dari ponsel Anda

### 3.1 Iklan di versi gratis (Google AdMob)

Versi gratis menampilkan iklan banner di beberapa layar, seperti hasil pemindaian, dan paling banyak satu iklan layar penuh per sesi setelah Anda menyelesaikan pembersihan. Iklan tidak pernah muncul saat pemindaian atau pembersihan sedang berjalan. Dengan KeepSift Pro, aplikasi tidak memuat iklan.

Untuk menampilkan iklan, Google AdMob mengumpulkan data dari perangkat Anda: alamat IP (yang dapat digunakan untuk memperkirakan lokasi), ID iklan dan ID set aplikasi, interaksi dengan iklan, serta data diagnostik dan error dari perangkat lunak iklan. Google menggunakan data ini untuk menampilkan dan mengukur iklan, mencegah penipuan, dan, jika Anda mengizinkan, mempersonalisasi iklan. Google bertindak sebagai pengendali data pribadi yang independen atas data ini. Lihat [cara Google menggunakan informasi dari aplikasi yang menggunakan layanannya](https://policies.google.com/technologies/partner-sites).

Pilihan Anda:

- **Kawasan Ekonomi Eropa, Inggris Raya, dan Swiss.** Formulir persetujuan Google meminta pilihan Anda sebelum iklan menggunakan data Anda. Jika Anda tidak memberikan persetujuan, Google dapat menampilkan iklan terbatas atau iklan yang tidak dipersonalisasi. Anda dapat mengubah pilihan Anda di Setelan › “Pilihan privasi iklan”.
- **Negara bagian AS yang memiliki undang-undang privasi.** Formulir Google memungkinkan Anda menolak “penjualan” (sale) atau “pembagian” (sharing) data Anda untuk iklan yang dipersonalisasi. Buka formulir itu di Setelan › “Pilihan privasi iklan”.
- **Di mana saja.** Di setelan Android ponsel Anda, Anda dapat menghapus atau mereset ID iklan, sehingga personalisasi iklan berdasarkan ID tersebut berhenti.

Aplikasi baru memulai layanan iklan setelah memeriksa status persetujuan Anda.

### 3.2 Pembelian (Google Play)

KeepSift Pro dijual melalui Google Play. Google memproses pembayaran dan detail Akun Google Anda berdasarkan [Kebijakan Privasi Google](https://policies.google.com/privacy); kami tidak pernah menerima detail kartu pembayaran Anda. Aplikasi bertanya kepada Google Play di ponsel Anda apakah Anda memiliki Pro, lalu menyimpan jawabannya di ponsel. Google memberi kami informasi pesanan yang terbatas, seperti nomor pesanan, tanggal, harga, dan negara, yang hanya kami gunakan untuk menangani pengembalian dana dan menyimpan catatan akuntansi.

### 3.3 Statistik penggunaan dan laporan error (Google Firebase), hanya jika Anda mengaktifkannya

Sakelar “Kirim data anonim” nonaktif secara default. Anda dapat mengaktifkan atau menonaktifkannya di layar sambutan dan di Setelan. Selama sakelar nonaktif, aplikasi tidak mengirim statistik penggunaan atau laporan error.

Selama sakelar aktif, aplikasi mengirim:

- **Peristiwa penggunaan (Google Analytics for Firebase):** pemindaian dimulai dan selesai (dengan jumlah item dan durasi dalam rentang), jumlah grup duplikat yang ditemukan (dalam rentang), ukuran pilihan (dalam rentang), pembersihan dikonfirmasi (tindakan dan jumlah item dalam rentang), pemulihan dari sampah, foto dikompresi (tingkat kompresi, jumlah salinan, dan porsi ruang yang dihemat, dalam rentang), layar KeepSift Pro dibuka (dari mana), pembelian selesai, iklan ditampilkan (jenis), dan bahasa aplikasi. Analytics juga mencatat peristiwa otomatis, seperti pembukaan pertama, awal sesi, pembaruan aplikasi, pembelian dalam aplikasi, dan waktu interaksi, beserta model perangkat, versi Android, versi aplikasi, dan negara atau wilayah.
- **Laporan error (Firebase Crashlytics):** apa yang salah dalam kode, model perangkat, versi Android, versi aplikasi, memori dan penyimpanan yang tersedia, serta waktu terjadinya error.

Kedua layanan menggunakan ID acak yang dibuat untuk setiap pemasangan aplikasi. Data tidak dikaitkan dengan nama atau alamat email Anda, tetapi karena ID tersebut, data ini bersifat pseudonim, bukan sepenuhnya anonim. Aplikasi tidak pernah mengirim nama file, jalur folder, foto, hash, lokasi, atau ID iklan Anda melalui layanan ini.

Google memproses data ini sebagai penyedia layanan kami. Kami telah menonaktifkan setelan Google Analytics yang memungkinkan Google menggunakan data untuk tujuannya sendiri, dan menonaktifkan Google signals. Menonaktifkan sakelar akan menghentikan pengiriman sejak saat itu.

### 3.4 Email yang Anda kirim kepada kami

Jika Anda mengirim email kepada kami, misalnya dengan “Laporkan kesalahan terjemahan” (yang mengisi bahasa dan versi aplikasi), kami menerima alamat email Anda dan apa yang Anda tulis. Kami hanya menggunakannya untuk membalas Anda dan memperbaiki masalah.

## 4. Dasar hukum (Kawasan Ekonomi Eropa, Inggris Raya, dan Swiss)

- **Persetujuan:** statistik penggunaan dan laporan error; iklan yang dipersonalisasi serta penyimpanan atau pembacaan data iklan di perangkat Anda, melalui formulir persetujuan Google. Anda dapat menarik persetujuan kapan saja, seperti dijelaskan di atas.
- **Kepentingan yang sah:** menampilkan iklan terbatas atau iklan yang tidak dipersonalisasi untuk mendanai versi gratis, mencegah penipuan iklan, dan membalas email Anda.
- **Kontrak:** menjual KeepSift Pro dan memulihkan pembelian Anda.
- **Kewajiban hukum:** menyimpan catatan akuntansi pembelian.

## 5. Siapa yang menerima data

Kami tidak menjual data Anda untuk mendapatkan uang. Data keluar dari ponsel Anda hanya ke Google, untuk tujuan di bagian 3: Google AdMob dan Google Play sebagai pengendali data pribadi yang independen, dan Google Firebase sebagai penyedia layanan kami. Kami dapat mengungkapkan data jika diwajibkan oleh hukum.

## 6. Transfer internasional

Google memproses data di server di Amerika Serikat dan negara lain. Jika diwajibkan oleh hukum, transfer ini mengandalkan perlindungan seperti klausul kontrak standar. Email yang Anda kirim kepada kami diproses di Vietnam.

## 7. Berapa lama data disimpan

| Data | Masa penyimpanan |
|---|---|
| Data di ponsel Anda (bagian 2) | Hingga Anda menghapusnya, menghapus penyimpanan aplikasi, atau mencopot pemasangan aplikasi |
| Peristiwa penggunaan (Analytics) | 2 bulan; laporan ringkasan tanpa ID dapat disimpan lebih lama |
| Laporan error (Crashlytics) | 90 hari |
| Data iklan (AdMob) | Sesuai kebijakan Google |
| Informasi pesanan | Selama diwajibkan oleh hukum akuntansi dan perpajakan |
| Email | Selama diperlukan untuk menangani permintaan Anda |

## 8. Hak Anda

Bergantung pada tempat tinggal Anda, Anda mungkin memiliki hak untuk mengakses, memperbaiki, atau menghapus data pribadi Anda, untuk membatasi atau menolak pemrosesannya, hak atas portabilitas data, dan hak untuk menarik persetujuan. Untuk menggunakan hak tersebut, kirimkan email kepada kami.

Karena aplikasi tidak memiliki akun, kami hampir tidak menyimpan apa pun yang dapat mengidentifikasi Anda, dan kami mungkin tidak dapat menemukan data yang berkaitan dengan Anda di layanan Google. Kontrol yang langsung berfungsi ada di ponsel Anda: sakelar “Kirim data anonim”, “Pilihan privasi iklan”, setelan ID iklan Android Anda, dan mencopot pemasangan aplikasi.

Kami menjawab dalam jangka waktu yang ditetapkan oleh hukum yang berlaku.

### Kawasan Ekonomi Eropa, Inggris Raya, dan Swiss

Anda juga berhak mengajukan pengaduan kepada otoritas pelindungan data di negara Anda.

### Negara bagian AS yang memiliki undang-undang privasi

Penduduk California dan negara bagian lain yang memiliki undang-undang privasi mungkin berhak mengetahui informasi pribadi apa yang dikumpulkan, menghapus dan memperbaikinya, serta menolak “penjualan”, “pembagian”, atau penggunaannya untuk iklan bertarget (targeted advertising). Kami tidak menjual informasi pribadi untuk mendapatkan uang, tetapi iklan yang dipersonalisasi di versi gratis dapat dianggap sebagai “penjualan”, “pembagian”, atau iklan bertarget menurut undang-undang tersebut. Untuk menolaknya, gunakan Setelan › “Pilihan privasi iklan” jika opsi itu ditampilkan, atau hapus ID iklan Anda di setelan Android. Kami tidak akan memperlakukan Anda secara berbeda karena Anda menggunakan hak-hak ini. Anda dapat menggunakan agen yang diberi kuasa.

Dalam 12 bulan terakhir, kategori informasi pribadi yang dikumpulkan melalui aplikasi adalah: pengenal (ID iklan, ID set aplikasi, ID pemasangan, alamat IP); aktivitas internet atau jaringan lainnya (interaksi dengan aplikasi dan dengan iklan); perkiraan lokasi (dari alamat IP); dan informasi komersial (pembelian KeepSift Pro). Informasi ini berasal dari perangkat Anda dan dari Google Play, untuk tujuan di bagian 3. Kami tidak dengan sengaja menjual atau membagikan informasi pribadi orang yang berusia di bawah 16 tahun.

### Vietnam

Berdasarkan Undang-Undang tentang Pelindungan Data Pribadi Nomor 91/2025/QH15 dan Dekret Nomor 356/2025/ND-CP, Anda berhak untuk mendapatkan informasi, memberikan dan menarik persetujuan, mengakses, memperbaiki, dan menghapus data Anda, membatasi dan menolak pemrosesan, serta mengajukan pengaduan dan menempuh upaya hukum.

### Negara lain

Anda mungkin memiliki hak berdasarkan hukum setempat. Kirimkan email kepada kami dan kami akan membantu.

## 9. Anak-anak

KeepSift tidak ditujukan untuk anak-anak. Kami tidak dengan sengaja mengumpulkan data pribadi dari anak di bawah 13 tahun (di bawah 16 tahun di Kawasan Ekonomi Eropa). Jika Anda yakin seorang anak telah mengirimkan data kepada kami, kirimkan email kepada kami dan kami akan menghapusnya.

## 10. Keamanan

Analisis foto berjalan di ponsel Anda, di dalam sandbox aplikasi Android. Data yang dikirim ke Google melewati koneksi terenkripsi. Kami tidak menjalankan server sendiri yang dapat dibobol. Tidak ada sistem yang sepenuhnya aman, tetapi kami membatasi data yang keluar dari ponsel Anda seminimal yang dijelaskan di sini.

## 11. Perubahan kebijakan ini

Jika kami mengubah kebijakan ini, kami memublikasikan versi baru di alamat yang sama dengan tanggal baru. Jika suatu perubahan memerlukan persetujuan baru dari Anda, misalnya karena aplikasi akan mulai mengumpulkan jenis data baru, aplikasi akan bertanya kepada Anda sebelum mengumpulkannya.

## 12. Kontak

Pertanyaan atau permintaan: [support@xocami.com](mailto:support@xocami.com)

Lihat juga [Ketentuan Penggunaan](../terms-of-use/id.md).

# Jawaban: Peminjaman Alat Laboratorium

## Kode kutipan wawancara

| Kode | Narasumber | Isi ringkas |
|---|---|---|
| W-01.1 | Pak D | Peminjaman masih dicatat di buku |
| W-01.2 | Pak D | Alat sering tidak kembali, pemegangnya tidak diketahui |
| W-01.3 | Pak D | Tiap pagi perlu daftar alat yang dipinjam dan yang lewat jatuh tempo |
| W-01.4 | Pak D | Saat alat kembali, laboran memeriksa kondisi dan mencatat denda |
| W-02.1 | N | Datang ke lab, alat ternyata sedang dipinjam orang lain |
| W-02.2 | N | Ingin lihat alat tersedia dan mengajukan pinjaman dari HP |
| W-02.3 | N | Ingin diingatkan sehari sebelum jatuh tempo |
| W-03.1 | Bu H | Maksimal 3 alat per peminjaman, paling lama 7 hari |
| W-03.2 | Bu H | Laptop hanya boleh dipinjam jika disetujui dosen pengampu |
| W-03.3 | Bu H | Denda Rp2.000/hari (hari 1-3), Rp5.000/hari (mulai hari ke-4), maks Rp50.000 per peminjaman |
| W-03.4 | Bu H | Mahasiswa yang punya pinjaman terlambat tidak boleh meminjam lagi |
| W-03.5 | Bu H | Tiap akhir bulan perlu rekap alat yang paling sering dipinjam |

## A1. Pemangku kepentingan

| Pemangku kepentingan | Masalah / kepentingan | Sumber |
|---|---|---|
| Laboran (Pak D) | Tidak tahu siapa memegang alat yang tidak kembali; perlu pantauan harian alat dipinjam dan terlambat; memeriksa kondisi dan mencatat denda saat pengembalian | W-01.1, W-01.2, W-01.3, W-01.4 |
| Mahasiswa (N) | Datang sia-sia karena alat sedang dipinjam; ingin melihat ketersediaan dan mengajukan dari HP; ingin diingatkan sebelum jatuh tempo agar tidak kena denda | W-02.1, W-02.2, W-02.3 |
| Kepala laboratorium (Bu H) | Menetapkan aturan peminjaman, denda, dan pemblokiran; butuh rekap bulanan alat paling sering dipinjam untuk usulan pengadaan | W-03.1, W-03.3, W-03.4, W-03.5 |
| Dosen pengampu (tidak diwawancarai) | Memberi persetujuan sebelum mahasiswa boleh meminjam laptop | W-03.2 (disebut Bu H) |

## Temuan

| Kode | Temuan | Sumber | Status |
|---|---|---|---|
| TM-01 | Pencatatan manual di buku; alat tidak kembali dan pemegangnya tidak terlacak | W-01.1, W-01.2 | Jelas |
| TM-02 | Laboran butuh pantauan harian: alat dipinjam dan lewat jatuh tempo | W-01.3 | Jelas |
| TM-03 | Pemeriksaan kondisi dan denda saat pengembalian dicatat manual; aturan alat rusak/hilang belum ada | W-01.4, W-03.3 | Belum lengkap, lihat PL-02 |
| TM-04 | Mahasiswa tidak tahu ketersediaan alat sebelum datang | W-02.1 | Jelas |
| TM-05 | Mahasiswa ingin mengajukan peminjaman dari HP | W-02.2 | Jelas |
| TM-06 | Mahasiswa lupa jatuh tempo sehingga terkena denda; kanal pengingat belum ditentukan | W-02.3 | Belum lengkap, lihat PL-03 (cadangan) |
| TM-07 | Aturan peminjaman: maks 3 alat, maks 7 hari, diblokir bila ada pinjaman terlambat; denda bertarif dan berbatas | W-03.1, W-03.3, W-03.4 | Jelas, kecuali denda per alat atau per peminjaman |
| TM-08 | Peminjaman laptop butuh persetujuan dosen; mekanisme dan batas waktunya belum jelas | W-03.2 | Belum lengkap, lihat PL-01 |
| TM-09 | Kepala lab butuh rekap bulanan alat paling sering dipinjam | W-03.5 | Jelas |

## A2. Pertanyaan lanjutan

| Kode | Ditujukan ke | Pertanyaan (terbuka) | Informasi yang digali | Terkait |
|---|---|---|---|---|
| PL-01 | Bu H (kepala lab) | "Bu, bisa diceritakan bagaimana biasanya dosen memberi persetujuan kalau mahasiswa mau pinjam laptop, dan kira-kira berapa lama mahasiswa menunggu jawabannya?" | Cara persetujuan, batas waktu, dosen mana yang dipilih bila mahasiswa punya banyak mata kuliah, dan apa yang terjadi bila dosen belum menjawab | TM-08 |
| PL-02 | Pak D (laboran) | "Pak, kalau ada alat yang dikembalikan dalam keadaan rusak, atau sampai sekarang tidak kembali, biasanya selama ini ditangani bagaimana?" | Aturan alat rusak/hilang, ada tidaknya ganti rugi, siapa yang memutuskan, seperti apa pemeriksaan "kondisi" saat pengembalian | TM-03 |

Cadangan (tidak masuk penilaian): PL-03 untuk N, tentang kanal pengingat yang paling cepat dibaca (TM-06).

## A3. User story

| ID | User story | Prioritas | Alasan | Temuan |
|---|---|---|---|---|
| US-01 | Sebagai mahasiswa, saya ingin melihat alat yang tersedia dan mengajukan peminjaman dari HP, agar saya tidak datang ke lab dengan sia-sia. | Must | Ini inti aplikasi dan keluhan utama mahasiswa; tanpa ini sistem tidak berguna. | TM-04, TM-05, TM-07 |
| US-02 | Sebagai laboran, saya ingin mencatat pengembalian alat beserta kondisinya dan denda yang dihitung otomatis, agar denda selalu sesuai aturan dan tidak salah hitung. | Must | Denda manual di buku rawan salah dan menjadi sumber sengketa. | TM-03, TM-07 |
| US-03 | Sebagai kepala laboratorium, saya ingin rekap bulanan alat yang paling sering dipinjam, agar usulan pengadaan berdasarkan data. | Should | Penting, tetapi dipakai sebulan sekali dan peminjaman tetap berjalan tanpanya. | TM-09 |
| US-04 | Sebagai laboran, saya ingin melihat tiap pagi daftar alat yang sedang dipinjam dan yang lewat jatuh tempo, agar saya tahu siapa memegang alat apa. | Must | Menjawab masalah alat tidak kembali dan pemegang tidak diketahui. | TM-01, TM-02 |
| US-05 | Sebagai dosen pengampu, saya ingin menyetujui atau menolak permintaan peminjaman laptop mahasiswa saya, agar aturan laptop terpenuhi. | Must | Aturan wajib dari kepala lab; tanpa persetujuan, laptop tidak boleh dipinjam. | TM-08 |

Catatan: US-01 sampai US-03 mewakili tiga peran berbeda (mahasiswa, laboran,
kepala lab). US-04 dan US-05 melengkapi laboran dan dosen. TM-06 (pengingat
jatuh tempo) belum dijadikan story karena kanalnya menunggu jawaban PL-03.
US-05 bergantung pada jawaban PL-01 (mekanisme dan batas waktu persetujuan).

## A4. Kriteria penerimaan US-02 (pencatatan denda saat pengembalian)

Asumsi: denda dihitung per peminjaman dan "hari terlambat" adalah jumlah hari
setelah tanggal jatuh tempo. Asumsi ini perlu dikonfirmasi ke Bu H.

| ID | Diberikan | Ketika | Maka | Jenis |
|---|---|---|---|---|
| AC-02.1 | Peminjaman dengan jatuh tempo 10 Mei dan belum dikembalikan | Laboran mencatat pengembalian pada 10 Mei atau lebih awal | Denda tercatat Rp0 dan status peminjaman menjadi "dikembalikan" | Tepat waktu |
| AC-02.2 | Peminjaman yang terlambat 3 hari | Laboran mencatat pengembalian | Denda tercatat Rp6.000 (3 x Rp2.000) | Batas tarif, hari ke-3 |
| AC-02.3 | Peminjaman yang terlambat 4 hari | Laboran mencatat pengembalian | Denda tercatat Rp11.000 (Rp6.000 untuk 3 hari pertama + Rp5.000 hari ke-4) | Batas tarif, hari ke-4 |
| AC-02.4 | Peminjaman yang terlambat 12 hari (hitungan awal Rp51.000) | Laboran mencatat pengembalian | Denda tercatat Rp50.000, bukan Rp51.000 | Batas atas denda |

Pembanding batas atas: terlambat 11 hari = Rp46.000 (belum terkena batas).

## A5. Kebutuhan non-fungsional

| ID | Jenis | Kebutuhan terukur | Cara mengukur |
|---|---|---|---|
| NF-01 | Kinerja | Halaman daftar alat tersedia harus tampil dalam 3 detik atau kurang untuk minimal 95% permintaan, pada sambungan seluler 4G, dengan hingga 50 pengguna mengakses bersamaan. | Uji beban dengan 50 pengguna virtual selama 5 menit; ambil persentil ke-95 waktu muat. |
| NF-02 | Kebergunaan | Mahasiswa yang baru pertama kali memakai aplikasi harus dapat menyelesaikan pengajuan peminjaman dalam 2 menit atau kurang tanpa bantuan, dan halaman tampil tanpa gulir mendatar pada layar HP selebar 360 piksel. | Uji coba dengan 5 mahasiswa; minimal 4 dari 5 berhasil dalam 2 menit; periksa tampilan pada lebar 360 px. |

## B3. Kalimat kebutuhan

Kalimat 1 (buruk): "Sistem harus user friendly dan menampilkan alat yang
tersedia secara real-time."
Masalah: "user friendly" tidak terukur; "real-time" ambigu; dua kebutuhan
dalam satu kalimat.

| ID | Kalimat kebutuhan | Terkait |
|----|-------------------|---------|
| F-01.1 | Sistem harus menampilkan daftar alat beserta status tersedia atau dipinjam kepada mahasiswa. | US-01 |
| F-01.2 | Ketika mahasiswa membuka daftar alat, sistem harus menampilkan status yang mencerminkan peminjaman dan pengembalian terbaru, dengan jeda tidak lebih dari 60 detik. | US-01 |
| F-01.3 | Ketika mahasiswa membuka daftar alat pada layar HP selebar 360 piksel, sistem harus menampilkannya tanpa gulir mendatar. | US-01, NF-02 |
| F-01.4 | Ketika mahasiswa membuka halaman daftar alat, sistem harus selesai memuatnya dalam 3 detik atau kurang untuk 95% permintaan. | NF-01 |

Kalimat 2 (buruk): "Mahasiswa yang telat sebaiknya dikenai denda yang sesuai
dan diblokir, dsb."
Masalah: "sebaiknya" bukan kewajiban; "sesuai" dan "dsb." tidak terukur;
denda dan blokir dicampur.

| ID | Kalimat kebutuhan | Terkait |
|----|-------------------|---------|
| F-02.1 | Ketika laboran mencatat pengembalian alat yang melewati jatuh tempo, sistem harus menghitung denda Rp2.000 per hari untuk hari ke-1 sampai ke-3 dan Rp5.000 per hari mulai hari ke-4. | US-02, AC-02.2, AC-02.3 |
| F-02.2 | Sistem harus membatasi total denda satu peminjaman paling banyak Rp50.000. | US-02, AC-02.4 |
| F-02.3 | Ketika laboran mencatat pengembalian tepat waktu, sistem harus mencatat denda Rp0. | US-02, AC-02.1 |
| F-02.4 | Selama mahasiswa masih memiliki peminjaman yang melewati jatuh tempo, sistem harus menolak pengajuan peminjaman baru dari mahasiswa tersebut. | US-01 |
| F-02.5 | Jika mahasiswa yang diblokir mengajukan peminjaman, sistem harus menampilkan alasan penolakan dan alat yang masih terlambat. | US-01 |

Catatan asumsi B3: batas 60 detik pada F-01.2 adalah asumsi tim, belum
berasal dari wawancara, dan perlu dikonfirmasi ke Pak D dan N.

Kebutuhan tambahan untuk story yang belum tercakup:

| ID | Kalimat kebutuhan | Terkait |
|----|-------------------|---------|
| F-03.1 | Ketika kepala lab memilih satu bulan pada halaman rekap, sistem harus menampilkan daftar alat beserta jumlah peminjamannya pada bulan itu, diurutkan dari yang paling sering dipinjam. | US-03 |
| F-03.2 | Sistem harus menghitung satu alat dalam satu peminjaman sebagai satu kali dipinjam, dan hanya memakai peminjaman berstatus disetujui atau dikembalikan. | US-03 |
| F-04.1 | Ketika laboran membuka halaman pantauan, sistem harus menampilkan semua peminjaman yang belum dikembalikan beserta nama alat, nama dan NIM peminjam, dan tanggal jatuh tempo. | US-04 |
| F-04.2 | Jika tanggal jatuh tempo suatu peminjaman sudah lewat dan alat belum dikembalikan, sistem harus menandainya terlambat beserta jumlah hari terlambat dan menampilkannya di urutan teratas. | US-04 |
| F-05.1 | Ketika mahasiswa mengajukan peminjaman yang memuat laptop, sistem harus meminta persetujuan dosen pengampu dan mencatat status menunggu persetujuan. | US-05 |
| F-05.2 | Ketika dosen pengampu menyetujui, sistem harus mengubah status menjadi disetujui dan memberi tahu mahasiswa. | US-05 |
| F-05.3 | Ketika dosen pengampu menolak, sistem harus mengubah status menjadi ditolak dan memberi tahu mahasiswa. | US-05 |

Belum diputuskan: batas waktu jawaban dosen dan tindakan bila dosen tidak
menjawab (menunggu PL-01). Tidak ditulis sebagai kebutuhan sampai terjawab.

## B1. Diagram use case

![Diagram use case](docs/diagram/use-case.png)

Sumber: docs/diagram/use-case.puml

| UC | Nama | Aktor | Story |
|----|------|-------|-------|
| UC-01 | Melihat ketersediaan alat | Mahasiswa | US-01 |
| UC-02 | Mengajukan peminjaman | Mahasiswa | US-01 |
| UC-03 | Memeriksa aturan peminjaman | (di dalam sistem) | US-01 |
| UC-04 | Menyetujui peminjaman laptop | Dosen Pengampu | US-05 |
| UC-05 | Mencatat pengembalian alat | Laboran | US-02 |
| UC-06 | Menghitung denda | (di dalam sistem) | US-02 |
| UC-07 | Memantau peminjaman aktif dan terlambat | Laboran | US-04 |
| UC-08 | Melihat rekap bulanan | Kepala Lab | US-03 |

Alasan hubungan:
- UC-02 «include» UC-03: setiap pengajuan selalu diperiksa terhadap aturan
  (maksimal 3 alat, maksimal 7 hari, diblokir bila ada pinjaman terlambat).
- UC-05 «include» UC-06: setiap pengembalian selalu menghitung denda
  (Rp0 bila tepat waktu).
- UC-04 «extend» UC-02: persetujuan dosen hanya terjadi bila peminjaman
  memuat laptop; pengajuan tanpa laptop berjalan tanpa UC-04.

## B5. Model domain

![Model domain](docs/diagram/domain-model.png)

Sumber: docs/diagram/domain-model.puml

| Hubungan | Multiplisitas | Penjelasan |
|----------|---------------|------------|
| Mahasiswa - Peminjaman | 1 ke 0..* | Satu mahasiswa bisa punya banyak peminjaman |
| Dosen - Peminjaman | 0..1 ke 0..* | Dosen penyetuju hanya ada bila peminjaman memuat laptop |
| Staf - Peminjaman | 0..1 ke 0..* | Laboran pencatat terisi saat pengembalian dicatat |
| Peminjaman - ItemPeminjaman | 1 ke 1..3 | Satu peminjaman berisi 1 sampai 3 alat (aturan Bu H) |
| ItemPeminjaman - Alat | 0..* ke 1 | Satu alat bisa muncul di banyak item dari waktu ke waktu |

Catatan: Peminjaman-ItemPeminjaman berupa komposisi. Model ini dasar skema C1:
Peminjaman jadi tabel peminjaman, ItemPeminjaman jadi tabel peminjaman_items.

## B4. Diagram aktivitas

![Diagram aktivitas](docs/diagram/aktivitas.png)

Sumber: docs/diagram/aktivitas.puml

Jalur yang tercakup:
- Utama: pengajuan, pemeriksaan aturan, penyerahan, pengembalian, denda.
- Pengajuan ditolak: aturan tidak terpenuhi (UC-03) atau dosen menolak
  peminjaman laptop (UC-04).
- Pengembalian terlambat: denda dihitung sesuai F-02.1 dan F-02.2.
  Tepat waktu: denda Rp0 (F-02.3).

## B2. Skenario use case: UC-02 Mengajukan peminjaman

- Aktor utama: Mahasiswa
- Aktor pendukung: Dosen Pengampu (hanya bila memuat laptop)
- Prasyarat: Mahasiswa sudah login.
- Pemicu: Mahasiswa memilih alat dan menekan tombol "Ajukan peminjaman".

Alur utama:
1. Mahasiswa membuka daftar alat.
2. Sistem menampilkan alat beserta status tersedia atau dipinjam.
3. Mahasiswa memilih alat dan lama pinjam.
4. Mahasiswa mengajukan peminjaman.
5. Sistem memeriksa aturan peminjaman (UC-03).
6. Sistem memeriksa apakah pilihan memuat laptop. Tidak ada laptop.
7. Sistem mencatat peminjaman berstatus disetujui dan menghitung tanggal
   jatuh tempo.
8. Sistem menampilkan konfirmasi beserta tanggal jatuh tempo.

Alur alternatif:
- 3a. Mahasiswa memilih lebih dari 3 alat (W-03.1): sistem menolak pilihan
  dan meminta mahasiswa mengurangi alat. Kembali ke langkah 3.
- 3b. Mahasiswa memilih lama pinjam lebih dari 7 hari (W-03.1): sistem
  menolak dan meminta mahasiswa mengubah lama pinjam. Kembali ke langkah 3.
- 3c. Alat yang dipilih sedang dipinjam (W-02.1): sistem memberi tahu alat
  tidak tersedia. Kembali ke langkah 3.
- 5a. Mahasiswa masih punya pinjaman terlambat (W-03.4): sistem menolak
  pengajuan, menampilkan alasan dan alat yang terlambat (F-02.4, F-02.5).
  Use case berakhir tanpa peminjaman.
- 6a. Pilihan memuat laptop (W-03.2): sistem mencatat status "menunggu
  persetujuan" dan meminta persetujuan dosen pengampu (UC-04).
  - 6a.1 Dosen menyetujui: lanjut ke langkah 7.
  - 6a.2 Dosen menolak: sistem mencatat status "ditolak" dan memberi tahu
    mahasiswa. Use case berakhir.

Pascakondisi:
- Berhasil: peminjaman tercatat dengan status disetujui, item alat tersimpan,
  alat berstatus dipinjam.
- Gagal atau ditolak: tidak ada alat yang berubah status, mahasiswa menerima
  alasan penolakan.

## Tabel keterlacakan

| Story | Kutipan | Temuan | Kriteria / kebutuhan | Use case | Kode / artefak |
|---|---|---|---|---|---|
| US-01 | W-02.1, W-02.2, W-03.1, W-03.4 | TM-04, TM-05, TM-07 | F-01.1 sampai F-01.4, F-02.4, F-02.5, NF-01, NF-02 | UC-01, UC-02, UC-03 | docs/api-pengajuan-peminjaman.md, db/skema.sql |
| US-02 | W-01.4, W-03.3 | TM-03, TM-07 | AC-02.1 sampai AC-02.4, F-02.1 sampai F-02.3 | UC-05, UC-06 | src/denda.js, tests/denda.test.js |
| US-03 | W-03.5 | TM-09 | F-03.1, F-03.2 | UC-08 | belum diimplementasikan |
| US-04 | W-01.1, W-01.2, W-01.3 | TM-01, TM-02 | F-04.1, F-04.2 | UC-07 | belum diimplementasikan |
| US-05 | W-03.2 | TM-08 | F-05.1 sampai F-05.3; batas waktu menunggu PL-01 | UC-04 | skenario B2 (6a), API (202) |

Catatan: TM-06 (pengingat jatuh tempo) belum menjadi story karena menunggu
PL-03.

## Bagian C: lokasi berkas

Bagian C dikerjakan sebagai berkas kode dan commit di repo ini, bukan di
dokumen ini.

| Soal | Berkas |
|---|---|
| C1 Skema | db/skema.sql |
| C2 Kontrak API | docs/api-pengajuan-peminjaman.md |
| C3 Fungsi dan test | src/denda.js dan tests/denda.test.js (npm test) |
| C4 Commit dan PR | riwayat commit di branch docs/kebutuhan-awal dan docs/rapikan-akhir, deskripsi PR di docs/pr.md |

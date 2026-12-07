# Peminjaman Alat Laboratorium

> Dari buku catatan yang bikin alat "hilang" menjadi aplikasi web yang tahu
> siapa memegang apa.

Latihan analisis sistem informasi dan proses bisnis untuk aplikasi peminjaman
alat di laboratorium komputer (Arduino, sensor, kamera, laptop). Repo ini
menunjukkan alur berpikir dari wawancara sampai kode yang teruji, dan
riwayat commit-nya sengaja dibuat kecil agar progresnya bisa dibaca.

## Masalahnya

| Siapa | Keluhan |
|---|---|
| Laboran (Pak D) | Alat tidak kembali dan tidak tahu siapa pemegangnya |
| Mahasiswa (N) | Datang ke lab, ternyata alatnya sedang dipinjam orang lain |
| Kepala lab (Bu H) | Butuh data alat yang paling sering dipinjam untuk usulan pengadaan |
| Dosen pengampu | Harus menyetujui peminjaman laptop |

## Gambaran sistem

![Use case](docs/diagram/use-case.png)

Alur peminjaman dari pengajuan sampai pengembalian:

![Aktivitas](docs/diagram/aktivitas.png)

Model data yang menjadi dasar skema:

![Model domain](docs/diagram/domain-model.png)

## Aturan bisnis yang dipegang

- Maksimal 3 alat per peminjaman, paling lama 7 hari
- Laptop hanya boleh dipinjam bila disetujui dosen pengampu
- Mahasiswa yang masih punya pinjaman terlambat tidak boleh meminjam lagi
- Denda Rp2.000 per hari untuk 3 hari pertama, lalu Rp5.000 per hari mulai
  hari ke-4, paling banyak Rp50.000 per peminjaman

Contoh hitungan denda (sudah diuji di tests/denda.test.js):

| Terlambat | Denda |
|---|---|
| 0 hari | Rp0 |
| 3 hari | Rp6.000 |
| 4 hari | Rp11.000 |
| 12 hari | Rp50.000 (terkena batas) |

## Jalur baca yang disarankan

1. jawaban.md: seluruh jawaban, dari kebutuhan sampai model, ditutup tabel
   keterlacakan
2. db/skema.sql: tabel peminjaman dan peminjaman_items beserta cara
   menegakkan aturan yang tidak bisa dengan CHECK
3. docs/api-pengajuan-peminjaman.md: kontrak endpoint pengajuan
4. src/denda.js dan tests/denda.test.js: perhitungan denda dan test-nya
5. docs/pr.md: deskripsi pull request

## Keterlacakan

Setiap kebutuhan bisa ditelusuri dari kutipan wawancara sampai kode:

    W (kutipan) -> TM (temuan) -> US (story) -> AC / F -> UC -> kode dan test

## Menjalankan test

    npm install
    npm test

Hasil yang diharapkan: 10 test lulus.

## Status jujur

- Sudah ada: dokumen kebutuhan, spesifikasi, model, skema, kontrak API, dan
  fungsi denda yang teruji
- Belum diimplementasikan: rekap bulanan (US-03) dan pantauan harian (US-04)
- Belum terjawab dan perlu dikonfirmasi: denda per alat atau per peminjaman,
  batas waktu persetujuan dosen, aturan alat rusak atau hilang, dan kanal
  pengingat jatuh tempo

## Struktur folder

    db/            skema basis data
    docs/          dokumen pendukung
    docs/diagram/  sumber .puml dan gambar .png
    src/           kode
    tests/         test Vitest

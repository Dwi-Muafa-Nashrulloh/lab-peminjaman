# Peminjaman Alat Laboratorium

Latihan analisis sistem informasi dan proses bisnis untuk aplikasi web
peminjaman alat laboratorium komputer (Arduino, sensor, kamera, laptop).
Repo ini memuat kebutuhan, spesifikasi, model, dan fondasi kode yang teruji.

## Mulai membaca
- jawaban.md: seluruh jawaban (bagian A kebutuhan, B spesifikasi dan model)
- docs/pr.md: deskripsi pull request
- docs/api-pengajuan-peminjaman.md: kontrak API pengajuan peminjaman
- db/skema.sql: skema tabel peminjaman dan peminjaman_items
- src/denda.js dan tests/denda.test.js: perhitungan denda dan test-nya

## Struktur folder
- db/ skema basis data
- docs/ dokumen pendukung; docs/diagram/ sumber .puml dan gambar .png
- src/ kode; tests/ test Vitest

## Menjalankan test
    npm install
    npm test
Hasil yang diharapkan: 10 test lulus.

## Keterlacakan
Lihat tabel keterlacakan di akhir jawaban.md.

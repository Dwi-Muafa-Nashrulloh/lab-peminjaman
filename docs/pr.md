# Judul PR

docs: kebutuhan, spesifikasi, model, dan fondasi sistem peminjaman alat lab

## Ringkasan

PR ini memuat seluruh pekerjaan analisis dan fondasi aplikasi peminjaman alat
laboratorium komputer, dari wawancara sampai kode yang teruji:

- Kebutuhan (A): kode wawancara W-xx, pemangku kepentingan, temuan TM-xx,
  pertanyaan lanjutan PL-xx, user story US-01 sampai US-05 dengan prioritas
  MoSCoW, kriteria penerimaan AC-02.1 sampai AC-02.4, dan non-fungsional
  NF-01 dan NF-02.
- Spesifikasi dan model (B): kalimat kebutuhan F-01.x sampai F-05.x, diagram use
  case (dengan include dan extend), skenario UC-02, diagram aktivitas tiga
  swimlane, dan model domain. Sumber diagram (.puml) ikut di-commit.
- Fondasi (C): db/skema.sql (peminjaman dan peminjaman_items), kontrak API
  pengajuan peminjaman, serta src/denda.js dengan 10 test Vitest.

Keterlacakan: W-xx -> TM-xx -> US-xx -> AC / F -> UC -> test dan kode.

## Story terkait

| Story | Cakupan di PR ini |
|-------|-------------------|
| US-01 | F-01.x, F-02.4, F-02.5, UC-01 dan UC-02, skenario B2, API pengajuan |
| US-02 | AC-02.1 sampai AC-02.4, F-02.1 sampai F-02.3, src/denda.js dan test |
| US-03 | Use case UC-08 (belum diimplementasikan) |
| US-04 | Use case UC-07 (belum diimplementasikan) |
| US-05 | Use case UC-04, alur persetujuan di skenario dan API |

## Asumsi dan hal yang belum terjawab

- Denda dihitung per peminjaman (perlu konfirmasi Bu H).
- Batas 60 detik pada F-01.2 adalah asumsi tim, belum dari wawancara.
- PL-01: mekanisme dan batas waktu persetujuan dosen.
- PL-02: aturan alat rusak atau hilang.
- PL-03 (cadangan): kanal pengingat jatuh tempo (TM-06 belum jadi story).

## Cara menguji

1. `git switch docs/kebutuhan-awal`
2. `npm install`
3. `npm test`
4. Hasil yang diharapkan: 1 file test, 10 test, semuanya lulus.
5. Tinjau dokumen: jawaban.md, docs/diagram/*.png, db/skema.sql,
   docs/api-pengajuan-peminjaman.md.

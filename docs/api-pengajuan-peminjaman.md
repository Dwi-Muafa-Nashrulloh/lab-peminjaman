# API Pengajuan Peminjaman

Endpoint yang dipakai mahasiswa untuk mengajukan peminjaman alat.
Terkait: US-01, UC-02, UC-03, UC-04, F-02.4, F-02.5.

## Ringkasan

| Item | Nilai |
|------|-------|
| Metode | POST |
| Path | /api/peminjaman |
| Autentikasi | Token login mahasiswa di header `Authorization: Bearer <token>` |
| Content-Type | application/json |

NIM mahasiswa diambil dari token, bukan dari body, supaya mahasiswa tidak
bisa mengajukan atas nama orang lain.

## Body permintaan

```json
{
  "kode_alat": ["ARD-001", "SNS-004"],
  "lama_pinjam_hari": 5
}
```

| Field | Tipe | Wajib | Aturan |
|-------|------|-------|--------|
| kode_alat | array of string | ya | 1 sampai 3 kode alat, tidak boleh ada duplikat |
| lama_pinjam_hari | integer | ya | 1 sampai 7 |

## Respons sukses

**201 Created** (tanpa laptop, langsung disetujui)

```json
{
  "id_peminjaman": 128,
  "status": "disetujui",
  "tanggal_pengajuan": "2026-05-04",
  "tanggal_jatuh_tempo": "2026-05-09",
  "alat": [
    { "kode_alat": "ARD-001", "nama": "Arduino Uno" },
    { "kode_alat": "SNS-004", "nama": "Sensor Ultrasonik" }
  ]
}
```

**202 Accepted** (memuat laptop, menunggu dosen pengampu)

```json
{
  "id_peminjaman": 129,
  "status": "menunggu_persetujuan",
  "pesan": "Pengajuan dikirim ke dosen pengampu untuk disetujui."
}
```

## Respons gagal

| Kode | Kapan terjadi | Contoh isi |
|------|---------------|-----------|
| 400 Bad Request | Body tidak valid: kode_alat kosong atau lebih dari 3, ada duplikat, lama_pinjam_hari di luar 1 sampai 7, atau bukan angka | `{"error":"VALIDASI_GAGAL","pesan":"Maksimal 3 alat per peminjaman"}` |
| 401 Unauthorized | Token tidak ada, salah, atau kedaluwarsa | `{"error":"TIDAK_TERAUTENTIKASI","pesan":"Silakan login kembali"}` |
| 404 Not Found | Ada kode_alat yang tidak terdaftar | `{"error":"ALAT_TIDAK_DITEMUKAN","kode_alat":"XXX-999"}` |
| 409 Conflict | Ada alat yang sedang dipinjam orang lain | `{"error":"ALAT_TIDAK_TERSEDIA","kode_alat":["ARD-001"]}` |
| 422 Unprocessable Entity | Mahasiswa masih punya pinjaman terlambat (diblokir) | `{"error":"PINJAMAN_TERLAMBAT","pesan":"Kembalikan alat yang terlambat dulu","peminjaman_terlambat":[{"id_peminjaman":97,"kode_alat":["LPT-002"],"jatuh_tempo":"2026-04-28"}]}` |
| 422 Unprocessable Entity | Mahasiswa tidak punya dosen pengampu untuk persetujuan laptop | `{"error":"DOSEN_TIDAK_DITEMUKAN"}` (perlu dikonfirmasi lewat PL-01) |

## Catatan

- Pengecekan ketersediaan dan penyimpanan dilakukan dalam satu transaksi
  supaya dua mahasiswa tidak bisa meminjam alat yang sama bersamaan.
- Kode 422 dipakai untuk pelanggaran aturan bisnis, 400 untuk format
  permintaan yang salah.

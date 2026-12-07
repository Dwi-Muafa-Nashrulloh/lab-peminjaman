-- Skema peminjaman alat lab (dialek PostgreSQL).
-- Asumsi: tabel students(nim), lecturers(nidn), staff(id_staf),
-- equipment(kode_alat) sudah ada. Diturunkan dari model domain B5.

CREATE TABLE peminjaman (
  id_peminjaman       SERIAL PRIMARY KEY,
  nim                 VARCHAR(20) NOT NULL REFERENCES students(nim),
  nidn_penyetuju      VARCHAR(20) REFERENCES lecturers(nidn),
  id_staf_pencatat    VARCHAR(20) REFERENCES staff(id_staf),
  tanggal_pengajuan   DATE NOT NULL,
  tanggal_jatuh_tempo DATE NOT NULL,
  tanggal_kembali     DATE,
  status              VARCHAR(25) NOT NULL DEFAULT 'menunggu_persetujuan'
    CHECK (status IN ('menunggu_persetujuan','disetujui','ditolak','dikembalikan')),
  total_denda         INTEGER NOT NULL DEFAULT 0
    CHECK (total_denda BETWEEN 0 AND 50000),
  -- Lama pinjam paling lama 7 hari (W-03.1).
  CHECK (tanggal_jatuh_tempo > tanggal_pengajuan
         AND tanggal_jatuh_tempo <= tanggal_pengajuan + 7),
  -- Status dikembalikan wajib punya tanggal kembali dan staf pencatat.
  CHECK (status <> 'dikembalikan'
         OR (tanggal_kembali IS NOT NULL AND id_staf_pencatat IS NOT NULL))
);

CREATE TABLE peminjaman_items (
  id_peminjaman   INTEGER NOT NULL
    REFERENCES peminjaman(id_peminjaman) ON DELETE CASCADE,
  kode_alat       VARCHAR(20) NOT NULL REFERENCES equipment(kode_alat),
  kondisi_kembali VARCHAR(10)
    CHECK (kondisi_kembali IN ('baik','rusak','hilang')),
  catatan         TEXT,
  -- Satu alat tidak muncul dua kali dalam satu peminjaman.
  PRIMARY KEY (id_peminjaman, kode_alat)
);

-- Aturan yang tidak bisa ditegakkan dengan CHECK:
-- 1. Maksimal 3 alat per peminjaman: CHECK tidak bisa menghitung baris lain.
--    Ditegakkan dengan trigger BEFORE INSERT pada peminjaman_items yang
--    menghitung item peminjaman itu, plus validasi di layanan (UC-03).
-- 2. Laptop wajib disetujui dosen: ditegakkan di layanan (UC-04) dan
--    trigger yang menolak perubahan status ke 'disetujui' bila ada item
--    berjenis laptop dan nidn_penyetuju kosong.
-- 3. Mahasiswa dengan pinjaman terlambat tidak boleh meminjam: ditegakkan
--    di layanan sebelum INSERT (cek status 'disetujui' dengan
--    tanggal_jatuh_tempo < hari ini).
-- 4. Satu alat tidak boleh dipinjam bersamaan: ditegakkan di layanan dalam
--    satu transaksi (SELECT ... FOR UPDATE pada alat), karena bergantung
--    pada status peminjaman lain.
-- 5. Besar denda: dihitung src/denda.js dengan tarif Rp2.000 per hari
--    (hari 1-3) dan Rp5.000 per hari (mulai hari ke-4); batas Rp50.000
--    juga dijaga CHECK pada total_denda.

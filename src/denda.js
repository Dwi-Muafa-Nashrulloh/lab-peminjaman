const TARIF_AWAL = 2000;
const TARIF_LANJUT = 5000;
const HARI_TARIF_AWAL = 3;
const BATAS_DENDA = 50000;

export function denda(hariTerlambat) {
  if (typeof hariTerlambat !== "number" || Number.isNaN(hariTerlambat)) {
    throw new TypeError("hariTerlambat harus berupa angka");
  }
  if (!Number.isInteger(hariTerlambat)) {
    throw new RangeError("hariTerlambat harus bilangan bulat");
  }
  if (hariTerlambat < 0) {
    throw new RangeError("hariTerlambat tidak boleh negatif");
  }
  const hariAwal = Math.min(hariTerlambat, HARI_TARIF_AWAL);
  const hariLanjut = Math.max(hariTerlambat - HARI_TARIF_AWAL, 0);
  const total = hariAwal * TARIF_AWAL + hariLanjut * TARIF_LANJUT;
  return Math.min(total, BATAS_DENDA);
}

import { describe, it, expect } from "vitest";
import { denda } from "../src/denda.js";

describe("denda (turunan kriteria A4, US-02)", () => {
  it("AC-02.1: tepat waktu (0 hari) tidak didenda", () => {
    expect(denda(0)).toBe(0);
  });
  it("hari ke-1 didenda Rp2.000", () => {
    expect(denda(1)).toBe(2000);
  });
  it("AC-02.2: batas tarif, 3 hari = Rp6.000", () => {
    expect(denda(3)).toBe(6000);
  });
  it("AC-02.3: batas tarif, 4 hari = Rp11.000", () => {
    expect(denda(4)).toBe(11000);
  });
  it("11 hari = Rp46.000 (belum kena batas)", () => {
    expect(denda(11)).toBe(46000);
  });
  it("AC-02.4: 12 hari dipotong menjadi Rp50.000", () => {
    expect(denda(12)).toBe(50000);
  });
  it("terlambat sangat lama tetap Rp50.000", () => {
    expect(denda(100)).toBe(50000);
  });
  it("negatif melempar RangeError", () => {
    expect(() => denda(-1)).toThrow(RangeError);
  });
  it("pecahan melempar RangeError", () => {
    expect(() => denda(2.5)).toThrow(RangeError);
  });
  it("bukan angka melempar TypeError", () => {
    expect(() => denda("3")).toThrow(TypeError);
    expect(() => denda(NaN)).toThrow(TypeError);
    expect(() => denda(undefined)).toThrow(TypeError);
  });
});

<?php

namespace App\Support;

/**
 * Simulasi KPR rumah subsidi Tipe 36 (sumber: rincian-harga-rumah-tipe36-subsidi.pdf).
 *
 * Angka angsuran pada dokumen sumber tidak konsisten dengan satu suku bunga
 * flat/efektif, jadi disimpan sebagai tabel tetap per tenor — bukan dihitung
 * ulang dengan rumus bunga.
 */
class KprSimulation
{
    public const BOOKING_FEE = 500_000;

    public const BIAYA_AKAD = 6_000_000;

    public const HARGA_RUMAH = 182_000_000;

    public const UANG_MUKA = 6_000_000;

    public const SUBSIDI_UANG_MUKA = 4_000_000;

    public const PLAFOND = 176_000_000;

    /** @var array<int,int> tenor (bulan) => angsuran per bulan (Rp) */
    public const TABLE = [
        120 => 1_899_400,
        180 => 1_413_020,
        240 => 1_176_891,
    ];

    public static function isSubsidiTipe36(?string $jenisPerumahan, mixed $tipeBangunan): bool
    {
        if ($jenisPerumahan !== null && strtoupper(trim($jenisPerumahan)) !== 'SUBSIDI') {
            return false;
        }

        return (int) $tipeBangunan === 36;
    }

    public static function cicilanFor(int $lamaBulan): ?int
    {
        return self::TABLE[$lamaBulan] ?? null;
    }

    public static function uangMukaNetUser(): int
    {
        return self::UANG_MUKA - self::SUBSIDI_UANG_MUKA;
    }
}

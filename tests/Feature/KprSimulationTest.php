<?php

namespace Tests\Feature;

use App\Support\KprSimulation;
use Tests\TestCase;

class KprSimulationTest extends TestCase
{
    public function test_table_matches_document(): void
    {
        $this->assertSame(500_000, KprSimulation::BOOKING_FEE);
        $this->assertSame(6_000_000, KprSimulation::BIAYA_AKAD);
        $this->assertSame(182_000_000, KprSimulation::HARGA_RUMAH);
        $this->assertSame(6_000_000, KprSimulation::UANG_MUKA);
        $this->assertSame(4_000_000, KprSimulation::SUBSIDI_UANG_MUKA);
        $this->assertSame(176_000_000, KprSimulation::PLAFOND);
        $this->assertSame(1_899_400, KprSimulation::cicilanFor(120));
        $this->assertSame(1_413_020, KprSimulation::cicilanFor(180));
        $this->assertSame(1_176_891, KprSimulation::cicilanFor(240));
        $this->assertSame(2_000_000, KprSimulation::uangMukaNetUser());
    }

    public function test_is_subsidi_tipe36(): void
    {
        $this->assertTrue(KprSimulation::isSubsidiTipe36('Subsidi', 36));
        $this->assertTrue(KprSimulation::isSubsidiTipe36('Subsidi', '36'));
        $this->assertTrue(KprSimulation::isSubsidiTipe36(null, 36));
        $this->assertFalse(KprSimulation::isSubsidiTipe36('Komersil', 36));
        $this->assertFalse(KprSimulation::isSubsidiTipe36('Subsidi', 45));
        $this->assertFalse(KprSimulation::isSubsidiTipe36('Subsidi', null));
    }
}

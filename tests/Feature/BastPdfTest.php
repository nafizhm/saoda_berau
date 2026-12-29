<?php

namespace Tests\Feature;

use App\Models\BAST;
use App\Models\Customer;
use App\Models\User;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\TestCase;

class BastPdfTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        foreach ([
            'perusahaan' => ['nama_perusahaan', 'alamat_perusahaan', 'nama_penandatangan', 'jabatan_penandatangan'],
            'lokasi_kavling' => ['nama_kavling'],
            'kavling_peta' => ['id_lokasi', 'id_perusahaan', 'kode_kavling', 'blok', 'tipe_bangunan', 'luas_tanah', 'luas_bangunan', 'daya_listrik', 'hrg_jual', 'panjang', 'lebar', 'rincian_biaya'],
            'customer' => ['nama_lengkap', 'nik', 'alamat_ktp', 'alamat_domisili', 'id_kavling', 'id_lokasi', 'pekerjaan', 'stt_arsip', 'no_telp', 'kode_customer', 'tanggal_verif', 'tgl_lahir', 'tempat_lahir', 'email', 'jenis_kelamin', 'nama_p', 'nik_p', 'no_wa'],
            'listrik_air' => ['id_kavling', 'norek_listrik', 'norek_air'],
            'menu' => ['route_name', 'id_parent', 'urutan', 'kategori'],
            'hak_akses' => ['id_user', 'id_menu', 'lihat', 'tambah', 'edit', 'hapus'],
            'log_aktivitas_pengguna' => ['id_user', 'user_name', 'aktivitas'],
        ] as $name => $fields) {
            Schema::create($name, function (Blueprint $table) use ($fields) {
                $table->id();
                foreach ($fields as $field) {
                    $table->string($field)->nullable();
                }
            });
        }
        Schema::create('bast', function (Blueprint $table) {
            $table->id();
            $table->string('id_customer')->nullable();
            $table->string('tanggal_bast')->nullable();
            $table->string('no_bast')->nullable();
            $table->string('hari_bast')->nullable();
            $table->timestamps();
        });

        DB::table('perusahaan')->insert([
            'nama_perusahaan' => 'PT Saoda Energy Land',
            'alamat_perusahaan' => 'Jl. Poros Sambaliung',
            'nama_penandatangan' => 'Andi Developer',
            'jabatan_penandatangan' => 'Direktur Utama',
        ]);
        DB::table('lokasi_kavling')->insert(['nama_kavling' => 'Green Anugerah Regency 3']);
        DB::table('kavling_peta')->insert([
            'id_lokasi' => 1, 'id_perusahaan' => 1, 'kode_kavling' => 'B2-12',
            'blok' => 'B2', 'tipe_bangunan' => '36/91',
        ]);
        Customer::create([
            'nama_lengkap' => 'Budi & Siti',
            'nik' => '3201010101800001',
            'alamat_ktp' => 'Jalan <Mawar> No. 1',
            'id_kavling' => 1,
            'pekerjaan' => 'Wiraswasta',
            'stt_arsip' => 0,
        ]);
        DB::table('listrik_air')->insert([
            'id_kavling' => 1, 'norek_listrik' => '123456789', 'norek_air' => '987654321',
        ]);
        BAST::create([
            'id_customer' => 1,
            'tanggal_bast' => '2026-12-18',
            'no_bast' => '001/BAST-GAR3/XII/2026',
        ]);

        DB::table('menu')->insert(['id' => 1, 'route_name' => 'bast.index']);
        DB::table('hak_akses')->insert([
            'id_user' => 1, 'id_menu' => 1, 'lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1,
        ]);
        $user = new User;
        $user->id = 1;
        $user->username = 'tester';
        $this->actingAs($user);
    }

    public function test_pdf_overlays_background_template_with_all_values(): void
    {
        if (! file_exists(public_path('templates/bast.pdf'))) {
            $this->markTestSkipped('Background public/templates/bast.pdf tidak ditemukan.');
        }

        $response = $this->get(route('bast.cetak', 1))->assertOk()
            ->assertHeader('Content-Type', 'application/pdf')
            ->assertHeader('Content-Disposition', 'inline; filename="BAST-001-BAST-GAR3-XII-2026.pdf"');

        $bytes = $response->getContent();
        $this->assertStringStartsWith('%PDF', $bytes);
        $this->assertGreaterThan(50000, strlen($bytes));
        $text = $this->extractPdfText($bytes);

        // Nilai overlay TCPDF (Helvetica) yang pasti plain text.
        // Nama perumahan TIDAK dicari: "Grand City Sambaliung" pada
        // background adalah FIX dan tidak pernah ditimpa (data lokasi
        // Green Anugerah sengaja tidak ditulis).
        foreach ([
            'Budi & Siti', '3201010101800001', 'Jalan <Mawar> No. 1',
            'Andi Developer', 'Direktur Utama', 'Jl. Poros Sambaliung',
            'B2', 'Jumat', '18 Desember 2026',
        ] as $needle) {
            $this->assertStringContainsString($needle, $text, "PDF BAST tidak memuat: {$needle}");
        }
        // Checkbox kondisi dicentang '[x   ]' seperti SPR.
        $this->assertStringContainsString('(x)', $text);
        // Nama perumahan dari data TIDAK boleh ikut ter-overlay.
        $this->assertStringNotContainsString('Green Anugerah', $text);
        // Seperti SPR/kwitansi: Cetak langsung buka PDF full-page di tab baru.
        $action = $this->getJson(route('bast.index'), ['X-Requested-With' => 'XMLHttpRequest'])
            ->assertOk()
            ->json('data.0.action');
        $this->assertStringContainsString(route('bast.cetak', 1), $action);
        $this->assertStringContainsString('target="_blank"', $action);
        $this->assertStringNotContainsString('btn-cetak-item', $action);
    }

    private function extractPdfText(string $bytes): string
    {
        // FPDI PdfReader (bawaan setasign/fpdi yang sudah dipakai overlay)
        // mendekripsi stream halaman — teks overlay TCPDF jadi plain text.
        $tmp = tempnam(sys_get_temp_dir(), 'bastpdf_');
        file_put_contents($tmp, $bytes);
        try {
            $reader = new \setasign\Fpdi\PdfReader\PdfReader(
                new \setasign\Fpdi\PdfParser\PdfParser(
                    new \setasign\Fpdi\PdfParser\StreamReader(fopen($tmp, 'r'))
                )
            );
            $text = '';
            $pages = $reader->getPageCount();
            for ($i = 1; $i <= $pages; $i++) {
                $text .= $reader->getPage($i)->getContentStream() . "\n";
            }
            return $text;
        } finally {
            @unlink($tmp);
        }
    }
}

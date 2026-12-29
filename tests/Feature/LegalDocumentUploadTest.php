<?php

namespace Tests\Feature;

use App\Http\Controllers\Legal\BerkasPengajuanController;
use App\Models\PersyaratanLegal;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class LegalDocumentUploadTest extends TestCase
{
    private string $publicDirectory;
    protected function setUp(): void
    {
        parent::setUp();
        $this->assertSame('sqlite', config('database.default'));
        $this->assertSame(':memory:', config('database.connections.sqlite.database'));
        $this->publicDirectory = storage_path('framework/testing/legal-' . uniqid());
        $this->app->usePublicPath($this->publicDirectory);
        Schema::create('persyaratan_legal', function (Blueprint $table) {
            $table->id();
            foreach ((new PersyaratanLegal)->getFillable() as $field) $table->string($field)->nullable();
        });
        Schema::create('jenis_berkas', function (Blueprint $table) {
            $table->id(); $table->string('nama'); $table->boolean('aktif');
        });
        DB::table('jenis_berkas')->insert([['id' => 1, 'nama' => 'IPH', 'aktif' => 1], ['id' => 2, 'nama' => 'Arsip', 'aktif' => 0]]);
        PersyaratanLegal::create(['status_jenis_berkas' => ['1' => 0, '2' => 1], 'percakapan_wa' => 'old.png']);
        Route::put('/_test/legal/{id}', [BerkasPengajuanController::class, 'update']);
        Route::post('/_test/legal/{id}/pdf', [BerkasPengajuanController::class, 'pdf']);
    }
    private function prepareBankHandover(): void
    {
        foreach (['customer' => ['nama_lengkap', 'id_status_progres'], 'menu' => ['route_name'],
            'hak_akses' => ['id_user', 'id_menu', 'lihat', 'edit'],
            'log_aktivitas_pengguna' => ['id_user', 'user_name', 'aktivitas']] as $name => $fields) {
            Schema::create($name, function (Blueprint $table) use ($fields) {
                $table->id();
                foreach ($fields as $field) { $table->string($field)->nullable(); }
            });
        }
        Schema::create('bank_kpr', function (Blueprint $table) { $table->id(); $table->string('nama'); });
        DB::table('bank_kpr')->insert(['id' => 1, 'nama' => 'Bank KPR Test']);
        Schema::create('wawancara', function (Blueprint $table) {
            $table->id();
            foreach ((new \App\Models\Wawancara)->getFillable() as $field) { $table->string($field)->nullable(); }
        });
        DB::table('customer')->insert(['id' => 1, 'nama_lengkap' => 'Pelanggan Bank']);
        PersyaratanLegal::findOrFail(1)->update(['id_customer' => 1]);
        DB::table('menu')->insert(['id' => 1, 'route_name' => 'pengajuan-berkas.index']);
        DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => 1, 'lihat' => 1, 'edit' => 1]);
        $user = new \App\Models\User;
        $user->id = 1;
        $user->username = 'tester';
        $this->actingAs($user);
    }

    public function test_listing_distinguishes_attached_documents_and_shows_unit_and_icon_actions(): void
    {
        Schema::table('jenis_berkas', function (Blueprint $table) {
            $table->integer('urutan')->nullable();
            $table->string('singkatan')->nullable();
        });
        DB::table('jenis_berkas')->insert(['id' => 3, 'nama' => 'Kartu Keluarga', 'aktif' => 1]);
        foreach ([
            'customer' => ['nama_lengkap', 'id_lokasi', 'id_kavling'],
            'lokasi_kavling' => ['nama_kavling'],
            'kavling_peta' => ['kode_kavling', 'id_lokasi'],
            'bank_kpr' => ['nama'],
            'menu' => ['route_name', 'kategori', 'id_parent', 'urutan'],
            'hak_akses' => ['id_user', 'id_menu', 'lihat', 'edit'],
            'konfigurasi' => [],
            'konfigurasi_media' => ['jenis_data', 'stt_aktif', 'nama_file'],
        ] as $name => $fields) {
            Schema::create($name, function (Blueprint $table) use ($fields) {
                $table->id();
                foreach ($fields as $field) { $table->string($field)->nullable(); }
            });
        }
        DB::table('lokasi_kavling')->insert([
            ['id' => 1, 'nama_kavling' => 'Perumahan Berau'],
            ['id' => 2, 'nama_kavling' => 'Perumahan Lama'],
        ]);
        DB::table('kavling_peta')->insert(['id' => 1, 'id_lokasi' => 1, 'kode_kavling' => 'A-12']);
        DB::table('customer')->insert(['id' => 1, 'nama_lengkap' => 'Customer Berau', 'id_lokasi' => 2, 'id_kavling' => 1]);
        PersyaratanLegal::findOrFail(1)->update([
            'id_customer' => 1,
            'status_jenis_berkas' => ['1' => 1, '3' => 1],
            'file_jenis_berkas' => ['1' => 'ktp.pdf'],
            'bukti_tanda_terima' => 'terima.pdf',
            'tanggal_penyerahan' => '2026-12-27',
        ]);
        DB::table('menu')->insert(['id' => 1, 'route_name' => 'pengajuan-berkas.index']);
        DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => 1, 'lihat' => 1, 'edit' => 1]);
        $user = new \App\Models\User;
        $user->id = 1;
        $user->username = 'tester';
        $this->actingAs($user);

        $this->get(route('pengajuan-berkas.index'))->assertOk()
            ->assertSee('Nama Perumahan')->assertSee('Blok/Unit');
        $response = $this->getJson(route('pengajuan-berkas.index'), ['X-Requested-With' => 'XMLHttpRequest'])
            ->assertOk()
            ->assertJsonPath('data.0.nama_perumahan', 'Perumahan Berau')
            ->assertJsonPath('data.0.blok_unit', 'A-12');
        $row = $response->json('data.0');
        $this->assertStringContainsString('fa-check-circle text-primary', $row['berkas_1']);
        $this->assertStringContainsString('fa-check-circle text-success', $row['berkas_3']);
        $this->assertStringNotContainsString('Tanda Terima', $row['status_pengiriman']);
        $this->assertStringContainsString('title="Lihat tanda terima"', $row['action']);
        $this->assertStringContainsString('fa-paperclip', $row['action']);
        $this->assertStringContainsString('fa-university', $row['action']);
        $this->assertStringContainsString('fa-print', $row['action']);
        $this->getJson(route('pengajuan-berkas.index', ['id_lokasi' => 1]), ['X-Requested-With' => 'XMLHttpRequest'])
            ->assertOk()->assertJsonCount(1, 'data');
        $this->getJson(route('pengajuan-berkas.index', ['id_lokasi' => 2]), ['X-Requested-With' => 'XMLHttpRequest'])
            ->assertOk()->assertJsonCount(0, 'data');
    }

    public function test_bank_handover_saves_date_and_recipient_without_changing_documents(): void
    {
        $this->prepareBankHandover();
        $before = PersyaratanLegal::findOrFail(1)->status_jenis_berkas;
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), [
            'tanggal_penyerahan' => '2026-11-29', 'petugas_penerima' => 'Petugas Bank', 'id_bank_kpr' => 1, 'catatan_bank' => 'Berkas lengkap',
        ])->assertOk()->assertJsonPath('status', 'success');
        $record = PersyaratanLegal::findOrFail(1);
        $this->assertSame('2026-11-29', $record->tanggal_penyerahan);
        $this->assertSame('Petugas Bank', $record->petugas_penerima);
        $this->assertSame($before, $record->status_jenis_berkas);
        $this->assertDatabaseHas('wawancara', ['id_customer' => 1, 'status' => 1, 'tanggal_masuk_bank' => '2026-11-29', 'petugas_bank' => 'Petugas Bank', 'id_bank_kpr' => 1, 'catatan_wawancara' => 'Berkas lengkap']);
        $this->assertDatabaseHas('customer', ['id' => 1, 'id_status_progres' => 7]);
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), [
            'tanggal_penyerahan' => '2026-11-30', 'petugas_penerima' => 'Petugas Baru', 'id_bank_kpr' => 1,
        ])->assertOk();
        $this->assertDatabaseCount('wawancara', 1);
        $this->assertDatabaseHas('wawancara', ['tanggal_masuk_bank' => '2026-11-30', 'petugas_bank' => 'Petugas Baru']);
    }

    public function test_cancellation_resets_handover_and_can_be_submitted_again(): void
    {
        $this->prepareBankHandover();
        Schema::table('hak_akses', function (Blueprint $table) { $table->boolean('hapus')->default(1); });
        DB::table('menu')->insert(['id' => 2, 'route_name' => 'wawancara.index']);
        DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => 2, 'lihat' => 1, 'edit' => 1, 'hapus' => 1]);
        $values = ['tanggal_penyerahan' => '2026-11-29', 'petugas_penerima' => 'Petugas Bank', 'id_bank_kpr' => 1, 'catatan_bank' => 'Berkas lengkap'];
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), $values)->assertOk();
        $id = DB::table('wawancara')->value('id');
        $this->deleteJson(route('wawancara.destroy', $id))->assertOk();
        $this->assertDatabaseHas('wawancara', ['id' => $id, 'status' => 0, 'tanggal_masuk_bank' => null]);
        $this->assertDatabaseHas('persyaratan_legal', ['id' => 1, 'tanggal_penyerahan' => null, 'petugas_penerima' => null]);
        $this->assertDatabaseHas('customer', ['id' => 1, 'id_status_progres' => 2]);
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), $values)->assertOk();
        $this->assertDatabaseCount('wawancara', 1);
        $this->assertDatabaseHas('wawancara', ['id' => $id, 'status' => 1, 'tanggal_masuk_bank' => '2026-11-29']);
    }

    public function test_bank_receipt_upload_preview_replacement_and_permissions(): void
    {
        Storage::fake('local');
        $this->prepareBankHandover();
        $values = ['tanggal_penyerahan' => '2026-12-19', 'petugas_penerima' => 'Petugas', 'id_bank_kpr' => 1];
        $saveUrl = route('pengajuan-berkas.kirim-bank', 1);
        $previewUrl = route('pengajuan-berkas.tanda-terima', 1);
        $this->get($previewUrl)->assertNotFound();
        $this->postJson($saveUrl, $values + ['bukti_tanda_terima' => UploadedFile::fake()->image('bukti.png')])->assertOk();
        $first = PersyaratanLegal::findOrFail(1)->bukti_tanda_terima;
        Storage::disk('local')->assertExists($first);
        $this->get($previewUrl)->assertOk()->assertHeader('Content-Type', 'image/png');
        $this->postJson($saveUrl, $values)->assertOk();
        $this->assertSame($first, PersyaratanLegal::findOrFail(1)->bukti_tanda_terima);
        $this->postJson($saveUrl, $values + ['bukti_tanda_terima' => UploadedFile::fake()->createWithContent('bukti.pdf', '%PDF-1.4 test')])->assertOk();
        $second = PersyaratanLegal::findOrFail(1)->bukti_tanda_terima;
        Storage::disk('local')->assertMissing($first);
        Storage::disk('local')->assertExists($second);
        $this->get($previewUrl)->assertOk()->assertHeader('Content-Type', 'application/pdf');
        $this->postJson($saveUrl, $values + ['bukti_tanda_terima' => UploadedFile::fake()->create('bad.exe', 1)])->assertUnprocessable()->assertJsonValidationErrors('bukti_tanda_terima');
        $this->postJson($saveUrl, $values + ['bukti_tanda_terima' => UploadedFile::fake()->create('large.pdf', 10241, 'application/pdf')])->assertUnprocessable()->assertJsonValidationErrors('bukti_tanda_terima');
        $this->assertSame($second, PersyaratanLegal::findOrFail(1)->bukti_tanda_terima);
        DB::table('hak_akses')->update(['lihat' => 0]);
        $this->get($previewUrl)->assertForbidden();
        $this->postJson($saveUrl, $values + ['bukti_tanda_terima' => UploadedFile::fake()->image('blocked.png')])->assertForbidden();
        $this->assertCount(1, Storage::disk('local')->allFiles('legal-bank-receipts'));
        auth()->logout();
        $this->get($previewUrl)->assertRedirect(route('login'));
    }

    public function test_bank_receipt_is_removed_when_transaction_fails(): void
    {
        Storage::fake('local');
        $this->prepareBankHandover();
        $this->mock(\App\Services\BankHandover::class)->shouldReceive('sync')->once()->andThrow(new \RuntimeException('Sync failed'));
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), [
            'tanggal_penyerahan' => '2026-12-19', 'petugas_penerima' => 'Petugas', 'id_bank_kpr' => 1,
            'bukti_tanda_terima' => UploadedFile::fake()->image('bukti.png'),
        ])->assertStatus(500);
        $this->assertNull(PersyaratanLegal::findOrFail(1)->bukti_tanda_terima);
        $this->assertCount(0, Storage::disk('local')->allFiles('legal-bank-receipts'));
    }

    public function test_bank_handover_validates_fields_and_permissions(): void
    {
        $this->prepareBankHandover();
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), [])->assertUnprocessable()
            ->assertJsonValidationErrors(['tanggal_penyerahan', 'petugas_penerima', 'id_bank_kpr']);
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), [
            'tanggal_penyerahan' => 'invalid', 'petugas_penerima' => str_repeat('A', 256),
        ])->assertUnprocessable();
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), [
            'tanggal_penyerahan' => '2026-11-29', 'petugas_penerima' => 'Petugas', 'id_bank_kpr' => 999,
        ])->assertUnprocessable()->assertJsonValidationErrors('id_bank_kpr');
        DB::table('hak_akses')->update(['edit' => 0]);
        $this->postJson(route('pengajuan-berkas.kirim-bank', 1), [
            'tanggal_penyerahan' => '2026-11-29', 'petugas_penerima' => 'Petugas',
        ])->assertForbidden();
        $this->assertNull(PersyaratanLegal::findOrFail(1)->tanggal_penyerahan);
    }

    protected function tearDown(): void
    {
        File::deleteDirectory($this->publicDirectory);
        parent::tearDown();
    }
    public function test_upload_sets_status_and_replacement_preserves_other_statuses(): void
    {
        $this->put('/_test/legal/1', ['status_berkas' => [1 => 0], 'berkas_files' => [1 => UploadedFile::fake()->image('iph.png')]], ['Accept' => 'application/json'])->assertOk();
        $record = PersyaratanLegal::findOrFail(1);
        $first = $record->file_jenis_berkas[1];
        $this->assertSame(1, $record->status_jenis_berkas[1]);
        $this->assertSame(1, $record->status_jenis_berkas[2]);
        $this->assertSame('1', $record->IPH);
        $this->assertFileExists(public_path('assets/legal/pengajuan_berkas/berkas/' . $first));
        $this->putJson('/_test/legal/1', ['status_berkas' => [1 => 0]])->assertOk();
        $this->assertSame(1, PersyaratanLegal::findOrFail(1)->status_jenis_berkas[1]);
        $this->put('/_test/legal/1', ['berkas_files' => [1 => UploadedFile::fake()->createWithContent('iph.pdf', '%PDF-1.4 test')]], ['Accept' => 'application/json'])->assertOk();
        $record->refresh();
        $this->assertStringEndsWith('.pdf', $record->file_jenis_berkas[1]);
        $this->assertFileDoesNotExist(public_path('assets/legal/pengajuan_berkas/berkas/' . $first));
        $this->assertSame('old.png', $record->percakapan_wa);
    }
    public function test_invalid_or_unknown_upload_is_rejected_without_changing_data(): void
    {
        $this->put('/_test/legal/1', ['berkas_files' => [1 => UploadedFile::fake()->create('bad.exe', 1)]], ['Accept' => 'application/json'])->assertUnprocessable()->assertJsonValidationErrors('berkas_files.1');
        $this->put('/_test/legal/1', ['berkas_files' => [999 => UploadedFile::fake()->image('iph.png')]], ['Accept' => 'application/json'])->assertUnprocessable()->assertJsonValidationErrors('berkas_files');
        $this->assertNull(PersyaratanLegal::findOrFail(1)->file_jenis_berkas);
    }

    public function test_pdf_print_combines_selected_image_and_pdf_and_rejects_missing_files(): void
    {
        $this->put('/_test/legal/1', ['berkas_files' => [1 => UploadedFile::fake()->image('iph.png', 100, 100)]], ['Accept' => 'application/json'])->assertOk();
        $source = new \TCPDF();
        $source->AddPage();
        $source->Write(0, 'Dokumen sumber');
        $folder = public_path('assets/legal/pengajuan_berkas/berkas');
        File::put($folder . '/source.pdf', $source->Output('', 'S'));
        $record = PersyaratanLegal::findOrFail(1);
        $record->update(['file_jenis_berkas' => array_replace($record->file_jenis_berkas, [2 => 'source.pdf'])]);
        $response = $this->post('/_test/legal/1/pdf', ['urutan' => [2, 1]]);
        $response->assertOk()->assertHeader('Content-Type', 'application/pdf');
        $this->assertStringStartsWith('%PDF-', $response->getContent());
        File::put($folder . '/result.pdf', $response->getContent());
        $reader = new \setasign\Fpdi\Fpdi();
        $this->assertSame(2, $reader->setSourceFile($folder . '/result.pdf'));
        $this->postJson('/_test/legal/1/pdf', ['urutan' => [1, 1]])->assertUnprocessable();
        File::delete($folder . '/source.pdf');
        $this->postJson('/_test/legal/1/pdf', ['urutan' => [2]])->assertUnprocessable();
    }
}

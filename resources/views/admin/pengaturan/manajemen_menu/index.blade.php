@extends('admin.layout_admin')

@section('content')
<main class="content-wrapper p-3 p-lg-4">
    <div class="d-flex align-items-center mb-3">
        <span class="bg-white rounded p-3 mr-3 text-primary"><i class="fas fa-sitemap fa-lg" aria-hidden="true"></i></span>
        <div><h1 class="h4 mb-1">Manajemen Menu</h1><p class="text-muted mb-0">Atur urutan, parent, dan kategori setiap menu.</p></div>
    </div>
    @if (session('success'))
        <div class="alert alert-success" role="status">{{ session('success') }}</div>
    @endif
    @if ($errors->any())
        <div class="alert alert-danger" role="alert">{{ $errors->first() }}</div>
    @endif
    <div class="form-group mb-3" style="max-width: 340px;">
        <label for="filter-modul" class="font-weight-bold">Filter modul</label>
        <select id="filter-modul" class="form-control" aria-controls="menu-rows">
            <option value="">Semua modul</option>
            @foreach ($categories as $value => $label)
                <option value="{{ $value }}">{{ $label }}</option>
            @endforeach
        </select>
        <small id="filter-menu-count" class="form-text text-muted" aria-live="polite"></small>
    </div>
    <form method="POST" action="{{ route('manajemen-menu.update') }}">
        @csrf
        @method('PUT')
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white d-flex align-items-center flex-wrap" style="gap: 12px;">
                <span class="text-muted mr-auto">{{ $menus->count() }} menu · Urutan kecil tampil lebih dahulu dalam parent yang sama.</span>
                @if ($canEdit)<button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1" aria-hidden="true"></i> Simpan Perubahan</button>@endif
            </div>
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="bg-light"><tr><th style="min-width: 270px;">Menu / Submenu</th><th style="min-width: 230px;">Parent</th><th style="width: 110px; min-width: 110px;">Urutan</th><th style="min-width: 170px;">Kategori Modul</th></tr></thead>
                    <tbody id="menu-rows">
                        @foreach ($rows as $row)
                            @php($menu = $row['menu'])
                            <tr data-menu-row>
                                <td class="align-middle">
                                    <div style="padding-left: {{ $row['depth'] * 24 }}px;">
                                        @if ($row['depth'])<span class="text-muted mr-2" aria-hidden="true">↳</span>@endif
                                        <span class="font-weight-bold">{{ config('navigation.routes')[$menu->route_name][0] ?? (config('navigation.groups')[$menu->title][0] ?? $menu->title) }}</span>
                                        <small class="d-block text-muted">{{ $menu->route_name ?: 'Grup menu' }} · #{{ $menu->id }}</small>
                                    </div>
                                </td>
                                <td class="align-middle">
                                    <select class="form-control form-control-sm" name="menus[{{ $menu->id }}][id_parent]" aria-label="Parent {{ $menu->title }}" @disabled(!$canEdit)>
                                        <option value="0" @selected((int) old('menus.'.$menu->id.'.id_parent', $menu->id_parent) === 0)>Menu utama (tanpa parent)</option>
                                        @foreach ($rows as $option)
                                            @continue($option['menu']->id === $menu->id)
                                            <option value="{{ $option['menu']->id }}" @selected((int) old('menus.'.$menu->id.'.id_parent', $menu->id_parent) === $option['menu']->id)>{{ str_repeat('— ', $option['depth']) }}{{ $option['menu']->title }} (#{{ $option['menu']->id }})</option>
                                        @endforeach
                                    </select>
                                </td>
                                <td class="align-middle"><input type="number" min="0" max="99999" required class="form-control form-control-sm" name="menus[{{ $menu->id }}][urutan]" value="{{ old('menus.'.$menu->id.'.urutan', $menu->urutan) }}" aria-label="Urutan {{ $menu->title }}" @disabled(!$canEdit)></td>
                                <td class="align-middle">
                                    <select class="form-control form-control-sm" name="menus[{{ $menu->id }}][kategori]" aria-label="Kategori {{ $menu->title }}" @disabled(!$canEdit)>
                                        @foreach ($categories as $value => $label)
                                            <option value="{{ $value }}" @selected(old('menus.'.$menu->id.'.kategori', $menu->kategori) === $value)>{{ $label }}</option>
                                        @endforeach
                                    </select>
                                </td>
                            </tr>
                        @endforeach
                        <tr id="filter-menu-empty" hidden><td colspan="4" class="text-center text-muted py-4">Tidak ada menu pada modul ini.</td></tr>
                    </tbody>
                </table>
            </div>
            <div class="card-footer text-muted small">Submenu ditampilkan menjorok sesuai tingkatnya. Pilih kategori modul untuk menentukan kelompok menu di sidebar.</div>
        </div>
    </form>
</main>
@endsection

@push('scripts')
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const filter = document.getElementById('filter-modul');
            const rows = Array.from(document.querySelectorAll('#menu-rows tr[data-menu-row]'));
            const empty = document.getElementById('filter-menu-empty');
            const count = document.getElementById('filter-menu-count');
            const allowed = @json(array_keys($categories));
            const requested = new URL(window.location.href).searchParams.get('modul');
            if (allowed.includes(requested)) filter.value = requested;

            function applyFilter() {
                let visible = 0;
                rows.forEach(function (row) {
                    const category = row.querySelector('select[name$="[kategori]"]').value;
                    row.hidden = filter.value !== '' && category !== filter.value;
                    if (!row.hidden) visible++;
                });
                empty.hidden = visible !== 0;
                count.textContent = visible + ' dari ' + rows.length + ' menu ditampilkan';

                const url = new URL(window.location.href);
                if (filter.value) url.searchParams.set('modul', filter.value);
                else url.searchParams.delete('modul');
                window.history.replaceState(null, '', url);
            }

            filter.addEventListener('change', applyFilter);
            document.querySelectorAll('#menu-rows select[name$="[kategori]"]').forEach(function (select) {
                select.addEventListener('change', applyFilter);
            });
            applyFilter();
        });
    </script>
@endpush

@push('css')
    <style>#menu-rows tr[hidden] { display: none !important; }</style>
@endpush

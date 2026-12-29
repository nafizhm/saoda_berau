        @php
            // Modul lain akan dihubungkan setelah tujuan halamannya ditentukan.
            $allowedCategories = \App\Models\Menu::query()
                ->join('hak_akses', 'hak_akses.id_menu', '=', 'menu.id')
                ->where('hak_akses.id_user', auth()->id())
                ->where('hak_akses.lihat', 1)
                ->pluck('menu.kategori')->unique()->all();
            $modules = [
                ['name' => 'Penjualan', 'icon' => 'fa-chart-line', 'description' => 'Peluang baru, pencapaian baru.', 'color' => '#318b76', 'soft' => '#e4f5ee'],
                ['name' => 'Keuangan', 'icon' => 'fa-wallet', 'description' => 'Keuangan tertata, langkah terjaga.', 'color' => '#5374ce', 'soft' => '#eaf0ff'],
                ['name' => 'Legalitas', 'icon' => 'fa-scale-balanced', 'description' => 'Dokumen tertib, kepastian terjaga.', 'color' => '#358baf', 'soft' => '#e4f3fb'],
                ['name' => 'Laporan', 'icon' => 'fa-chart-pie', 'description' => 'Pantau hasil, tentukan langkah.', 'color' => '#568b65', 'soft' => '#eaf5e7'],
                ['name' => 'Master Data', 'icon' => 'fa-layer-group', 'description' => 'Data rapi untuk setiap langkah.', 'color' => '#9570c7', 'soft' => '#f1eafb'],
                ['name' => 'Pengaturan', 'icon' => 'fa-sliders', 'description' => 'Atur kenyamanan ruang kerja Anda.', 'color' => '#cd7883', 'soft' => '#fdecef'],
            ];
        @endphp

        <div class="module-home__grid" aria-label="Pilihan modul">
            @foreach ($modules as $module)
                @php
                    $moduleLink = match ($module['name']) {
                        'Pengaturan' => ['route' => 'modul.pengaturan', 'category' => 'pengaturan'],
                        'Master Data' => ['route' => 'modul.master-data', 'category' => 'master_data'],
                        'Keuangan' => ['route' => 'modul.keuangan', 'category' => 'keuangan'],
                        'Penjualan' => ['route' => 'modul.penjualan', 'category' => 'penjualan'],
                        'Legalitas' => ['route' => 'modul.legalitas', 'category' => 'legalitas'],
                        'Laporan' => ['route' => 'modul.laporan', 'category' => 'laporan'],
                        default => null,
                    };
                @endphp
                @continue(! in_array($moduleLink['category'] ?? null, $allowedCategories, true))
                @if ($moduleLink)
                    <a href="{{ route($moduleLink['route']) }}" class="module-home__card" style="text-decoration: none; --module-color: {{ $module['color'] }}; --module-soft: {{ $module['soft'] }};" @if(session('active_module') === $moduleLink['category']) aria-current="page" @endif>
                @else
                    <button type="button" class="module-home__card" style="--module-color: {{ $module['color'] }}; --module-soft: {{ $module['soft'] }};">
                @endif
                    <span class="module-home__accent" aria-hidden="true"></span>
                    <span class="module-home__icon" aria-hidden="true"><i class="fas {{ $module['icon'] }}"></i></span>
                    <span class="module-home__name">{{ $module['name'] }}</span>
                    <span class="module-home__description">{{ $module['description'] }}</span>
                @if ($moduleLink)</a>@else</button>@endif
            @endforeach
        </div>

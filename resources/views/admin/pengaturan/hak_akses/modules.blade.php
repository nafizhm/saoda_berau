@foreach ($groups as $group)
    @php
        $moduleEnabled = $group['rows']->contains(fn ($row) => (int) ($row['access']?->lihat ?? 0) === 1);
    @endphp
    <details class="access-module card mb-3" data-module="{{ $group['key'] }}" @if ($loop->first) open @endif>
        <summary class="card-header d-flex align-items-center gap-3" style="cursor:pointer;list-style:none">
            <span class="d-inline-flex align-items-center justify-content-center rounded bg-light" style="width:38px;height:38px">
                <i class="fas {{ $group['icon'] }}" aria-hidden="true"></i>
            </span>
            <span class="font-weight-bold flex-grow-1">{{ $group['name'] }} <small class="text-muted font-weight-normal">({{ $group['rows']->count() }} menu)</small></span>
            <label class="mb-0 d-inline-flex align-items-center gap-2 access-module-label" style="cursor:pointer">
                <input type="checkbox" class="module-toggle" aria-label="Izinkan modul {{ $group['name'] }}" @checked($moduleEnabled) @disabled(! $canEdit)>
                <span>Izinkan modul</span>
            </label>
        </summary>
        <div class="card-body p-0 table-responsive">
            <table class="table table-bordered table-hover mb-0 access-table">
                <thead class="bg-light">
                    <tr>
                        <th>Menu</th>
                        <th>Route</th>
                        <th class="text-center" style="width:76px">Lihat</th>
                        <th class="text-center" style="width:76px">Tambah</th>
                        <th class="text-center" style="width:76px">Edit</th>
                        <th class="text-center" style="width:76px">Hapus</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($group['rows'] as $row)
                        @php($menu = $row['menu'])
                        @php($access = $row['access'])
                        <tr class="permission-row" data-menu-id="{{ $menu->id }}" data-parent-id="{{ $menu->id_parent }}">
                            <td style="padding-left:{{ 16 + $row['depth'] * 20 }}px">
                                @if ($row['depth'] > 0)<i class="fas fa-turn-up fa-rotate-90 text-muted mr-1" aria-hidden="true"></i>@endif
                                <i class="fas {{ $menu->icon ?: 'fa-circle' }} text-muted mr-1" aria-hidden="true"></i>
                                {{ $menu->title }}
                            </td>
                            <td class="small text-muted">{{ $menu->route_name }}</td>
                            @foreach (['lihat', 'tambah', 'edit', 'hapus'] as $permission)
                                <td class="text-center">
                                    @if ((int) $menu->$permission === 1)
                                        <input type="checkbox" class="menu-permission" data-permission="{{ $permission }}"
                                            aria-label="{{ ucfirst($permission) }} {{ $menu->title }}"
                                            @checked((int) ($access?->$permission ?? 0) === 1) @disabled(! $canEdit)>
                                    @else
                                        <span class="text-muted">—</span>
                                    @endif
                                </td>
                            @endforeach
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </details>
@endforeach

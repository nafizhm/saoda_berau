@extends('admin.layout_admin')

@section('content')
    <div class="content-wrapper p-3 p-lg-4">
        <div class="card">
            <div class="card-header">
                <h1 class="h4 font-weight-bold mb-0">Hak Akses</h1>
            </div>
            <div class="card-body">
                <div class="form-group mb-4" style="max-width:360px">
                    <label for="pilih-pengguna">Pengguna</label>
                    <select id="pilih-pengguna" class="form-control select-pengguna">
                        <option value=""></option>
                        @foreach ($users as $user)
                            <option value="{{ $user->id }}">{{ $user->username }}</option>
                        @endforeach
                    </select>
                </div>

                <p class="text-muted small">Matikan Izinkan modul untuk mencabut seluruh izin menu di dalamnya. Izin menu induk juga mengatur menu turunannya.</p>
                <div id="access-modules" aria-live="polite">
                    <p class="text-muted">Pilih pengguna untuk melihat hak akses.</p>
                </div>

                @if ((int) $permissions['edit'] === 1)
                    <button type="button" class="btn btn-primary mt-2" id="btn-simpan" disabled>Simpan Hak Akses</button>
                @endif
            </div>
        </div>
    </div>
@endsection

@push('css')
    <style>
        .access-module summary::-webkit-details-marker { display: none; }
        .access-module summary > span:first-child { margin-right: 12px; }
        .access-module-label input { margin-right: 8px; }
        .access-module .menu-permission, .access-module .module-toggle { cursor: pointer; }
        .access-module .menu-permission:disabled { cursor: not-allowed; }
        .access-table th, .access-table td { vertical-align: middle; }
    </style>
@endpush

@push('scripts')
    <script>
        $(function () {
            const $user = $('#pilih-pengguna');
            const $modules = $('#access-modules');
            const $save = $('#btn-simpan');
            const canEdit = @json((int) $permissions['edit'] === 1);

            $user.select2({ theme: 'bootstrap4', width: '100%', placeholder: 'Pilih Pengguna' });

            function syncModule($module) {
                const $views = $module.find('.menu-permission[data-permission="lihat"]');
                const checked = $views.filter(':checked').length;
                const toggle = $module.find('.module-toggle')[0];
                toggle.checked = checked > 0;
                toggle.indeterminate = checked > 0 && checked < $views.length;
            }

            function applyHierarchy($module) {
                const enabled = $module.find('.module-toggle').prop('checked');
                const rows = new Map();
                $module.find('.permission-row').each(function () {
                    rows.set(String($(this).data('menu-id')), $(this));
                });
                $module.find('.permission-row').each(function () {
                    const $row = $(this);
                    const $parent = rows.get(String($row.data('parent-id')));
                    const $parentView = $parent ? $parent.find('[data-permission="lihat"]') : $();
                    const parentAllowed = !$parentView.length || $parentView.prop('checked');
                    const $view = $row.find('[data-permission="lihat"]');
                    const allowed = enabled && parentAllowed;
                    if (!allowed) {
                        $row.find('.menu-permission').prop('checked', false);
                    }
                    $view.prop('disabled', !canEdit || !allowed);
                    $row.find('.menu-permission:not([data-permission="lihat"])')
                        .prop('disabled', !canEdit || !allowed || !$view.prop('checked'));
                    if (!$view.prop('checked')) {
                        $row.find('.menu-permission:not([data-permission="lihat"])').prop('checked', false);
                    }
                });
                syncModule($module);
            }

            function loadUser() {
                $modules.empty();
                $save.prop('disabled', true);
                if (!$user.val()) {
                    $modules.html('<p class="text-muted">Pilih pengguna untuk melihat hak akses.</p>');
                    return;
                }
                $modules.html('<p class="text-muted">Memuat hak akses...</p>');
                $.get(@json(route('admin.getHakAkses')), { id_user: $user.val() })
                    .done(function (response) {
                        $modules.html(response.html);
                        $modules.find('.access-module').each(function () {
                            applyHierarchy($(this));
                        });
                        $save.prop('disabled', !canEdit);
                    })
                    .fail(function () {
                        $modules.html('<p class="text-danger">Hak akses gagal dimuat.</p>');
                    });
            }

            $user.on('change', loadUser);

            $modules.on('click', '.access-module-label', function (event) {
                event.stopPropagation();
            });
            $modules.on('change', '.module-toggle', function () {
                const $module = $(this).closest('.access-module');
                if (this.checked) {
                    $module.find('.menu-permission[data-permission="lihat"]').prop('checked', true);
                }
                applyHierarchy($module);
            });
            $modules.on('change', '.menu-permission', function () {
                applyHierarchy($(this).closest('.access-module'));
            });

            $save.on('click', function () {
                const moduleAccess = {};
                const menuPermissions = {};
                $modules.find('.access-module').each(function () {
                    const $module = $(this);
                    moduleAccess[$module.data('module')] = $module.find('.module-toggle').prop('checked') ? 1 : 0;
                    $module.find('.permission-row').each(function () {
                        const $row = $(this);
                        const permissions = {};
                        ['lihat', 'tambah', 'edit', 'hapus'].forEach(function (type) {
                            permissions[type] = $row.find('[data-permission="' + type + '"]').prop('checked') ? 1 : 0;
                        });
                        menuPermissions[$row.data('menu-id')] = permissions;
                    });
                });
                $save.prop('disabled', true).text('Menyimpan...');
                $.ajax({
                    url: @json(route('admin.updateHakAkses')),
                    method: 'PUT',
                    data: {
                        _token: @json(csrf_token()),
                        id_user: $user.val(),
                        module_access: moduleAccess,
                        menu_permissions: menuPermissions
                    }
                }).done(function (response) {
                    toastr.success(response.message || 'Hak akses berhasil disimpan.');
                    loadUser();
                }).fail(function () {
                    toastr.error('Hak akses gagal disimpan.');
                }).always(function () {
                    $save.text('Simpan Hak Akses').prop('disabled', !canEdit || !$user.val());
                });
            });

            const selectedUser = localStorage.getItem('selectedUserId');
            if (selectedUser && $user.find('option[value="' + selectedUser + '"]').length) {
                $user.val(selectedUser).trigger('change');
                localStorage.removeItem('selectedUserId');
            }
        });
    </script>
@endpush

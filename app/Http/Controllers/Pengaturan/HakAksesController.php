<?php

namespace App\Http\Controllers\Pengaturan;

use App\Http\Controllers\Controller;
use App\Models\HakAkses;
use App\Models\Menu;
use App\Models\User;
use App\Traits\LogAktivitasTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Route;

class HakAksesController extends Controller
{
    use LogAktivitasTrait;

    private const MODULES = [
        'penjualan' => ['name' => 'Penjualan', 'icon' => 'fa-chart-line'],
        'keuangan' => ['name' => 'Keuangan', 'icon' => 'fa-wallet'],
        'legalitas' => ['name' => 'Legalitas', 'icon' => 'fa-scale-balanced'],
        'laporan' => ['name' => 'Laporan', 'icon' => 'fa-chart-pie'],
        'master_data' => ['name' => 'Master Data', 'icon' => 'fa-layer-group'],
        'pengaturan' => ['name' => 'Pengaturan', 'icon' => 'fa-sliders'],
    ];

    public function index(Request $request)
    {
        abort_unless($this->canView(), 403);
        $permissions = self::getUserPermissions();
        $users = User::select('id', 'username')
            ->when(Auth::user()->username !== 'dev', fn ($query) => $query->where('username', '!=', 'dev'))
            ->get();

        return view('admin.pengaturan.hak_akses.index', compact('users', 'permissions'));
    }

    public static function getUserPermissions()
    {
        $routeName = request()->attributes->get('permission_route', request()->route()->getName());
        $menu = Menu::where('route_name', $routeName)->first();
        $access = $menu ? HakAkses::where('id_user', Auth::id())->where('id_menu', $menu->id)->first() : null;

        return [
            'tambah' => $access?->tambah ?? 0,
            'edit' => $access?->edit ?? 0,
            'hapus' => $access?->hapus ?? 0,
        ];
    }

    private function selectedUser(int $id): User
    {
        $user = User::findOrFail($id);
        abort_if(Auth::user()->username !== 'dev' && $user->username === 'dev', 403);

        return $user;
    }

    private function canEdit(): bool
    {
        $menuId = Menu::where('route_name', 'hak-akses.index')->value('id');

        return $menuId && HakAkses::where('id_user', Auth::id())
            ->where('id_menu', $menuId)->where('lihat', 1)->where('edit', 1)->exists();
    }

    private function canView(): bool
    {
        $menuId = Menu::where('route_name', 'hak-akses.index')->value('id');

        return $menuId && HakAkses::where('id_user', Auth::id())
            ->where('id_menu', $menuId)->where('lihat', 1)->exists();
    }

    private function generateHakAkses(User $user): void
    {
        $menus = Menu::all();
        $existing = HakAkses::where('id_user', $user->id)->get()->keyBy('id_menu');
        $deniedModules = $menus->groupBy('kategori')->filter(function ($items) use ($existing) {
            $rows = $items->filter(fn ($menu) => $existing->has($menu->id));

            return $rows->isNotEmpty() && $rows->every(fn ($menu) => (int) $existing[$menu->id]->lihat === 0);
        })->keys()->all();

        foreach ($menus as $menu) {
            if ($existing->has($menu->id)) {
                continue;
            }
            $defaultAccess = in_array($user->role, [2, 4]) && ! in_array($menu->kategori, $deniedModules, true);
            HakAkses::create([
                'id_user' => $user->id,
                'id_menu' => $menu->id,
                'lihat' => $defaultAccess ? $menu->lihat : 0,
                'tambah' => $defaultAccess ? $menu->tambah : 0,
                'edit' => $defaultAccess ? $menu->edit : 0,
                'hapus' => $defaultAccess ? $menu->hapus : 0,
            ]);
        }
    }

    private function menuGroups(User $user): array
    {
        $menus = Menu::orderBy('urutan')->orderBy('id')->get();
        $accesses = HakAkses::where('id_user', $user->id)->get()->keyBy('id_menu');
        $categories = $menus->groupBy(fn ($menu) => $menu->kategori ?: 'lainnya');
        $keys = $categories->keys()->sortBy(function ($key) {
            $position = array_search($key, array_keys(self::MODULES), true);

            return $position === false ? 100 : $position;
        })->values();

        $groups = [];
        foreach ($keys as $category) {
            $items = $categories[$category];
            $rows = collect();
            $visited = [];
            $walk = function (int $parentId, int $depth) use (&$walk, &$visited, $rows, $items, $accesses) {
                foreach ($items->where('id_parent', $parentId) as $menu) {
                    if (isset($visited[$menu->id])) {
                        continue;
                    }
                    $visited[$menu->id] = true;
                    $rows->push(['menu' => $menu, 'access' => $accesses[$menu->id] ?? null, 'depth' => $depth]);
                    $walk($menu->id, $depth + 1);
                }
            };
            $walk(0, 0);
            foreach ($items as $menu) {
                if (! isset($visited[$menu->id])) {
                    $visited[$menu->id] = true;
                    $rows->push(['menu' => $menu, 'access' => $accesses[$menu->id] ?? null, 'depth' => 0]);
                    $walk($menu->id, 1);
                }
            }

            $groups[] = [
                'key' => $category,
                'name' => self::MODULES[$category]['name'] ?? ucwords(str_replace('_', ' ', $category)),
                'icon' => self::MODULES[$category]['icon'] ?? 'fa-folder',
                'rows' => $rows,
            ];
        }

        return $groups;
    }

    public function getHakAkses(Request $request)
    {
        abort_unless($this->canView(), 403);
        $data = $request->validate(['id_user' => ['required', 'integer', 'exists:users,id']]);
        $user = $this->selectedUser($data['id_user']);
        $this->generateHakAkses($user);

        return response()->json([
            'html' => view('admin.pengaturan.hak_akses.modules', [
                'groups' => $this->menuGroups($user),
                'canEdit' => $this->canEdit(),
            ])->render(),
        ]);
    }

    public function updateHakAkses(Request $request)
    {
        abort_unless($this->canEdit(), 403);
        $data = $request->validate([
            'id_user' => ['required', 'integer', 'exists:users,id'],
            'module_access' => ['required', 'array'],
            'menu_permissions' => ['required', 'array'],
        ]);
        $user = $this->selectedUser($data['id_user']);
        $this->generateHakAkses($user);

        DB::transaction(function () use ($user, $data) {
            $menus = Menu::all()->keyBy('id');
            $accesses = HakAkses::where('id_user', $user->id)->get()->keyBy('id_menu');
            $effectiveView = [];
            $visiting = [];
            $canView = function (Menu $menu) use (&$canView, &$effectiveView, &$visiting, $menus, $data): bool {
                if (array_key_exists($menu->id, $effectiveView)) {
                    return $effectiveView[$menu->id];
                }
                if (isset($visiting[$menu->id])) {
                    return false;
                }
                $visiting[$menu->id] = true;
                $category = $menu->kategori ?: 'lainnya';
                $enabled = (int) ($data['module_access'][$category] ?? 0) === 1
                    && (int) $menu->lihat === 1
                    && (int) ($data['menu_permissions'][$menu->id]['lihat'] ?? 0) === 1;
                $parent = $menus[$menu->id_parent] ?? null;
                if ($enabled && $parent && $parent->kategori === $menu->kategori && (int) $parent->lihat === 1) {
                    $enabled = $canView($parent);
                }
                unset($visiting[$menu->id]);

                return $effectiveView[$menu->id] = $enabled;
            };

            foreach ($menus as $menu) {
                $access = $accesses[$menu->id] ?? null;
                if (! $access) {
                    continue;
                }
                $view = $canView($menu);
                $submitted = $data['menu_permissions'][$menu->id] ?? [];
                $access->lihat = (int) $view;
                foreach (['tambah', 'edit', 'hapus'] as $permission) {
                    $access->$permission = (int) ($view && (int) $menu->$permission === 1
                        && (int) ($submitted[$permission] ?? 0) === 1);
                }
                $access->save();
            }
        });

        if ($user->id === Auth::id()) {
            $allowedMenuIds = HakAkses::where('id_user', $user->id)->where('lihat', 1)->pluck('id_menu')->all();
            $getmenus = Menu::where('id_parent', 0)->whereIn('id', $allowedMenuIds)
                ->orderBy('urutan')->with(['children' => fn ($query) => $query->whereIn('id', $allowedMenuIds)])
                ->get()->filter(function ($menu) {
                    $menu->setRelation('children', $menu->children->filter(fn ($child) => Route::has($child->route_name))->values());

                    return $menu->children->isNotEmpty() || Route::has($menu->route_name);
                })->values();
            session(['getmenus' => $getmenus]);
        }

        $this->logEdit('Hak Akses', $user->id);

        return response()->json(['success' => true, 'message' => 'Hak Akses telah diperbarui.']);
    }
}

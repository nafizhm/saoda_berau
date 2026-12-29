@extends(request()->routeIs('modul.index') ? 'admin.modul.layout' : 'admin.layout_admin')

@include('admin.modul.styles')

@section('content')
<main class="content-wrapper module-home {{ request()->routeIs('modul.index') ? 'module-home--full' : '' }}">
    <div class="module-home__inner">
        @if (request()->routeIs('modul.index'))
            <div class="module-home__logo">
                <img src="{{ $logoPath }}" alt="Logo Aplikasi">
            </div>
        @endif
        <div class="module-home__eyebrow">Ruang kerja Anda</div>
        <h1>Semua kebutuhan, satu tempat.</h1>
        <p class="module-home__intro">Kelola aktivitas Anda dengan lebih mudah melalui pilihan modul berikut.</p>

        @include('admin.modul.cards')
    </div>
</main>
@endsection

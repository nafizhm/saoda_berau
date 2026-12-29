<?php

namespace App\Providers;

use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Satu logo untuk semua halaman: public/assets/img/logo.png
        // - $logoPath     : URL untuk <img src="..."> di Blade
        // - $logoFilePath : path fisik untuk PDF (TCPDF) yang butuh file lokal
        View::share('logoPath', asset('assets/img/logo.png'));
        View::share('logoFilePath', public_path('assets/img/logo.png'));
    }
}

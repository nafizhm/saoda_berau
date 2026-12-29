<?php

namespace App\Rules;

use App\Models\Customer;
use Closure;
use Illuminate\Contracts\Validation\ValidationRule;

class CustomerBelumAkad implements ValidationRule
{
    public function validate(string $attribute, mixed $value, Closure $fail): void
    {
        if (! Customer::eligibleForPreAkadTransaction()->whereKey($value)->exists()) {
            $fail('Customer sudah akad atau tidak tersedia untuk transaksi ini.');
        }
    }
}

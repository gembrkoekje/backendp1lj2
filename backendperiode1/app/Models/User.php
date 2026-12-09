<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Database\Factories\UserFactory;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Hidden;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

#[Fillable(['name', 'email', 'password', 'rolename'])]
#[Hidden(['password', 'remember_token'])]
class User extends Authenticatable
{
    /** @use HasFactory<UserFactory> */
    use HasFactory, Notifiable;

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }

    /**
     * Controleert of de gebruiker een van de opgegeven rollen heeft.
     */
    public function hasRole(string ...$rollen): bool
    {
        return in_array($this->rolename, $rollen, true);
    }

    /**
     * Controleert of de gebruiker het magazijn mag bekijken.
     */
    public function magMagazijnZien(): bool
    {
        return $this->hasRole('admin', 'magazijnmedewerker');
    }

    /**
     * Controleert of de gebruiker leveranciergegevens mag wijzigen.
     */
    public function magLeveranciersWijzigen(): bool
    {
        return $this->hasRole('admin', 'manager');
    }

    /**
     * Controleert of de gebruiker het overzicht allergenen mag bekijken.
     */
    public function magAllergenenZien(): bool
    {
        return $this->hasRole('admin', 'manager');
    }
}

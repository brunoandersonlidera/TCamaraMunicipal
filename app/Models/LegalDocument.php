<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class LegalDocument extends Model
{
    protected $fillable = [
        'type',
        'title',
        'content',
        'version',
        'effective_date',
        'created_by',
        'is_active',
        'summary'
    ];

    protected $casts = [
        'effective_date' => 'datetime',
        'is_active' => 'boolean'
    ];

    // Tipos de documentos disponíveis
    const TYPE_TERMS = 'terms';
    const TYPE_PRIVACY = 'privacy';
    const TYPE_COOKIES = 'cookies';

    public static function getTypes(): array
    {
        return [
            self::TYPE_TERMS => 'Termos de Uso',
            self::TYPE_PRIVACY => 'Política de Privacidade',
            self::TYPE_COOKIES => 'Política de Cookies'
        ];
    }

    // Relacionamentos
    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function consents(): HasMany
    {
        return $this->hasMany(UserConsent::class, 'document_id');
    }

    // Scopes
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeByType($query, $type)
    {
        return $query->where('type', $type);
    }

    public function scopeEffective($query)
    {
        return $query->where('effective_date', '<=', now());
    }

    // Métodos auxiliares
    public function getTypeNameAttribute(): string
    {
        return self::getTypes()[$this->type] ?? $this->type;
    }

    public function isEffective(): bool
    {
        return $this->effective_date <= now();
    }

    public function getNextVersion(): string
    {
        $lastVersion = static::where('type', $this->type)
            ->orderBy('version', 'desc')
            ->first();

        if (!$lastVersion) {
            return '1.0';
        }

        $parts = explode('.', $lastVersion->version);
        $major = (int) $parts[0];
        $minor = isset($parts[1]) ? (int) $parts[1] : 0;

        return $major . '.' . ($minor + 1);
    }

    public static function getCurrentDocument($type)
    {
        return static::where('type', $type)
            ->active()
            ->effective()
            ->orderBy('effective_date', 'desc')
            ->first();
    }

    public function activate()
    {
        // Desativar outros documentos do mesmo tipo
        static::where('type', $this->type)
            ->where('id', '!=', $this->id)
            ->update(['is_active' => false]);

        // Ativar este documento
        $this->update(['is_active' => true]);
    }
}

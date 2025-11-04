<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class UserConsent extends Model
{
    protected $fillable = [
        'user_id',
        'document_id',
        'ip_address',
        'user_agent',
        'consented_at',
        'revoked_at',
        'consent_data'
    ];

    protected $casts = [
        'consented_at' => 'datetime',
        'revoked_at' => 'datetime',
        'consent_data' => 'array'
    ];

    // Relacionamentos
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function document(): BelongsTo
    {
        return $this->belongsTo(LegalDocument::class, 'document_id');
    }

    // Scopes
    public function scopeActive($query)
    {
        return $query->whereNull('revoked_at');
    }

    public function scopeRevoked($query)
    {
        return $query->whereNotNull('revoked_at');
    }

    public function scopeByType($query, $type)
    {
        return $query->whereHas('document', function ($q) use ($type) {
            $q->where('type', $type);
        });
    }

    // Métodos auxiliares
    public function isActive(): bool
    {
        return is_null($this->revoked_at);
    }

    public function revoke(): void
    {
        $this->update(['revoked_at' => now()]);
    }

    public static function recordConsent(
        int $userId,
        int $documentId,
        string $ipAddress,
        string $userAgent,
        array $additionalData = []
    ): self {
        return static::create([
            'user_id' => $userId,
            'document_id' => $documentId,
            'ip_address' => $ipAddress,
            'user_agent' => $userAgent,
            'consented_at' => now(),
            'consent_data' => $additionalData
        ]);
    }

    public static function hasValidConsent(int $userId, string $documentType): bool
    {
        $currentDocument = LegalDocument::getCurrentDocument($documentType);
        
        if (!$currentDocument) {
            return false;
        }

        return static::where('user_id', $userId)
            ->where('document_id', $currentDocument->id)
            ->active()
            ->exists();
    }

    public static function getUserConsents(int $userId): array
    {
        $consents = static::where('user_id', $userId)
            ->with('document')
            ->active()
            ->get();

        $result = [];
        foreach (LegalDocument::getTypes() as $type => $name) {
            $consent = $consents->first(function ($c) use ($type) {
                return $c->document->type === $type;
            });

            $result[$type] = [
                'has_consent' => !is_null($consent),
                'consent' => $consent,
                'document' => $consent ? $consent->document : LegalDocument::getCurrentDocument($type)
            ];
        }

        return $result;
    }
}

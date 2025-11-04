<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class DataAccessLog extends Model
{
    protected $fillable = [
        'user_id',
        'ip_address',
        'user_agent',
        'url',
        'method',
        'route_name',
        'data_types',
        'request_data',
        'session_id',
        'referer',
        'access_type',
        'data_sensitivity',
        'is_suspicious',
        'suspicious_reason',
        'response_status',
        'response_time'
    ];

    protected $casts = [
        'data_types' => 'array',
        'request_data' => 'array',
        'is_suspicious' => 'boolean',
        'response_time' => 'decimal:3'
    ];

    // Tipos de acesso disponíveis
    const ACCESS_VIEW = 'view';
    const ACCESS_CREATE = 'create';
    const ACCESS_UPDATE = 'update';
    const ACCESS_DELETE = 'delete';
    const ACCESS_EXPORT = 'export';
    const ACCESS_SEARCH = 'search';

    // Níveis de sensibilidade
    const SENSITIVITY_LOW = 'low';
    const SENSITIVITY_MEDIUM = 'medium';
    const SENSITIVITY_HIGH = 'high';
    const SENSITIVITY_CRITICAL = 'critical';

    public static function getAccessTypes(): array
    {
        return [
            self::ACCESS_VIEW => 'Visualização',
            self::ACCESS_CREATE => 'Criação',
            self::ACCESS_UPDATE => 'Atualização',
            self::ACCESS_DELETE => 'Exclusão',
            self::ACCESS_EXPORT => 'Exportação',
            self::ACCESS_SEARCH => 'Pesquisa'
        ];
    }

    public static function getSensitivityLevels(): array
    {
        return [
            self::SENSITIVITY_LOW => 'Baixa',
            self::SENSITIVITY_MEDIUM => 'Média',
            self::SENSITIVITY_HIGH => 'Alta',
            self::SENSITIVITY_CRITICAL => 'Crítica'
        ];
    }

    // Relacionamentos
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    // Scopes
    public function scopeByUser($query, $userId)
    {
        return $query->where('user_id', $userId);
    }

    public function scopeByAccessType($query, $accessType)
    {
        return $query->where('access_type', $accessType);
    }

    public function scopeBySensitivity($query, $sensitivity)
    {
        return $query->where('data_sensitivity', $sensitivity);
    }

    public function scopeSuspicious($query)
    {
        return $query->where('is_suspicious', true);
    }

    public function scopeByIp($query, $ipAddress)
    {
        return $query->where('ip_address', $ipAddress);
    }

    public function scopeRecent($query, $days = 30)
    {
        return $query->where('created_at', '>=', now()->subDays($days));
    }

    public function scopeByDateRange($query, $startDate, $endDate)
    {
        return $query->whereBetween('created_at', [$startDate, $endDate]);
    }

    // Métodos auxiliares
    public function getAccessTypeNameAttribute(): string
    {
        return self::getAccessTypes()[$this->access_type] ?? $this->access_type;
    }

    public function getSensitivityNameAttribute(): string
    {
        return self::getSensitivityLevels()[$this->data_sensitivity] ?? $this->data_sensitivity;
    }

    public function getDataTypesListAttribute(): string
    {
        return is_array($this->data_types) ? implode(', ', $this->data_types) : '';
    }

    // Métodos estáticos para logging
    public static function logAccess(array $data): self
    {
        return static::create($data);
    }

    public static function getUserAccessHistory(int $userId, int $days = 30)
    {
        return static::byUser($userId)
            ->recent($days)
            ->with('user')
            ->orderBy('created_at', 'desc')
            ->get();
    }

    public static function getSuspiciousActivity(int $days = 7)
    {
        return static::suspicious()
            ->recent($days)
            ->with('user')
            ->orderBy('created_at', 'desc')
            ->get();
    }

    public static function getAccessStats(int $days = 30): array
    {
        $logs = static::recent($days)->get();

        return [
            'total_accesses' => $logs->count(),
            'unique_users' => $logs->pluck('user_id')->unique()->count(),
            'unique_ips' => $logs->pluck('ip_address')->unique()->count(),
            'suspicious_count' => $logs->where('is_suspicious', true)->count(),
            'by_access_type' => $logs->groupBy('access_type')->map->count(),
            'by_sensitivity' => $logs->groupBy('data_sensitivity')->map->count(),
        ];
    }

    public static function detectSuspiciousActivity(int $userId, string $ipAddress): array
    {
        $suspiciousReasons = [];
        $now = now();

        // Verificar acesso de alta frequência (mais de 50 acessos na última hora)
        $recentAccesses = static::where('user_id', $userId)
            ->where('created_at', '>=', $now->subHour())
            ->count();

        if ($recentAccesses > 50) {
            $suspiciousReasons[] = "Alta frequência de acesso: {$recentAccesses} acessos na última hora";
        }

        // Verificar múltiplos IPs para o mesmo usuário (últimas 24h)
        $uniqueIps = static::where('user_id', $userId)
            ->where('created_at', '>=', $now->subDay())
            ->distinct('ip_address')
            ->count();

        if ($uniqueIps > 3) {
            $suspiciousReasons[] = "Múltiplos IPs detectados: {$uniqueIps} IPs diferentes nas últimas 24h";
        }

        // Verificar acesso a dados críticos
        $criticalAccesses = static::where('user_id', $userId)
            ->where('data_sensitivity', self::SENSITIVITY_CRITICAL)
            ->where('created_at', '>=', $now->subHour())
            ->count();

        if ($criticalAccesses > 5) {
            $suspiciousReasons[] = "Acesso excessivo a dados críticos: {$criticalAccesses} acessos na última hora";
        }

        return $suspiciousReasons;
    }
}

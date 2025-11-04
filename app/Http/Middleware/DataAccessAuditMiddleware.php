<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use App\Models\DataAccessLog;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class DataAccessAuditMiddleware
{
    /**
     * Rotas que devem ser auditadas
     */
    protected $auditableRoutes = [
        'users.*',
        'profile.*',
        'admin.*',
        'reports.*',
        'export.*',
        'search.*',
        'api.*'
    ];

    /**
     * Dados sensíveis que devem ser mascarados nos logs
     */
    protected $sensitiveFields = [
        'password',
        'password_confirmation',
        'token',
        'api_key',
        'secret',
        'cpf',
        'rg',
        'phone',
        'email',
        'birth_date',
        'address'
    ];

    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $startTime = microtime(true);
        
        // Executar a requisição
        $response = $next($request);
        
        // Calcular tempo de resposta
        $responseTime = (microtime(true) - $startTime) * 1000; // em milissegundos
        
        // Verificar se a rota deve ser auditada
        if ($this->shouldAudit($request)) {
            try {
                $this->logDataAccess($request, $response, $responseTime);
            } catch (\Exception $e) {
                // Log do erro sem interromper a aplicação
                Log::error('Erro ao registrar log de auditoria: ' . $e->getMessage());
            }
        }
        
        return $response;
    }

    /**
     * Verificar se a rota deve ser auditada
     */
    protected function shouldAudit(Request $request): bool
    {
        $routeName = $request->route()?->getName();
        $path = $request->path();
        
        // Verificar se é uma rota nomeada auditável
        if ($routeName) {
            foreach ($this->auditableRoutes as $pattern) {
                if (fnmatch($pattern, $routeName)) {
                    return true;
                }
            }
        }
        
        // Verificar se o path contém dados sensíveis
        $sensitivePaths = [
            'admin',
            'users',
            'profile',
            'reports',
            'export',
            'api'
        ];
        
        foreach ($sensitivePaths as $sensitivePath) {
            if (str_contains($path, $sensitivePath)) {
                return true;
            }
        }
        
        return false;
    }

    /**
     * Registrar o log de acesso a dados
     */
    protected function logDataAccess(Request $request, Response $response, float $responseTime): void
    {
        $user = Auth::user();
        $route = $request->route();
        
        // Determinar tipos de dados acessados
        $dataTypes = $this->determineDataTypes($request);
        
        // Determinar tipo de acesso
        $accessType = $this->determineAccessType($request);
        
        // Determinar sensibilidade dos dados
        $dataSensitivity = $this->determineSensitivity($request, $dataTypes);
        
        // Preparar dados da requisição (mascarando campos sensíveis)
        $requestData = $this->sanitizeRequestData($request->all());
        
        // Detectar atividade suspeita
        $suspiciousData = $this->detectSuspiciousActivity($request, $user);
        
        DataAccessLog::create([
            'user_id' => $user?->id,
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
            'url' => $request->fullUrl(),
            'method' => $request->method(),
            'route_name' => $route?->getName(),
            'data_types' => $dataTypes,
            'request_data' => $requestData,
            'session_id' => $request->session()?->getId(),
            'referer' => $request->header('referer'),
            'access_type' => $accessType,
            'data_sensitivity' => $dataSensitivity,
            'is_suspicious' => $suspiciousData['is_suspicious'],
            'suspicious_reason' => $suspiciousData['reason'],
            'response_status' => $response->getStatusCode(),
            'response_time' => round($responseTime, 3)
        ]);
    }

    /**
     * Determinar tipos de dados acessados
     */
    protected function determineDataTypes(Request $request): array
    {
        $dataTypes = [];
        $path = $request->path();
        $routeName = $request->route()?->getName();
        
        // Mapear rotas para tipos de dados
        $dataTypeMap = [
            'users' => 'user_data',
            'profile' => 'personal_data',
            'admin' => 'administrative_data',
            'reports' => 'report_data',
            'export' => 'exported_data',
            'financial' => 'financial_data',
            'documents' => 'document_data'
        ];
        
        foreach ($dataTypeMap as $keyword => $dataType) {
            if (str_contains($path, $keyword) || str_contains($routeName ?? '', $keyword)) {
                $dataTypes[] = $dataType;
            }
        }
        
        return array_unique($dataTypes);
    }

    /**
     * Determinar tipo de acesso
     */
    protected function determineAccessType(Request $request): string
    {
        $method = $request->method();
        $path = $request->path();
        
        // Verificar ações específicas na URL
        if (str_contains($path, 'export')) {
            return DataAccessLog::ACCESS_EXPORT;
        }
        
        if (str_contains($path, 'search')) {
            return DataAccessLog::ACCESS_SEARCH;
        }
        
        // Mapear métodos HTTP para tipos de acesso
        return match ($method) {
            'GET' => DataAccessLog::ACCESS_VIEW,
            'POST' => DataAccessLog::ACCESS_CREATE,
            'PUT', 'PATCH' => DataAccessLog::ACCESS_UPDATE,
            'DELETE' => DataAccessLog::ACCESS_DELETE,
            default => DataAccessLog::ACCESS_VIEW
        };
    }

    /**
     * Determinar sensibilidade dos dados
     */
    protected function determineSensitivity(Request $request, array $dataTypes): string
    {
        $path = $request->path();
        
        // Dados críticos
        if (str_contains($path, 'admin') || 
            str_contains($path, 'financial') ||
            in_array('administrative_data', $dataTypes)) {
            return DataAccessLog::SENSITIVITY_CRITICAL;
        }
        
        // Dados altamente sensíveis
        if (str_contains($path, 'profile') ||
            str_contains($path, 'personal') ||
            in_array('personal_data', $dataTypes)) {
            return DataAccessLog::SENSITIVITY_HIGH;
        }
        
        // Dados moderadamente sensíveis
        if (str_contains($path, 'users') ||
            str_contains($path, 'reports') ||
            in_array('user_data', $dataTypes)) {
            return DataAccessLog::SENSITIVITY_MEDIUM;
        }
        
        return DataAccessLog::SENSITIVITY_LOW;
    }

    /**
     * Sanitizar dados da requisição removendo campos sensíveis
     */
    protected function sanitizeRequestData(array $data): array
    {
        $sanitized = [];
        
        foreach ($data as $key => $value) {
            if (in_array(strtolower($key), $this->sensitiveFields)) {
                $sanitized[$key] = '[MASKED]';
            } elseif (is_array($value)) {
                $sanitized[$key] = $this->sanitizeRequestData($value);
            } else {
                $sanitized[$key] = $value;
            }
        }
        
        return $sanitized;
    }

    /**
     * Detectar atividade suspeita
     */
    protected function detectSuspiciousActivity(Request $request, $user): array
    {
        $reasons = [];
        
        // Verificar múltiplos acessos em pouco tempo
        if ($user) {
            $recentAccesses = DataAccessLog::where('user_id', $user->id)
                ->where('created_at', '>=', now()->subMinutes(5))
                ->count();
                
            if ($recentAccesses > 50) {
                $reasons[] = 'Múltiplos acessos em curto período';
            }
        }
        
        // Verificar acesso fora do horário comercial
        $hour = now()->hour;
        if ($hour < 6 || $hour > 22) {
            $reasons[] = 'Acesso fora do horário comercial';
        }
        
        // Verificar IPs suspeitos
        $ip = $request->ip();
        if ($this->isSuspiciousIp($ip)) {
            $reasons[] = 'IP suspeito ou bloqueado';
        }
        
        // Verificar user agent suspeito
        $userAgent = $request->userAgent();
        if ($this->isSuspiciousUserAgent($userAgent)) {
            $reasons[] = 'User agent suspeito';
        }
        
        // Verificar tentativas de acesso a dados sensíveis sem autorização
        if (!$user && $this->determineSensitivity($request, $this->determineDataTypes($request)) === DataAccessLog::SENSITIVITY_CRITICAL) {
            $reasons[] = 'Tentativa de acesso a dados críticos sem autenticação';
        }
        
        return [
            'is_suspicious' => !empty($reasons),
            'reason' => implode('; ', $reasons)
        ];
    }

    /**
     * Verificar se o IP é suspeito
     */
    protected function isSuspiciousIp(string $ip): bool
    {
        // Lista de IPs conhecidamente maliciosos (exemplo)
        $blockedIps = [
            '127.0.0.1', // Exemplo - remover em produção
        ];
        
        return in_array($ip, $blockedIps);
    }

    /**
     * Verificar se o user agent é suspeito
     */
    protected function isSuspiciousUserAgent(?string $userAgent): bool
    {
        if (!$userAgent) {
            return true;
        }
        
        $suspiciousPatterns = [
            'bot',
            'crawler',
            'spider',
            'scraper',
            'curl',
            'wget'
        ];
        
        foreach ($suspiciousPatterns as $pattern) {
            if (stripos($userAgent, $pattern) !== false) {
                return true;
            }
        }
        
        return false;
    }
}

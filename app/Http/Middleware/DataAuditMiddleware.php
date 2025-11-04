<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;
use App\Models\DataAccessLog;
use Symfony\Component\HttpFoundation\Response;

class DataAuditMiddleware
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next, ...$dataTypes): Response
    {
        $startTime = microtime(true);
        
        // Capturar informações da requisição
        $requestData = [
            'user_id' => Auth::id(),
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
            'url' => $request->fullUrl(),
            'method' => $request->method(),
            'route_name' => $request->route()?->getName(),
            'data_types' => $dataTypes,
            'session_id' => $request->session()->getId(),
            'referer' => $request->header('referer'),
            'timestamp' => now(),
        ];

        // Processar a requisição
        $response = $next($request);

        // Calcular tempo de processamento
        $processingTime = round((microtime(true) - $startTime) * 1000, 2);

        // Determinar se houve acesso a dados pessoais
        $accessedPersonalData = $this->detectPersonalDataAccess($request, $response, $dataTypes);

        if ($accessedPersonalData) {
            $this->logDataAccess([
                ...$requestData,
                'status_code' => $response->getStatusCode(),
                'processing_time_ms' => $processingTime,
                'accessed_data' => $accessedPersonalData,
                'success' => $response->isSuccessful(),
            ]);
        }

        return $response;
    }

    /**
     * Detectar se houve acesso a dados pessoais
     */
    private function detectPersonalDataAccess(Request $request, Response $response, array $dataTypes): ?array
    {
        $accessedData = [];

        // Verificar tipos de dados especificados no middleware
        foreach ($dataTypes as $dataType) {
            switch ($dataType) {
                case 'user_profile':
                    if ($this->isUserProfileAccess($request)) {
                        $accessedData[] = [
                            'type' => 'user_profile',
                            'description' => 'Acesso a dados do perfil do usuário',
                            'sensitive_level' => 'high'
                        ];
                    }
                    break;

                case 'personal_data':
                    if ($this->isPersonalDataAccess($request)) {
                        $accessedData[] = [
                            'type' => 'personal_data',
                            'description' => 'Acesso a dados pessoais identificáveis',
                            'sensitive_level' => 'high'
                        ];
                    }
                    break;

                case 'contact_info':
                    if ($this->isContactInfoAccess($request)) {
                        $accessedData[] = [
                            'type' => 'contact_info',
                            'description' => 'Acesso a informações de contato',
                            'sensitive_level' => 'medium'
                        ];
                    }
                    break;

                case 'behavioral_data':
                    if ($this->isBehavioralDataAccess($request)) {
                        $accessedData[] = [
                            'type' => 'behavioral_data',
                            'description' => 'Acesso a dados comportamentais',
                            'sensitive_level' => 'medium'
                        ];
                    }
                    break;

                case 'financial_data':
                    if ($this->isFinancialDataAccess($request)) {
                        $accessedData[] = [
                            'type' => 'financial_data',
                            'description' => 'Acesso a dados financeiros',
                            'sensitive_level' => 'critical'
                        ];
                    }
                    break;

                case 'location_data':
                    if ($this->isLocationDataAccess($request)) {
                        $accessedData[] = [
                            'type' => 'location_data',
                            'description' => 'Acesso a dados de localização',
                            'sensitive_level' => 'medium'
                        ];
                    }
                    break;

                case 'admin_access':
                    if ($this->isAdminAccess($request)) {
                        $accessedData[] = [
                            'type' => 'admin_access',
                            'description' => 'Acesso administrativo a dados de usuários',
                            'sensitive_level' => 'critical'
                        ];
                    }
                    break;
            }
        }

        // Auto-detectar acesso a dados pessoais baseado na rota
        if (empty($accessedData)) {
            $autoDetected = $this->autoDetectDataAccess($request);
            if ($autoDetected) {
                $accessedData[] = $autoDetected;
            }
        }

        return empty($accessedData) ? null : $accessedData;
    }

    /**
     * Verificar se é acesso a perfil de usuário
     */
    private function isUserProfileAccess(Request $request): bool
    {
        $route = $request->route()?->getName();
        $userRoutes = [
            'user.profile',
            'user.dashboard',
            'user.settings',
            'user.profile.update',
            'user.password.update'
        ];

        return in_array($route, $userRoutes) || 
               str_contains($request->path(), 'meu-perfil') ||
               str_contains($request->path(), 'minha-area');
    }

    /**
     * Verificar se é acesso a dados pessoais
     */
    private function isPersonalDataAccess(Request $request): bool
    {
        $sensitiveParams = ['cpf', 'rg', 'email', 'telefone', 'endereco', 'nascimento'];
        
        foreach ($sensitiveParams as $param) {
            if ($request->has($param) || str_contains($request->getContent(), $param)) {
                return true;
            }
        }

        return false;
    }

    /**
     * Verificar se é acesso a informações de contato
     */
    private function isContactInfoAccess(Request $request): bool
    {
        $contactParams = ['email', 'telefone', 'celular', 'whatsapp'];
        
        foreach ($contactParams as $param) {
            if ($request->has($param)) {
                return true;
            }
        }

        return false;
    }

    /**
     * Verificar se é acesso a dados comportamentais
     */
    private function isBehavioralDataAccess(Request $request): bool
    {
        $behavioralRoutes = [
            'user.history',
            'user.notifications',
            'analytics',
            'tracking'
        ];

        $route = $request->route()?->getName();
        return in_array($route, $behavioralRoutes) ||
               str_contains($request->path(), 'historico') ||
               str_contains($request->path(), 'atividades');
    }

    /**
     * Verificar se é acesso a dados financeiros
     */
    private function isFinancialDataAccess(Request $request): bool
    {
        $financialKeywords = ['pagamento', 'financeiro', 'orcamento', 'valor', 'preco'];
        $path = strtolower($request->path());

        foreach ($financialKeywords as $keyword) {
            if (str_contains($path, $keyword)) {
                return true;
            }
        }

        return false;
    }

    /**
     * Verificar se é acesso a dados de localização
     */
    private function isLocationDataAccess(Request $request): bool
    {
        return $request->has(['latitude', 'longitude', 'endereco', 'cep', 'cidade']) ||
               str_contains($request->path(), 'localizacao') ||
               str_contains($request->path(), 'mapa');
    }

    /**
     * Verificar se é acesso administrativo
     */
    private function isAdminAccess(Request $request): bool
    {
        return str_starts_with($request->path(), 'admin/') ||
               $request->route()?->getPrefix() === 'admin';
    }

    /**
     * Auto-detectar acesso a dados baseado na rota
     */
    private function autoDetectDataAccess(Request $request): ?array
    {
        $path = $request->path();
        $route = $request->route()?->getName();

        // Detectar baseado em padrões de rota
        if (str_contains($path, 'user') || str_contains($path, 'usuario')) {
            return [
                'type' => 'user_data',
                'description' => 'Acesso a dados de usuário (auto-detectado)',
                'sensitive_level' => 'medium'
            ];
        }

        if (str_contains($path, 'admin')) {
            return [
                'type' => 'admin_access',
                'description' => 'Acesso administrativo (auto-detectado)',
                'sensitive_level' => 'high'
            ];
        }

        if (str_contains($path, 'export') || str_contains($path, 'download')) {
            return [
                'type' => 'data_export',
                'description' => 'Exportação/download de dados (auto-detectado)',
                'sensitive_level' => 'high'
            ];
        }

        return null;
    }

    /**
     * Registrar o acesso aos dados
     */
    private function logDataAccess(array $logData): void
    {
        try {
            // Salvar no banco de dados
            DataAccessLog::create([
                'user_id' => $logData['user_id'],
                'ip_address' => $logData['ip_address'],
                'user_agent' => $logData['user_agent'],
                'url' => $logData['url'],
                'method' => $logData['method'],
                'route_name' => $logData['route_name'],
                'data_types' => json_encode($logData['data_types']),
                'accessed_data' => json_encode($logData['accessed_data']),
                'status_code' => $logData['status_code'],
                'processing_time_ms' => $logData['processing_time_ms'],
                'session_id' => $logData['session_id'],
                'referer' => $logData['referer'],
                'success' => $logData['success'],
                'created_at' => $logData['timestamp'],
            ]);

            // Log estruturado para análise
            Log::channel('data_access')->info('Data access logged', [
                'user_id' => $logData['user_id'],
                'route' => $logData['route_name'],
                'data_types' => $logData['data_types'],
                'accessed_data' => $logData['accessed_data'],
                'ip' => $logData['ip_address'],
                'timestamp' => $logData['timestamp'],
            ]);

            // Alertas para acessos críticos
            $this->checkForSuspiciousActivity($logData);

        } catch (\Exception $e) {
            // Log de erro sem interromper a aplicação
            Log::error('Failed to log data access', [
                'error' => $e->getMessage(),
                'user_id' => $logData['user_id'] ?? null,
                'route' => $logData['route_name'] ?? null,
            ]);
        }
    }

    /**
     * Verificar atividades suspeitas
     */
    private function checkForSuspiciousActivity(array $logData): void
    {
        $userId = $logData['user_id'];
        $ip = $logData['ip_address'];

        if (!$userId) {
            return;
        }

        // Verificar múltiplos acessos em pouco tempo
        $recentAccesses = DataAccessLog::where('user_id', $userId)
            ->where('created_at', '>=', now()->subMinutes(5))
            ->count();

        if ($recentAccesses > 20) {
            Log::warning('Suspicious activity detected: High frequency access', [
                'user_id' => $userId,
                'ip_address' => $ip,
                'access_count' => $recentAccesses,
                'timeframe' => '5 minutes'
            ]);
        }

        // Verificar acessos de IPs diferentes
        $differentIPs = DataAccessLog::where('user_id', $userId)
            ->where('created_at', '>=', now()->subHour())
            ->distinct('ip_address')
            ->count();

        if ($differentIPs > 3) {
            Log::warning('Suspicious activity detected: Multiple IP addresses', [
                'user_id' => $userId,
                'ip_count' => $differentIPs,
                'current_ip' => $ip,
                'timeframe' => '1 hour'
            ]);
        }

        // Verificar acessos a dados críticos
        foreach ($logData['accessed_data'] as $data) {
            if ($data['sensitive_level'] === 'critical') {
                Log::warning('Critical data access detected', [
                    'user_id' => $userId,
                    'ip_address' => $ip,
                    'data_type' => $data['type'],
                    'route' => $logData['route_name'],
                ]);
            }
        }
    }
}
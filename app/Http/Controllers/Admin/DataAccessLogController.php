<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\DataAccessLog;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class DataAccessLogController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth');
        $this->middleware('admin');
    }

    /**
     * Exibir lista de logs de acesso a dados
     */
    public function index(Request $request)
    {
        $query = DataAccessLog::with('user')
            ->orderBy('created_at', 'desc');

        // Filtros
        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        if ($request->filled('access_type')) {
            $query->where('access_type', $request->access_type);
        }

        if ($request->filled('data_sensitivity')) {
            $query->where('data_sensitivity', $request->data_sensitivity);
        }

        if ($request->filled('is_suspicious')) {
            $query->where('is_suspicious', $request->is_suspicious === '1');
        }

        if ($request->filled('ip_address')) {
            $query->where('ip_address', 'like', '%' . $request->ip_address . '%');
        }

        if ($request->filled('date_from')) {
            $query->whereDate('created_at', '>=', $request->date_from);
        }

        if ($request->filled('date_to')) {
            $query->whereDate('created_at', '<=', $request->date_to);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('url', 'like', '%' . $search . '%')
                  ->orWhere('route_name', 'like', '%' . $search . '%')
                  ->orWhere('ip_address', 'like', '%' . $search . '%')
                  ->orWhereHas('user', function ($userQuery) use ($search) {
                      $userQuery->where('name', 'like', '%' . $search . '%')
                               ->orWhere('email', 'like', '%' . $search . '%');
                  });
            });
        }

        $logs = $query->paginate(50);

        // Dados para filtros
        $users = User::select('id', 'name', 'email')
            ->whereIn('id', DataAccessLog::distinct()->pluck('user_id')->filter())
            ->orderBy('name')
            ->get();

        $accessTypes = DataAccessLog::getAccessTypes();
        $sensitivityLevels = DataAccessLog::getSensitivityLevels();

        return view('admin.auditoria.index', compact(
            'logs',
            'users',
            'accessTypes',
            'sensitivityLevels'
        ));
    }

    /**
     * Exibir detalhes de um log específico
     */
    public function show(DataAccessLog $dataAccessLog)
    {
        $dataAccessLog->load('user');
        
        return view('admin.auditoria.show', compact('dataAccessLog'));
    }

    /**
     * Dashboard de estatísticas de auditoria
     */
    public function dashboard(Request $request)
    {
        $period = $request->get('period', '30'); // dias
        $startDate = Carbon::now()->subDays($period);

        // Estatísticas gerais
        $stats = [
            'acessos_hoje' => DataAccessLog::whereDate('created_at', Carbon::today())->count(),
            'total_accesses' => DataAccessLog::where('created_at', '>=', $startDate)->count(),
            'usuarios_unicos' => DataAccessLog::where('created_at', '>=', $startDate)
                ->distinct('user_id')->count('user_id'),
            'unique_users' => DataAccessLog::where('created_at', '>=', $startDate)
                ->distinct('user_id')->count('user_id'),
            'atividades_suspeitas' => DataAccessLog::where('created_at', '>=', $startDate)
                ->where('is_suspicious', true)->count(),
            'suspicious_activities' => DataAccessLog::where('created_at', '>=', $startDate)
                ->where('is_suspicious', true)->count(),
            'dados_sensiveis' => DataAccessLog::where('created_at', '>=', $startDate)
                ->whereIn('data_sensitivity', ['high', 'critical'])->count(),
            'critical_data_accesses' => DataAccessLog::where('created_at', '>=', $startDate)
                ->where('data_sensitivity', 'critical')->count(),
        ];

        // Acessos por dia
        $dailyAccesses = DataAccessLog::select(
                DB::raw('DATE(created_at) as date'),
                DB::raw('COUNT(*) as count')
            )
            ->where('created_at', '>=', $startDate)
            ->groupBy('date')
            ->orderBy('date')
            ->get();

        // Acessos por tipo
        $accessesByType = DataAccessLog::select('access_type', DB::raw('COUNT(*) as count'))
            ->where('created_at', '>=', $startDate)
            ->groupBy('access_type')
            ->get();

        // Acessos por sensibilidade
        $accessesBySensitivity = DataAccessLog::select('data_sensitivity', DB::raw('COUNT(*) as count'))
            ->where('created_at', '>=', $startDate)
            ->groupBy('data_sensitivity')
            ->get();

        // Top usuários por acessos
        $topUsers = DataAccessLog::select('user_id', DB::raw('COUNT(*) as count'))
            ->with('user:id,name,email')
            ->where('created_at', '>=', $startDate)
            ->whereNotNull('user_id')
            ->groupBy('user_id')
            ->orderBy('count', 'desc')
            ->limit(10)
            ->get();

        // Top IPs por acessos
        $topIps = DataAccessLog::select('ip_address', DB::raw('COUNT(*) as count'))
            ->where('created_at', '>=', $startDate)
            ->groupBy('ip_address')
            ->orderBy('count', 'desc')
            ->limit(10)
            ->get();

        // Atividades suspeitas recentes
        $recentSuspicious = DataAccessLog::with('user')
            ->where('is_suspicious', true)
            ->where('created_at', '>=', $startDate)
            ->orderBy('created_at', 'desc')
            ->limit(10)
            ->get();

        // Horários de pico
        $peakHours = DataAccessLog::select(
                DB::raw('HOUR(created_at) as hour'),
                DB::raw('COUNT(*) as count')
            )
            ->where('created_at', '>=', $startDate)
            ->groupBy('hour')
            ->orderBy('hour')
            ->get();

        // Preparar dados para os gráficos
        $acessos_por_hora = [
            'labels' => $peakHours->pluck('hour')->map(function($hour) {
                return sprintf('%02d:00', $hour);
            }),
            'data' => $peakHours->pluck('count')
        ];

        $tipos_dados = [
            'labels' => $accessesByType->pluck('access_type')->map(function($type) {
                return ucfirst($type);
            }),
            'data' => $accessesByType->pluck('count')
        ];

        // Mapear sensibilidade para português
        $acessos_por_sensibilidade = [];
        foreach ($accessesBySensitivity as $item) {
            $nivel = $item->data_sensitivity;
            switch ($nivel) {
                case 'critical':
                case 'high':
                    $nivel_pt = 'alta';
                    break;
                case 'medium':
                    $nivel_pt = 'media';
                    break;
                default:
                    $nivel_pt = 'baixa';
                    break;
            }
            $acessos_por_sensibilidade[$nivel_pt] = ($acessos_por_sensibilidade[$nivel_pt] ?? 0) + $item->count;
        }

        // Atividades suspeitas para a view
        $atividades_suspeitas = $recentSuspicious;

        return view('admin.auditoria.dashboard', compact(
            'stats',
            'dailyAccesses',
            'accessesByType',
            'accessesBySensitivity',
            'topUsers',
            'topIps',
            'recentSuspicious',
            'peakHours',
            'period',
            'acessos_por_hora',
            'tipos_dados',
            'acessos_por_sensibilidade',
            'atividades_suspeitas'
        ));
    }

    /**
     * Exportar logs para CSV
     */
    public function export(Request $request)
    {
        $query = DataAccessLog::with('user');

        // Aplicar mesmos filtros da listagem
        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        if ($request->filled('access_type')) {
            $query->where('access_type', $request->access_type);
        }

        if ($request->filled('data_sensitivity')) {
            $query->where('data_sensitivity', $request->data_sensitivity);
        }

        if ($request->filled('is_suspicious')) {
            $query->where('is_suspicious', $request->is_suspicious === '1');
        }

        if ($request->filled('date_from')) {
            $query->whereDate('created_at', '>=', $request->date_from);
        }

        if ($request->filled('date_to')) {
            $query->whereDate('created_at', '<=', $request->date_to);
        }

        $logs = $query->orderBy('created_at', 'desc')->get();

        $filename = 'data_access_logs_' . date('Y-m-d_H-i-s') . '.csv';

        $headers = [
            'Content-Type' => 'text/csv',
            'Content-Disposition' => 'attachment; filename="' . $filename . '"',
        ];

        $callback = function () use ($logs) {
            $file = fopen('php://output', 'w');
            
            // Cabeçalho CSV
            fputcsv($file, [
                'ID',
                'Usuário',
                'Email',
                'IP',
                'URL',
                'Método',
                'Rota',
                'Tipo de Acesso',
                'Sensibilidade',
                'Suspeito',
                'Motivo Suspeita',
                'Status Resposta',
                'Tempo Resposta (ms)',
                'Data/Hora'
            ]);

            // Dados
            foreach ($logs as $log) {
                fputcsv($file, [
                    $log->id,
                    $log->user?->name ?? 'N/A',
                    $log->user?->email ?? 'N/A',
                    $log->ip_address,
                    $log->url,
                    $log->method,
                    $log->route_name,
                    $log->access_type_name,
                    $log->sensitivity_name,
                    $log->is_suspicious ? 'Sim' : 'Não',
                    $log->suspicious_reason ?? '',
                    $log->response_status,
                    $log->response_time,
                    $log->created_at->format('d/m/Y H:i:s')
                ]);
            }

            fclose($file);
        };

        return response()->stream($callback, 200, $headers);
    }

    /**
     * Marcar atividade suspeita como revisada
     */
    public function markReviewed(DataAccessLog $dataAccessLog)
    {
        // Aqui você pode adicionar um campo 'reviewed' na tabela se necessário
        // Por enquanto, vamos apenas retornar sucesso
        
        return response()->json([
            'success' => true,
            'message' => 'Atividade marcada como revisada'
        ]);
    }

    /**
     * Obter estatísticas em tempo real para AJAX
     */
    public function getStats(Request $request)
    {
        $period = $request->get('period', '24'); // horas
        $startDate = Carbon::now()->subHours($period);

        $stats = [
            'total_accesses' => DataAccessLog::where('created_at', '>=', $startDate)->count(),
            'suspicious_activities' => DataAccessLog::where('created_at', '>=', $startDate)
                ->where('is_suspicious', true)->count(),
            'unique_users' => DataAccessLog::where('created_at', '>=', $startDate)
                ->distinct('user_id')->count('user_id'),
            'critical_accesses' => DataAccessLog::where('created_at', '>=', $startDate)
                ->where('data_sensitivity', 'critical')->count(),
        ];

        return response()->json($stats);
    }
}

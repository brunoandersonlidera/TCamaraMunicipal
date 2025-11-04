@extends('layouts.admin')

@section('page-title', 'Dashboard de Auditoria LGPD')

@section('breadcrumb')
<nav aria-label="breadcrumb">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
        <li class="breadcrumb-item"><a href="{{ route('admin.auditoria.index') }}">Auditoria</a></li>
        <li class="breadcrumb-item active">Dashboard</li>
    </ol>
</nav>
@endsection

@section('content')
<div class="container-fluid">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 mb-0">Dashboard de Auditoria LGPD</h1>
            <p class="text-muted">Monitoramento de acesso a dados pessoais e atividades suspeitas</p>
        </div>
        <div class="d-flex gap-2">
            <a href="{{ route('admin.auditoria.export') }}" class="btn btn-outline-primary">
                <i class="fas fa-download me-2"></i>Exportar Logs
            </a>
            <a href="{{ route('admin.auditoria.index') }}" class="btn btn-primary">
                <i class="fas fa-list me-2"></i>Ver Todos os Logs
            </a>
        </div>
    </div>

    <!-- Cards de Estatísticas -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body">
                    <div class="d-flex align-items-center">
                        <div class="flex-shrink-0">
                            <div class="bg-primary bg-opacity-10 p-3 rounded">
                                <i class="fas fa-eye text-primary fa-lg"></i>
                            </div>
                        </div>
                        <div class="flex-grow-1 ms-3">
                            <h6 class="text-muted mb-1">Acessos Hoje</h6>
                            <h3 class="mb-0" id="acessos-hoje">{{ $stats['acessos_hoje'] ?? 0 }}</h3>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body">
                    <div class="d-flex align-items-center">
                        <div class="flex-shrink-0">
                            <div class="bg-warning bg-opacity-10 p-3 rounded">
                                <i class="fas fa-exclamation-triangle text-warning fa-lg"></i>
                            </div>
                        </div>
                        <div class="flex-grow-1 ms-3">
                            <h6 class="text-muted mb-1">Atividades Suspeitas</h6>
                            <h3 class="mb-0" id="atividades-suspeitas">{{ $stats['atividades_suspeitas'] ?? 0 }}</h3>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body">
                    <div class="d-flex align-items-center">
                        <div class="flex-shrink-0">
                            <div class="bg-info bg-opacity-10 p-3 rounded">
                                <i class="fas fa-users text-info fa-lg"></i>
                            </div>
                        </div>
                        <div class="flex-grow-1 ms-3">
                            <h6 class="text-muted mb-1">Usuários Únicos</h6>
                            <h3 class="mb-0" id="usuarios-unicos">{{ $stats['usuarios_unicos'] ?? 0 }}</h3>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body">
                    <div class="d-flex align-items-center">
                        <div class="flex-shrink-0">
                            <div class="bg-success bg-opacity-10 p-3 rounded">
                                <i class="fas fa-shield-alt text-success fa-lg"></i>
                            </div>
                        </div>
                        <div class="flex-grow-1 ms-3">
                            <h6 class="text-muted mb-1">Dados Sensíveis</h6>
                            <h3 class="mb-0" id="dados-sensiveis">{{ $stats['dados_sensiveis'] ?? 0 }}</h3>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Gráficos e Tabelas -->
    <div class="row">
        <!-- Gráfico de Acessos por Hora -->
        <div class="col-md-8">
            <div class="admin-card mb-4">
                <div class="card-header">
                    <h5 class="card-title mb-0">Acessos por Hora (Últimas 24h)</h5>
                </div>
                <div class="card-body">
                    <canvas id="acessosPorHoraChart" height="100"></canvas>
                </div>
            </div>
        </div>

        <!-- Top Tipos de Dados Acessados -->
        <div class="col-md-4">
            <div class="admin-card mb-4">
                <div class="card-header">
                    <h5 class="card-title mb-0">Tipos de Dados Mais Acessados</h5>
                </div>
                <div class="card-body">
                    <canvas id="tiposDadosChart" height="200"></canvas>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <!-- Atividades Suspeitas Recentes -->
        <div class="col-md-6">
            <div class="admin-card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="card-title mb-0">Atividades Suspeitas Recentes</h5>
                    <span class="badge bg-warning">{{ count($atividades_suspeitas ?? []) }}</span>
                </div>
                <div class="card-body">
                    @if(isset($atividades_suspeitas) && count($atividades_suspeitas) > 0)
                        <div class="list-group list-group-flush">
                            @foreach($atividades_suspeitas as $atividade)
                                <div class="list-group-item px-0">
                                    <div class="d-flex justify-content-between align-items-start">
                                        <div>
                                            <h6 class="mb-1">{{ $atividade->user->name ?? 'Usuário não identificado' }}</h6>
                                            <p class="mb-1 text-muted small">{{ $atividade->suspicious_reason }}</p>
                                            <small class="text-muted">{{ $atividade->created_at->diffForHumans() }}</small>
                                        </div>
                                        <span class="badge bg-warning">{{ ucfirst($atividade->access_type) }}</span>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                    @else
                        <div class="text-center py-4">
                            <i class="fas fa-shield-alt fa-3x text-success mb-3"></i>
                            <p class="text-muted">Nenhuma atividade suspeita detectada</p>
                        </div>
                    @endif
                </div>
            </div>
        </div>

        <!-- Acessos por Tipo de Sensibilidade -->
        <div class="col-md-6">
            <div class="admin-card mb-4">
                <div class="card-header">
                    <h5 class="card-title mb-0">Acessos por Nível de Sensibilidade</h5>
                </div>
                <div class="card-body">
                    @if(isset($acessos_por_sensibilidade))
                        @foreach($acessos_por_sensibilidade as $nivel => $count)
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div class="d-flex align-items-center">
                                    @if($nivel === 'alta')
                                        <span class="badge bg-danger me-2">Alta</span>
                                    @elseif($nivel === 'media')
                                        <span class="badge bg-warning me-2">Média</span>
                                    @else
                                        <span class="badge bg-success me-2">Baixa</span>
                                    @endif
                                    <span>{{ ucfirst($nivel) }}</span>
                                </div>
                                <span class="fw-bold">{{ $count }}</span>
                            </div>
                        @endforeach
                    @else
                        <div class="text-center py-4">
                            <i class="fas fa-chart-bar fa-3x text-muted mb-3"></i>
                            <p class="text-muted">Nenhum dado disponível</p>
                        </div>
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    // Configuração dos gráficos
    const chartOptions = {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: {
                display: false
            }
        }
    };

    // Gráfico de Acessos por Hora
    const ctxAcessos = document.getElementById('acessosPorHoraChart').getContext('2d');
    new Chart(ctxAcessos, {
        type: 'line',
        data: {
            labels: @json($acessos_por_hora['labels'] ?? []),
            datasets: [{
                label: 'Acessos',
                data: @json($acessos_por_hora['data'] ?? []),
                borderColor: '#0d6efd',
                backgroundColor: 'rgba(13, 110, 253, 0.1)',
                tension: 0.4,
                fill: true
            }]
        },
        options: {
            ...chartOptions,
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        stepSize: 1
                    }
                }
            }
        }
    });

    // Gráfico de Tipos de Dados
    const ctxTipos = document.getElementById('tiposDadosChart').getContext('2d');
    new Chart(ctxTipos, {
        type: 'doughnut',
        data: {
            labels: @json($tipos_dados['labels'] ?? []),
            datasets: [{
                data: @json($tipos_dados['data'] ?? []),
                backgroundColor: [
                    '#0d6efd',
                    '#6f42c1',
                    '#d63384',
                    '#fd7e14',
                    '#ffc107',
                    '#198754'
                ]
            }]
        },
        options: {
            ...chartOptions,
            plugins: {
                legend: {
                    display: true,
                    position: 'bottom'
                }
            }
        }
    });

    // Atualização automática das estatísticas
    setInterval(function() {
        fetch('{{ route("admin.auditoria.stats") }}')
            .then(response => response.json())
            .then(data => {
                document.getElementById('acessos-hoje').textContent = data.acessos_hoje || 0;
                document.getElementById('atividades-suspeitas').textContent = data.atividades_suspeitas || 0;
                document.getElementById('usuarios-unicos').textContent = data.usuarios_unicos || 0;
                document.getElementById('dados-sensiveis').textContent = data.dados_sensiveis || 0;
            })
            .catch(error => console.error('Erro ao atualizar estatísticas:', error));
    }, 30000); // Atualiza a cada 30 segundos
});
</script>
@endpush
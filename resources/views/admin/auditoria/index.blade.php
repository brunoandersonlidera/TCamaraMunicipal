@extends('layouts.admin')

@section('page-title', 'Logs de Auditoria LGPD')

@section('breadcrumb')
<nav aria-label="breadcrumb">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
        <li class="breadcrumb-item active">Auditoria</li>
    </ol>
</nav>
@endsection

@section('content')
<div class="container-fluid">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 mb-0">Logs de Auditoria LGPD</h1>
            <p class="text-muted">Monitoramento de acesso a dados pessoais conforme LGPD</p>
        </div>
        <div class="d-flex gap-2">
            <a href="{{ route('admin.auditoria.dashboard') }}" class="btn btn-outline-primary">
                <i class="fas fa-chart-bar me-2"></i>Dashboard
            </a>
            <a href="{{ route('admin.auditoria.export') }}" class="btn btn-primary">
                <i class="fas fa-download me-2"></i>Exportar
            </a>
        </div>
    </div>

    <!-- Filtros -->
    <div class="admin-card mb-4">
        <div class="card-body">
            <form method="GET" action="{{ route('admin.auditoria.index') }}" class="row g-3">
                <div class="col-md-3">
                    <label for="search" class="form-label">Buscar</label>
                    <input type="text" class="form-control" id="search" name="search" 
                           value="{{ request('search') }}" placeholder="Usuário, IP, URL...">
                </div>
                <div class="col-md-2">
                    <label for="access_type" class="form-label">Tipo de Acesso</label>
                    <select class="form-select" id="access_type" name="access_type">
                        <option value="">Todos</option>
                        <option value="read" {{ request('access_type') === 'read' ? 'selected' : '' }}>Leitura</option>
                        <option value="create" {{ request('access_type') === 'create' ? 'selected' : '' }}>Criação</option>
                        <option value="update" {{ request('access_type') === 'update' ? 'selected' : '' }}>Atualização</option>
                        <option value="delete" {{ request('access_type') === 'delete' ? 'selected' : '' }}>Exclusão</option>
                        <option value="export" {{ request('access_type') === 'export' ? 'selected' : '' }}>Exportação</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <label for="data_sensitivity" class="form-label">Sensibilidade</label>
                    <select class="form-select" id="data_sensitivity" name="data_sensitivity">
                        <option value="">Todas</option>
                        <option value="baixa" {{ request('data_sensitivity') === 'baixa' ? 'selected' : '' }}>Baixa</option>
                        <option value="media" {{ request('data_sensitivity') === 'media' ? 'selected' : '' }}>Média</option>
                        <option value="alta" {{ request('data_sensitivity') === 'alta' ? 'selected' : '' }}>Alta</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <label for="is_suspicious" class="form-label">Suspeita</label>
                    <select class="form-select" id="is_suspicious" name="is_suspicious">
                        <option value="">Todas</option>
                        <option value="1" {{ request('is_suspicious') === '1' ? 'selected' : '' }}>Suspeitas</option>
                        <option value="0" {{ request('is_suspicious') === '0' ? 'selected' : '' }}>Normais</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <label for="date_from" class="form-label">Data Início</label>
                    <input type="date" class="form-control" id="date_from" name="date_from" 
                           value="{{ request('date_from') }}">
                </div>
                <div class="col-md-1">
                    <label for="date_to" class="form-label">Data Fim</label>
                    <input type="date" class="form-control" id="date_to" name="date_to" 
                           value="{{ request('date_to') }}">
                </div>
                <div class="col-12">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-search me-2"></i>Filtrar
                    </button>
                    <a href="{{ route('admin.auditoria.index') }}" class="btn btn-outline-secondary">
                        <i class="fas fa-times me-2"></i>Limpar
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- Estatísticas Rápidas -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body text-center">
                    <h4 class="text-primary">{{ $logs->total() }}</h4>
                    <small class="text-muted">Total de Logs</small>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body text-center">
                    <h4 class="text-warning">{{ $logs->where('is_suspicious', true)->count() }}</h4>
                    <small class="text-muted">Atividades Suspeitas</small>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body text-center">
                    <h4 class="text-info">{{ $logs->where('data_sensitivity', 'alta')->count() }}</h4>
                    <small class="text-muted">Dados Sensíveis</small>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="admin-card">
                <div class="card-body text-center">
                    <h4 class="text-success">{{ $logs->groupBy('user_id')->count() }}</h4>
                    <small class="text-muted">Usuários Únicos</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Tabela de Logs -->
    <div class="admin-card">
        <div class="card-body">
            @if($logs->count() > 0)
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Data/Hora</th>
                                <th>Usuário</th>
                                <th>Ação</th>
                                <th>Dados</th>
                                <th>Sensibilidade</th>
                                <th>IP</th>
                                <th>Status</th>
                                <th>Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($logs as $log)
                                <tr class="{{ $log->is_suspicious ? 'table-warning' : '' }}">
                                    <td>
                                        <small>{{ $log->created_at->format('d/m/Y H:i:s') }}</small>
                                    </td>
                                    <td>
                                        @if($log->user)
                                            <div>
                                                <strong>{{ $log->user->name }}</strong>
                                                <br><small class="text-muted">{{ $log->user->email }}</small>
                                            </div>
                                        @else
                                            <span class="text-muted">Usuário não identificado</span>
                                        @endif
                                    </td>
                                    <td>
                                        <span class="badge bg-{{ $log->access_type === 'read' ? 'info' : ($log->access_type === 'create' ? 'success' : ($log->access_type === 'update' ? 'warning' : ($log->access_type === 'delete' ? 'danger' : 'primary'))) }}">
                                            {{ ucfirst($log->access_type) }}
                                        </span>
                                        <br><small class="text-muted">{{ $log->method }} {{ Str::limit($log->url, 30) }}</small>
                                    </td>
                                    <td>
                                        @if($log->data_types)
                                            @foreach(json_decode($log->data_types, true) as $type)
                                                <span class="badge bg-light text-dark me-1">{{ $type }}</span>
                                            @endforeach
                                        @else
                                            <span class="text-muted">-</span>
                                        @endif
                                    </td>
                                    <td>
                                        @if($log->data_sensitivity === 'alta')
                                            <span class="badge bg-danger">Alta</span>
                                        @elseif($log->data_sensitivity === 'media')
                                            <span class="badge bg-warning">Média</span>
                                        @else
                                            <span class="badge bg-success">Baixa</span>
                                        @endif
                                    </td>
                                    <td>
                                        <code>{{ $log->ip_address }}</code>
                                        @if($log->user_agent)
                                            <br><small class="text-muted" title="{{ $log->user_agent }}">
                                                {{ Str::limit($log->user_agent, 20) }}
                                            </small>
                                        @endif
                                    </td>
                                    <td>
                                        @if($log->is_suspicious)
                                            <span class="badge bg-warning">
                                                <i class="fas fa-exclamation-triangle me-1"></i>Suspeita
                                            </span>
                                            @if($log->suspicious_reason)
                                                <br><small class="text-muted">{{ Str::limit($log->suspicious_reason, 30) }}</small>
                                            @endif
                                        @else
                                            <span class="badge bg-success">Normal</span>
                                        @endif
                                        
                                        @if($log->response_status)
                                            <br><small class="text-muted">HTTP {{ $log->response_status }}</small>
                                        @endif
                                    </td>
                                    <td>
                                        <div class="btn-group btn-group-sm">
                                            <a href="{{ route('admin.auditoria.show', $log) }}" 
                                               class="btn btn-outline-primary" title="Ver Detalhes">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            @if($log->is_suspicious && !$log->reviewed_at)
                                                <button type="button" 
                                                        class="btn btn-outline-success mark-reviewed-btn" 
                                                        data-log-id="{{ $log->id }}"
                                                        title="Marcar como Revisado">
                                                    <i class="fas fa-check"></i>
                                                </button>
                                            @endif
                                        </div>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>

                <!-- Paginação -->
                <div class="d-flex justify-content-between align-items-center mt-4">
                    <div>
                        <small class="text-muted">
                            Mostrando {{ $logs->firstItem() }} a {{ $logs->lastItem() }} 
                            de {{ $logs->total() }} registros
                        </small>
                    </div>
                    <div>
                        {{ $logs->appends(request()->query())->links() }}
                    </div>
                </div>
            @else
                <div class="text-center py-5">
                    <i class="fas fa-search fa-3x text-muted mb-3"></i>
                    <h5 class="text-muted">Nenhum log encontrado</h5>
                    <p class="text-muted">Tente ajustar os filtros ou aguarde novos acessos ao sistema.</p>
                </div>
            @endif
        </div>
    </div>
</div>

<!-- Modal de Confirmação -->
<div class="modal fade" id="markReviewedModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Marcar como Revisado</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>Tem certeza que deseja marcar esta atividade suspeita como revisada?</p>
                <p class="text-muted small">Esta ação não pode ser desfeita.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-success" id="confirmMarkReviewed">Marcar como Revisado</button>
            </div>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script>
document.addEventListener('DOMContentLoaded', function() {
    let currentLogId = null;
    const modal = new bootstrap.Modal(document.getElementById('markReviewedModal'));

    // Botões de marcar como revisado
    document.querySelectorAll('.mark-reviewed-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            currentLogId = this.dataset.logId;
            modal.show();
        });
    });

    // Confirmar marcação como revisado
    document.getElementById('confirmMarkReviewed').addEventListener('click', function() {
        if (currentLogId) {
            fetch(`{{ route('admin.auditoria.index') }}/logs/${currentLogId}/mark-reviewed`, {
                method: 'PATCH',
                headers: {
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').content,
                    'Content-Type': 'application/json'
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    location.reload();
                } else {
                    alert('Erro ao marcar como revisado');
                }
            })
            .catch(error => {
                console.error('Erro:', error);
                alert('Erro ao marcar como revisado');
            });
        }
        modal.hide();
    });

    // Auto-refresh da página a cada 2 minutos
    setInterval(function() {
        if (!document.hidden) {
            location.reload();
        }
    }, 120000);
});
</script>
@endpush
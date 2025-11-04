@extends('layouts.admin')

@section('page-title', 'Detalhes do Log de Auditoria')

@section('breadcrumb')
<nav aria-label="breadcrumb">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
        <li class="breadcrumb-item"><a href="{{ route('admin.auditoria.index') }}">Auditoria</a></li>
        <li class="breadcrumb-item active">Log #{{ $log->id }}</li>
    </ol>
</nav>
@endsection

@section('content')
<div class="container-fluid">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 mb-0">Detalhes do Log de Auditoria</h1>
            <p class="text-muted">Log #{{ $log->id }} - {{ $log->created_at->format('d/m/Y H:i:s') }}</p>
        </div>
        <div class="d-flex gap-2">
            @if($log->is_suspicious && !$log->reviewed_at)
                <button type="button" class="btn btn-success mark-reviewed-btn" data-log-id="{{ $log->id }}">
                    <i class="fas fa-check me-2"></i>Marcar como Revisado
                </button>
            @endif
            <a href="{{ route('admin.auditoria.index') }}" class="btn btn-outline-primary">
                <i class="fas fa-arrow-left me-2"></i>Voltar
            </a>
        </div>
    </div>

    <div class="row">
        <!-- Informações Principais -->
        <div class="col-md-8">
            <div class="admin-card mb-4">
                <div class="card-header">
                    <h5 class="card-title mb-0">Informações da Requisição</h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <h6 class="text-muted">URL Acessada</h6>
                            <p class="mb-3"><code>{{ $log->url }}</code></p>
                            
                            <h6 class="text-muted">Método HTTP</h6>
                            <p class="mb-3">
                                <span class="badge bg-{{ $log->method === 'GET' ? 'info' : ($log->method === 'POST' ? 'success' : ($log->method === 'PUT' || $log->method === 'PATCH' ? 'warning' : 'danger')) }}">
                                    {{ $log->method }}
                                </span>
                            </p>
                            
                            <h6 class="text-muted">Nome da Rota</h6>
                            <p class="mb-3">{{ $log->route_name ?? 'N/A' }}</p>
                            
                            <h6 class="text-muted">Tipo de Acesso</h6>
                            <p class="mb-3">
                                <span class="badge bg-{{ $log->access_type === 'read' ? 'info' : ($log->access_type === 'create' ? 'success' : ($log->access_type === 'update' ? 'warning' : ($log->access_type === 'delete' ? 'danger' : 'primary'))) }}">
                                    {{ ucfirst($log->access_type) }}
                                </span>
                            </p>
                        </div>
                        <div class="col-md-6">
                            <h6 class="text-muted">Status da Resposta</h6>
                            <p class="mb-3">
                                @if($log->response_status)
                                    <span class="badge bg-{{ $log->response_status < 300 ? 'success' : ($log->response_status < 400 ? 'warning' : 'danger') }}">
                                        HTTP {{ $log->response_status }}
                                    </span>
                                @else
                                    <span class="text-muted">N/A</span>
                                @endif
                            </p>
                            
                            <h6 class="text-muted">Tempo de Resposta</h6>
                            <p class="mb-3">
                                @if($log->response_time)
                                    {{ number_format($log->response_time, 2) }}ms
                                @else
                                    <span class="text-muted">N/A</span>
                                @endif
                            </p>
                            
                            <h6 class="text-muted">Referer</h6>
                            <p class="mb-3">
                                @if($log->referer)
                                    <small><code>{{ Str::limit($log->referer, 50) }}</code></small>
                                @else
                                    <span class="text-muted">N/A</span>
                                @endif
                            </p>
                            
                            <h6 class="text-muted">ID da Sessão</h6>
                            <p class="mb-3">
                                @if($log->session_id)
                                    <small><code>{{ Str::limit($log->session_id, 20) }}</code></small>
                                @else
                                    <span class="text-muted">N/A</span>
                                @endif
                            </p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Dados da Requisição -->
            @if($log->request_data)
                <div class="admin-card mb-4">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Dados da Requisição</h5>
                    </div>
                    <div class="card-body">
                        <pre class="bg-light p-3 rounded"><code>{{ json_encode(json_decode($log->request_data), JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE) }}</code></pre>
                    </div>
                </div>
            @endif

            <!-- Tipos de Dados Acessados -->
            @if($log->data_types)
                <div class="admin-card mb-4">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Tipos de Dados Acessados</h5>
                    </div>
                    <div class="card-body">
                        @foreach(json_decode($log->data_types, true) as $type)
                            <span class="badge bg-light text-dark me-2 mb-2">{{ $type }}</span>
                        @endforeach
                    </div>
                </div>
            @endif
        </div>

        <!-- Sidebar com Informações do Usuário e Segurança -->
        <div class="col-md-4">
            <!-- Informações do Usuário -->
            <div class="admin-card mb-4">
                <div class="card-header">
                    <h5 class="card-title mb-0">Usuário</h5>
                </div>
                <div class="card-body">
                    @if($log->user)
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-primary bg-opacity-10 p-2 rounded me-3">
                                <i class="fas fa-user text-primary"></i>
                            </div>
                            <div>
                                <h6 class="mb-0">{{ $log->user->name }}</h6>
                                <small class="text-muted">{{ $log->user->email }}</small>
                            </div>
                        </div>
                        
                        <h6 class="text-muted">Tipo de Usuário</h6>
                        <p class="mb-3">
                            @if($log->user->hasRole('admin'))
                                <span class="badge bg-danger">Administrador</span>
                            @elseif($log->user->hasRole('funcionario'))
                                <span class="badge bg-warning">Funcionário</span>
                            @else
                                <span class="badge bg-info">Cidadão</span>
                            @endif
                        </p>
                        
                        <h6 class="text-muted">Status do Usuário</h6>
                        <p class="mb-0">
                            <span class="badge bg-{{ $log->user->ativo ? 'success' : 'danger' }}">
                                {{ $log->user->ativo ? 'Ativo' : 'Inativo' }}
                            </span>
                        </p>
                    @else
                        <div class="text-center py-3">
                            <i class="fas fa-user-slash fa-2x text-muted mb-2"></i>
                            <p class="text-muted mb-0">Usuário não identificado</p>
                        </div>
                    @endif
                </div>
            </div>

            <!-- Informações de Segurança -->
            <div class="admin-card mb-4">
                <div class="card-header">
                    <h5 class="card-title mb-0">Segurança</h5>
                </div>
                <div class="card-body">
                    <h6 class="text-muted">Endereço IP</h6>
                    <p class="mb-3"><code>{{ $log->ip_address }}</code></p>
                    
                    <h6 class="text-muted">Sensibilidade dos Dados</h6>
                    <p class="mb-3">
                        @if($log->data_sensitivity === 'alta')
                            <span class="badge bg-danger">Alta</span>
                        @elseif($log->data_sensitivity === 'media')
                            <span class="badge bg-warning">Média</span>
                        @else
                            <span class="badge bg-success">Baixa</span>
                        @endif
                    </p>
                    
                    <h6 class="text-muted">Status de Segurança</h6>
                    <p class="mb-3">
                        @if($log->is_suspicious)
                            <span class="badge bg-warning">
                                <i class="fas fa-exclamation-triangle me-1"></i>Suspeita
                            </span>
                        @else
                            <span class="badge bg-success">
                                <i class="fas fa-shield-alt me-1"></i>Normal
                            </span>
                        @endif
                    </p>
                    
                    @if($log->is_suspicious && $log->suspicious_reason)
                        <h6 class="text-muted">Motivo da Suspeita</h6>
                        <div class="alert alert-warning">
                            <small>{{ $log->suspicious_reason }}</small>
                        </div>
                    @endif
                    
                    @if($log->reviewed_at)
                        <h6 class="text-muted">Revisado em</h6>
                        <p class="mb-0">
                            <small class="text-success">
                                <i class="fas fa-check me-1"></i>
                                {{ $log->reviewed_at->format('d/m/Y H:i:s') }}
                            </small>
                        </p>
                    @endif
                </div>
            </div>

            <!-- User Agent -->
            @if($log->user_agent)
                <div class="admin-card mb-4">
                    <div class="card-header">
                        <h5 class="card-title mb-0">User Agent</h5>
                    </div>
                    <div class="card-body">
                        <small class="text-muted">{{ $log->user_agent }}</small>
                    </div>
                </div>
            @endif

            <!-- Logs Relacionados -->
            @if($relatedLogs && $relatedLogs->count() > 0)
                <div class="admin-card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Logs Relacionados</h5>
                        <small class="text-muted">Mesmo usuário nas últimas 24h</small>
                    </div>
                    <div class="card-body">
                        @foreach($relatedLogs as $relatedLog)
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <div>
                                    <small class="text-muted">{{ $relatedLog->created_at->format('H:i:s') }}</small>
                                    <br>
                                    <span class="badge bg-{{ $relatedLog->access_type === 'read' ? 'info' : ($relatedLog->access_type === 'create' ? 'success' : ($relatedLog->access_type === 'update' ? 'warning' : 'danger')) }} badge-sm">
                                        {{ ucfirst($relatedLog->access_type) }}
                                    </span>
                                </div>
                                <div>
                                    @if($relatedLog->is_suspicious)
                                        <i class="fas fa-exclamation-triangle text-warning"></i>
                                    @endif
                                    <a href="{{ route('admin.auditoria.show', $relatedLog) }}" class="btn btn-sm btn-outline-primary">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                </div>
                            </div>
                        @endforeach
                    </div>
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
                <p class="text-muted small">Esta ação não pode ser desfeita e indica que a atividade foi analisada por um administrador.</p>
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
    const modal = new bootstrap.Modal(document.getElementById('markReviewedModal'));
    const markReviewedBtn = document.querySelector('.mark-reviewed-btn');
    
    if (markReviewedBtn) {
        markReviewedBtn.addEventListener('click', function() {
            modal.show();
        });
    }

    document.getElementById('confirmMarkReviewed').addEventListener('click', function() {
        const logId = markReviewedBtn?.dataset.logId;
        
        if (logId) {
            fetch(`{{ route('admin.auditoria.index') }}/logs/${logId}/mark-reviewed`, {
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
});
</script>
@endpush
@extends('layouts.admin')

@section('title', 'Histórico de Consentimentos')

@section('content')
<div class="container-fluid">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-users mr-2"></i>
                        Histórico de Consentimentos - {{ $document->title }}
                    </h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.documentos-legais.show', $document) }}" class="btn btn-secondary btn-sm">
                            <i class="fas fa-arrow-left mr-1"></i>
                            Voltar ao Documento
                        </a>
                    </div>
                </div>

                <div class="card-body">
                    <!-- Informações do documento -->
                    <div class="alert alert-info">
                        <div class="row">
                            <div class="col-md-3">
                                <strong>Tipo:</strong> {{ $document->type_name }}
                            </div>
                            <div class="col-md-3">
                                <strong>Versão:</strong> {{ $document->version }}
                            </div>
                            <div class="col-md-3">
                                <strong>Status:</strong> 
                                @if($document->is_active)
                                    <span class="badge badge-success">Ativo</span>
                                @else
                                    <span class="badge badge-secondary">Inativo</span>
                                @endif
                            </div>
                            <div class="col-md-3">
                                <strong>Data de Vigência:</strong> {{ $document->effective_date->format('d/m/Y') }}
                            </div>
                        </div>
                    </div>

                    <!-- Filtros -->
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label for="status_filter">Filtrar por Status:</label>
                                <select class="form-control" id="status_filter">
                                    <option value="">Todos</option>
                                    <option value="active">Ativos</option>
                                    <option value="revoked">Revogados</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label for="date_filter">Filtrar por Data:</label>
                                <input type="date" class="form-control" id="date_filter">
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label for="search_user">Buscar Usuário:</label>
                                <input type="text" class="form-control" id="search_user" placeholder="Nome ou email do usuário">
                            </div>
                        </div>
                    </div>

                    <!-- Estatísticas -->
                    <div class="row mb-4">
                        <div class="col-md-3">
                            <div class="info-box">
                                <span class="info-box-icon bg-info"><i class="fas fa-users"></i></span>
                                <div class="info-box-content">
                                    <span class="info-box-text">Total</span>
                                    <span class="info-box-number">{{ $consents->total() }}</span>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="info-box">
                                <span class="info-box-icon bg-success"><i class="fas fa-check"></i></span>
                                <div class="info-box-content">
                                    <span class="info-box-text">Ativos</span>
                                    <span class="info-box-number">{{ $consents->where('revoked_at', null)->count() }}</span>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="info-box">
                                <span class="info-box-icon bg-warning"><i class="fas fa-times"></i></span>
                                <div class="info-box-content">
                                    <span class="info-box-text">Revogados</span>
                                    <span class="info-box-number">{{ $consents->whereNotNull('revoked_at')->count() }}</span>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="info-box">
                                <span class="info-box-icon bg-primary"><i class="fas fa-percentage"></i></span>
                                <div class="info-box-content">
                                    <span class="info-box-text">Taxa de Aceitação</span>
                                    <span class="info-box-number">
                                        {{ $consents->count() > 0 ? round(($consents->where('revoked_at', null)->count() / $consents->count()) * 100, 1) : 0 }}%
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Tabela de consentimentos -->
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped" id="consentsTable">
                            <thead>
                                <tr>
                                    <th>Usuário</th>
                                    <th>Email</th>
                                    <th>Data do Consentimento</th>
                                    <th>Status</th>
                                    <th>Data de Revogação</th>
                                    <th>IP</th>
                                    <th>User Agent</th>
                                    <th>Ações</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($consents as $consent)
                                <tr data-status="{{ $consent->revoked_at ? 'revoked' : 'active' }}" 
                                    data-date="{{ $consent->consented_at->format('Y-m-d') }}"
                                    data-user="{{ strtolower($consent->user->name . ' ' . $consent->user->email) }}">
                                    <td>{{ $consent->user->name }}</td>
                                    <td>{{ $consent->user->email }}</td>
                                    <td>{{ $consent->consented_at->format('d/m/Y H:i:s') }}</td>
                                    <td>
                                        @if($consent->revoked_at)
                                            <span class="badge badge-warning">Revogado</span>
                                        @else
                                            <span class="badge badge-success">Ativo</span>
                                        @endif
                                    </td>
                                    <td>
                                        {{ $consent->revoked_at ? $consent->revoked_at->format('d/m/Y H:i:s') : '-' }}
                                    </td>
                                    <td>
                                        <small>{{ $consent->consent_data['ip'] ?? '-' }}</small>
                                    </td>
                                    <td>
                                        <small title="{{ $consent->consent_data['user_agent'] ?? '-' }}">
                                            {{ Str::limit($consent->consent_data['user_agent'] ?? '-', 30) }}
                                        </small>
                                    </td>
                                    <td>
                                        <button type="button" class="btn btn-sm btn-info" onclick="viewConsentDetails({{ $consent->id }})">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </td>
                                </tr>
                                @empty
                                <tr>
                                    <td colspan="8" class="text-center">Nenhum consentimento encontrado</td>
                                </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>

                    <!-- Paginação -->
                    @if($consents->hasPages())
                    <div class="d-flex justify-content-center">
                        {{ $consents->links() }}
                    </div>
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modal para detalhes do consentimento -->
<div class="modal fade" id="consentDetailsModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Detalhes do Consentimento</h5>
                <button type="button" class="close" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>
            <div class="modal-body" id="consentDetailsContent">
                <!-- Conteúdo será carregado via AJAX -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
            </div>
        </div>
    </div>
</div>
@endsection

@push('styles')
<style>
.info-box {
    display: block;
    min-height: 90px;
    background: #fff;
    width: 100%;
    box-shadow: 0 1px 1px rgba(0,0,0,0.1);
    border-radius: 2px;
    margin-bottom: 15px;
}

.info-box-icon {
    border-top-left-radius: 2px;
    border-top-right-radius: 0;
    border-bottom-right-radius: 0;
    border-bottom-left-radius: 2px;
    display: block;
    float: left;
    height: 90px;
    width: 90px;
    text-align: center;
    font-size: 45px;
    line-height: 90px;
    background: rgba(0,0,0,0.2);
}

.info-box-content {
    padding: 5px 10px;
    margin-left: 90px;
}

.info-box-text {
    text-transform: uppercase;
    font-weight: bold;
    font-size: 13px;
}

.info-box-number {
    display: block;
    font-weight: bold;
    font-size: 18px;
}

.table th {
    background-color: #f8f9fa;
    font-weight: 600;
}

.table td {
    vertical-align: middle;
}
</style>
@endpush

@push('scripts')
<script>
$(document).ready(function() {
    // Filtro por status
    $('#status_filter').on('change', function() {
        filterTable();
    });

    // Filtro por data
    $('#date_filter').on('change', function() {
        filterTable();
    });

    // Busca por usuário
    $('#search_user').on('keyup', function() {
        filterTable();
    });

    function filterTable() {
        const statusFilter = $('#status_filter').val();
        const dateFilter = $('#date_filter').val();
        const userSearch = $('#search_user').val().toLowerCase();

        $('#consentsTable tbody tr').each(function() {
            const row = $(this);
            const status = row.data('status');
            const date = row.data('date');
            const user = row.data('user');

            let showRow = true;

            // Filtro por status
            if (statusFilter && status !== statusFilter) {
                showRow = false;
            }

            // Filtro por data
            if (dateFilter && date !== dateFilter) {
                showRow = false;
            }

            // Busca por usuário
            if (userSearch && !user.includes(userSearch)) {
                showRow = false;
            }

            if (showRow) {
                row.show();
            } else {
                row.hide();
            }
        });
    }
});

function viewConsentDetails(consentId) {
    // Aqui você pode implementar uma chamada AJAX para buscar detalhes do consentimento
    // Por enquanto, vamos mostrar um placeholder
    $('#consentDetailsContent').html(`
        <div class="text-center">
            <i class="fas fa-spinner fa-spin fa-2x"></i>
            <p class="mt-2">Carregando detalhes...</p>
        </div>
    `);
    
    $('#consentDetailsModal').modal('show');
    
    // Simular carregamento de dados
    setTimeout(function() {
        $('#consentDetailsContent').html(`
            <div class="alert alert-info">
                <h6>Informações do Consentimento #${consentId}</h6>
                <p>Esta funcionalidade pode ser expandida para mostrar detalhes completos do consentimento, incluindo dados técnicos, histórico de alterações, etc.</p>
            </div>
        `);
    }, 1000);
}
</script>
@endpush
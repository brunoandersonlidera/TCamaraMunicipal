@extends('layouts.admin')

@section('title', 'Documentos Legais - LGPD/GDPR')

@section('content')
<div class="container-fluid">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h3 class="card-title">
                        <i class="fas fa-shield-alt mr-2"></i>
                        Documentos Legais - LGPD/GDPR
                    </h3>
                    <a href="{{ route('admin.documentos-legais.create') }}" class="btn btn-primary">
                        <i class="fas fa-plus mr-1"></i>
                        Novo Documento
                    </a>
                </div>

                <div class="card-body">
                    <!-- Filtros -->
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <select class="form-control" id="filter-type" onchange="filterDocuments()">
                                <option value="">Todos os tipos</option>
                                <option value="terms" {{ request('type') == 'terms' ? 'selected' : '' }}>Termos de Uso</option>
                                <option value="privacy" {{ request('type') == 'privacy' ? 'selected' : '' }}>Política de Privacidade</option>
                                <option value="cookies" {{ request('type') == 'cookies' ? 'selected' : '' }}>Política de Cookies</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <select class="form-control" id="filter-status" onchange="filterDocuments()">
                                <option value="">Todos os status</option>
                                <option value="active" {{ request('status') == 'active' ? 'selected' : '' }}>Ativo</option>
                                <option value="inactive" {{ request('status') == 'inactive' ? 'selected' : '' }}>Inativo</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <input type="text" class="form-control" id="search" placeholder="Buscar..." value="{{ request('search') }}">
                        </div>
                    </div>

                    <!-- Tabela -->
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped">
                            <thead>
                                <tr>
                                    <th>Tipo</th>
                                    <th>Título</th>
                                    <th>Versão</th>
                                    <th>Data Efetiva</th>
                                    <th>Status</th>
                                    <th>Criado por</th>
                                    <th>Consentimentos</th>
                                    <th>Ações</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($documents as $document)
                                <tr>
                                    <td>
                                        <span class="badge badge-{{ $document->type == 'terms' ? 'primary' : ($document->type == 'privacy' ? 'info' : 'warning') }}">
                                            {{ $document->type_name }}
                                        </span>
                                    </td>
                                    <td>{{ $document->title }}</td>
                                    <td>{{ $document->version }}</td>
                                    <td>{{ $document->effective_date->format('d/m/Y') }}</td>
                                    <td>
                                        @if($document->is_active)
                                            <span class="badge badge-success">Ativo</span>
                                        @else
                                            <span class="badge badge-secondary">Inativo</span>
                                        @endif
                                    </td>
                                    <td>{{ $document->creator->name ?? 'Sistema' }}</td>
                                    <td>
                                        <a href="{{ route('admin.documentos-legais.consents', $document) }}" class="btn btn-sm btn-outline-info">
                                            {{ $document->consents_count ?? 0 }} consentimentos
                                        </a>
                                    </td>
                                    <td>
                                        <div class="btn-group" role="group">
                                            <a href="{{ route('admin.documentos-legais.show', $document) }}" class="btn btn-sm btn-info" title="Visualizar">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <a href="{{ route('admin.documentos-legais.edit', $document) }}" class="btn btn-sm btn-warning" title="Editar">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            @if($document->is_active)
                                                <form action="{{ route('admin.documentos-legais.deactivate', $document) }}" method="POST" style="display: inline;">
                                                    @csrf
                                                    @method('PATCH')
                                                    <button type="submit" class="btn btn-sm btn-secondary" title="Desativar" onclick="return confirm('Desativar este documento?')">
                                                        <i class="fas fa-pause"></i>
                                                    </button>
                                                </form>
                                            @else
                                                <form action="{{ route('admin.documentos-legais.activate', $document) }}" method="POST" style="display: inline;">
                                                    @csrf
                                                    @method('PATCH')
                                                    <button type="submit" class="btn btn-sm btn-success" title="Ativar" onclick="return confirm('Ativar este documento?')">
                                                        <i class="fas fa-play"></i>
                                                    </button>
                                                </form>
                                            @endif
                                            <button type="button" class="btn btn-sm btn-primary" title="Nova Versão" onclick="createVersion({{ $document->id }})">
                                                <i class="fas fa-code-branch"></i>
                                            </button>
                                            @if(!$document->consents()->exists())
                                                <form action="{{ route('admin.documentos-legais.destroy', $document) }}" method="POST" style="display: inline;">
                                                    @csrf
                                                    @method('DELETE')
                                                    <button type="submit" class="btn btn-sm btn-danger" title="Excluir" onclick="return confirm('Excluir este documento? Esta ação não pode ser desfeita.')">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </form>
                                            @endif
                                        </div>
                                    </td>
                                </tr>
                                @empty
                                <tr>
                                    <td colspan="8" class="text-center">Nenhum documento encontrado.</td>
                                </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>

                    <!-- Paginação -->
                    @if($documents->hasPages())
                        <div class="d-flex justify-content-center">
                            {{ $documents->appends(request()->query())->links() }}
                        </div>
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modal para criar nova versão -->
<div class="modal fade" id="createVersionModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Criar Nova Versão</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form id="createVersionForm" method="POST">
                @csrf
                <div class="modal-body">
                    <div class="form-group">
                        <label for="version_notes">Notas da Versão</label>
                        <textarea class="form-control" id="version_notes" name="version_notes" rows="3" placeholder="Descreva as mudanças nesta versão..."></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary">Criar Versão</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script>
function filterDocuments() {
    const type = document.getElementById('filter-type').value;
    const status = document.getElementById('filter-status').value;
    const search = document.getElementById('search').value;
    
    const params = new URLSearchParams();
    if (type) params.append('type', type);
    if (status) params.append('status', status);
    if (search) params.append('search', search);
    
    window.location.href = '{{ route("admin.documentos-legais.index") }}?' + params.toString();
}

function createVersion(documentId) {
    const form = document.getElementById('createVersionForm');
    form.action = '{{ route("admin.documentos-legais.store-version", ":id") }}'.replace(':id', documentId);
    $('#createVersionModal').modal('show');
}

// Busca em tempo real
let searchTimeout;
document.getElementById('search').addEventListener('input', function() {
    clearTimeout(searchTimeout);
    searchTimeout = setTimeout(filterDocuments, 500);
});
</script>
@endpush
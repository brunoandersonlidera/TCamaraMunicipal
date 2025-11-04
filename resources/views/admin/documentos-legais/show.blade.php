@extends('layouts.admin')

@section('title', 'Visualizar Documento Legal')

@section('content')
<div class="container-fluid">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-eye mr-2"></i>
                        {{ $document->title }}
                    </h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.documentos-legais.edit', $document) }}" class="btn btn-warning btn-sm">
                            <i class="fas fa-edit mr-1"></i>
                            Editar
                        </a>
                        <a href="{{ route('admin.documentos-legais.index') }}" class="btn btn-secondary btn-sm">
                            <i class="fas fa-arrow-left mr-1"></i>
                            Voltar
                        </a>
                    </div>
                </div>

                <div class="card-body">
                    <!-- Informações do documento -->
                    <div class="row mb-4">
                        <div class="col-md-6">
                            <table class="table table-borderless">
                                <tr>
                                    <td><strong>Tipo:</strong></td>
                                    <td>
                                        <span class="badge badge-{{ $document->type == 'terms' ? 'primary' : ($document->type == 'privacy' ? 'info' : 'warning') }}">
                                            {{ $document->type_name }}
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <td><strong>Versão:</strong></td>
                                    <td>{{ $document->version }}</td>
                                </tr>
                                <tr>
                                    <td><strong>Status:</strong></td>
                                    <td>
                                        @if($document->is_active)
                                            <span class="badge badge-success">Ativo</span>
                                        @else
                                            <span class="badge badge-secondary">Inativo</span>
                                        @endif
                                    </td>
                                </tr>
                                <tr>
                                    <td><strong>Data de Vigência:</strong></td>
                                    <td>{{ $document->effective_date->format('d/m/Y') }}</td>
                                </tr>
                            </table>
                        </div>
                        <div class="col-md-6">
                            <table class="table table-borderless">
                                <tr>
                                    <td><strong>Criado por:</strong></td>
                                    <td>{{ $document->creator->name ?? 'Sistema' }}</td>
                                </tr>
                                <tr>
                                    <td><strong>Data de Criação:</strong></td>
                                    <td>{{ $document->created_at->format('d/m/Y H:i') }}</td>
                                </tr>
                                <tr>
                                    <td><strong>Última Atualização:</strong></td>
                                    <td>{{ $document->updated_at->format('d/m/Y H:i') }}</td>
                                </tr>
                                <tr>
                                    <td><strong>Consentimentos:</strong></td>
                                    <td>
                                        <a href="{{ route('admin.documentos-legais.consents', $document) }}" class="btn btn-sm btn-outline-info">
                            {{ $consentStats->total_consents ?? 0 }} consentimentos
                        </a>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>

                    <!-- Resumo -->
                    @if($document->summary)
                    <div class="alert alert-info">
                        <h6><i class="fas fa-info-circle mr-2"></i>Resumo</h6>
                        <p class="mb-0">{{ $document->summary }}</p>
                    </div>
                    @endif

                    <!-- Ações -->
                    <div class="mb-3">
                        <div class="btn-group" role="group">
                            @if($document->is_active)
                                <form action="{{ route('admin.documentos-legais.deactivate', $document) }}" method="POST" style="display: inline;">
                                    @csrf
                                    @method('PATCH')
                                    <button type="submit" class="btn btn-secondary" onclick="return confirm('Desativar este documento?')">
                                        <i class="fas fa-pause mr-1"></i>
                                        Desativar
                                    </button>
                                </form>
                            @else
                                <form action="{{ route('admin.documentos-legais.activate', $document) }}" method="POST" style="display: inline;">
                                    @csrf
                                    @method('PATCH')
                                    <button type="submit" class="btn btn-success" onclick="return confirm('Ativar este documento?')">
                                        <i class="fas fa-play mr-1"></i>
                                        Ativar
                                    </button>
                                </form>
                            @endif
                            
                            <button type="button" class="btn btn-primary" onclick="createVersion()">
                                <i class="fas fa-code-branch mr-1"></i>
                                Nova Versão
                            </button>
                            
                            @if(!$document->consents()->exists())
                                <form action="{{ route('admin.documentos-legais.destroy', $document) }}" method="POST" style="display: inline;">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" class="btn btn-danger" onclick="return confirm('Excluir este documento? Esta ação não pode ser desfeita.')">
                                        <i class="fas fa-trash mr-1"></i>
                                        Excluir
                                    </button>
                                </form>
                            @endif
                        </div>
                    </div>

                    <!-- Conteúdo -->
                    <div class="card">
                        <div class="card-header">
                            <h5 class="card-title mb-0">Conteúdo do Documento</h5>
                        </div>
                        <div class="card-body">
                            <div class="document-content">
                                {!! $document->content !!}
                            </div>
                        </div>
                    </div>

                    <!-- Estatísticas de consentimento -->
                    @if($consentStats && $consentStats->total_consents > 0)
                    <div class="card mt-4">
                        <div class="card-header">
                            <h5 class="card-title mb-0">Estatísticas de Consentimento</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-info"><i class="fas fa-users"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Total de Consentimentos</span>
                                            <span class="info-box-number">{{ $consentStats->total_consents }}</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-success"><i class="fas fa-check"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Consentimentos Ativos</span>
                                            <span class="info-box-number">{{ $consentStats->active_consents }}</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-warning"><i class="fas fa-times"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Consentimentos Revogados</span>
                                            <span class="info-box-number">{{ $consentStats->revoked_consents }}</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-primary"><i class="fas fa-percentage"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Taxa de Aceitação</span>
                                            <span class="info-box-number">{{ $consentStats->total_consents > 0 ? round(($consentStats->active_consents / $consentStats->total_consents) * 100, 1) : 0 }}%</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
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
            <form action="{{ route('admin.documentos-legais.store-version', $document) }}" method="POST">
                @csrf
                <div class="modal-body">
                    <div class="form-group">
                        <label for="version_notes">Notas da Versão</label>
                        <textarea class="form-control" id="version_notes" name="version_notes" rows="3" 
                                  placeholder="Descreva as mudanças nesta versão..." required></textarea>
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

@push('styles')
<style>
.document-content {
    line-height: 1.6;
    font-size: 14px;
}

.document-content h1,
.document-content h2,
.document-content h3,
.document-content h4,
.document-content h5,
.document-content h6 {
    margin-top: 1.5rem;
    margin-bottom: 1rem;
    color: #333;
}

.document-content p {
    margin-bottom: 1rem;
    text-align: justify;
}

.document-content ul,
.document-content ol {
    margin-bottom: 1rem;
    padding-left: 2rem;
}

.document-content li {
    margin-bottom: 0.5rem;
}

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
</style>
@endpush

@push('scripts')
<script>
function createVersion() {
    $('#createVersionModal').modal('show');
}
</script>
@endpush
@extends('layouts.app')

@section('title', 'Documentos')

@section('content')
<div class="container-fluid py-4">
    <!-- Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="bg-white rounded-lg shadow-sm p-4">
                <h1 class="h3 mb-2 text-primary">
                    <i class="fas fa-file-alt me-2"></i>
                    Documentos Públicos
                </h1>
                <p class="text-muted mb-0">
                    Acesse e consulte os documentos oficiais da Câmara Municipal
                </p>
            </div>
        </div>
    </div>

    <!-- Filtros -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="bg-white rounded-lg shadow-sm p-4">
                <form method="GET" action="{{ route('documentos.index') }}" id="filtros-form">
                    <div class="row g-3">
                        <!-- Busca -->
                        <div class="col-md-4">
                            <label for="busca" class="form-label">
                                <i class="fas fa-search me-1"></i>
                                Buscar
                            </label>
                            <input type="text" 
                                   class="form-control" 
                                   id="busca" 
                                   name="busca" 
                                   value="{{ request('busca') }}"
                                   placeholder="Título, descrição ou número...">
                        </div>

                        <!-- Categoria -->
                        <div class="col-md-3">
                            <label for="categoria" class="form-label">
                                <i class="fas fa-folder me-1"></i>
                                Categoria
                            </label>
                            <select class="form-select" id="categoria" name="categoria">
                                <option value="">Todas as categorias</option>
                                @foreach($categorias as $categoria)
                                    <option value="{{ $categoria }}" 
                                            {{ request('categoria') == $categoria ? 'selected' : '' }}>
                                        {{ $categoria }}
                                    </option>
                                @endforeach
                            </select>
                        </div>

                        <!-- Ano -->
                        <div class="col-md-2">
                            <label for="ano" class="form-label">
                                <i class="fas fa-calendar me-1"></i>
                                Ano
                            </label>
                            <select class="form-select" id="ano" name="ano">
                                <option value="">Todos os anos</option>
                                @foreach($anos as $ano)
                                    <option value="{{ $ano }}" 
                                            {{ request('ano') == $ano ? 'selected' : '' }}>
                                        {{ $ano }}
                                    </option>
                                @endforeach
                            </select>
                        </div>

                        <!-- Botões -->
                        <div class="col-md-3 d-flex align-items-end">
                            <button type="submit" class="btn btn-primary me-2">
                                <i class="fas fa-search me-1"></i>
                                Filtrar
                            </button>
                            <a href="{{ route('documentos.index') }}" class="btn btn-outline-secondary">
                                <i class="fas fa-times me-1"></i>
                                Limpar
                            </a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Resultados -->
    <div class="row">
        <div class="col-12">
            @if($documentos->count() > 0)
                <!-- Info dos resultados -->
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <p class="text-muted mb-0">
                        Mostrando {{ $documentos->firstItem() }} a {{ $documentos->lastItem() }} 
                        de {{ $documentos->total() }} documentos
                    </p>
                </div>

                <!-- Grid de documentos -->
                <div class="row g-4">
                    @foreach($documentos as $documento)
                        <div class="col-lg-4 col-md-6">
                            <div class="card h-100 shadow-sm hover-shadow">
                                <div class="card-body d-flex flex-column">
                                    <!-- Header do card -->
                                    <div class="d-flex align-items-start mb-3">
                                        <div class="flex-shrink-0 me-3">
                                            @php
                                                $iconClass = match($documento->categoria) {
                                                    'Lei' => 'fas fa-gavel text-primary',
                                                    'Decreto' => 'fas fa-file-signature text-warning',
                                                    'Portaria' => 'fas fa-file-contract text-info',
                                                    'Resolução' => 'fas fa-file-check text-success',
                                                    'Ata' => 'fas fa-file-alt text-secondary',
                                                    'Relatório' => 'fas fa-chart-line text-danger',
                                                    default => 'fas fa-file text-muted'
                                                };
                                            @endphp
                                            <i class="{{ $iconClass }} fa-2x"></i>
                                        </div>
                                        <div class="flex-grow-1">
                                            <h5 class="card-title mb-1">
                                                <a href="{{ route('documentos.show', $documento->slug) }}" 
                                                   class="text-decoration-none text-dark">
                                                    {{ $documento->titulo }}
                                                </a>
                                            </h5>
                                            @if($documento->numero_documento)
                                                <small class="text-muted">
                                                    Nº {{ $documento->numero_documento }}
                                                </small>
                                            @endif
                                        </div>
                                    </div>

                                    <!-- Descrição -->
                                    @if($documento->descricao)
                                        <p class="card-text text-muted small mb-3">
                                            {{ Str::limit($documento->descricao, 120) }}
                                        </p>
                                    @endif

                                    <!-- Metadados -->
                                    <div class="mt-auto">
                                        <div class="row g-2 mb-3">
                                            <div class="col-6">
                                                <small class="text-muted d-block">
                                                    <i class="fas fa-folder me-1"></i>
                                                    {{ $documento->categoria }}
                                                </small>
                                            </div>
                                            <div class="col-6">
                                                <small class="text-muted d-block">
                                                    <i class="fas fa-calendar me-1"></i>
                                                    {{ $documento->data_documento->format('d/m/Y') }}
                                                </small>
                                            </div>
                                        </div>

                                        @if($documento->temArquivo())
                                            <div class="mb-3">
                                                <small class="text-muted d-block">
                                                    <i class="fas fa-paperclip me-1"></i>
                                                    {{ $documento->arquivo_nome_original }}
                                                    <span class="badge bg-light text-dark ms-1">
                                                        {{ $documento->getArquivoTamanhoFormatado() }}
                                                    </span>
                                                </small>
                                            </div>
                                        @endif

                                        <!-- Ações -->
                                        <div class="d-flex gap-2">
                                            <a href="{{ route('documentos.show', $documento->slug) }}" 
                                               class="btn btn-primary btn-sm flex-fill">
                                                <i class="fas fa-eye me-1"></i>
                                                Visualizar
                                            </a>
                                            @if($documento->temArquivo())
                                                <a href="{{ route('documentos.download', $documento->slug ?: $documento->id) }}" 
                                                   class="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-download"></i>
                                                </a>
                                            @endif
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    @endforeach
                </div>

                <!-- Paginação -->
                <div class="d-flex justify-content-center mt-4">
                    {{ $documentos->appends(request()->query())->links() }}
                </div>
            @else
                <!-- Nenhum resultado -->
                <div class="text-center py-5">
                    <div class="bg-white rounded-lg shadow-sm p-5">
                        <i class="fas fa-search fa-3x text-muted mb-3"></i>
                        <h4 class="text-muted mb-2">Nenhum documento encontrado</h4>
                        <p class="text-muted mb-3">
                            Não foram encontrados documentos com os filtros aplicados.
                        </p>
                        <a href="{{ route('documentos.index') }}" class="btn btn-primary">
                            <i class="fas fa-refresh me-1"></i>
                            Ver todos os documentos
                        </a>
                    </div>
                </div>
            @endif
        </div>
    </div>
</div>

@push('styles')
<style>
.hover-shadow {
    transition: box-shadow 0.3s ease;
}

.hover-shadow:hover {
    box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15) !important;
}

.card-title a:hover {
    color: var(--bs-primary) !important;
}
</style>
@endpush

@push('scripts')
<script>
document.addEventListener('DOMContentLoaded', function() {
    // Auto-submit do formulário quando os selects mudarem
    const selects = document.querySelectorAll('#categoria, #ano');
    selects.forEach(select => {
        select.addEventListener('change', function() {
            document.getElementById('filtros-form').submit();
        });
    });

    // Enter no campo de busca
    document.getElementById('busca').addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            e.preventDefault();
            document.getElementById('filtros-form').submit();
        }
    });
});
</script>
@endpush
@endsection
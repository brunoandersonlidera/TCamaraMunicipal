@extends('layouts.app')

@section('title', $documento->titulo)

@section('content')
<div class="container-fluid py-4">
    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item">
                <a href="{{ route('home') }}" class="text-decoration-none">
                    <i class="fas fa-home"></i> Início
                </a>
            </li>
            <li class="breadcrumb-item">
                <a href="{{ route('documentos.index') }}" class="text-decoration-none">
                    Documentos
                </a>
            </li>
            <li class="breadcrumb-item active" aria-current="page">
                {{ Str::limit($documento->titulo, 50) }}
            </li>
        </ol>
    </nav>

    <div class="row">
        <!-- Conteúdo principal -->
        <div class="col-lg-8">
            <!-- Header do documento -->
            <div class="bg-white rounded-lg shadow-sm p-4 mb-4">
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
                        <i class="{{ $iconClass }} fa-3x"></i>
                    </div>
                    <div class="flex-grow-1">
                        <h1 class="h3 mb-2">{{ $documento->titulo }}</h1>
                        @if($documento->numero_documento)
                            <p class="text-muted mb-2">
                                <strong>Número:</strong> {{ $documento->numero_documento }}
                            </p>
                        @endif
                        <div class="d-flex flex-wrap gap-2">
                            <span class="badge bg-primary">{{ $documento->categoria }}</span>
                            <span class="badge bg-light text-dark">
                                <i class="fas fa-calendar me-1"></i>
                                {{ $documento->data_documento->format('d/m/Y') }}
                            </span>
                        </div>
                    </div>
                </div>

                <!-- Descrição -->
                @if($documento->descricao)
                    <div class="mb-4">
                        <h5 class="mb-2">Descrição</h5>
                        <p class="text-muted">{{ $documento->descricao }}</p>
                    </div>
                @endif

                <!-- Arquivo -->
                @if($documento->temArquivo())
                    <div class="border-top pt-3">
                        <h5 class="mb-3">Arquivo</h5>
                        <div class="d-flex align-items-center justify-content-between bg-light rounded p-3">
                            <div class="d-flex align-items-center">
                                <i class="fas fa-file-pdf fa-2x text-danger me-3"></i>
                                <div>
                                    <h6 class="mb-1">{{ $documento->arquivo_nome_original }}</h6>
                                    <small class="text-muted">
                                        Tamanho: {{ $documento->getArquivoTamanhoFormatado() }}
                                    </small>
                                </div>
                            </div>
                            <div class="d-flex gap-2">
                                @if(Str::endsWith(strtolower($documento->arquivo_nome_original), '.pdf'))
                                    <a href="{{ route('documentos.visualizar', $documento->slug ?: $documento->id) }}" 
                                       class="btn btn-outline-primary" 
                                       target="_blank">
                                        <i class="fas fa-eye me-1"></i>
                                        Visualizar
                                    </a>
                                @endif
                                <a href="{{ route('documentos.download', $documento->slug ?: $documento->id) }}" 
                                   class="btn btn-primary">
                                    <i class="fas fa-download me-1"></i>
                                    Download
                                </a>
                            </div>
                        </div>
                    </div>
                @endif
            </div>

            <!-- Observações internas (se houver e for público) -->
            @if($documento->observacoes_internas && $documento->publico)
                <div class="bg-white rounded-lg shadow-sm p-4 mb-4">
                    <h5 class="mb-3">
                        <i class="fas fa-info-circle me-2"></i>
                        Informações Adicionais
                    </h5>
                    <p class="text-muted mb-0">{{ $documento->observacoes_internas }}</p>
                </div>
            @endif

            <!-- Compartilhar -->
            <div class="bg-white rounded-lg shadow-sm p-4">
                <h5 class="mb-3">
                    <i class="fas fa-share-alt me-2"></i>
                    Compartilhar
                </h5>
                <div class="d-flex gap-2">
                    <button class="btn btn-outline-primary btn-sm" 
                            onclick="copiarLink()"
                            id="btn-copiar">
                        <i class="fas fa-link me-1"></i>
                        Copiar Link
                    </button>
                    <a href="https://www.facebook.com/sharer/sharer.php?u={{ urlencode(request()->fullUrl()) }}" 
                       target="_blank" 
                       class="btn btn-outline-primary btn-sm">
                        <i class="fab fa-facebook me-1"></i>
                        Facebook
                    </a>
                    <a href="https://twitter.com/intent/tweet?url={{ urlencode(request()->fullUrl()) }}&text={{ urlencode($documento->titulo) }}" 
                       target="_blank" 
                       class="btn btn-outline-primary btn-sm">
                        <i class="fab fa-twitter me-1"></i>
                        Twitter
                    </a>
                    <a href="https://wa.me/?text={{ urlencode($documento->titulo . ' - ' . request()->fullUrl()) }}" 
                       target="_blank" 
                       class="btn btn-outline-success btn-sm">
                        <i class="fab fa-whatsapp me-1"></i>
                        WhatsApp
                    </a>
                </div>
            </div>
        </div>

        <!-- Sidebar -->
        <div class="col-lg-4">
            <!-- Informações do documento -->
            <div class="bg-white rounded-lg shadow-sm p-4 mb-4">
                <h5 class="mb-3">
                    <i class="fas fa-info-circle me-2"></i>
                    Informações
                </h5>
                <div class="row g-3">
                    <div class="col-12">
                        <small class="text-muted d-block">Categoria</small>
                        <strong>{{ $documento->categoria }}</strong>
                    </div>
                    <div class="col-12">
                        <small class="text-muted d-block">Data do Documento</small>
                        <strong>{{ $documento->data_documento->format('d/m/Y') }}</strong>
                    </div>
                    @if($documento->numero_documento)
                        <div class="col-12">
                            <small class="text-muted d-block">Número</small>
                            <strong>{{ $documento->numero_documento }}</strong>
                        </div>
                    @endif
                    <div class="col-12">
                        <small class="text-muted d-block">Publicado em</small>
                        <strong>{{ $documento->created_at->format('d/m/Y H:i') }}</strong>
                    </div>
                    @if($documento->visualizacoes > 0)
                        <div class="col-12">
                            <small class="text-muted d-block">Visualizações</small>
                            <strong>{{ number_format($documento->visualizacoes, 0, ',', '.') }}</strong>
                        </div>
                    @endif
                    @if($documento->downloads > 0)
                        <div class="col-12">
                            <small class="text-muted d-block">Downloads</small>
                            <strong>{{ number_format($documento->downloads, 0, ',', '.') }}</strong>
                        </div>
                    @endif
                </div>
            </div>

            <!-- Documentos relacionados -->
            @if($relacionados->count() > 0)
                <div class="bg-white rounded-lg shadow-sm p-4">
                    <h5 class="mb-3">
                        <i class="fas fa-file-alt me-2"></i>
                        Documentos Relacionados
                    </h5>
                    <div class="list-group list-group-flush">
                        @foreach($relacionados as $relacionado)
                            <a href="{{ route('documentos.show', $relacionado->slug) }}" 
                               class="list-group-item list-group-item-action border-0 px-0">
                                <div class="d-flex align-items-start">
                                    <div class="flex-shrink-0 me-2">
                                        @php
                                            $iconClass = match($relacionado->categoria) {
                                                'Lei' => 'fas fa-gavel text-primary',
                                                'Decreto' => 'fas fa-file-signature text-warning',
                                                'Portaria' => 'fas fa-file-contract text-info',
                                                'Resolução' => 'fas fa-file-check text-success',
                                                'Ata' => 'fas fa-file-alt text-secondary',
                                                'Relatório' => 'fas fa-chart-line text-danger',
                                                default => 'fas fa-file text-muted'
                                            };
                                        @endphp
                                        <i class="{{ $iconClass }}"></i>
                                    </div>
                                    <div class="flex-grow-1">
                                        <h6 class="mb-1">{{ Str::limit($relacionado->titulo, 60) }}</h6>
                                        <small class="text-muted">
                                            {{ $relacionado->data_documento->format('d/m/Y') }}
                                        </small>
                                    </div>
                                </div>
                            </a>
                        @endforeach
                    </div>
                    <div class="text-center mt-3">
                        <a href="{{ route('documentos.index', ['categoria' => $documento->categoria]) }}" 
                           class="btn btn-outline-primary btn-sm">
                            Ver mais documentos desta categoria
                        </a>
                    </div>
                </div>
            @endif
        </div>
    </div>
</div>

@push('scripts')
<script>
function copiarLink() {
    const url = window.location.href;
    
    if (navigator.clipboard) {
        navigator.clipboard.writeText(url).then(function() {
            mostrarMensagem('Link copiado para a área de transferência!');
        });
    } else {
        // Fallback para navegadores mais antigos
        const textArea = document.createElement('textarea');
        textArea.value = url;
        document.body.appendChild(textArea);
        textArea.select();
        document.execCommand('copy');
        document.body.removeChild(textArea);
        mostrarMensagem('Link copiado para a área de transferência!');
    }
}

function mostrarMensagem(mensagem) {
    const btn = document.getElementById('btn-copiar');
    const textoOriginal = btn.innerHTML;
    
    btn.innerHTML = '<i class="fas fa-check me-1"></i> Copiado!';
    btn.classList.remove('btn-outline-primary');
    btn.classList.add('btn-success');
    
    setTimeout(() => {
        btn.innerHTML = textoOriginal;
        btn.classList.remove('btn-success');
        btn.classList.add('btn-outline-primary');
    }, 2000);
}
</script>
@endpush
@endsection
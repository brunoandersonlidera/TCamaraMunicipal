@extends('layouts.app')

@section('title', $title ?? 'Política de Privacidade - Câmara Municipal')
@section('meta-description', $meta_description ?? 'Política de Privacidade da Câmara Municipal. Saiba como coletamos, utilizamos e protegemos seus dados pessoais em conformidade com a LGPD.')

@section('content')
<div class="container py-5">
    <div class="row">
        <div class="col-lg-8 mx-auto">
            <!-- Header -->
            <div class="text-center mb-5">
                <div class="d-inline-flex align-items-center justify-content-center bg-primary text-white rounded-circle mb-3" style="width: 80px; height: 80px;">
                    <i class="fas fa-file-contract fa-2x"></i>
                </div>
                <h1 class="display-6 fw-bold text-primary mb-3">
                    {{ $document->title ?? 'Política de Privacidade' }}
                </h1>
                <p class="lead text-muted">
                    @if($document && $document->effective_date)
                        Última atualização: {{ \Carbon\Carbon::parse($document->effective_date)->format('d/m/Y') }}
                    @else
                        Última atualização: {{ now()->format('d/m/Y') }}
                    @endif
                    @if($document && $document->version)
                        | Versão: {{ $document->version }}
                    @endif
                </p>
                @if($document && $document->summary)
                    <p class="text-muted">{{ $document->summary }}</p>
                @endif
            </div>

            <!-- Conteúdo -->
            <div class="card border-0 shadow-sm">
                <div class="card-body p-5">
                    @if($document && $document->content)
                        <!-- Conteúdo do documento legal -->
                        <div class="legal-document-content">
                            {!! $document->content !!}
                        </div>
                    @else
                        <!-- Fallback caso não haja documento legal -->
                        <div class="alert alert-warning" role="alert">
                            <i class="fas fa-exclamation-triangle me-2"></i>
                            <strong>Documento não encontrado</strong><br>
                            O documento de Política de Privacidade não está disponível no momento. 
                            Entre em contato conosco para mais informações.
                        </div>
                    @endif
                </div>
            </div>

            <!-- Links de navegação -->
            <div class="text-center mt-5">
                <div class="row g-3">
                    <div class="col-md-4">
                        <a href="{{ route('lgpd.index') }}" class="btn btn-outline-primary w-100">
                            <i class="fas fa-arrow-left me-2"></i>Voltar para LGPD
                        </a>
                    </div>
                    <div class="col-md-4">
                        <a href="{{ route('termos-uso') }}" class="btn btn-outline-secondary w-100">
                            <i class="fas fa-file-alt me-2"></i>Termos de Uso
                        </a>
                    </div>
                    <div class="col-md-4">
                        <a href="{{ route('ouvidoria.index') }}" class="btn btn-outline-success w-100">
                            <i class="fas fa-comments me-2"></i>Ouvidoria
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

@push('styles')
<style>
.legal-document-content {
    line-height: 1.7;
}

.legal-document-content h2 {
    color: #0d6efd;
    margin-top: 2rem;
    margin-bottom: 1rem;
    font-size: 1.5rem;
    font-weight: 600;
}

.legal-document-content h3 {
    color: #495057;
    margin-top: 1.5rem;
    margin-bottom: 0.75rem;
    font-size: 1.25rem;
    font-weight: 600;
}

.legal-document-content ul, 
.legal-document-content ol {
    margin-bottom: 1rem;
    padding-left: 1.5rem;
}

.legal-document-content li {
    margin-bottom: 0.5rem;
}

.legal-document-content p {
    margin-bottom: 1rem;
    text-align: justify;
}

.legal-document-content strong {
    color: #212529;
}

.legal-document-content hr {
    margin: 2rem 0;
    border-color: #dee2e6;
}

.legal-document-content em {
    font-style: italic;
    color: #6c757d;
}
</style>
@endpush
@endsection
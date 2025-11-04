@extends('layouts.app')

@section('title', 'Termos de Uso')

@section('content')
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-file-contract mr-2"></i>
                        Termos de Uso
                    </h1>
                </div>
                
                <div class="card-body">
                    @if($document)
                        <!-- Informações do documento -->
                        <div class="alert alert-info mb-4">
                            <div class="row">
                                <div class="col-md-6">
                                    <strong>Versão:</strong> {{ $document->version }}
                                </div>
                                <div class="col-md-6">
                                    <strong>Vigente desde:</strong> {{ $document->effective_date->format('d/m/Y') }}
                                </div>
                            </div>
                            @if($document->summary)
                                <hr>
                                <p class="mb-0"><strong>Resumo:</strong> {{ $document->summary }}</p>
                            @endif
                        </div>

                        <!-- Conteúdo do documento -->
                        <div class="document-content">
                            {!! $document->content !!}
                        </div>

                        <!-- Seção de consentimento para usuários logados -->
                        @auth
                            <div class="consent-section mt-5 p-4 bg-light rounded">
                                <h4 class="mb-3">
                                    <i class="fas fa-check-circle mr-2"></i>
                                    Consentimento
                                </h4>
                                
                                @if($hasConsent)
                                    <div class="alert alert-success">
                                        <i class="fas fa-check mr-2"></i>
                                        Você aceitou estes termos em {{ $consentDate->format('d/m/Y \à\s H:i') }}.
                                        
                                        <div class="mt-3">
                                            <form action="{{ route('legal.revoke-consent', $document->type) }}" method="POST" style="display: inline;">
                                                @csrf
                                                <button type="submit" class="btn btn-outline-warning btn-sm" 
                                                        onclick="return confirm('Tem certeza que deseja revogar seu consentimento? Isso pode afetar o uso de alguns recursos do sistema.')">
                                                    <i class="fas fa-times mr-1"></i>
                                                    Revogar Consentimento
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                @else
                                    <div class="alert alert-warning">
                                        <i class="fas fa-exclamation-triangle mr-2"></i>
                                        Você ainda não aceitou estes termos de uso.
                                        
                                        <div class="mt-3">
                                            <form action="{{ route('legal.consent', $document->type) }}" method="POST">
                                                @csrf
                                                <div class="form-check mb-3">
                                                    <input class="form-check-input" type="checkbox" id="accept_terms" name="accept" required>
                                                    <label class="form-check-label" for="accept_terms">
                                                        Li e aceito os termos de uso acima
                                                    </label>
                                                </div>
                                                <button type="submit" class="btn btn-primary">
                                                    <i class="fas fa-check mr-1"></i>
                                                    Aceitar Termos
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                @endif
                            </div>
                        @else
                            <div class="alert alert-info mt-5">
                                <i class="fas fa-info-circle mr-2"></i>
                                <a href="{{ route('login') }}">Faça login</a> para registrar seu consentimento com estes termos.
                            </div>
                        @endauth

                    @else
                        <!-- Documento não encontrado -->
                        <div class="alert alert-warning">
                            <h4 class="alert-heading">
                                <i class="fas fa-exclamation-triangle mr-2"></i>
                                Documento não disponível
                            </h4>
                            <p class="mb-0">
                                Os termos de uso não estão disponíveis no momento. 
                                Entre em contato com o administrador do sistema.
                            </p>
                        </div>
                    @endif

                    <!-- Links relacionados -->
                    <div class="related-links mt-5 pt-4 border-top">
                        <h5 class="mb-3">Documentos Relacionados</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <a href="{{ route('legal.privacy') }}" class="btn btn-outline-primary btn-block">
                                    <i class="fas fa-shield-alt mr-2"></i>
                                    Política de Privacidade
                                </a>
                            </div>
                            <div class="col-md-6">
                                <a href="{{ route('legal.cookies') }}" class="btn btn-outline-primary btn-block">
                                    <i class="fas fa-cookie-bite mr-2"></i>
                                    Política de Cookies
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection

@push('styles')
<style>
.document-content {
    line-height: 1.7;
    font-size: 15px;
    color: #333;
}

.document-content h1,
.document-content h2,
.document-content h3,
.document-content h4,
.document-content h5,
.document-content h6 {
    margin-top: 2rem;
    margin-bottom: 1rem;
    color: #2c3e50;
    font-weight: 600;
}

.document-content h1 {
    font-size: 1.8rem;
    border-bottom: 2px solid #3498db;
    padding-bottom: 0.5rem;
}

.document-content h2 {
    font-size: 1.5rem;
    color: #3498db;
}

.document-content h3 {
    font-size: 1.3rem;
}

.document-content p {
    margin-bottom: 1.2rem;
    text-align: justify;
}

.document-content ul,
.document-content ol {
    margin-bottom: 1.2rem;
    padding-left: 2rem;
}

.document-content li {
    margin-bottom: 0.5rem;
}

.document-content blockquote {
    border-left: 4px solid #3498db;
    padding-left: 1rem;
    margin: 1.5rem 0;
    font-style: italic;
    background-color: #f8f9fa;
    padding: 1rem;
    border-radius: 0 4px 4px 0;
}

.document-content table {
    width: 100%;
    margin-bottom: 1.5rem;
    border-collapse: collapse;
}

.document-content table th,
.document-content table td {
    padding: 0.75rem;
    border: 1px solid #dee2e6;
    text-align: left;
}

.document-content table th {
    background-color: #f8f9fa;
    font-weight: 600;
}

.consent-section {
    border: 2px solid #e9ecef;
}

.related-links a {
    transition: all 0.3s ease;
}

.related-links a:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

@media (max-width: 768px) {
    .document-content {
        font-size: 14px;
    }
    
    .document-content h1 {
        font-size: 1.5rem;
    }
    
    .document-content h2 {
        font-size: 1.3rem;
    }
}
</style>
@endpush

@push('scripts')
<script>
$(document).ready(function() {
    // Smooth scroll para links internos
    $('a[href^="#"]').on('click', function(event) {
        var target = $(this.getAttribute('href'));
        if( target.length ) {
            event.preventDefault();
            $('html, body').stop().animate({
                scrollTop: target.offset().top - 100
            }, 1000);
        }
    });
    
    // Highlight do texto selecionado
    $('.document-content').on('mouseup', function() {
        var selection = window.getSelection();
        if (selection.toString().length > 0) {
            console.log('Texto selecionado:', selection.toString());
        }
    });
});
</script>
@endpush
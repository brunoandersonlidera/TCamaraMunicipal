@extends('layouts.app')

@section('title', 'Política de Cookies')

@section('content')
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="card shadow">
                <div class="card-header bg-warning text-dark">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-cookie-bite mr-2"></i>
                        Política de Cookies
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

                        <!-- Aviso sobre cookies -->
                        <div class="alert alert-warning">
                            <h5 class="alert-heading">
                                <i class="fas fa-exclamation-triangle mr-2"></i>
                                O que são Cookies?
                            </h5>
                            <p class="mb-0">
                                Cookies são pequenos arquivos de texto armazenados em seu dispositivo quando você visita nosso site. 
                                Eles nos ajudam a melhorar sua experiência e fornecer funcionalidades personalizadas.
                            </p>
                        </div>

                        <!-- Conteúdo do documento -->
                        <div class="document-content">
                            {!! $document->content !!}
                        </div>

                        <!-- Tipos de cookies utilizados -->
                        <div class="cookies-types mt-5 p-4 bg-light rounded">
                            <h4 class="mb-3">
                                <i class="fas fa-list mr-2"></i>
                                Tipos de Cookies Utilizados
                            </h4>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="cookie-type mb-3">
                                        <h6 class="text-success">
                                            <i class="fas fa-cog mr-2"></i>
                                            Cookies Essenciais
                                        </h6>
                                        <p class="small text-muted mb-0">
                                            Necessários para o funcionamento básico do site. 
                                            Não podem ser desabilitados.
                                        </p>
                                    </div>
                                    
                                    <div class="cookie-type mb-3">
                                        <h6 class="text-info">
                                            <i class="fas fa-chart-bar mr-2"></i>
                                            Cookies Analíticos
                                        </h6>
                                        <p class="small text-muted mb-0">
                                            Coletam informações sobre como você usa o site 
                                            para melhorarmos a experiência.
                                        </p>
                                    </div>
                                </div>
                                
                                <div class="col-md-6">
                                    <div class="cookie-type mb-3">
                                        <h6 class="text-primary">
                                            <i class="fas fa-user mr-2"></i>
                                            Cookies Funcionais
                                        </h6>
                                        <p class="small text-muted mb-0">
                                            Lembram suas preferências e configurações 
                                            para personalizar sua experiência.
                                        </p>
                                    </div>
                                    
                                    <div class="cookie-type mb-3">
                                        <h6 class="text-warning">
                                            <i class="fas fa-bullhorn mr-2"></i>
                                            Cookies de Marketing
                                        </h6>
                                        <p class="small text-muted mb-0">
                                            Utilizados para exibir conteúdo relevante 
                                            e medir a eficácia de campanhas.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Seção de consentimento para usuários logados -->
                        @auth
                            <div class="consent-section mt-5 p-4 bg-light rounded">
                                <h4 class="mb-3">
                                    <i class="fas fa-cookie mr-2"></i>
                                    Configurações de Cookies
                                </h4>
                                
                                @if($hasConsent)
                                    <div class="alert alert-success">
                                        <i class="fas fa-check mr-2"></i>
                                        Você aceitou nossa política de cookies em {{ $consentDate->format('d/m/Y \à\s H:i') }}.
                                        
                                        <div class="mt-3">
                                            <div class="btn-group" role="group">
                                                <button type="button" class="btn btn-outline-primary btn-sm" onclick="showCookieSettings()">
                                                    <i class="fas fa-cog mr-1"></i>
                                                    Gerenciar Cookies
                                                </button>
                                                <form action="{{ route('legal.revoke-consent', $document->type) }}" method="POST" style="display: inline;">
                                                    @csrf
                                                    <button type="submit" class="btn btn-outline-warning btn-sm" 
                                                            onclick="return confirm('Tem certeza que deseja revogar seu consentimento para cookies?')">
                                                        <i class="fas fa-times mr-1"></i>
                                                        Revogar Consentimento
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                @else
                                    <div class="alert alert-warning">
                                        <i class="fas fa-exclamation-triangle mr-2"></i>
                                        Você ainda não configurou suas preferências de cookies.
                                        
                                        <div class="mt-3">
                                            <form action="{{ route('legal.consent', $document->type) }}" method="POST" id="cookieConsentForm">
                                                @csrf
                                                
                                                <!-- Configurações detalhadas de cookies -->
                                                <div class="cookie-settings mb-3">
                                                    <div class="form-check mb-2">
                                                        <input class="form-check-input" type="checkbox" id="essential_cookies" name="cookies[essential]" value="1" checked disabled>
                                                        <label class="form-check-label" for="essential_cookies">
                                                            <strong>Cookies Essenciais</strong> (obrigatórios)
                                                        </label>
                                                    </div>
                                                    
                                                    <div class="form-check mb-2">
                                                        <input class="form-check-input" type="checkbox" id="analytics_cookies" name="cookies[analytics]" value="1" checked>
                                                        <label class="form-check-label" for="analytics_cookies">
                                                            <strong>Cookies Analíticos</strong>
                                                        </label>
                                                    </div>
                                                    
                                                    <div class="form-check mb-2">
                                                        <input class="form-check-input" type="checkbox" id="functional_cookies" name="cookies[functional]" value="1" checked>
                                                        <label class="form-check-label" for="functional_cookies">
                                                            <strong>Cookies Funcionais</strong>
                                                        </label>
                                                    </div>
                                                    
                                                    <div class="form-check mb-3">
                                                        <input class="form-check-input" type="checkbox" id="marketing_cookies" name="cookies[marketing]" value="1">
                                                        <label class="form-check-label" for="marketing_cookies">
                                                            <strong>Cookies de Marketing</strong>
                                                        </label>
                                                    </div>
                                                </div>
                                                
                                                <div class="form-check mb-3">
                                                    <input class="form-check-input" type="checkbox" id="accept_cookies" name="accept" required>
                                                    <label class="form-check-label" for="accept_cookies">
                                                        Li e aceito a política de cookies com as configurações selecionadas
                                                    </label>
                                                </div>
                                                
                                                <div class="btn-group" role="group">
                                                    <button type="button" class="btn btn-outline-secondary" onclick="acceptOnlyEssential()">
                                                        Apenas Essenciais
                                                    </button>
                                                    <button type="button" class="btn btn-outline-primary" onclick="acceptAll()">
                                                        Aceitar Todos
                                                    </button>
                                                    <button type="submit" class="btn btn-warning">
                                                        <i class="fas fa-check mr-1"></i>
                                                        Salvar Preferências
                                                    </button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>
                                @endif
                            </div>
                        @else
                            <div class="alert alert-info mt-5">
                                <i class="fas fa-info-circle mr-2"></i>
                                <a href="{{ route('login') }}">Faça login</a> para gerenciar suas configurações de cookies.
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
                                A política de cookies não está disponível no momento. 
                                Entre em contato com o administrador do sistema.
                            </p>
                        </div>
                    @endif

                    <!-- Como gerenciar cookies no navegador -->
                    <div class="browser-settings mt-5 p-4 border rounded">
                        <h5 class="mb-3">
                            <i class="fas fa-browser mr-2"></i>
                            Como Gerenciar Cookies no seu Navegador
                        </h5>
                        <div class="row">
                            <div class="col-md-6">
                                <ul class="list-unstyled">
                                    <li class="mb-2">
                                        <i class="fab fa-chrome text-warning mr-2"></i>
                                        <strong>Chrome:</strong> Configurações > Privacidade e segurança > Cookies
                                    </li>
                                    <li class="mb-2">
                                        <i class="fab fa-firefox text-orange mr-2"></i>
                                        <strong>Firefox:</strong> Preferências > Privacidade e Segurança
                                    </li>
                                </ul>
                            </div>
                            <div class="col-md-6">
                                <ul class="list-unstyled">
                                    <li class="mb-2">
                                        <i class="fab fa-safari text-primary mr-2"></i>
                                        <strong>Safari:</strong> Preferências > Privacidade
                                    </li>
                                    <li class="mb-2">
                                        <i class="fab fa-edge text-info mr-2"></i>
                                        <strong>Edge:</strong> Configurações > Cookies e permissões do site
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <!-- Links relacionados -->
                    <div class="related-links mt-5 pt-4 border-top">
                        <h5 class="mb-3">Documentos Relacionados</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <a href="{{ route('legal.terms') }}" class="btn btn-outline-primary btn-block">
                                    <i class="fas fa-file-contract mr-2"></i>
                                    Termos de Uso
                                </a>
                            </div>
                            <div class="col-md-6">
                                <a href="{{ route('legal.privacy') }}" class="btn btn-outline-primary btn-block">
                                    <i class="fas fa-shield-alt mr-2"></i>
                                    Política de Privacidade
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modal para configurações avançadas de cookies -->
<div class="modal fade" id="cookieSettingsModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-cog mr-2"></i>
                    Configurações Avançadas de Cookies
                </h5>
                <button type="button" class="close" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <p class="text-muted">
                    Aqui você pode gerenciar suas preferências de cookies de forma mais detalhada.
                </p>
                <!-- Conteúdo será implementado conforme necessário -->
                <div class="alert alert-info">
                    <i class="fas fa-info-circle mr-2"></i>
                    Esta funcionalidade será expandida para permitir controle granular sobre cada tipo de cookie.
                </div>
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
    border-bottom: 2px solid #ffc107;
    padding-bottom: 0.5rem;
}

.document-content h2 {
    font-size: 1.5rem;
    color: #ffc107;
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

.cookie-type {
    padding: 1rem;
    border-left: 4px solid #dee2e6;
    background-color: white;
    border-radius: 0 4px 4px 0;
}

.cookie-type h6 {
    margin-bottom: 0.5rem;
}

.cookies-types {
    background-color: #f8f9fa;
    border: 1px solid #e9ecef;
}

.browser-settings {
    background-color: #f8f9fa;
}

.consent-section {
    border: 2px solid #e9ecef;
}

.cookie-settings {
    background-color: white;
    padding: 1rem;
    border-radius: 4px;
    border: 1px solid #dee2e6;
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
    
    .btn-group {
        display: flex;
        flex-direction: column;
    }
    
    .btn-group .btn {
        margin-bottom: 0.5rem;
    }
}
</style>
@endpush

@push('scripts')
<script>
function acceptAll() {
    $('#analytics_cookies, #functional_cookies, #marketing_cookies').prop('checked', true);
    $('#accept_cookies').prop('checked', true);
}

function acceptOnlyEssential() {
    $('#analytics_cookies, #functional_cookies, #marketing_cookies').prop('checked', false);
    $('#accept_cookies').prop('checked', true);
}

function showCookieSettings() {
    $('#cookieSettingsModal').modal('show');
}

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
});
</script>
@endpush
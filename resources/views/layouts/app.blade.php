<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>@yield('title', 'Câmara Municipal')</title>
    
    <!-- SEO Meta Tags -->
    <meta name="description" content="@yield('meta-description', 'Câmara Municipal - Portal oficial com informações sobre vereadores, sessões, projetos de lei, transparência e serviços ao cidadão.')">
    <meta name="keywords" content="@yield('meta-keywords', 'câmara municipal, vereadores, transparência, licitações, projetos de lei, sessões, ouvidoria, e-sic')">
    <meta name="author" content="Câmara Municipal">
    <meta name="robots" content="index, follow">
    
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="@yield('og-type', 'website')">
    <meta property="og:url" content="{{ request()->url() }}">
    <meta property="og:title" content="@yield('og-title', 'Câmara Municipal')">
    <meta property="og:description" content="@yield('og-description', 'Portal oficial da Câmara Municipal com informações sobre vereadores, sessões, projetos de lei e transparência.')">
    <meta property="og:image" content="@yield('og-image', asset('images/logo-camara-og.png'))">
    <meta property="og:site_name" content="Câmara Municipal">
    <meta property="og:locale" content="pt_BR">
    
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="{{ request()->url() }}">
    <meta property="twitter:title" content="@yield('twitter-title', 'Câmara Municipal')">
    <meta property="twitter:description" content="@yield('twitter-description', 'Portal oficial da Câmara Municipal')">
    <meta property="twitter:image" content="@yield('twitter-image', asset('images/logo-camara-og.png'))">
    
    <!-- Canonical URL -->
    <link rel="canonical" href="@yield('canonical', request()->url())">
    
    <!-- Favicon -->
    @php
        $faviconSite = \App\Models\ConfiguracaoGeral::obterValor('favicon_site', '/images/favicon.ico');
        $faviconApple = \App\Models\ConfiguracaoGeral::obterValor('favicon_apple_touch', '/images/apple-touch-icon.png');
        $favicon32 = \App\Models\ConfiguracaoGeral::obterValor('favicon_32x32', '/images/favicon-32x32.png');
        $favicon16 = \App\Models\ConfiguracaoGeral::obterValor('favicon_16x16', '/images/favicon-16x16.png');
    @endphp
    <link rel="icon" type="image/x-icon" href="{{ asset($faviconSite) }}">
    <link rel="apple-touch-icon" sizes="180x180" href="{{ asset($faviconApple) }}">
    <link rel="icon" type="image/png" sizes="32x32" href="{{ asset($favicon32) }}">
    <link rel="icon" type="image/png" sizes="16x16" href="{{ asset($favicon16) }}">
    
    <!-- Additional SEO -->
    <meta name="theme-color" content="#0d6efd">
    <meta name="msapplication-TileColor" content="#0d6efd">

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- CSS Customizado (deve vir DEPOIS do Bootstrap para sobrescrever) -->
    <link href="{{ asset('css/app.css') }}?v={{ now()->timestamp }}" rel="stylesheet">
    <link href="{{ asset('css/app-layout.css') }}?v={{ now()->timestamp }}" rel="stylesheet">
    <link href="{{ asset('css/public-styles.css') }}?v={{ now()->timestamp }}" rel="stylesheet">
    <link href="{{ asset('css/leis-formatacao.css') }}?v={{ now()->timestamp }}" rel="stylesheet">
    <!-- CSS dinâmico de tema (carregado por último para sobrescrever cores/gradientes) -->
    @php $themePreview = request()->query('theme_preview'); @endphp
    <link href="{{ $themePreview ? route('theme.css', ['theme_preview' => $themePreview]) : route('theme.css') }}" rel="stylesheet">
    
    <!-- JavaScript será carregado no final do body -->
    
    <!-- Additional CSS -->
    @stack('styles')
    
    <!-- Schema.org Structured Data - Temporariamente removido para debug -->
    
    @stack('structured-data')
</head>
<body>
    <!-- Navigation -->
    <x-app-header />

    <!-- Container Principal -->
    <div class="main-content-wrapper">
        <!-- Barra de Ferramentas Fixa -->
    <x-app-toolbar />

        <!-- Main Content -->
        <main>
            @yield('content')
        </main>
    </div>

    <!-- Footer -->
    <x-app-footer />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Cookie Notice -->
    <div id="cookie-notice" class="cookie-notice" style="display: none;">
        <div class="cookie-notice-content">
            <div class="cookie-notice-text">
                <i class="fas fa-cookie-bite"></i>
                <span>Este site utiliza cookies para melhorar sua experiência de navegação e garantir o funcionamento adequado dos serviços. Ao continuar navegando, você concorda com nossa <a href="{{ route('politica-privacidade') }}" target="_blank">Política de Privacidade</a> e <a href="{{ route('termos-uso') }}" target="_blank">Termos de Uso</a>.</span>
            </div>
            <div class="cookie-notice-actions">
                <button type="button" class="btn btn-outline-light btn-sm" onclick="configureCookies()">Configurar</button>
                <button type="button" class="btn btn-light btn-sm" onclick="acceptAllCookies()">Aceitar Todos</button>
                <button type="button" class="btn btn-secondary btn-sm" onclick="acceptEssentialCookies()">Apenas Essenciais</button>
            </div>
        </div>
    </div>

    <!-- Cookie Configuration Modal -->
    <div class="modal fade" id="cookieConfigModal" tabindex="-1" aria-labelledby="cookieConfigModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="cookieConfigModalLabel">
                        <i class="fas fa-cog"></i> Configurações de Cookies
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="mb-4">Você pode escolher quais tipos de cookies deseja aceitar. Alguns cookies são essenciais para o funcionamento do site e não podem ser desabilitados.</p>
                    
                    <div class="cookie-category mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <h6 class="mb-0"><i class="fas fa-shield-alt text-success"></i> Cookies Essenciais</h6>
                            <span class="badge bg-success">Sempre Ativo</span>
                        </div>
                        <p class="text-muted small">Necessários para o funcionamento básico do site, incluindo autenticação e segurança.</p>
                    </div>
                    
                    <div class="cookie-category mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <h6 class="mb-0"><i class="fas fa-chart-line text-info"></i> Cookies de Análise</h6>
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" id="analyticsSwitch" checked>
                                <label class="form-check-label" for="analyticsSwitch"></label>
                            </div>
                        </div>
                        <p class="text-muted small">Ajudam-nos a entender como os visitantes interagem com o site, coletando informações de forma anônima.</p>
                    </div>
                    
                    <div class="cookie-category mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <h6 class="mb-0"><i class="fas fa-cogs text-warning"></i> Cookies Funcionais</h6>
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" id="functionalSwitch" checked>
                                <label class="form-check-label" for="functionalSwitch"></label>
                            </div>
                        </div>
                        <p class="text-muted small">Permitem funcionalidades aprimoradas e personalização, como lembrar suas preferências.</p>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="acceptEssentialCookies()">Apenas Essenciais</button>
                    <button type="button" class="btn btn-primary" onclick="saveCustomCookiePreferences()">Salvar Preferências</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Custom JS (não processados pelo Vite) -->
    <script src="{{ asset('js/app-layout.js') }}?v={{ now()->timestamp }}"></script>
    <script src="{{ asset('js/cookie-notice.js') }}?v={{ now()->timestamp }}"></script>
    
    @stack('scripts')
</body>
</html>
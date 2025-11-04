@extends('layouts.app')

@section('title', 'LGPD - Lei Geral de Proteção de Dados')
@section('meta-description', 'Informações sobre a Lei Geral de Proteção de Dados (LGPD) na Câmara Municipal. Conheça seus direitos e como protegemos seus dados pessoais.')

@section('content')
<div class="container py-5">
    <div class="row">
        <div class="col-lg-8 mx-auto">
            <!-- Header -->
            <div class="text-center mb-5">
                <div class="d-inline-flex align-items-center justify-content-center bg-primary text-white rounded-circle mb-3" style="width: 80px; height: 80px;">
                    <i class="fas fa-shield-alt fa-2x"></i>
                </div>
                <h1 class="display-5 fw-bold text-primary mb-3">LGPD</h1>
                <h2 class="h4 text-muted mb-4">Lei Geral de Proteção de Dados</h2>
                <p class="lead">A Câmara Municipal está comprometida com a proteção dos seus dados pessoais e o cumprimento da Lei Geral de Proteção de Dados Pessoais (Lei nº 13.709/2018).</p>
            </div>

            <!-- Cards de Informações -->
            <div class="row g-4 mb-5">
                <div class="col-md-6">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-4">
                            <div class="text-primary mb-3">
                                <i class="fas fa-user-shield fa-3x"></i>
                            </div>
                            <h5 class="card-title">Seus Direitos</h5>
                            <p class="card-text">Conheça seus direitos como titular de dados pessoais e como exercê-los.</p>
                            <a href="#direitos" class="btn btn-outline-primary">Saiba Mais</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-4">
                            <div class="text-success mb-3">
                                <i class="fas fa-lock fa-3x"></i>
                            </div>
                            <h5 class="card-title">Como Protegemos</h5>
                            <p class="card-text">Entenda as medidas de segurança que adotamos para proteger seus dados.</p>
                            <a href="#protecao" class="btn btn-outline-success">Saiba Mais</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Seção: Seus Direitos -->
            <section id="direitos" class="mb-5">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h3 class="h5 mb-0"><i class="fas fa-balance-scale me-2"></i>Seus Direitos como Titular de Dados</h3>
                    </div>
                    <div class="card-body">
                        <p class="mb-4">De acordo com a LGPD, você possui os seguintes direitos em relação aos seus dados pessoais:</p>
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="text-primary me-3 mt-1">
                                        <i class="fas fa-info-circle"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold">Confirmação e Acesso</h6>
                                        <p class="small text-muted mb-0">Confirmar se tratamos seus dados e acessar os dados tratados.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="text-primary me-3 mt-1">
                                        <i class="fas fa-edit"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold">Correção</h6>
                                        <p class="small text-muted mb-0">Corrigir dados incompletos, inexatos ou desatualizados.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="text-primary me-3 mt-1">
                                        <i class="fas fa-eye"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold">Portabilidade</h6>
                                        <p class="small text-muted mb-0">Solicitar a portabilidade dos dados a outro fornecedor.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="text-primary me-3 mt-1">
                                        <i class="fas fa-trash"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold">Eliminação</h6>
                                        <p class="small text-muted mb-0">Solicitar a eliminação de dados desnecessários ou tratados em desconformidade.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="text-primary me-3 mt-1">
                                        <i class="fas fa-ban"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold">Oposição</h6>
                                        <p class="small text-muted mb-0">Opor-se ao tratamento realizado com base no legítimo interesse.</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="text-primary me-3 mt-1">
                                        <i class="fas fa-question-circle"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold">Informações</h6>
                                        <p class="small text-muted mb-0">Obter informações sobre o compartilhamento de dados com terceiros.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Seção: Como Protegemos -->
            <section id="protecao" class="mb-5">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-success text-white">
                        <h3 class="h5 mb-0"><i class="fas fa-shield-alt me-2"></i>Como Protegemos Seus Dados</h3>
                    </div>
                    <div class="card-body">
                        <p class="mb-4">Implementamos diversas medidas técnicas e organizacionais para garantir a segurança dos seus dados:</p>
                        
                        <div class="row g-4">
                            <div class="col-md-4">
                                <div class="text-center">
                                    <div class="text-success mb-3">
                                        <i class="fas fa-server fa-2x"></i>
                                    </div>
                                    <h6 class="fw-bold">Infraestrutura Segura</h6>
                                    <p class="small text-muted">Servidores protegidos com criptografia e controles de acesso rigorosos.</p>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="text-center">
                                    <div class="text-success mb-3">
                                        <i class="fas fa-users-cog fa-2x"></i>
                                    </div>
                                    <h6 class="fw-bold">Controle de Acesso</h6>
                                    <p class="small text-muted">Apenas pessoal autorizado tem acesso aos dados pessoais.</p>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="text-center">
                                    <div class="text-success mb-3">
                                        <i class="fas fa-clipboard-check fa-2x"></i>
                                    </div>
                                    <h6 class="fw-bold">Auditoria Contínua</h6>
                                    <p class="small text-muted">Monitoramento e registro de todos os acessos aos dados.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Links Importantes -->
            <div class="row g-4 mb-5">
                <div class="col-md-6">
                    <div class="card border-primary h-100">
                        <div class="card-body text-center">
                            <i class="fas fa-file-contract text-primary fa-3x mb-3"></i>
                            <h5 class="card-title">Política de Privacidade</h5>
                            <p class="card-text">Leia nossa política completa de privacidade e proteção de dados.</p>
                            <a href="{{ route('politica-privacidade') }}" class="btn btn-primary">Ler Política</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card border-secondary h-100">
                        <div class="card-body text-center">
                            <i class="fas fa-handshake text-secondary fa-3x mb-3"></i>
                            <h5 class="card-title">Termos de Uso</h5>
                            <p class="card-text">Conheça os termos e condições de uso do nosso portal.</p>
                            <a href="{{ route('termos-uso') }}" class="btn btn-secondary">Ler Termos</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Contato -->
            <div class="card border-0 shadow-sm bg-light">
                <div class="card-body text-center p-4">
                    <h5 class="card-title text-primary mb-3">
                        <i class="fas fa-envelope me-2"></i>Dúvidas sobre LGPD?
                    </h5>
                    <p class="card-text mb-4">Entre em contato conosco para exercer seus direitos ou esclarecer dúvidas sobre o tratamento dos seus dados pessoais.</p>
                    <div class="d-flex flex-wrap justify-content-center gap-3">
                        <a href="{{ route('ouvidoria.index') }}" class="btn btn-primary">
                            <i class="fas fa-comments me-2"></i>Ouvidoria
                        </a>
                        <a href="{{ route('esic.public') }}" class="btn btn-outline-primary">
                            <i class="fas fa-info-circle me-2"></i>e-SIC
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
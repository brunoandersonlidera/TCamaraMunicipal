@extends('layouts.app')

@section('title', 'Configurações de Privacidade')

@section('content')
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-user-shield mr-2"></i>
                        Configurações de Privacidade
                    </h1>
                    <p class="mb-0 mt-2">Gerencie como seus dados são utilizados em conformidade com a LGPD</p>
                </div>
                
                <div class="card-body">
                    <!-- Status dos consentimentos -->
                    <div class="consent-status mb-5">
                        <h4 class="mb-3">
                            <i class="fas fa-check-circle mr-2"></i>
                            Status dos seus Consentimentos
                        </h4>
                        
                        <div class="row">
                            @foreach($consents as $consent)
                            <div class="col-md-4 mb-3">
                                <div class="card h-100 {{ $consent->isActive() ? 'border-success' : 'border-warning' }}">
                                    <div class="card-body text-center">
                                        <i class="fas fa-{{ $consent->document->type == 'terms' ? 'file-contract' : ($consent->document->type == 'privacy' ? 'shield-alt' : 'cookie-bite') }} fa-2x mb-3 text-{{ $consent->isActive() ? 'success' : 'warning' }}"></i>
                                        <h6 class="card-title">{{ $consent->document->getTypeName() }}</h6>
                                        <p class="card-text small">
                                            @if($consent->isActive())
                                                <span class="badge badge-success">Ativo</span><br>
                                                Aceito em {{ $consent->consented_at->format('d/m/Y') }}
                                            @else
                                                <span class="badge badge-warning">Revogado</span><br>
                                                Revogado em {{ $consent->revoked_at->format('d/m/Y') }}
                                            @endif
                                        </p>
                                        <div class="mt-2">
                                            @if($consent->isActive())
                                                <form action="{{ route('legal.revoke-consent', $consent->document->type) }}" method="POST">
                                                    @csrf
                                                    <button type="submit" class="btn btn-outline-warning btn-sm" 
                                                            onclick="return confirm('Revogar consentimento para {{ $consent->document->getTypeName() }}?')">
                                                        <i class="fas fa-times mr-1"></i>
                                                        Revogar
                                                    </button>
                                                </form>
                                            @else
                                                <a href="{{ route('legal.' . $consent->document->type) }}" class="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-eye mr-1"></i>
                                                    Revisar
                                                </a>
                                            @endif
                                        </div>
                                    </div>
                                </div>
                            </div>
                            @endforeach
                        </div>
                    </div>

                    <!-- Configurações de privacidade -->
                    <div class="privacy-settings mb-5">
                        <h4 class="mb-3">
                            <i class="fas fa-cog mr-2"></i>
                            Configurações de Privacidade
                        </h4>
                        
                        <form action="{{ route('legal.update-privacy-settings') }}" method="POST">
                            @csrf
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h6 class="mb-0">
                                                <i class="fas fa-envelope mr-2"></i>
                                                Comunicações
                                            </h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="form-check mb-3">
                                                <input class="form-check-input" type="checkbox" id="email_notifications" 
                                                       name="settings[email_notifications]" value="1" 
                                                       {{ old('settings.email_notifications', $settings['email_notifications'] ?? true) ? 'checked' : '' }}>
                                                <label class="form-check-label" for="email_notifications">
                                                    <strong>Notificações por Email</strong><br>
                                                    <small class="text-muted">Receber atualizações importantes por email</small>
                                                </label>
                                            </div>
                                            
                                            <div class="form-check mb-3">
                                                <input class="form-check-input" type="checkbox" id="marketing_emails" 
                                                       name="settings[marketing_emails]" value="1"
                                                       {{ old('settings.marketing_emails', $settings['marketing_emails'] ?? false) ? 'checked' : '' }}>
                                                <label class="form-check-label" for="marketing_emails">
                                                    <strong>Emails Promocionais</strong><br>
                                                    <small class="text-muted">Receber informações sobre eventos e novidades</small>
                                                </label>
                                            </div>
                                            
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="sms_notifications" 
                                                       name="settings[sms_notifications]" value="1"
                                                       {{ old('settings.sms_notifications', $settings['sms_notifications'] ?? false) ? 'checked' : '' }}>
                                                <label class="form-check-label" for="sms_notifications">
                                                    <strong>Notificações SMS</strong><br>
                                                    <small class="text-muted">Receber alertas importantes via SMS</small>
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h6 class="mb-0">
                                                <i class="fas fa-chart-bar mr-2"></i>
                                                Análise e Cookies
                                            </h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="form-check mb-3">
                                                <input class="form-check-input" type="checkbox" id="analytics_tracking" 
                                                       name="settings[analytics_tracking]" value="1"
                                                       {{ old('settings.analytics_tracking', $settings['analytics_tracking'] ?? true) ? 'checked' : '' }}>
                                                <label class="form-check-label" for="analytics_tracking">
                                                    <strong>Análise de Uso</strong><br>
                                                    <small class="text-muted">Permitir coleta de dados para melhorar o site</small>
                                                </label>
                                            </div>
                                            
                                            <div class="form-check mb-3">
                                                <input class="form-check-input" type="checkbox" id="personalization" 
                                                       name="settings[personalization]" value="1"
                                                       {{ old('settings.personalization', $settings['personalization'] ?? true) ? 'checked' : '' }}>
                                                <label class="form-check-label" for="personalization">
                                                    <strong>Personalização</strong><br>
                                                    <small class="text-muted">Personalizar conteúdo baseado no seu uso</small>
                                                </label>
                                            </div>
                                            
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="third_party_cookies" 
                                                       name="settings[third_party_cookies]" value="1"
                                                       {{ old('settings.third_party_cookies', $settings['third_party_cookies'] ?? false) ? 'checked' : '' }}>
                                                <label class="form-check-label" for="third_party_cookies">
                                                    <strong>Cookies de Terceiros</strong><br>
                                                    <small class="text-muted">Permitir cookies de serviços externos</small>
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save mr-2"></i>
                                    Salvar Configurações
                                </button>
                            </div>
                        </form>
                    </div>

                    <!-- Seus direitos LGPD -->
                    <div class="lgpd-rights mb-5">
                        <h4 class="mb-3">
                            <i class="fas fa-balance-scale mr-2"></i>
                            Seus Direitos (LGPD)
                        </h4>
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <div class="card h-100">
                                    <div class="card-body text-center">
                                        <i class="fas fa-download fa-2x text-success mb-3"></i>
                                        <h6 class="card-title">Portabilidade de Dados</h6>
                                        <p class="card-text small text-muted">
                                            Baixe uma cópia de todos os seus dados pessoais
                                        </p>
                                        <a href="{{ route('legal.export-data') }}" class="btn btn-outline-success btn-sm">
                                            <i class="fas fa-download mr-1"></i>
                                            Exportar Dados
                                        </a>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="col-md-6 mb-3">
                                <div class="card h-100">
                                    <div class="card-body text-center">
                                        <i class="fas fa-trash fa-2x text-danger mb-3"></i>
                                        <h6 class="card-title">Direito ao Esquecimento</h6>
                                        <p class="card-text small text-muted">
                                            Solicite a exclusão dos seus dados pessoais
                                        </p>
                                        <a href="{{ route('legal.delete-data') }}" class="btn btn-outline-danger btn-sm">
                                            <i class="fas fa-trash mr-1"></i>
                                            Solicitar Exclusão
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Histórico de atividades -->
                    <div class="activity-history">
                        <h4 class="mb-3">
                            <i class="fas fa-history mr-2"></i>
                            Histórico de Atividades
                        </h4>
                        
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Data</th>
                                        <th>Ação</th>
                                        <th>Tipo de Dado</th>
                                        <th>Detalhes</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @forelse($accessLogs as $log)
                                    <tr>
                                        <td>{{ $log->created_at->format('d/m/Y H:i') }}</td>
                                        <td>
                                            <span class="badge badge-{{ $log->action == 'view' ? 'info' : ($log->action == 'edit' ? 'warning' : 'primary') }}">
                                                {{ $log->getActionName() }}
                                            </span>
                                        </td>
                                        <td>{{ $log->data_type }}</td>
                                        <td>
                                            <small class="text-muted">
                                                {{ Str::limit($log->description ?? 'Sem descrição', 50) }}
                                            </small>
                                        </td>
                                    </tr>
                                    @empty
                                    <tr>
                                        <td colspan="4" class="text-center text-muted">
                                            Nenhuma atividade registrada
                                        </td>
                                    </tr>
                                    @endforelse
                                </tbody>
                            </table>
                        </div>
                        
                        @if($accessLogs->hasPages())
                        <div class="d-flex justify-content-center">
                            {{ $accessLogs->links() }}
                        </div>
                        @endif
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection

@push('styles')
<style>
.card {
    transition: all 0.3s ease;
}

.card:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

.consent-status .card {
    border-width: 2px;
}

.privacy-settings .card-header {
    background-color: #f8f9fa;
    border-bottom: 1px solid #dee2e6;
}

.form-check-label {
    cursor: pointer;
}

.form-check-input:checked + .form-check-label {
    color: #495057;
}

.lgpd-rights .card {
    border: 1px solid #e9ecef;
}

.activity-history .table th {
    background-color: #f8f9fa;
    border-top: none;
}

.badge {
    font-size: 0.75em;
}

@media (max-width: 768px) {
    .card-body {
        padding: 1rem;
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
$(document).ready(function() {
    // Confirmação para mudanças importantes
    $('input[name="settings[analytics_tracking]"], input[name="settings[third_party_cookies]"]').on('change', function() {
        if (!$(this).is(':checked')) {
            if (!confirm('Desabilitar esta opção pode afetar a funcionalidade do site. Continuar?')) {
                $(this).prop('checked', true);
            }
        }
    });
    
    // Tooltip para explicações
    $('[data-toggle="tooltip"]').tooltip();
    
    // Animação suave para cards
    $('.card').hover(
        function() {
            $(this).addClass('shadow-lg');
        },
        function() {
            $(this).removeClass('shadow-lg');
        }
    );
});
</script>
@endpush
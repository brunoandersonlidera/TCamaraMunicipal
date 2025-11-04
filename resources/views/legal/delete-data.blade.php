@extends('layouts.app')

@section('title', 'Solicitar Exclusão de Dados')

@section('content')
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow">
                <div class="card-header bg-danger text-white">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-user-times mr-2"></i>
                        Solicitar Exclusão de Dados
                    </h1>
                    <p class="mb-0 mt-2">Exercite seu direito ao esquecimento conforme a LGPD</p>
                </div>
                
                <div class="card-body">
                    <!-- Aviso importante -->
                    <div class="alert alert-danger">
                        <h5 class="alert-heading">
                            <i class="fas fa-exclamation-triangle mr-2"></i>
                            Atenção: Ação Irreversível
                        </h5>
                        <p class="mb-2">
                            A exclusão de dados é uma ação <strong>permanente e irreversível</strong>. 
                            Uma vez processada, não será possível recuperar suas informações.
                        </p>
                        <hr>
                        <p class="mb-0">
                            <strong>Recomendamos que você:</strong>
                        </p>
                        <ul class="mb-0 mt-2">
                            <li>Faça uma <a href="{{ route('legal.export-data') }}" class="text-white"><u>exportação dos seus dados</u></a> antes de solicitar a exclusão</li>
                            <li>Considere apenas desativar sua conta temporariamente</li>
                            <li>Entre em contato conosco se tiver dúvidas sobre o processo</li>
                        </ul>
                    </div>

                    <!-- Informações sobre a exclusão -->
                    <div class="info-section mb-4">
                        <h5 class="mb-3">
                            <i class="fas fa-info-circle mr-2"></i>
                            Sobre a Exclusão de Dados
                        </h5>
                        
                        <div class="row">
                            <div class="col-md-6">
                                <div class="card border-left-success">
                                    <div class="card-body">
                                        <h6 class="text-success">
                                            <i class="fas fa-check mr-2"></i>
                                            O que será excluído:
                                        </h6>
                                        <ul class="small mb-0">
                                            <li>Dados pessoais (nome, email, telefone)</li>
                                            <li>Preferências e configurações</li>
                                            <li>Histórico de atividades</li>
                                            <li>Consentimentos registrados</li>
                                            <li>Arquivos e documentos enviados</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <div class="card border-left-warning">
                                    <div class="card-body">
                                        <h6 class="text-warning">
                                            <i class="fas fa-exclamation mr-2"></i>
                                            O que pode ser mantido:
                                        </h6>
                                        <ul class="small mb-0">
                                            <li>Dados necessários para obrigações legais</li>
                                            <li>Informações para exercício de direitos</li>
                                            <li>Dados anonimizados para estatísticas</li>
                                            <li>Logs de segurança (sem identificação)</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Formulário de solicitação -->
                    <form action="{{ route('legal.delete-data') }}" method="POST" id="deleteForm">
                        @csrf
                        
                        <!-- Tipo de exclusão -->
                        <div class="deletion-type mb-4">
                            <h5 class="mb-3">
                                <i class="fas fa-list-check mr-2"></i>
                                Tipo de Exclusão
                            </h5>
                            
                            <div class="form-check mb-3 p-3 border rounded">
                                <input class="form-check-input" type="radio" id="partial_deletion" name="deletion_type" value="partial" checked>
                                <label class="form-check-label w-100" for="partial_deletion">
                                    <strong>Exclusão Parcial</strong>
                                    <small class="text-muted d-block">
                                        Remove dados pessoais identificáveis, mantendo dados necessários para obrigações legais
                                    </small>
                                </label>
                            </div>
                            
                            <div class="form-check mb-3 p-3 border rounded">
                                <input class="form-check-input" type="radio" id="complete_deletion" name="deletion_type" value="complete">
                                <label class="form-check-label w-100" for="complete_deletion">
                                    <strong>Exclusão Completa</strong>
                                    <small class="text-muted d-block">
                                        Remove todos os dados possíveis, exceto aqueles exigidos por lei
                                    </small>
                                </label>
                            </div>
                            
                            <div class="form-check mb-3 p-3 border rounded">
                                <input class="form-check-input" type="radio" id="account_deactivation" name="deletion_type" value="deactivation">
                                <label class="form-check-label w-100" for="account_deactivation">
                                    <strong>Desativação da Conta</strong>
                                    <small class="text-muted d-block">
                                        Desativa a conta temporariamente, mantendo dados para possível reativação
                                    </small>
                                </label>
                            </div>
                        </div>

                        <!-- Motivo da exclusão -->
                        <div class="deletion-reason mb-4">
                            <h5 class="mb-3">
                                <i class="fas fa-comment-alt mr-2"></i>
                                Motivo da Solicitação
                            </h5>
                            
                            <div class="form-group">
                                <label for="reason">Selecione o motivo principal:</label>
                                <select class="form-control" id="reason" name="reason" required>
                                    <option value="">Selecione um motivo...</option>
                                    <option value="no_longer_needed">Não preciso mais dos serviços</option>
                                    <option value="privacy_concerns">Preocupações com privacidade</option>
                                    <option value="data_accuracy">Problemas com precisão dos dados</option>
                                    <option value="unwanted_communications">Comunicações indesejadas</option>
                                    <option value="account_security">Questões de segurança da conta</option>
                                    <option value="legal_requirement">Exigência legal</option>
                                    <option value="other">Outro motivo</option>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <label for="additional_comments">Comentários adicionais (opcional):</label>
                                <textarea class="form-control" id="additional_comments" name="additional_comments" 
                                          rows="4" placeholder="Descreva qualquer informação adicional que possa ajudar no processamento da sua solicitação..."></textarea>
                            </div>
                        </div>

                        <!-- Verificação de identidade -->
                        <div class="identity-verification mb-4">
                            <h5 class="mb-3">
                                <i class="fas fa-shield-alt mr-2"></i>
                                Verificação de Identidade
                            </h5>
                            
                            <div class="alert alert-info">
                                <p class="mb-2">
                                    Para sua segurança, precisamos verificar sua identidade antes de processar a exclusão.
                                </p>
                                <p class="mb-0">
                                    <strong>Confirme sua senha atual:</strong>
                                </p>
                            </div>
                            
                            <div class="form-group">
                                <label for="current_password">Senha Atual *</label>
                                <input type="password" class="form-control" id="current_password" name="current_password" required>
                                <small class="form-text text-muted">
                                    Digite sua senha atual para confirmar sua identidade
                                </small>
                            </div>
                        </div>

                        <!-- Confirmações obrigatórias -->
                        <div class="confirmations mb-4">
                            <h5 class="mb-3">
                                <i class="fas fa-check-square mr-2"></i>
                                Confirmações Obrigatórias
                            </h5>
                            
                            <div class="alert alert-warning">
                                <div class="form-check mb-3">
                                    <input class="form-check-input" type="checkbox" id="understand_irreversible" name="confirmations[]" value="irreversible" required>
                                    <label class="form-check-label" for="understand_irreversible">
                                        <strong>Entendo que esta ação é irreversível</strong> e que não será possível recuperar meus dados após a exclusão.
                                    </label>
                                </div>
                                
                                <div class="form-check mb-3">
                                    <input class="form-check-input" type="checkbox" id="exported_data" name="confirmations[]" value="exported" required>
                                    <label class="form-check-label" for="exported_data">
                                        <strong>Confirmo que já exportei</strong> todos os dados importantes que desejo manter, ou que não preciso deles.
                                    </label>
                                </div>
                                
                                <div class="form-check mb-3">
                                    <input class="form-check-input" type="checkbox" id="legal_obligations" name="confirmations[]" value="legal" required>
                                    <label class="form-check-label" for="legal_obligations">
                                        <strong>Entendo que alguns dados podem ser mantidos</strong> por obrigações legais, fiscais ou de segurança.
                                    </label>
                                </div>
                                
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="voluntary_request" name="confirmations[]" value="voluntary" required>
                                    <label class="form-check-label" for="voluntary_request">
                                        <strong>Confirmo que esta solicitação é voluntária</strong> e que não estou sendo coagido por terceiros.
                                    </label>
                                </div>
                            </div>
                        </div>

                        <!-- Botões de ação -->
                        <div class="text-center">
                            <button type="submit" class="btn btn-danger btn-lg" id="deleteBtn">
                                <i class="fas fa-user-times mr-2"></i>
                                Solicitar Exclusão
                            </button>
                            <a href="{{ route('legal.privacy-settings') }}" class="btn btn-secondary btn-lg ml-3">
                                <i class="fas fa-arrow-left mr-2"></i>
                                Cancelar
                            </a>
                        </div>
                    </form>

                    <!-- Processo de exclusão -->
                    <div class="deletion-process mt-5 pt-4 border-top">
                        <h5 class="mb-3">
                            <i class="fas fa-cogs mr-2"></i>
                            Como Funciona o Processo
                        </h5>
                        
                        <div class="row">
                            <div class="col-md-3 text-center mb-3">
                                <div class="process-step">
                                    <div class="step-icon bg-primary text-white rounded-circle mx-auto mb-2">
                                        <i class="fas fa-paper-plane"></i>
                                    </div>
                                    <h6>1. Solicitação</h6>
                                    <small class="text-muted">Você envia a solicitação de exclusão</small>
                                </div>
                            </div>
                            
                            <div class="col-md-3 text-center mb-3">
                                <div class="process-step">
                                    <div class="step-icon bg-info text-white rounded-circle mx-auto mb-2">
                                        <i class="fas fa-search"></i>
                                    </div>
                                    <h6>2. Verificação</h6>
                                    <small class="text-muted">Verificamos sua identidade e a solicitação</small>
                                </div>
                            </div>
                            
                            <div class="col-md-3 text-center mb-3">
                                <div class="process-step">
                                    <div class="step-icon bg-warning text-white rounded-circle mx-auto mb-2">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                    <h6>3. Processamento</h6>
                                    <small class="text-muted">Processamos a exclusão em até 30 dias</small>
                                </div>
                            </div>
                            
                            <div class="col-md-3 text-center mb-3">
                                <div class="process-step">
                                    <div class="step-icon bg-success text-white rounded-circle mx-auto mb-2">
                                        <i class="fas fa-check"></i>
                                    </div>
                                    <h6>4. Confirmação</h6>
                                    <small class="text-muted">Enviamos confirmação por email</small>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Contato e suporte -->
                    <div class="support-info mt-4 p-3 bg-light rounded">
                        <h6>
                            <i class="fas fa-headset mr-2"></i>
                            Precisa de Ajuda?
                        </h6>
                        <p class="mb-2">
                            Se você tem dúvidas sobre o processo de exclusão ou precisa de assistência, 
                            entre em contato conosco:
                        </p>
                        <ul class="mb-0">
                            <li>Email: <a href="mailto:privacidade@camara.gov.br">privacidade@camara.gov.br</a></li>
                            <li>Telefone: (11) 1234-5678</li>
                            <li>Horário: Segunda a Sexta, 9h às 18h</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection

@push('styles')
<style>
.border-left-success {
    border-left: 4px solid #28a745 !important;
}

.border-left-warning {
    border-left: 4px solid #ffc107 !important;
}

.form-check {
    transition: all 0.3s ease;
}

.form-check:hover {
    background-color: #f8f9fa;
}

.form-check-input:checked + .form-check-label {
    color: #495057;
    font-weight: 600;
}

.deletion-type .form-check {
    cursor: pointer;
}

.deletion-type .form-check:hover {
    border-color: #007bff !important;
}

.confirmations .form-check-label {
    cursor: pointer;
    line-height: 1.4;
}

.process-step .step-icon {
    width: 60px;
    height: 60px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.5rem;
}

.process-step h6 {
    color: #495057;
    margin-top: 1rem;
    margin-bottom: 0.5rem;
}

.btn-lg {
    padding: 0.75rem 2rem;
    font-size: 1.1rem;
}

.support-info {
    border-left: 4px solid #17a2b8;
}

@media (max-width: 768px) {
    .btn-lg {
        width: 100%;
        margin-bottom: 1rem;
    }
    
    .process-step {
        margin-bottom: 2rem;
    }
}
</style>
@endpush

@push('scripts')
<script>
$(document).ready(function() {
    // Validação do formulário
    $('#deleteForm').on('submit', function(e) {
        e.preventDefault();
        
        // Verificar se todas as confirmações foram marcadas
        const requiredConfirmations = $('input[name="confirmations[]"]:required').length;
        const checkedConfirmations = $('input[name="confirmations[]"]:checked').length;
        
        if (checkedConfirmations < requiredConfirmations) {
            alert('Por favor, marque todas as confirmações obrigatórias.');
            return false;
        }
        
        // Confirmação final
        const deletionType = $('input[name="deletion_type"]:checked').val();
        let confirmMessage = '';
        
        switch(deletionType) {
            case 'complete':
                confirmMessage = 'Tem certeza que deseja solicitar a EXCLUSÃO COMPLETA de seus dados? Esta ação é irreversível.';
                break;
            case 'partial':
                confirmMessage = 'Tem certeza que deseja solicitar a EXCLUSÃO PARCIAL de seus dados?';
                break;
            case 'deactivation':
                confirmMessage = 'Tem certeza que deseja DESATIVAR sua conta?';
                break;
        }
        
        if (confirm(confirmMessage)) {
            // Mostrar loading
            $('#deleteBtn').prop('disabled', true).html('<i class="fas fa-spinner fa-spin mr-2"></i>Processando...');
            
            // Submeter formulário
            this.submit();
        }
    });
    
    // Mostrar/ocultar campo de comentários para "outro motivo"
    $('#reason').on('change', function() {
        if ($(this).val() === 'other') {
            $('#additional_comments').prop('required', true).attr('placeholder', 'Por favor, descreva o motivo da sua solicitação...');
        } else {
            $('#additional_comments').prop('required', false).attr('placeholder', 'Descreva qualquer informação adicional que possa ajudar no processamento da sua solicitação...');
        }
    });
    
    // Validação de senha em tempo real
    $('#current_password').on('input', function() {
        const password = $(this).val();
        if (password.length > 0 && password.length < 6) {
            $(this).addClass('is-invalid');
        } else {
            $(this).removeClass('is-invalid');
        }
    });
    
    // Animação dos checkboxes de confirmação
    $('.confirmations input[type="checkbox"]').on('change', function() {
        const allChecked = $('.confirmations input[type="checkbox"]:required').length === 
                          $('.confirmations input[type="checkbox"]:required:checked').length;
        
        if (allChecked) {
            $('#deleteBtn').removeClass('btn-secondary').addClass('btn-danger');
        } else {
            $('#deleteBtn').removeClass('btn-danger').addClass('btn-secondary');
        }
    });
    
    // Estado inicial do botão
    $('#deleteBtn').addClass('btn-secondary').removeClass('btn-danger');
});
</script>
@endpush
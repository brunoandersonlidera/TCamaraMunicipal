@extends('layouts.app')

@section('title', 'Exportar Meus Dados')

@section('content')
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow">
                <div class="card-header bg-success text-white">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-download mr-2"></i>
                        Exportar Meus Dados Pessoais
                    </h1>
                    <p class="mb-0 mt-2">Exercite seu direito à portabilidade de dados conforme a LGPD</p>
                </div>
                
                <div class="card-body">
                    <!-- Informações sobre a exportação -->
                    <div class="alert alert-info">
                        <h5 class="alert-heading">
                            <i class="fas fa-info-circle mr-2"></i>
                            Sobre a Exportação de Dados
                        </h5>
                        <p class="mb-2">
                            De acordo com a Lei Geral de Proteção de Dados (LGPD), você tem o direito de:
                        </p>
                        <ul class="mb-0">
                            <li>Obter uma cópia de todos os seus dados pessoais</li>
                            <li>Receber os dados em formato estruturado e legível</li>
                            <li>Transferir seus dados para outro serviço</li>
                        </ul>
                    </div>

                    <!-- Formulário de exportação -->
                    <form action="{{ route('legal.export-data') }}" method="POST" id="exportForm">
                        @csrf
                        
                        <div class="export-options mb-4">
                            <h5 class="mb-3">
                                <i class="fas fa-list-check mr-2"></i>
                                Selecione os Dados para Exportar
                            </h5>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="select_all_personal" onchange="toggleCategory('personal')">
                                                <label class="form-check-label font-weight-bold" for="select_all_personal">
                                                    <i class="fas fa-user mr-2"></i>
                                                    Dados Pessoais
                                                </label>
                                            </div>
                                        </div>
                                        <div class="card-body">
                                            <div class="form-check mb-2">
                                                <input class="form-check-input personal-data" type="checkbox" id="profile_data" name="data_types[]" value="profile" checked>
                                                <label class="form-check-label" for="profile_data">
                                                    Informações do Perfil
                                                    <small class="text-muted d-block">Nome, email, telefone, endereço</small>
                                                </label>
                                            </div>
                                            <div class="form-check mb-2">
                                                <input class="form-check-input personal-data" type="checkbox" id="account_data" name="data_types[]" value="account" checked>
                                                <label class="form-check-label" for="account_data">
                                                    Dados da Conta
                                                    <small class="text-muted d-block">Data de criação, último acesso, configurações</small>
                                                </label>
                                            </div>
                                            <div class="form-check">
                                                <input class="form-check-input personal-data" type="checkbox" id="preferences_data" name="data_types[]" value="preferences" checked>
                                                <label class="form-check-label" for="preferences_data">
                                                    Preferências
                                                    <small class="text-muted d-block">Configurações de privacidade, notificações</small>
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="select_all_activity" onchange="toggleCategory('activity')">
                                                <label class="form-check-label font-weight-bold" for="select_all_activity">
                                                    <i class="fas fa-chart-line mr-2"></i>
                                                    Dados de Atividade
                                                </label>
                                            </div>
                                        </div>
                                        <div class="card-body">
                                            <div class="form-check mb-2">
                                                <input class="form-check-input activity-data" type="checkbox" id="access_logs" name="data_types[]" value="access_logs">
                                                <label class="form-check-label" for="access_logs">
                                                    Logs de Acesso
                                                    <small class="text-muted d-block">Histórico de login e navegação</small>
                                                </label>
                                            </div>
                                            <div class="form-check mb-2">
                                                <input class="form-check-input activity-data" type="checkbox" id="consents_data" name="data_types[]" value="consents" checked>
                                                <label class="form-check-label" for="consents_data">
                                                    Consentimentos
                                                    <small class="text-muted d-block">Histórico de aceites e revogações</small>
                                                </label>
                                            </div>
                                            <div class="form-check">
                                                <input class="form-check-input activity-data" type="checkbox" id="interactions_data" name="data_types[]" value="interactions">
                                                <label class="form-check-label" for="interactions_data">
                                                    Interações
                                                    <small class="text-muted d-block">Comentários, avaliações, mensagens</small>
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Formato de exportação -->
                        <div class="export-format mb-4">
                            <h5 class="mb-3">
                                <i class="fas fa-file-export mr-2"></i>
                                Formato de Exportação
                            </h5>
                            
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" id="format_json" name="format" value="json" checked>
                                        <label class="form-check-label" for="format_json">
                                            <i class="fas fa-code mr-2"></i>
                                            <strong>JSON</strong>
                                            <small class="text-muted d-block">Formato estruturado para desenvolvedores</small>
                                        </label>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" id="format_csv" name="format" value="csv">
                                        <label class="form-check-label" for="format_csv">
                                            <i class="fas fa-table mr-2"></i>
                                            <strong>CSV</strong>
                                            <small class="text-muted d-block">Planilha compatível com Excel</small>
                                        </label>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" id="format_pdf" name="format" value="pdf">
                                        <label class="form-check-label" for="format_pdf">
                                            <i class="fas fa-file-pdf mr-2"></i>
                                            <strong>PDF</strong>
                                            <small class="text-muted d-block">Documento legível e imprimível</small>
                                        </label>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Período de dados -->
                        <div class="date-range mb-4">
                            <h5 class="mb-3">
                                <i class="fas fa-calendar-alt mr-2"></i>
                                Período dos Dados
                            </h5>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="start_date">Data Inicial</label>
                                        <input type="date" class="form-control" id="start_date" name="start_date" 
                                               value="{{ now()->subYear()->format('Y-m-d') }}">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="end_date">Data Final</label>
                                        <input type="date" class="form-control" id="end_date" name="end_date" 
                                               value="{{ now()->format('Y-m-d') }}" max="{{ now()->format('Y-m-d') }}">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Confirmação -->
                        <div class="confirmation mb-4">
                            <div class="alert alert-warning">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="confirm_export" name="confirm" required>
                                    <label class="form-check-label" for="confirm_export">
                                        <strong>Confirmo que:</strong>
                                        <ul class="mb-0 mt-2">
                                            <li>Entendo que esta exportação contém meus dados pessoais</li>
                                            <li>Sou responsável pela segurança dos dados exportados</li>
                                            <li>Não compartilharei estes dados com terceiros não autorizados</li>
                                        </ul>
                                    </label>
                                </div>
                            </div>
                        </div>

                        <!-- Botões de ação -->
                        <div class="text-center">
                            <button type="submit" class="btn btn-success btn-lg" id="exportBtn">
                                <i class="fas fa-download mr-2"></i>
                                Exportar Meus Dados
                            </button>
                            <a href="{{ route('legal.privacy-settings') }}" class="btn btn-secondary btn-lg ml-3">
                                <i class="fas fa-arrow-left mr-2"></i>
                                Voltar
                            </a>
                        </div>
                    </form>

                    <!-- Informações adicionais -->
                    <div class="additional-info mt-5 pt-4 border-top">
                        <h5 class="mb-3">
                            <i class="fas fa-question-circle mr-2"></i>
                            Informações Importantes
                        </h5>
                        
                        <div class="row">
                            <div class="col-md-6">
                                <div class="info-item mb-3">
                                    <h6><i class="fas fa-clock mr-2 text-info"></i>Tempo de Processamento</h6>
                                    <p class="small text-muted mb-0">
                                        A exportação pode levar alguns minutos dependendo da quantidade de dados.
                                    </p>
                                </div>
                                
                                <div class="info-item mb-3">
                                    <h6><i class="fas fa-shield-alt mr-2 text-success"></i>Segurança</h6>
                                    <p class="small text-muted mb-0">
                                        Seus dados são criptografados durante a exportação e transmissão.
                                    </p>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <div class="info-item mb-3">
                                    <h6><i class="fas fa-envelope mr-2 text-primary"></i>Entrega</h6>
                                    <p class="small text-muted mb-0">
                                        O arquivo será enviado para seu email ou disponibilizado para download.
                                    </p>
                                </div>
                                
                                <div class="info-item mb-3">
                                    <h6><i class="fas fa-trash mr-2 text-warning"></i>Retenção</h6>
                                    <p class="small text-muted mb-0">
                                        O arquivo ficará disponível por 7 dias e será automaticamente excluído.
                                    </p>
                                </div>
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
.card {
    transition: all 0.3s ease;
}

.export-options .card {
    border: 1px solid #dee2e6;
    margin-bottom: 1rem;
}

.export-options .card-header {
    background-color: #f8f9fa;
    border-bottom: 1px solid #dee2e6;
    padding: 0.75rem 1rem;
}

.export-options .card-body {
    padding: 1rem;
}

.form-check-label {
    cursor: pointer;
    width: 100%;
}

.form-check-input:checked + .form-check-label {
    color: #495057;
}

.export-format .form-check {
    padding: 1rem;
    border: 1px solid #dee2e6;
    border-radius: 0.25rem;
    margin-bottom: 1rem;
    transition: all 0.3s ease;
}

.export-format .form-check:hover {
    border-color: #007bff;
    background-color: #f8f9fa;
}

.export-format .form-check-input:checked + .form-check-label {
    color: #007bff;
    font-weight: 600;
}

.date-range .form-group label {
    font-weight: 600;
    color: #495057;
}

.confirmation .alert {
    border-left: 4px solid #ffc107;
}

.info-item h6 {
    color: #495057;
    margin-bottom: 0.5rem;
}

.btn-lg {
    padding: 0.75rem 2rem;
    font-size: 1.1rem;
}

@media (max-width: 768px) {
    .export-options .row {
        margin: 0;
    }
    
    .export-options .col-md-6 {
        padding: 0 0 1rem 0;
    }
    
    .export-format .row {
        flex-direction: column;
    }
    
    .btn-lg {
        width: 100%;
        margin-bottom: 1rem;
    }
}
</style>
@endpush

@push('scripts')
<script>
function toggleCategory(category) {
    const checkbox = document.getElementById('select_all_' + category);
    const categoryCheckboxes = document.querySelectorAll('.' + category + '-data');
    
    categoryCheckboxes.forEach(cb => {
        cb.checked = checkbox.checked;
    });
}

$(document).ready(function() {
    // Validação do formulário
    $('#exportForm').on('submit', function(e) {
        const selectedData = $('input[name="data_types[]"]:checked').length;
        
        if (selectedData === 0) {
            e.preventDefault();
            alert('Por favor, selecione pelo menos um tipo de dado para exportar.');
            return false;
        }
        
        // Mostrar loading
        $('#exportBtn').prop('disabled', true).html('<i class="fas fa-spinner fa-spin mr-2"></i>Processando...');
    });
    
    // Validação de datas
    $('#start_date, #end_date').on('change', function() {
        const startDate = new Date($('#start_date').val());
        const endDate = new Date($('#end_date').val());
        
        if (startDate > endDate) {
            alert('A data inicial não pode ser posterior à data final.');
            $(this).val('');
        }
    });
    
    // Atualizar checkboxes de categoria
    $('.personal-data, .activity-data').on('change', function() {
        const category = $(this).hasClass('personal-data') ? 'personal' : 'activity';
        const categoryCheckboxes = $('.' + category + '-data');
        const checkedCount = $('.' + category + '-data:checked').length;
        const totalCount = categoryCheckboxes.length;
        
        const selectAllCheckbox = $('#select_all_' + category);
        
        if (checkedCount === 0) {
            selectAllCheckbox.prop('indeterminate', false).prop('checked', false);
        } else if (checkedCount === totalCount) {
            selectAllCheckbox.prop('indeterminate', false).prop('checked', true);
        } else {
            selectAllCheckbox.prop('indeterminate', true);
        }
    });
    
    // Trigger inicial para definir estado dos checkboxes de categoria
    $('.personal-data, .activity-data').trigger('change');
});
</script>
@endpush
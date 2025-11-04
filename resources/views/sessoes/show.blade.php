@extends('layouts.app')

@section('title', 'Sessão ' . $sessao->numero_sessao . '/' . $sessao->legislatura)

@section('content')
<div class="container-fluid">
    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="{{ route('home') }}">Início</a></li>
            <li class="breadcrumb-item"><a href="{{ route('sessoes.index') }}">Sessões</a></li>
            <li class="breadcrumb-item active">Sessão {{ $sessao->numero_sessao }}/{{ $sessao->legislatura }}</li>
        </ol>
    </nav>

    <div class="container">
        <!-- Cabeçalho da Sessão -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card shadow-sm border-0">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-lg-8">
                                <h1 class="h2 mb-3">
                                    Sessão {{ $sessao->numero_sessao }}/{{ $sessao->legislatura }}
                                    <span class="badge bg-{{ 
                                        $sessao->tipo === 'ordinaria' ? 'primary' : 
                                        ($sessao->tipo === 'extraordinaria' ? 'warning' : 'info') 
                                    }} ms-2">
                                        {{ ucfirst($sessao->tipo) }}
                                    </span>
                                </h1>
                                
                                <div class="row g-3 mb-3">
                                    <div class="col-md-4">
                                        <div class="d-flex align-items-center">
                                            <i class="fas fa-calendar text-primary me-2"></i>
                                            <div>
                                                <small class="text-muted d-block">Data</small>
                                                <strong>{{ $sessao->data_sessao ? \Carbon\Carbon::parse($sessao->data_sessao)->format('d/m/Y') : '-' }}</strong>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="d-flex align-items-center">
                                            <i class="fas fa-clock text-primary me-2"></i>
                                            <div>
                                                <small class="text-muted d-block">Horário</small>
                                                <strong>
                                                    @if($sessao->hora_inicio)
                                                        {{ \Carbon\Carbon::parse($sessao->hora_inicio)->format('H:i') }}
                                                        @if($sessao->hora_fim)
                                                            - {{ \Carbon\Carbon::parse($sessao->hora_fim)->format('H:i') }}
                                                        @endif
                                                    @else
                                                        -
                                                    @endif
                                                </strong>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="d-flex align-items-center">
                                            <i class="fas fa-map-marker-alt text-primary me-2"></i>
                                            <div>
                                                <small class="text-muted d-block">Local</small>
                                                <strong>{{ $sessao->local ?? 'Plenário' }}</strong>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <span class="badge bg-{{ 
                                        $sessao->status === 'agendada' ? 'secondary' : 
                                        ($sessao->status === 'em_andamento' ? 'warning' : 
                                        ($sessao->status === 'finalizada' ? 'success' : 'danger')) 
                                    }} fs-6">
                                        {{ match($sessao->status) {
                                            'agendada' => 'Agendada',
                                            'em_andamento' => 'Em Andamento',
                                            'finalizada' => 'Finalizada',
                                            'cancelada' => 'Cancelada',
                                            default => 'Indefinido'
                                        } }}
                                    </span>
                                </div>
                            </div>
                            <div class="col-lg-4 text-end">
                                @if($sessao->transmissao_online && $sessao->status === 'em_andamento')
                                    <a href="{{ $sessao->transmissao_online }}" target="_blank" 
                                       class="btn btn-danger btn-lg mb-2 d-block">
                                        <i class="fas fa-play me-2"></i>Assistir Ao Vivo
                                    </a>
                                @endif
                                
                                <div class="btn-group d-block" role="group">
                                    @if($sessao->ata)
                                        <a href="{{ route('sessoes.download-ata', $sessao) }}" 
                                           class="btn btn-outline-info">
                                            <i class="fas fa-file-pdf me-1"></i>Baixar Ata
                                        </a>
                                    @endif
                                    @if($sessao->pauta)
                                        <a href="{{ route('sessoes.download-pauta', $sessao) }}" 
                                           class="btn btn-outline-secondary">
                                            <i class="fas fa-file-alt me-1"></i>Baixar Pauta
                                        </a>
                                    @endif
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Seção de Vídeo/Transmissão baseada no status -->
        @if($sessao->transmissao_online || ($sessao->video_disponivel && $sessao->video_url))
        @php
            $videoUrl = $sessao->transmissao_online ?: $sessao->video_url;
            $videoId = null;
            $embedUrl = null;
            $thumbnailUrl = null;
            
            // Extrair ID do vídeo do YouTube
            if ($videoUrl) {
                if (str_contains($videoUrl, 'youtube.com/watch?v=')) {
                    $videoId = substr($videoUrl, strpos($videoUrl, 'v=') + 2);
                    $videoId = substr($videoId, 0, strpos($videoId, '&') ?: strlen($videoId));
                } elseif (str_contains($videoUrl, 'youtu.be/')) {
                    $videoId = substr($videoUrl, strrpos($videoUrl, '/') + 1);
                }
                
                if ($videoId) {
                    $embedUrl = "https://www.youtube.com/embed/{$videoId}";
                    $thumbnailUrl = "https://img.youtube.com/vi/{$videoId}/maxresdefault.jpg";
                }
            }
            
            // Calcular data/hora da sessão
            $dataSessao = \Carbon\Carbon::parse($sessao->data_sessao)->format('Y-m-d');
            $horaSessao = $sessao->hora_inicio ? \Carbon\Carbon::parse($sessao->hora_inicio)->format('H:i:s') : '00:00:00';
            $dataHoraSessao = \Carbon\Carbon::parse($dataSessao . ' ' . $horaSessao);
            $agora = \Carbon\Carbon::now();
            $isFutura = $dataHoraSessao->isFuture();
            $isAndamento = $sessao->status === 'em_andamento';
            $isFinalizada = $sessao->status === 'finalizada';
        @endphp
        
        <div class="row mb-4">
            <div class="col-12">
                <div class="card shadow-sm border-0">
                    @if($isFutura)
                        <!-- Sessão Futura - Countdown -->
                        <div class="card-header bg-info text-white">
                            <h5 class="mb-0">
                                <i class="fas fa-clock me-2"></i>
                                Sessão Agendada
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="video-container position-relative">
                                <div class="ratio ratio-16x9">
                                    @if($thumbnailUrl)
                                        <div class="d-flex align-items-center justify-content-center bg-dark position-relative"
                                             style="background-image: url('{{ $thumbnailUrl }}'); background-size: cover; background-position: center;">
                                            <div class="overlay position-absolute w-100 h-100" style="background: rgba(0,0,0,0.7);"></div>
                                            <div class="text-center text-white position-relative z-1">
                                                <div class="mb-3">
                                                    <i class="fas fa-play-circle" style="font-size: 4rem; opacity: 0.8;"></i>
                                                </div>
                                                <h4 class="mb-3">Sessão em breve</h4>
                                                <div id="countdown-{{ $sessao->id }}" class="countdown-timer">
                                                    <div class="d-flex justify-content-center gap-3">
                                                        <div class="text-center">
                                                            <div class="countdown-number" id="days-{{ $sessao->id }}">00</div>
                                                            <small>Dias</small>
                                                        </div>
                                                        <div class="text-center">
                                                            <div class="countdown-number" id="hours-{{ $sessao->id }}">00</div>
                                                            <small>Horas</small>
                                                        </div>
                                                        <div class="text-center">
                                                            <div class="countdown-number" id="minutes-{{ $sessao->id }}">00</div>
                                                            <small>Min</small>
                                                        </div>
                                                        <div class="text-center">
                                                            <div class="countdown-number" id="seconds-{{ $sessao->id }}">00</div>
                                                            <small>Seg</small>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    @else
                                        <div class="d-flex align-items-center justify-content-center bg-info text-white">
                                            <div class="text-center">
                                                <i class="fas fa-clock mb-3" style="font-size: 4rem;"></i>
                                                <h4>Sessão Agendada</h4>
                                                <p>{{ $dataHoraSessao->format('d/m/Y \à\s H:i') }}</p>
                                            </div>
                                        </div>
                                    @endif
                                </div>
                            </div>
                        </div>
                        
                    @elseif($isAndamento)
                        <!-- Sessão em Andamento -->
                        <div class="card-header bg-danger text-white">
                            <h5 class="mb-0">
                                <i class="fas fa-circle text-danger me-2" style="animation: pulse 2s infinite;"></i>
                                AO VIVO
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="video-container position-relative">
                                <div class="ratio ratio-16x9">
                                    @if($thumbnailUrl)
                                        <div class="d-flex align-items-center justify-content-center bg-dark position-relative"
                                             style="background-image: url('{{ $thumbnailUrl }}'); background-size: cover; background-position: center;">
                                            <div class="overlay position-absolute w-100 h-100" style="background: rgba(220, 53, 69, 0.8);"></div>
                                            <div class="text-center text-white position-relative z-1">
                                                <div class="mb-3">
                                                    <i class="fas fa-broadcast-tower" style="font-size: 4rem; animation: pulse 2s infinite;"></i>
                                                </div>
                                                <h3 class="mb-3">TRANSMISSÃO AO VIVO</h3>
                                                <a href="{{ $videoUrl }}" target="_blank" class="btn btn-light btn-lg">
                                                    <i class="fas fa-external-link-alt me-2"></i>
                                                    Assistir no YouTube
                                                </a>
                                            </div>
                                        </div>
                                    @else
                                        <div class="d-flex align-items-center justify-content-center bg-danger text-white">
                                            <div class="text-center">
                                                <i class="fas fa-broadcast-tower mb-3" style="font-size: 4rem; animation: pulse 2s infinite;"></i>
                                                <h3>TRANSMISSÃO AO VIVO</h3>
                                                <a href="{{ $videoUrl }}" target="_blank" class="btn btn-light btn-lg mt-3">
                                                    <i class="fas fa-external-link-alt me-2"></i>
                                                    Assistir no YouTube
                                                </a>
                                            </div>
                                        </div>
                                    @endif
                                </div>
                            </div>
                        </div>
                        
                    @elseif($isFinalizada)
                        <!-- Sessão Finalizada - Player Incorporado -->
                        <div class="card-header bg-success text-white">
                            <h5 class="mb-0">
                                <i class="fas fa-play-circle me-2"></i>
                                Gravação da Sessão
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="video-container position-relative">
                                <div class="ratio ratio-16x9">
                                    @if($embedUrl)
                                        <iframe 
                                            src="{{ $embedUrl }}?rel=0&modestbranding=1"
                                            title="Gravação da Sessão {{ $sessao->numero ?? $sessao->id }}/{{ date('Y', strtotime($sessao->data)) }}"
                                            frameborder="0" 
                                            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" 
                                            allowfullscreen
                                            loading="lazy">
                                        </iframe>
                                    @else
                                        <div class="d-flex align-items-center justify-content-center bg-success text-white">
                                            <div class="text-center">
                                                <i class="fas fa-video mb-3" style="font-size: 4rem;"></i>
                                                <h4>Sessão Finalizada</h4>
                                                <p>Gravação disponível</p>
                                            </div>
                                        </div>
                                    @endif
                                </div>
                            </div>
                        </div>
                        
                    @else
                        <!-- Status Cancelada ou outros -->
                        <div class="card-header bg-secondary text-white">
                            <h5 class="mb-0">
                                <i class="fas fa-info-circle me-2"></i>
                                {{ ucfirst($sessao->status) }}
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="video-container position-relative">
                                <div class="ratio ratio-16x9">
                                    <div class="d-flex align-items-center justify-content-center bg-secondary text-white">
                                        <div class="text-center">
                                            <i class="fas fa-ban mb-3" style="font-size: 4rem;"></i>
                                            <h4>Sessão {{ ucfirst($sessao->status) }}</h4>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    @endif
                    
                    @if($videoUrl)
                    <div class="card-footer bg-light">
                        <div class="d-flex justify-content-between align-items-center">
                            <small class="text-muted">
                                <i class="fas fa-calendar me-1"></i>
                                {{ $dataHoraSessao->format('d/m/Y \à\s H:i') }}
                            </small>
                            @if($videoUrl)
                                <a href="{{ $videoUrl }}" target="_blank" class="btn btn-sm btn-outline-danger">
                                    <i class="fab fa-youtube me-1"></i>
                                    Ver no YouTube
                                </a>
                            @endif
                        </div>
                    </div>
                    @endif
                </div>
            </div>
        </div>
        @endif

        <div class="row">
            <!-- Coluna Principal -->
            <div class="col-lg-8">
                <!-- Pauta da Sessão -->
                @if($sessao->pauta)
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-light">
                        <h5 class="mb-0">
                            <i class="fas fa-list-ul text-primary me-2"></i>
                            Pauta da Sessão
                        </h5>
                    </div>
                    <div class="card-body">
                        @if(is_array($sessao->pauta) && count($sessao->pauta) > 0)
                            <div class="pauta-lista">
                                @foreach($sessao->pauta as $index => $item)
                                    <div class="pauta-item d-flex align-items-start mb-3 p-3 bg-light rounded">
                                        <div class="pauta-numero me-3">
                                            <span class="badge bg-primary rounded-circle d-flex align-items-center justify-content-center" style="width: 32px; height: 32px; font-size: 14px;">
                                                {{ $index + 1 }}
                                            </span>
                                        </div>
                                        <div class="pauta-conteudo flex-grow-1">
                                            <p class="mb-0 text-dark">{{ $item }}</p>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        @elseif(is_string($sessao->pauta))
                            <div class="content-text">
                                {!! nl2br(e($sessao->pauta)) !!}
                            </div>
                        @else
                            <div class="alert alert-info mb-0">
                                <i class="fas fa-info-circle me-2"></i>
                                Nenhum item na pauta desta sessão.
                            </div>
                        @endif
                    </div>
                </div>
                @endif

                <!-- Ata da Sessão -->
                @if($sessao->ata && $sessao->status === 'finalizada')
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-light">
                        <h5 class="mb-0">
                            <i class="fas fa-file-alt text-primary me-2"></i>
                            Ata da Sessão
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="content-text">
                            {!! nl2br(e(is_string($sessao->ata) ? $sessao->ata : json_encode($sessao->ata))) !!}
                        </div>
                    </div>
                </div>
                @endif

                <!-- Projetos de Lei -->
                @if($sessao->projetosLei && $sessao->projetosLei->count() > 0)
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-light">
                        <h5 class="mb-0">
                            <i class="fas fa-balance-scale text-primary me-2"></i>
                            Projetos de Lei em Pauta
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="list-group list-group-flush">
                            @foreach($sessao->projetosLei as $projeto)
                            <div class="list-group-item border-0 px-0">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h6 class="mb-1">{{ $projeto->numero }}/{{ $projeto->ano }}</h6>
                                        <p class="mb-1">{{ $projeto->ementa }}</p>
                                        <small class="text-muted">
                                            Autor: {{ $projeto->autor }}
                                            @if($projeto->data_apresentacao)
                                                | Apresentado em {{ \Carbon\Carbon::parse($projeto->data_apresentacao)->format('d/m/Y') }}
                                            @endif
                                        </small>
                                    </div>
                                    <span class="badge bg-{{ 
                                        $projeto->status === 'aprovado' ? 'success' : 
                                        ($projeto->status === 'rejeitado' ? 'danger' : 'warning') 
                                    }}">
                                        {{ ucfirst($projeto->status) }}
                                    </span>
                                </div>
                            </div>
                            @endforeach
                        </div>
                    </div>
                </div>
                @endif

                <!-- Observações -->
                @if($sessao->observacoes)
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-light">
                        <h5 class="mb-0">
                            <i class="fas fa-sticky-note text-primary me-2"></i>
                            Observações
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="content-text">
                            {!! nl2br(e($sessao->observacoes)) !!}
                        </div>
                    </div>
                </div>
                @endif
            </div>

            <!-- Sidebar -->
            <div class="col-lg-4">
                <!-- Mesa Diretora -->
                @if($sessao->presidente || $sessao->secretario)
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-light">
                        <h6 class="mb-0">
                            <i class="fas fa-users text-primary me-2"></i>
                            Mesa Diretora
                        </h6>
                    </div>
                    <div class="card-body">
                        @if($sessao->presidente)
                        <div class="mb-3">
                            <small class="text-muted d-block">Presidente</small>
                            <strong>{{ $sessao->presidente->nome }}</strong>
                        </div>
                        @endif
                        @if($sessao->secretario)
                        <div class="mb-0">
                            <small class="text-muted d-block">Secretário</small>
                            <strong>{{ $sessao->secretario->nome }}</strong>
                        </div>
                        @endif
                    </div>
                </div>
                @endif

                <!-- Vereadores Presentes e Ausentes -->
                @if($sessao->vereadores && $sessao->vereadores->count() > 0)
                <div class="row mb-4">
                    <!-- Vereadores Presentes -->
                    @if($sessao->vereadoresPresentes && $sessao->vereadoresPresentes->count() > 0)
                    <div class="col-lg-6 mb-3">
                        <div class="card shadow-sm border-0 h-100">
                            <div class="card-header bg-light">
                                <h6 class="mb-0">
                                    <i class="fas fa-user-check text-success me-2"></i>
                                    Vereadores Presentes
                                    <span class="badge bg-success ms-2">{{ $sessao->vereadoresPresentes->count() }}</span>
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="list-group list-group-flush">
                                    @foreach($sessao->vereadoresPresentes as $vereador)
                                    <div class="list-group-item border-0 px-0 py-2">
                                        <div class="d-flex align-items-center">
                                            <div class="avatar-sm bg-success text-white rounded-circle d-flex align-items-center justify-content-center me-3">
                                                {{ substr($vereador->nome, 0, 1) }}
                                            </div>
                                            <div>
                                                <div class="fw-medium">{{ $vereador->nome }}</div>
                                                @if($vereador->partido)
                                                    <small class="text-muted">{{ $vereador->partido }}</small>
                                                @endif
                                            </div>
                                        </div>
                                    </div>
                                    @endforeach
                                </div>
                            </div>
                        </div>
                    </div>
                    @endif

                    <!-- Vereadores Ausentes -->
                    @if($sessao->vereadoresAusentes && $sessao->vereadoresAusentes->count() > 0)
                    <div class="col-lg-6 mb-3">
                        <div class="card shadow-sm border-0 h-100">
                            <div class="card-header bg-light">
                                <h6 class="mb-0">
                                    <i class="fas fa-user-times text-danger me-2"></i>
                                    Vereadores Ausentes
                                    <span class="badge bg-danger ms-2">{{ $sessao->vereadoresAusentes->count() }}</span>
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="list-group list-group-flush">
                                    @foreach($sessao->vereadoresAusentes as $vereador)
                                    <div class="list-group-item border-0 px-0 py-2">
                                        <div class="d-flex align-items-center">
                                            <div class="avatar-sm bg-danger text-white rounded-circle d-flex align-items-center justify-content-center me-3">
                                                {{ substr($vereador->nome, 0, 1) }}
                                            </div>
                                            <div>
                                                <div class="fw-medium">{{ $vereador->nome }}</div>
                                                @if($vereador->partido)
                                                    <small class="text-muted">{{ $vereador->partido }}</small>
                                                @endif
                                            </div>
                                        </div>
                                    </div>
                                    @endforeach
                                </div>
                            </div>
                        </div>
                    </div>
                    @endif
                </div>
                @endif

                <!-- Informações Adicionais -->
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-light">
                        <h6 class="mb-0">
                            <i class="fas fa-info-circle text-primary me-2"></i>
                            Informações
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="row g-3">
                            <div class="col-12">
                                <small class="text-muted d-block">Legislatura</small>
                                <strong>{{ $sessao->legislatura }}ª Legislatura</strong>
                            </div>
                            @if($sessao->sessao_legislativa)
                            <div class="col-12">
                                <small class="text-muted d-block">Sessão Legislativa</small>
                                <strong>{{ $sessao->sessao_legislativa }}ª Sessão</strong>
                            </div>
                            @endif
                            <div class="col-12">
                                <small class="text-muted d-block">Criado em</small>
                                <strong>{{ $sessao->created_at ? $sessao->created_at->format('d/m/Y H:i') : '-' }}</strong>
                            </div>
                            @if($sessao->updated_at && $sessao->updated_at != $sessao->created_at)
                            <div class="col-12">
                                <small class="text-muted d-block">Atualizado em</small>
                                <strong>{{ $sessao->updated_at->format('d/m/Y H:i') }}</strong>
                            </div>
                            @endif
                        </div>
                    </div>
                </div>

                <!-- Ações -->
                <div class="card shadow-sm border-0">
                    <div class="card-body text-center">
                        <a href="{{ route('sessoes.index') }}" class="btn btn-outline-primary">
                            <i class="fas fa-arrow-left me-2"></i>Voltar às Sessões
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection

@push('styles')
<style>
.avatar-sm {
    width: 40px;
    height: 40px;
    font-size: 16px;
    font-weight: 600;
}

.content-text {
    line-height: 1.6;
    font-size: 1rem;
}

.card {
    transition: transform 0.2s ease-in-out;
}

.badge {
    font-size: 0.75em;
}

.list-group-item:last-child {
    border-bottom: none !important;
}

@media (max-width: 768px) {
    .btn-group.d-block .btn {
        display: block !important;
        width: 100%;
        margin-bottom: 0.5rem;
    }
    
    .btn-group.d-block .btn:last-child {
        margin-bottom: 0;
    }
}

/* Estilos para countdown e animações */
.countdown-timer {
    font-family: 'Roboto Mono', monospace;
}

.countdown-number {
    font-size: 2.5rem;
    font-weight: bold;
    background: rgba(255, 255, 255, 0.2);
    border-radius: 8px;
    padding: 10px 15px;
    min-width: 80px;
    display: inline-block;
    margin-bottom: 5px;
}

@keyframes pulse {
    0% { opacity: 1; }
    50% { opacity: 0.5; }
    100% { opacity: 1; }
}

.video-container .overlay {
    transition: all 0.3s ease;
}

.video-container:hover .overlay {
    background: rgba(0,0,0,0.5) !important;
}

@media (max-width: 768px) {
    .countdown-number {
        font-size: 1.8rem;
        padding: 8px 12px;
        min-width: 60px;
    }
    
    .countdown-timer .d-flex {
        gap: 1rem !important;
    }
}
</style>

<script>
document.addEventListener('DOMContentLoaded', function() {
    // Função para inicializar countdown
    function initCountdown(sessaoId, targetDate) {
        const countdownElement = document.getElementById('countdown-' + sessaoId);
        if (!countdownElement) return;
        
        const daysElement = document.getElementById('days-' + sessaoId);
        const hoursElement = document.getElementById('hours-' + sessaoId);
        const minutesElement = document.getElementById('minutes-' + sessaoId);
        const secondsElement = document.getElementById('seconds-' + sessaoId);
        
        function updateCountdown() {
            const now = new Date().getTime();
            const distance = targetDate - now;
            
            if (distance < 0) {
                // Countdown terminou, recarregar página
                location.reload();
                return;
            }
            
            const days = Math.floor(distance / (1000 * 60 * 60 * 24));
            const hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
            const seconds = Math.floor((distance % (1000 * 60)) / 1000);
            
            if (daysElement) daysElement.textContent = days.toString().padStart(2, '0');
            if (hoursElement) hoursElement.textContent = hours.toString().padStart(2, '0');
            if (minutesElement) minutesElement.textContent = minutes.toString().padStart(2, '0');
            if (secondsElement) secondsElement.textContent = seconds.toString().padStart(2, '0');
        }
        
        // Atualizar imediatamente
        updateCountdown();
        
        // Atualizar a cada segundo
        setInterval(updateCountdown, 1000);
    }
    
    // Inicializar countdowns para sessões futuras
    @if(isset($sessao) && $sessao->transmissao_online)
        @php
            $dataSessaoJS = \Carbon\Carbon::parse($sessao->data_sessao)->format('Y-m-d');
            $horaSessaoJS = $sessao->hora_inicio ? \Carbon\Carbon::parse($sessao->hora_inicio)->format('H:i:s') : '00:00:00';
            $dataHoraSessaoJS = \Carbon\Carbon::parse($dataSessaoJS . ' ' . $horaSessaoJS);
            $isFuturaJS = $dataHoraSessaoJS->isFuture();
        @endphp
        
        @if($isFuturaJS)
            const targetDate{{ $sessao->id }} = new Date('{{ $dataHoraSessaoJS->toISOString() }}').getTime();
            initCountdown({{ $sessao->id }}, targetDate{{ $sessao->id }});
        @endif
    @endif
});
</script>
@endpush
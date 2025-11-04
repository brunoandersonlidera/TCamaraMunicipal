<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Response;
use App\Http\Controllers\ThemeCssController;
use App\Http\Controllers\VereadorController;
use App\Http\Controllers\SessaoController;
use App\Http\Controllers\UserAreaController;
use App\Http\Controllers\ImageUploadController;
use App\Http\Controllers\OuvidoriaController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\TransparenciaController;
use App\Http\Controllers\SearchController;
use App\Http\Controllers\CalendarioController;
use App\Http\Controllers\LicitacaoDocumentoController;
use App\Http\Controllers\Admin\EventosController;
use App\Http\Controllers\LeisController;
use App\Http\Controllers\MediaController;
use App\Models\Vereador;
use App\Models\User;
use App\Models\Sessao;
use App\Models\AcessoRapido;
use App\Models\Noticia;

// Rota personalizada para servir imagens do storage
Route::get('/files/{path}', function ($path) {
    $filePath = storage_path('app/public/' . $path);
    
    if (!file_exists($filePath)) {
        abort(404);
    }
    
    $mimeType = mime_content_type($filePath);
    
    return Response::file($filePath, [
        'Content-Type' => $mimeType,
        'Cache-Control' => 'public, max-age=31536000',
    ]);
})->where('path', '.*');

// Alias para servir arquivos públicos via /storage/{path}
Route::get('/storage/{path}', function ($path) {
    $filePath = storage_path('app/public/' . $path);

    if (!file_exists($filePath)) {
        abort(404);
    }

    $mimeType = mime_content_type($filePath);

    return Response::file($filePath, [
        'Content-Type' => $mimeType,
        'Cache-Control' => 'public, max-age=31536000',
    ]);
})->where('path', '.*');
// CSS dinâmico de tema
Route::get('/theme.css', [ThemeCssController::class, 'css'])->name('theme.css');

// Rota personalizada para servir imagens do public/images
Route::get('/images/{path}', function ($path) {
    $filePath = public_path('images/' . $path);
    
    if (!file_exists($filePath)) {
        abort(404);
    }
    
    $mimeType = mime_content_type($filePath);
    
    return Response::file($filePath, [
        'Content-Type' => $mimeType,
        'Cache-Control' => 'public, max-age=31536000',
    ]);
})->where('path', '.*');

Route::get('/', function () {
    // Buscar presidente, vice-presidente e vereadores para a página inicial conforme nova estrutura
    $hoje = now()->toDateString();
    
    // Presidente ativo pelo novo modelo (campos booleanos + datas de mandato)
    $presidente = Vereador::ativos()
        ->where('presidente', true)
        ->where(function($q) use ($hoje) {
            $q->whereNull('presidente_inicio')->orWhereDate('presidente_inicio', '<=', $hoje);
        })
        ->where(function($q) use ($hoje) {
            $q->whereNull('presidente_fim')->orWhereDate('presidente_fim', '>=', $hoje);
        })
        ->orderBy('nome_parlamentar')
        ->first();
    
    // Vice-Presidente ativo
    $vicepresidente = Vereador::ativos()
        ->where('vice_presidente', true)
        ->where(function($q) use ($hoje) {
            $q->whereNull('vice_inicio')->orWhereDate('vice_inicio', '<=', $hoje);
        })
        ->where(function($q) use ($hoje) {
            $q->whereNull('vice_fim')->orWhereDate('vice_fim', '>=', $hoje);
        })
        ->orderBy('nome_parlamentar')
        ->first();
    
    // Demais vereadores (exclui presidente e vice)
    $vereadores = Vereador::ativos()
        ->when($presidente, function($query) use ($presidente) {
            return $query->where('id', '!=', $presidente->id);
        })
        ->when($vicepresidente, function($query) use ($vicepresidente) {
            return $query->where('id', '!=', $vicepresidente->id);
        })
        ->orderBy('nome_parlamentar')
        ->get();
    
    // Buscar sessões gravadas recentes para a página inicial
    $sessoesGravadas = Sessao::recentes(4)->get();
    
    // Buscar sessão ao vivo atual
    $sessaoAoVivo = Sessao::aoVivo()->first();
    
    // Buscar sessão em destaque (próxima, atual ou última)
    $sessaoDestaque = Sessao::where('status', 'em_andamento')->first() ?? // Sessão em andamento
                     Sessao::where('status', 'agendada')
                           ->where('data_sessao', '>=', now()->toDateString())
                           ->orderBy('data_sessao', 'asc')
                           ->orderBy('hora_inicio', 'asc')
                           ->first() ?? // Próxima sessão agendada
                     Sessao::where('status', 'finalizada')
                           ->orderBy('data_sessao', 'desc')
                           ->orderBy('hora_inicio', 'desc')
                           ->first(); // Última sessão finalizada
    
    // Dados para a seção "Números da Câmara"
    $totalVereadores = $vereadores->count() + ($presidente ? 1 : 0) + ($vicepresidente ? 1 : 0);
    $projetos = 45; // Valor padrão até implementar tabela de projetos
    $sessoes = Sessao::realizadas()->count();
    $leis = 12;     // Valor padrão até implementar tabela de leis
    
    // Buscar acessos rápidos ativos para a página inicial
    $acessosRapidos = AcessoRapido::ativos()->ordenados()->get();
    
    // Buscar slides ativos para o hero section
    $slides = \App\Models\Slide::ativos()->ordenados()->get();
    
    // Buscar configurações do hero section (carregar relações de mídia para preview)
    $heroConfig = \App\Models\HeroConfiguration::getActive()->load(['imagemTopo', 'imagemDescricao']);
    
    // Buscar últimas notícias para a página inicial
    $ultimasNoticias = Noticia::publicadas()
                             ->recentes()
                             ->limit(3)
                             ->get();
        
    return view('welcome', compact('presidente', 'vicepresidente', 'vereadores', 'totalVereadores', 'projetos', 'sessoes', 'leis', 'sessoesGravadas', 'sessaoAoVivo', 'sessaoDestaque', 'acessosRapidos', 'slides', 'heroConfig', 'ultimasNoticias'));
})->name('home');

// Rotas de Autenticação
Route::middleware('guest')->group(function () {
    // Verificar se precisa configurar primeiro admin
    Route::get('/first-access', function () {
        if (User::admins()->exists()) {
            return redirect()->route('login');
        }
        return app(AuthController::class)->showFirstAccessForm();
    })->name('first-access');
    
    Route::post('/first-access', [AuthController::class, 'createFirstAdmin'])->name('first-access.create');
    
    // Login
    Route::get('/login', [AuthController::class, 'showLoginForm'])->name('login');
    Route::post('/login', [AuthController::class, 'login']);
});

// Logout (disponível para usuários autenticados)
Route::post('/logout', [AuthController::class, 'logout'])->name('logout')->middleware('auth');

// Rotas de cadastro público
Route::get('/cadastro', [App\Http\Controllers\RegisterController::class, 'showRegistrationForm'])->name('register');
Route::post('/cadastro', [App\Http\Controllers\RegisterController::class, 'register']);
Route::get('/cadastro/sucesso', [App\Http\Controllers\RegisterController::class, 'registrationSuccess'])->name('register.success');

// Rotas de verificação de email
Route::get('/verificar-email/{token}', [App\Http\Controllers\RegisterController::class, 'verifyEmail'])->name('verify.email');
Route::get('/reenviar-verificacao', [App\Http\Controllers\RegisterController::class, 'showResendForm'])->name('verification.resend');
Route::post('/reenviar-verificacao', [App\Http\Controllers\RegisterController::class, 'resendVerification']);

// Rotas para documentos legais (LGPD/GDPR)
Route::get('/termos-de-uso', [App\Http\Controllers\LegalController::class, 'terms'])->name('terms');
Route::get('/politica-de-privacidade', [App\Http\Controllers\LegalController::class, 'privacy'])->name('privacy');
Route::get('/politica-de-cookies', [App\Http\Controllers\LegalController::class, 'cookies'])->name('cookies');

// Rotas de consentimento e privacidade (autenticadas)
Route::middleware('auth')->group(function () {
    Route::post('/legal/consent', [App\Http\Controllers\LegalController::class, 'consent'])->name('legal.consent');
    Route::get('/legal/consent-status', [App\Http\Controllers\LegalController::class, 'consentStatus'])->name('legal.consent.status');
    Route::post('/legal/revoke-all-consents', [App\Http\Controllers\LegalController::class, 'revokeAllConsents'])->name('legal.revoke.all');
    Route::get('/configuracoes-privacidade', [App\Http\Controllers\LegalController::class, 'privacySettings'])->name('privacy.settings');
    Route::get('/exportar-dados', [App\Http\Controllers\LegalController::class, 'exportData'])->name('data.export');
    Route::post('/solicitar-exclusao-dados', [App\Http\Controllers\LegalController::class, 'requestDataDeletion'])->name('data.deletion.request');
});

// Rotas de recuperação de senha
Route::get('/esqueci-minha-senha', [App\Http\Controllers\PasswordResetController::class, 'showRequestForm'])->name('password.request');
Route::post('/esqueci-minha-senha', [App\Http\Controllers\PasswordResetController::class, 'sendResetLinkEmail'])->name('password.email');
Route::get('/redefinir-senha/{token}', [App\Http\Controllers\PasswordResetController::class, 'showResetForm'])->name('password.reset');
Route::post('/redefinir-senha', [App\Http\Controllers\PasswordResetController::class, 'reset'])->name('password.update');

// Rotas públicas de notícias
Route::get('/noticias', [App\Http\Controllers\NoticiaController::class, 'index'])->name('noticias.index');
// Compatibilidade: redireciona URLs antigas com ID para o slug (301 permanente)
Route::get('/noticias/{id}', function ($id) {
    $noticia = Noticia::findOrFail($id);
    return redirect()->route('noticias.show', $noticia->slug, 301);
})->whereNumber('id');

// Nova rota pública usando slug
Route::get('/noticias/{noticia:slug}', [App\Http\Controllers\NoticiaController::class, 'show'])
    ->name('noticias.show');

// Rotas públicas para projetos de lei
Route::get('/projetos-lei', [App\Http\Controllers\ProjetoLeiController::class, 'index'])->name('projetos-lei.index');
Route::get('/projetos-lei/{projetoLei}', [App\Http\Controllers\ProjetoLeiController::class, 'show'])->name('projetos-lei.show');
Route::get('/projetos-lei/{projetoLei}/download/{tipo}', [App\Http\Controllers\ProjetoLeiController::class, 'download'])->name('projetos-lei.download');

// Rotas da área do usuário (requer autenticação)
Route::middleware(['auth', 'verified'])->group(function () {
    Route::get('/minha-area', [UserAreaController::class, 'dashboard'])->name('user.dashboard');
    Route::get('/meu-perfil', [UserAreaController::class, 'profile'])->name('user.profile');
    Route::put('/meu-perfil', [UserAreaController::class, 'updateProfile'])->name('user.profile.update');
    Route::put('/alterar-senha', [UserAreaController::class, 'updatePassword'])->name('user.password.update');
    Route::get('/minhas-notificacoes', [UserAreaController::class, 'notifications'])->name('user.notifications');
    Route::post('/notificacoes/marcar-lida/{id}', [UserAreaController::class, 'markNotificationAsRead'])->name('user.notifications.mark-read');
    Route::post('/notificacoes/marcar-todas-lidas', [UserAreaController::class, 'markAllNotificationsAsRead'])->name('user.notifications.mark-all-read');
    Route::get('/meu-historico', [UserAreaController::class, 'history'])->name('user.history');
    Route::get('/configuracoes', [UserAreaController::class, 'settings'])->name('user.settings');
    Route::put('/configuracoes', [UserAreaController::class, 'updateSettings'])->name('user.settings.update');
});

// Rotas de upload de imagens (protegidas por autenticação)
Route::middleware(['auth'])->group(function () {
    Route::post('/upload/images/single', [ImageUploadController::class, 'upload'])->name('upload.image.single');
    Route::post('/upload/images/multiple', [ImageUploadController::class, 'uploadMultiple'])->name('upload.image.multiple');
    Route::post('/upload/images/delete', [ImageUploadController::class, 'delete'])->name('upload.image.delete');
    

});

// Rotas da Ouvidoria (públicas)
Route::get('/ouvidoria', [OuvidoriaController::class, 'index'])->name('ouvidoria.index');
Route::middleware(['data.access.audit'])->group(function () {
    Route::get('/ouvidoria/nova-manifestacao', [OuvidoriaController::class, 'create'])->name('ouvidoria.create');
    Route::post('/ouvidoria/manifestacao', [OuvidoriaController::class, 'store'])->name('ouvidoria.store');
    Route::get('/ouvidoria/consultar', [OuvidoriaController::class, 'consultar'])->name('ouvidoria.consultar');
    Route::post('/ouvidoria/avaliar/{protocolo}', [OuvidoriaController::class, 'avaliar'])->name('ouvidoria.avaliar');
    Route::get('/ouvidoria/{protocolo}/anexo/{arquivo}', [OuvidoriaController::class, 'downloadAnexo'])->name('ouvidoria.download-anexo');
});

// Rotas ESIC (Sistema Eletrônico de Informações ao Cidadão)
// Área pública - sem autenticação
Route::get('/esic', [App\Http\Controllers\EsicController::class, 'publicIndex'])->name('esic.public');
Route::get('/esic/sobre', [App\Http\Controllers\EsicController::class, 'sobre'])->name('esic.sobre');
Route::get('/esic/faq', [App\Http\Controllers\EsicController::class, 'faq'])->name('esic.faq');
Route::get('/esic/estatisticas', [App\Http\Controllers\EsicController::class, 'estatisticas'])->name('esic.estatisticas');
Route::middleware(['data.access.audit'])->group(function () {
    Route::get('/esic/consultar', [App\Http\Controllers\EsicController::class, 'consultar'])->name('esic.consultar');
    Route::post('/esic/consultar', [App\Http\Controllers\EsicController::class, 'consultar'])->name('esic.consultar.post');
    Route::get('/esic/solicitacao/{protocolo}', [App\Http\Controllers\EsicController::class, 'show'])->name('esic.show');
});

// Área do usuário - com autenticação (TEMPORÁRIO: removido 'verified' para teste)
Route::middleware(['auth', 'data.access.audit'])->group(function () {
    Route::get('/esic/dashboard', [App\Http\Controllers\EsicController::class, 'dashboard'])->name('esic.dashboard');
    Route::get('/esic/nova-solicitacao', [App\Http\Controllers\EsicController::class, 'create'])->name('esic.create');
    Route::post('/esic/solicitacao', [App\Http\Controllers\EsicController::class, 'store'])->name('esic.store');
    Route::get('/esic/minhas-solicitacoes', [App\Http\Controllers\EsicController::class, 'minhasSolicitacoes'])->name('esic.minhas-solicitacoes');
    
    // Rotas para sistema de mensagens do E-SIC (cidadão)
    Route::post('/esic/solicitacao/{protocolo}/mensagem', [App\Http\Controllers\EsicController::class, 'enviarMensagem'])->name('esic.enviar-mensagem');
    Route::get('/esic/mensagem/{mensagem}/anexo', [App\Http\Controllers\EsicController::class, 'downloadAnexoMensagem'])->name('esic.download-anexo-mensagem');
    
    // Rota para finalização de solicitação pelo cidadão
    Route::post('/esic/solicitacao/{protocolo}/finalizar', [App\Http\Controllers\EsicController::class, 'finalizar'])->name('esic.finalizar');
});

// Rotas para Cartas de Serviço
Route::get('/cartas-servico', [App\Http\Controllers\CartaServicoController::class, 'indexPublico'])->name('cartas-servico.index');
Route::get('/cartas-servico/{slug}', [App\Http\Controllers\CartaServicoController::class, 'showPublico'])->name('cartas-servico.show');

// Rotas dos vereadores (públicas)
Route::get('/vereadores', [\App\Http\Controllers\VereadorController::class, 'index'])->name('vereadores.index');
Route::get('/vereadores/{id}', [VereadorController::class, 'show'])->name('vereadores.show');

// Rotas das sessões (públicas)
Route::get('/sessoes', [SessaoController::class, 'index'])->name('sessoes.index');
Route::get('/tv-camara', [SessaoController::class, 'tvCamara'])->name('tv-camara');
Route::get('/sessoes/calendario', [SessaoController::class, 'calendario'])->name('sessoes.calendario');
Route::get('/ao-vivo', [SessaoController::class, 'aoVivo'])->name('sessoes.ao-vivo');
Route::get('/sessoes/{sessao}', [SessaoController::class, 'show'])->name('sessoes.show');
Route::get('/sessoes/{sessao}/ata/download', [SessaoController::class, 'downloadAta'])->name('sessoes.download-ata');
Route::get('/sessoes/{sessao}/pauta/download', [SessaoController::class, 'downloadPauta'])->name('sessoes.download-pauta');

// Rotas do Portal da Transparência (públicas)
Route::prefix('transparencia')->name('transparencia.')->group(function () {
    Route::get('/', [TransparenciaController::class, 'index'])->name('index');
    Route::get('/receitas', [TransparenciaController::class, 'receitas'])->name('receitas');
    Route::get('/despesas', [TransparenciaController::class, 'despesas'])->name('despesas');
    Route::get('/financeiro', [TransparenciaController::class, 'financeiro'])->name('financeiro');
    Route::get('/licitacoes', [TransparenciaController::class, 'licitacoes'])->name('licitacoes');
    Route::get('/licitacoes/{licitacao}', [TransparenciaController::class, 'showLicitacao'])->name('licitacoes.show');
    Route::get('/licitacoes/{licitacao}/documento/{documento}/download', [LicitacaoDocumentoController::class, 'download'])->name('licitacoes.documento.download');
    Route::get('/contratos', [TransparenciaController::class, 'contratos'])->name('contratos');
    Route::get('/contratos/{contrato}', [TransparenciaController::class, 'showContrato'])->name('contratos.show');
    Route::get('/contratos/{contrato}/download', [TransparenciaController::class, 'downloadContratoArquivo'])->name('contratos.download');
    Route::get('/contratos/{contrato}/aditivos/{aditivo}/download', [TransparenciaController::class, 'downloadAditivoArquivo'])->name('contratos.aditivos.download');
    Route::get('/folha-pagamento', [TransparenciaController::class, 'folhaPagamento'])->name('folha-pagamento');
    Route::get('/exportar/{tipo}', [TransparenciaController::class, 'exportar'])->name('exportar');
    Route::get('/api/evolucao-mensal', [TransparenciaController::class, 'evolucaoMensalJson'])->name('api.evolucao-mensal');
});

// Rotas públicas para documentos de licitações
Route::get('/licitacao/{licitacao}/documentos', [App\Http\Controllers\LicitacaoDocumentoController::class, 'listar'])->name('licitacao.documentos');
Route::get('/licitacao/documento/{documento}/download', [App\Http\Controllers\LicitacaoDocumentoController::class, 'download'])->name('licitacao.documento.download');
Route::get('/licitacao/documento/{documento}/visualizar', [App\Http\Controllers\LicitacaoDocumentoController::class, 'visualizar'])->name('licitacao.documento.visualizar');

// Rotas de Busca
Route::get('/busca', [SearchController::class, 'search'])->name('search');
Route::get('/api/busca', [SearchController::class, 'api'])->name('search.api');

// Rotas de API para o Calendário
Route::prefix('api')->name('api.')->group(function () {
    Route::get('/eventos', [CalendarioController::class, 'buscarEventos'])->name('eventos');
    Route::get('/eventos/estatisticas', [CalendarioController::class, 'estatisticas'])->name('eventos.estatisticas');
    Route::get('/eventos/proximos', [CalendarioController::class, 'proximosEventos'])->name('eventos.proximos');
});

// Rota raiz do calendário - redireciona para agenda
Route::get('/calendario', function () {
    return redirect()->route('calendario.agenda');
})->name('calendario');

// Rotas do Calendário (públicas)
Route::prefix('calendario')->name('calendario.')->group(function () {
    Route::get('/mini', [CalendarioController::class, 'miniCalendario'])->name('mini');
    Route::get('/agenda', [CalendarioController::class, 'agenda'])->name('agenda');
    Route::get('/agenda/vereador/{vereador}', [CalendarioController::class, 'agendaVereador'])->name('agenda.vereador');
    Route::get('/eventos', [CalendarioController::class, 'buscarEventos'])->name('eventos');
    Route::get('/evento/{evento}', [CalendarioController::class, 'show'])->name('evento.show');
    Route::get('/buscar', [CalendarioController::class, 'buscar'])->name('buscar');
    Route::get('/exportar.ics', [CalendarioController::class, 'exportarIcs'])->name('exportar.ics');
    
    // Rotas para usuários logados
    Route::middleware(['auth', 'verified'])->group(function () {
        Route::get('/meus-eventos', [CalendarioController::class, 'meusEventos'])->name('meus-eventos');
        Route::get('/meus-eventos/dados', [CalendarioController::class, 'getEventosEsicUsuario'])->name('meus-eventos.dados');
    });
});

// Rotas públicas de LGPD
Route::get('/politica-privacidade', [App\Http\Controllers\Public\LgpdController::class, 'politicaPrivacidade'])->name('politica-privacidade');
Route::get('/termos-uso', [App\Http\Controllers\Public\LgpdController::class, 'termosUso'])->name('termos-uso');
Route::get('/lgpd', [App\Http\Controllers\Public\LgpdController::class, 'index'])->name('lgpd.index');

// Rotas administrativas (protegidas por middleware de admin)
Route::middleware(['auth', 'admin', 'data.access.audit'])->prefix('admin')->group(function () {
    Route::get('/dashboard', [AuthController::class, 'dashboard'])->name('admin.dashboard');
    
    // Vereadores - CRUD Administrativo
    Route::resource('vereadores', App\Http\Controllers\Admin\VereadorController::class, [
        'as' => 'admin',
        'parameters' => ['vereadores' => 'vereador']
    ]);
    Route::patch('/vereadores/{vereador}/toggle-status', [App\Http\Controllers\Admin\VereadorController::class, 'toggleStatus'])
         ->name('admin.vereadores.toggle-status');
    
    // Rotas para Notícias
    Route::resource('noticias', App\Http\Controllers\Admin\NoticiaController::class, [
        'as' => 'admin'
    ]);
    Route::patch('noticias/{noticia}/toggle-publicacao', [App\Http\Controllers\Admin\NoticiaController::class, 'togglePublicacao'])
        ->name('admin.noticias.toggle-publicacao');
    Route::patch('noticias/{noticia}/toggle-destaque', [App\Http\Controllers\Admin\NoticiaController::class, 'toggleDestaque'])
        ->name('admin.noticias.toggle-destaque');

    // Rotas para Usuários
    Route::middleware(['permission:usuarios.listar', 'data.access.audit'])->group(function () {
        Route::get('users', [App\Http\Controllers\Admin\UserController::class, 'index'])
            ->name('admin.users.index');
    });
    
    Route::middleware(['permission:usuarios.criar', 'data.access.audit'])->group(function () {
        Route::get('users/create', [App\Http\Controllers\Admin\UserController::class, 'create'])
            ->name('admin.users.create');
        Route::post('users', [App\Http\Controllers\Admin\UserController::class, 'store'])
            ->name('admin.users.store');
    });
    
    Route::middleware(['permission:usuarios.listar', 'data.access.audit'])->group(function () {
        Route::get('users/{user}', [App\Http\Controllers\Admin\UserController::class, 'show'])
            ->name('admin.users.show');
    });
    
    Route::middleware(['permission:usuarios.editar', 'data.access.audit'])->group(function () {
        Route::get('users/{user}/edit', [App\Http\Controllers\Admin\UserController::class, 'edit'])
            ->name('admin.users.edit');
        Route::put('users/{user}', [App\Http\Controllers\Admin\UserController::class, 'update'])
            ->name('admin.users.update');
        Route::patch('users/{user}', [App\Http\Controllers\Admin\UserController::class, 'update'])
            ->name('admin.users.update');
        Route::patch('users/{user}/toggle-status', [App\Http\Controllers\Admin\UserController::class, 'toggleStatus'])
            ->name('admin.users.toggle-status');
        Route::patch('users/{user}/verificar', [App\Http\Controllers\Admin\UserController::class, 'verificarCidadao'])
            ->name('admin.users.verificar');
        Route::patch('users/{user}/rejeitar', [App\Http\Controllers\Admin\UserController::class, 'rejeitarCidadao'])
            ->name('admin.users.rejeitar');
        Route::patch('users/{user}/toggle-permission', [App\Http\Controllers\Admin\UserController::class, 'togglePermission'])
            ->name('admin.users.toggle-permission');
        Route::post('users/{user}/reset-password', [App\Http\Controllers\Admin\UserController::class, 'resetPassword'])
            ->name('admin.users.reset-password');
    });
    
    Route::middleware(['permission:usuarios.excluir', 'data.access.audit'])->group(function () {
        Route::delete('users/{user}', [App\Http\Controllers\Admin\UserController::class, 'destroy'])
            ->name('admin.users.destroy');
    });
    
    Route::middleware(['permission:usuarios.impersonificar', 'data.access.audit'])->group(function () {
        Route::get('users/{user}/impersonate', [App\Http\Controllers\Admin\UserController::class, 'impersonate'])
            ->name('admin.users.impersonate');
        Route::get('stop-impersonate', [App\Http\Controllers\Admin\UserController::class, 'stopImpersonate'])
            ->name('admin.users.stop-impersonate');
    });
    
    Route::middleware(['permission:usuarios.gerenciar_roles', 'data.access.audit'])->group(function () {
        Route::get('users/{user}/manage-roles', [App\Http\Controllers\Admin\UserController::class, 'manageRoles'])
            ->name('admin.users.manage-roles');
        Route::put('users/{user}/update-roles', [App\Http\Controllers\Admin\UserController::class, 'updateRoles'])
            ->name('admin.users.update-roles');
        Route::get('users/{user}/permissions', [App\Http\Controllers\Admin\UserController::class, 'permissions'])
            ->name('admin.users.permissions');
    });

    // Rotas para Tipos de Usuários (Roles)
    Route::middleware(['permission:roles.listar'])->group(function () {
        Route::get('roles', [App\Http\Controllers\Admin\RoleController::class, 'index'])
            ->name('admin.roles.index');
        Route::get('roles/{role}', [App\Http\Controllers\Admin\RoleController::class, 'show'])
            ->name('admin.roles.show');
    });
    
    Route::middleware(['permission:roles.criar'])->group(function () {
        Route::get('roles/create', [App\Http\Controllers\Admin\RoleController::class, 'create'])
            ->name('admin.roles.create');
        Route::post('roles', [App\Http\Controllers\Admin\RoleController::class, 'store'])
            ->name('admin.roles.store');
    });
    
    Route::middleware(['permission:roles.editar'])->group(function () {
        Route::get('roles/{role}/edit', [App\Http\Controllers\Admin\RoleController::class, 'edit'])
            ->name('admin.roles.edit');
        Route::put('roles/{role}', [App\Http\Controllers\Admin\RoleController::class, 'update'])
            ->name('admin.roles.update');
        Route::patch('roles/{role}', [App\Http\Controllers\Admin\RoleController::class, 'update'])
            ->name('admin.roles.update');
        Route::patch('roles/{role}/toggle-status', [App\Http\Controllers\Admin\RoleController::class, 'toggleStatus'])
            ->name('admin.roles.toggle-status');
    });
    
    Route::middleware(['permission:roles.excluir'])->group(function () {
        Route::delete('roles/{role}', [App\Http\Controllers\Admin\RoleController::class, 'destroy'])
            ->name('admin.roles.destroy');
    });

    // Rotas para Permissões
    Route::middleware(['permission:permissoes.listar'])->group(function () {
        Route::get('permissions', [App\Http\Controllers\Admin\PermissionController::class, 'index'])
            ->name('admin.permissions.index');
        Route::get('permissions/{permission}', [App\Http\Controllers\Admin\PermissionController::class, 'show'])
            ->name('admin.permissions.show');
        Route::get('permissions/by-module', [App\Http\Controllers\Admin\PermissionController::class, 'getByModule'])
            ->name('admin.permissions.by-module');
    });
    
    Route::middleware(['permission:permissoes.criar'])->group(function () {
        Route::get('permissions/create', [App\Http\Controllers\Admin\PermissionController::class, 'create'])
            ->name('admin.permissions.create');
        Route::post('permissions', [App\Http\Controllers\Admin\PermissionController::class, 'store'])
            ->name('admin.permissions.store');
    });
    
    Route::middleware(['permission:permissoes.editar'])->group(function () {
        Route::get('permissions/{permission}/edit', [App\Http\Controllers\Admin\PermissionController::class, 'edit'])
            ->name('admin.permissions.edit');
        Route::put('permissions/{permission}', [App\Http\Controllers\Admin\PermissionController::class, 'update'])
            ->name('admin.permissions.update');
        Route::patch('permissions/{permission}', [App\Http\Controllers\Admin\PermissionController::class, 'update'])
            ->name('admin.permissions.update');
        Route::patch('permissions/{permission}/toggle-status', [App\Http\Controllers\Admin\PermissionController::class, 'toggleStatus'])
            ->name('admin.permissions.toggle-status');
    });
    
    Route::middleware(['permission:permissoes.excluir'])->group(function () {
        Route::delete('permissions/{permission}', [App\Http\Controllers\Admin\PermissionController::class, 'destroy'])
            ->name('admin.permissions.destroy');
    });
    
    // Rotas administrativas para tipos de sessão
    Route::resource('tipos-sessao', App\Http\Controllers\Admin\TipoSessaoController::class, [
        'as' => 'admin'
    ]);

    // Rotas administrativas para sessões
    Route::resource('sessoes', App\Http\Controllers\Admin\SessaoController::class, [
        'as' => 'admin',
        'parameters' => ['sessoes' => 'sessao']
    ]);
    Route::patch('sessoes/{sessao}/toggle-status', [App\Http\Controllers\Admin\SessaoController::class, 'toggleStatus'])->name('admin.sessoes.toggle-status');
    Route::get('sessoes/{sessao}/download/{tipo}', [App\Http\Controllers\Admin\SessaoController::class, 'download'])->name('admin.sessoes.download');
    Route::get('sessoes/{sessao}/ata/download', [App\Http\Controllers\Admin\SessaoController::class, 'downloadAta'])->name('admin.sessoes.download-ata');
    Route::get('sessoes/{sessao}/pauta/download', [App\Http\Controllers\Admin\SessaoController::class, 'downloadPauta'])->name('admin.sessoes.download-pauta');

    // Rotas administrativas para projetos de lei
    Route::resource('projetos-lei', App\Http\Controllers\Admin\ProjetoLeiController::class, [
        'as' => 'admin',
        'parameters' => ['projetos-lei' => 'projetoLei']
    ]);
    Route::patch('projetos-lei/{projetoLei}/toggle-status', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'toggleStatus'])->name('admin.projetos-lei.toggle-status');
    Route::get('projetos-lei/{projetoLei}/download/{tipo}', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'download'])->name('admin.projetos-lei.download');
    
    // Rotas do SLI - Sistema de Tramitação Legislativa
    Route::get('projetos-lei/{projetoLei}/tramitacao', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'tramitacao'])->name('admin.projetos-lei.tramitacao');
    Route::post('projetos-lei/{projetoLei}/gerar-protocolo', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'gerarProtocolo'])->name('admin.projetos-lei.gerar-protocolo');
    Route::patch('projetos-lei/{projetoLei}/atualizar-status', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'atualizarStatus'])->name('admin.projetos-lei.atualizar-status');
    Route::post('projetos-lei/{projetoLei}/iniciar-consulta-publica', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'iniciarConsultaPublica'])->name('admin.projetos-lei.iniciar-consulta-publica');
    Route::patch('projetos-lei/{projetoLei}/finalizar-consulta-publica', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'finalizarConsultaPublica'])->name('admin.projetos-lei.finalizar-consulta-publica');
    Route::post('projetos-lei/{projetoLei}/adicionar-historico', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'adicionarHistorico'])->name('admin.projetos-lei.adicionar-historico');
    Route::post('projetos-lei/{projetoLei}/registrar-votacao', [App\Http\Controllers\Admin\ProjetoLeiController::class, 'registrarVotacao'])->name('admin.projetos-lei.registrar-votacao');
    
    // Rotas do TramitacaoController
    Route::get('tramitacao', [App\Http\Controllers\Admin\TramitacaoController::class, 'index'])->name('admin.tramitacao.index');
    Route::get('tramitacao/{projetoLei}', [App\Http\Controllers\Admin\TramitacaoController::class, 'show'])->name('admin.tramitacao.show');
    Route::patch('tramitacao/{projetoLei}/status', [App\Http\Controllers\Admin\TramitacaoController::class, 'updateStatus'])->name('admin.tramitacao.update-status');
    Route::post('tramitacao/{projetoLei}/protocolo', [App\Http\Controllers\Admin\TramitacaoController::class, 'gerarProtocolo'])->name('admin.tramitacao.gerar-protocolo');
    Route::post('tramitacao/{projetoLei}/consulta-publica/iniciar', [App\Http\Controllers\Admin\TramitacaoController::class, 'iniciarConsultaPublica'])->name('admin.tramitacao.iniciar-consulta-publica');
    Route::patch('tramitacao/{projetoLei}/consulta-publica/finalizar', [App\Http\Controllers\Admin\TramitacaoController::class, 'finalizarConsultaPublica'])->name('admin.tramitacao.finalizar-consulta-publica');
    Route::post('tramitacao/{projetoLei}/votacao', [App\Http\Controllers\Admin\TramitacaoController::class, 'registrarVotacao'])->name('admin.tramitacao.registrar-votacao');
    Route::post('tramitacao/{projetoLei}/veto', [App\Http\Controllers\Admin\TramitacaoController::class, 'registrarVeto'])->name('admin.tramitacao.registrar-veto');
    Route::post('tramitacao/{projetoLei}/sancao', [App\Http\Controllers\Admin\TramitacaoController::class, 'registrarSancao'])->name('admin.tramitacao.registrar-sancao');
    Route::post('tramitacao/{projetoLei}/parecer', [App\Http\Controllers\Admin\TramitacaoController::class, 'adicionarParecer'])->name('admin.tramitacao.adicionar-parecer');
    Route::get('tramitacao/relatorio', [App\Http\Controllers\Admin\TramitacaoController::class, 'relatorio'])->name('admin.tramitacao.relatorio');

    // Rotas administrativas para protocolos
    Route::resource('protocolos', App\Http\Controllers\Admin\ProtocolosController::class, [
        'as' => 'admin'
    ]);

    // Rotas administrativas para comitês de iniciativa popular
    Route::resource('comites-iniciativa-popular', App\Http\Controllers\Admin\ComiteIniciativaPopularController::class, [
        'as' => 'admin',
        'parameters' => ['comites-iniciativa-popular' => 'comite']
    ]);
    Route::patch('comites-iniciativa-popular/{comite}/aprovar', [App\Http\Controllers\Admin\ComiteIniciativaPopularController::class, 'aprovar'])->name('admin.comites-iniciativa-popular.aprovar');
    Route::patch('comites-iniciativa-popular/{comite}/solicitar-alteracoes', [App\Http\Controllers\Admin\ComiteIniciativaPopularController::class, 'solicitarAlteracoes'])->name('admin.comites-iniciativa-popular.solicitar-alteracoes');
    Route::patch('comites-iniciativa-popular/{comite}/validar', [App\Http\Controllers\Admin\ComiteIniciativaPopularController::class, 'validar'])->name('admin.comites-iniciativa-popular.validar');
    Route::patch('comites-iniciativa-popular/{comite}/rejeitar', [App\Http\Controllers\Admin\ComiteIniciativaPopularController::class, 'rejeitar'])->name('admin.comites-iniciativa-popular.rejeitar');
    Route::patch('comites-iniciativa-popular/{comite}/arquivar', [App\Http\Controllers\Admin\ComiteIniciativaPopularController::class, 'arquivar'])->name('admin.comites-iniciativa-popular.arquivar');
    Route::get('comites-iniciativa-popular/{comite}/download/{documento}', [App\Http\Controllers\Admin\ComiteIniciativaPopularController::class, 'download'])->name('admin.comites-iniciativa-popular.download');

    // Rotas administrativas para documentos
    Route::resource('documentos', App\Http\Controllers\Admin\DocumentoController::class, [
        'as' => 'admin'
    ]);
    Route::patch('documentos/{documento}/toggle-status', [App\Http\Controllers\Admin\DocumentoController::class, 'toggleStatus'])->name('admin.documentos.toggle-status');
    Route::patch('documentos/{documento}/toggle-destaque', [App\Http\Controllers\Admin\DocumentoController::class, 'toggleDestaque'])->name('admin.documentos.toggle-destaque');
    Route::get('documentos/{documento}/download', [App\Http\Controllers\Admin\DocumentoController::class, 'download'])->name('admin.documentos.download');

    // Rotas administrativas para solicitações e-SIC
    Route::resource('solicitacoes', App\Http\Controllers\Admin\SolicitacaoController::class, [
        'as' => 'admin',
        'parameters' => ['solicitacoes' => 'solicitacao']
    ]);
    Route::patch('solicitacoes/{solicitacao}/toggle-status', [App\Http\Controllers\Admin\SolicitacaoController::class, 'toggleStatus'])->name('admin.solicitacoes.toggle-status');
    Route::patch('solicitacoes/{solicitacao}/toggle-arquivo', [App\Http\Controllers\Admin\SolicitacaoController::class, 'toggleArquivo'])->name('admin.solicitacoes.toggle-arquivo');
    Route::patch('solicitacoes/{solicitacao}/marcar-visualizada', [App\Http\Controllers\Admin\SolicitacaoController::class, 'marcarVisualizada'])->name('admin.solicitacoes.marcar-visualizada');
    Route::get('solicitacoes/{solicitacao}/download', [App\Http\Controllers\Admin\SolicitacaoController::class, 'download'])->name('admin.solicitacoes.download');
    Route::get('solicitacoes/{solicitacao}/download-resposta', [App\Http\Controllers\Admin\SolicitacaoController::class, 'downloadResposta'])->name('admin.solicitacoes.download-resposta');
    
    // Rotas administrativas para manifestações de ouvidoria
    Route::middleware(['data.access.audit'])->group(function () {
        Route::resource('ouvidoria-manifestacoes', App\Http\Controllers\OuvidoriaManifestacaoController::class, [
            'as' => 'admin',
            'parameters' => ['ouvidoria-manifestacoes' => 'manifestacao']
        ]);
        Route::patch('ouvidoria-manifestacoes/{manifestacao}/toggle-status', [App\Http\Controllers\OuvidoriaManifestacaoController::class, 'toggleStatus'])->name('admin.ouvidoria-manifestacoes.toggle-status');
        Route::patch('ouvidoria-manifestacoes/{manifestacao}/atribuir', [App\Http\Controllers\OuvidoriaManifestacaoController::class, 'atribuir'])->name('admin.ouvidoria-manifestacoes.atribuir');
        Route::post('ouvidoria-manifestacoes/{manifestacao}/responder', [App\Http\Controllers\OuvidoriaManifestacaoController::class, 'responder'])->name('admin.ouvidoria-manifestacoes.responder');
        Route::post('ouvidoria-manifestacoes/{manifestacao}/tramitacao', [App\Http\Controllers\OuvidoriaManifestacaoController::class, 'tramitacao'])->name('admin.ouvidoria-manifestacoes.tramitacao');
        Route::post('ouvidoria-manifestacoes/{manifestacao}/archive', [App\Http\Controllers\OuvidoriaManifestacaoController::class, 'archive'])->name('admin.ouvidoria-manifestacoes.archive');
    });

    // Rotas administrativas para cartas de serviço
    Route::resource('cartas-servico', App\Http\Controllers\CartaServicoController::class, [
        'as' => 'admin',
        'parameters' => ['cartas-servico' => 'cartaServico']
    ]);
    Route::patch('cartas-servico/{cartaServico}/alterar-status', [App\Http\Controllers\CartaServicoController::class, 'alterarStatus'])->name('admin.cartas-servico.alterar-status');
    Route::get('cartas-servico/{cartaServico}/anexo/{indice}', [App\Http\Controllers\CartaServicoController::class, 'downloadAnexo'])->name('admin.cartas-servico.download-anexo');

    // Rotas administrativas para eventos do calendário
    Route::resource('eventos', App\Http\Controllers\Admin\EventosController::class, [
        'as' => 'admin'
    ]);
    Route::patch('eventos/{evento}/toggle-status', [App\Http\Controllers\Admin\EventosController::class, 'toggleStatus'])->name('admin.eventos.toggle-status');
    Route::patch('eventos/{evento}/toggle-destaque', [App\Http\Controllers\Admin\EventosController::class, 'toggleDestaque'])->name('admin.eventos.toggle-destaque');
    Route::post('eventos/{evento}/duplicate', [App\Http\Controllers\Admin\EventosController::class, 'duplicate'])->name('admin.eventos.duplicate');
    Route::get('eventos/exportar-csv', [App\Http\Controllers\Admin\EventosController::class, 'exportarCsv'])->name('admin.eventos.exportar-csv');
    Route::post('eventos/sincronizar', [App\Http\Controllers\Admin\EventosController::class, 'sincronizar'])->name('admin.eventos.sincronizar');
    Route::get('eventos/dashboard', [App\Http\Controllers\Admin\EventosController::class, 'dashboard'])->name('admin.eventos.dashboard');

    // Rotas administrativas para páginas de conteúdo
    Route::resource('paginas-conteudo', App\Http\Controllers\Admin\PaginaConteudoController::class, [
        'as' => 'admin',
        'parameters' => ['paginas-conteudo' => 'pagina']
    ]);
    Route::patch('paginas-conteudo/{pagina}/toggle-status', [App\Http\Controllers\Admin\PaginaConteudoController::class, 'toggleStatus'])->name('admin.paginas-conteudo.toggle-status');

    Route::post('cartas-servico/{cartaServico}/duplicar', [App\Http\Controllers\CartaServicoController::class, 'duplicar'])->name('admin.cartas-servico.duplicar');
    Route::get('cartas-servico-relatorio', [App\Http\Controllers\CartaServicoController::class, 'relatorio'])->name('admin.cartas-servico.relatorio');
    Route::get('cartas-servico-exportar', [App\Http\Controllers\CartaServicoController::class, 'exportar'])->name('admin.cartas-servico.exportar');

    // Rotas administrativas para usuários E-SIC
    Route::middleware(['data.access.audit'])->group(function () {
        Route::resource('esic-usuarios', App\Http\Controllers\Admin\EsicUsuarioController::class, [
            'as' => 'admin',
            'parameters' => ['esic-usuarios' => 'usuario']
        ]);
        Route::patch('esic-usuarios/{usuario}/toggle-status', [App\Http\Controllers\Admin\EsicUsuarioController::class, 'toggleStatus'])->name('admin.esic-usuarios.toggle-status');
        Route::post('esic-usuarios/{usuario}/resend-verification', [App\Http\Controllers\Admin\EsicUsuarioController::class, 'resendVerification'])->name('admin.esic-usuarios.resend-verification');
        Route::post('esic-usuarios/{usuario}/reset-password', [App\Http\Controllers\Admin\EsicUsuarioController::class, 'resetPassword'])->name('admin.esic-usuarios.reset-password');
        Route::get('esic-usuarios-relatorios', [App\Http\Controllers\Admin\EsicUsuarioController::class, 'relatorios'])->name('admin.esic-usuarios.relatorios');
        Route::get('esic-usuarios-exportar', [App\Http\Controllers\Admin\EsicUsuarioController::class, 'exportar'])->name('admin.esic-usuarios.exportar');
    });

    // Rotas administrativas para ouvidores
    Route::resource('ouvidores', App\Http\Controllers\Admin\OuvidorController::class, [
        'as' => 'admin'
    ]);
    Route::patch('ouvidores/{ouvidor}/toggle-status', [App\Http\Controllers\Admin\OuvidorController::class, 'toggleStatus'])->name('admin.ouvidores.toggle-status');
    Route::get('ouvidores-relatorios', [App\Http\Controllers\Admin\OuvidorController::class, 'relatorios'])->name('admin.ouvidores.relatorios');
    Route::get('ouvidores-exportar', [App\Http\Controllers\Admin\OuvidorController::class, 'exportar'])->name('admin.ouvidores.exportar');

    // Rotas administrativas para relatórios
    Route::get('relatorios', [App\Http\Controllers\Admin\RelatorioController::class, 'index'])->name('admin.relatorios.index');
    Route::get('relatorios/geral', [App\Http\Controllers\Admin\RelatorioController::class, 'geral'])->name('admin.relatorios.geral');
    Route::get('relatorios/manifestacoes', [App\Http\Controllers\Admin\RelatorioController::class, 'manifestacoes'])->name('admin.relatorios.manifestacoes');
    Route::get('relatorios/usuarios', [App\Http\Controllers\Admin\RelatorioController::class, 'usuarios'])->name('admin.relatorios.usuarios');
    Route::get('relatorios/ouvidores', [App\Http\Controllers\Admin\RelatorioController::class, 'ouvidores'])->name('admin.relatorios.ouvidores');
    Route::get('relatorios/sessoes', [App\Http\Controllers\Admin\RelatorioController::class, 'sessoes'])->name('admin.relatorios.sessoes');
    Route::get('relatorios/projetos', [App\Http\Controllers\Admin\RelatorioController::class, 'projetos'])->name('admin.relatorios.projetos');
    Route::get('relatorios/documentos', [App\Http\Controllers\Admin\RelatorioController::class, 'documentos'])->name('admin.relatorios.documentos');
    Route::get('relatorios/noticias', [App\Http\Controllers\Admin\RelatorioController::class, 'noticias'])->name('admin.relatorios.noticias');
    Route::get('relatorios/exportar', [App\Http\Controllers\Admin\RelatorioController::class, 'exportar'])->name('admin.relatorios.exportar');

    // Rotas administrativas para configurações
    Route::get('configuracoes', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'index'])->name('admin.configuracoes.index');
    Route::get('configuracoes/edit', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'edit'])->name('admin.configuracoes.edit');
    Route::put('configuracoes', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'update'])->name('admin.configuracoes.update');
    Route::post('configuracoes/clear-cache', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'clearCache'])->name('admin.configuracoes.clear-cache');
    Route::post('configuracoes/optimize', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'optimize'])->name('admin.configuracoes.optimize');
    Route::get('configuracoes/info', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'info'])->name('admin.configuracoes.info');
    Route::get('configuracoes/logs', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'logs'])->name('admin.configuracoes.logs');
    Route::post('configuracoes/clear-logs', [App\Http\Controllers\Admin\ConfiguracaoController::class, 'clearLogs'])->name('admin.configuracoes.clear-logs');

    // Rotas administrativas para configurações gerais (brasão, logo, contatos)
    Route::resource('configuracao-geral', App\Http\Controllers\Admin\ConfiguracaoGeralController::class, [
        'as' => 'admin',
        'parameters' => ['configuracao-geral' => 'configuracao']
    ]);
    
    // Rotas específicas para configuração de favicon
    Route::get('configuracao-geral/favicon/config', [App\Http\Controllers\Admin\ConfiguracaoGeralController::class, 'favicon'])->name('admin.configuracao-geral.favicon');
    Route::post('configuracao-geral/favicon/update', [App\Http\Controllers\Admin\ConfiguracaoGeralController::class, 'updateFavicon'])->name('admin.configuracao-geral.favicon.update');

    // Rotas administrativas para menus
    Route::resource('menus', App\Http\Controllers\Admin\MenuController::class, [
        'as' => 'admin'
    ]);
    Route::patch('menus/{menu}/toggle-status', [App\Http\Controllers\Admin\MenuController::class, 'toggleStatus'])->name('admin.menus.toggle-status');
    Route::post('menus/reorder', [App\Http\Controllers\Admin\MenuController::class, 'reorder'])->name('admin.menus.reorder');

    // Rotas administrativas para licitações
    Route::resource('licitacoes', App\Http\Controllers\LicitacaoController::class, [
        'as' => 'admin',
        'parameters' => ['licitacoes' => 'licitacao']
    ]);
    Route::get('licitacoes/documento/{documento}/download', [App\Http\Controllers\LicitacaoController::class, 'downloadDocumento'])->name('admin.licitacoes.documento.download');
    Route::delete('licitacoes/documento/{documento}', [App\Http\Controllers\LicitacaoController::class, 'excluirDocumento'])->name('admin.licitacoes.documento.destroy');
    
    // Rotas administrativas para acesso rápido
    Route::resource('acesso-rapido', App\Http\Controllers\Admin\AcessoRapidoController::class, [
        'as' => 'admin',
        'parameters' => ['acesso-rapido' => 'acessoRapido']
    ]);
    Route::patch('acesso-rapido/{acessoRapido}/toggle-status', [App\Http\Controllers\Admin\AcessoRapidoController::class, 'toggleStatus'])->name('admin.acesso-rapido.toggle-status');
    Route::post('acesso-rapido/update-order', [App\Http\Controllers\Admin\AcessoRapidoController::class, 'updateOrder'])->name('admin.acesso-rapido.update-order');
    
    // Rotas administrativas para tipos de contrato
    Route::resource('tipos-contrato', App\Http\Controllers\Admin\TipoContratoController::class, [
        'as' => 'admin',
        'parameters' => ['tipos-contrato' => 'tipoContrato']
    ]);
    Route::patch('tipos-contrato/{tipoContrato}/toggle-status', [App\Http\Controllers\Admin\TipoContratoController::class, 'toggleStatus'])->name('admin.tipos-contrato.toggle-status');
    
    // Rotas administrativas para contratos
    Route::resource('contratos', App\Http\Controllers\Admin\ContratoController::class, [
        'as' => 'admin'
    ]);
    Route::patch('contratos/{contrato}/toggle-status', [App\Http\Controllers\Admin\ContratoController::class, 'toggleStatus'])->name('admin.contratos.toggle-status');
    Route::get('contratos/{contrato}/download', [App\Http\Controllers\Admin\ContratoController::class, 'download'])->name('admin.contratos.download');
    Route::delete('contratos/{contrato}/remove-arquivo', [App\Http\Controllers\Admin\ContratoController::class, 'removeArquivo'])->name('admin.contratos.remove-arquivo');
    Route::get('contratos/{contrato}/aditivos', [App\Http\Controllers\Admin\ContratoController::class, 'aditivos'])->name('admin.contratos.aditivos');
    Route::post('contratos/{contrato}/aditivos', [App\Http\Controllers\Admin\ContratoController::class, 'storeAditivo'])->name('admin.contratos.aditivos.store');
    Route::get('contratos/{contrato}/aditivos/{aditivo}', [App\Http\Controllers\Admin\ContratoController::class, 'showAditivo'])->name('admin.contratos.aditivos.show');
    Route::get('contratos/{contrato}/aditivos/{aditivo}/edit', [App\Http\Controllers\Admin\ContratoController::class, 'editAditivo'])->name('admin.contratos.aditivos.edit');
    Route::put('contratos/{contrato}/aditivos/{aditivo}', [App\Http\Controllers\Admin\ContratoController::class, 'updateAditivo'])->name('admin.contratos.aditivos.update');
    Route::delete('contratos/{contrato}/aditivos/{aditivo}', [App\Http\Controllers\Admin\ContratoController::class, 'destroyAditivo'])->name('admin.contratos.aditivos.destroy');
    Route::get('contratos/{contrato}/aditivos/{aditivo}/download', [App\Http\Controllers\Admin\ContratoController::class, 'downloadAditivo'])->name('admin.contratos.aditivos.download');
    
    Route::post('contratos/{contrato}/fiscalizacoes', [App\Http\Controllers\Admin\ContratoController::class, 'storeFiscalizacao'])->name('admin.contratos.fiscalizacoes.store');
    Route::get('contratos/{contrato}/fiscalizacoes/{fiscalizacao}/download', [App\Http\Controllers\Admin\ContratoController::class, 'downloadFiscalizacaoPdf'])->name('admin.contratos.fiscalizacoes.download');
    
    // Rotas administrativas para slides do hero section
    Route::resource('slides', App\Http\Controllers\Admin\SlideController::class, [
        'as' => 'admin'
    ]);
    Route::patch('slides/{slide}/toggle-status', [App\Http\Controllers\Admin\SlideController::class, 'toggleStatus'])->name('admin.slides.toggle-status');
    
    // Rotas administrativas para configurações do hero section
    Route::get('hero-config', [App\Http\Controllers\Admin\HeroConfigurationController::class, 'index'])->name('admin.hero-config.index');
    Route::get('hero-config/edit', [App\Http\Controllers\Admin\HeroConfigurationController::class, 'edit'])->name('admin.hero-config.edit');
    Route::put('hero-config', [App\Http\Controllers\Admin\HeroConfigurationController::class, 'update'])->name('admin.hero-config.update');
    
    // Rotas administrativas para biblioteca de mídia
    Route::resource('media', App\Http\Controllers\MediaController::class, [
        'as' => 'admin'
    ]);
    Route::get('media-select', [App\Http\Controllers\MediaController::class, 'select'])->name('admin.media.select');
    Route::get('media-api', [App\Http\Controllers\MediaController::class, 'api'])->name('admin.media.api');
    
    // Rotas administrativas para categorias de mídia
    Route::resource('media-categories', App\Http\Controllers\Admin\MediaCategoryController::class, [
        'as' => 'admin'
    ]);
    Route::get('media-categories-list', [App\Http\Controllers\Admin\MediaCategoryController::class, 'list'])->name('admin.media-categories.list');
    
    // Futuras rotas administrativas podem ser adicionadas aqui
    // Route::resource('users', UserController::class);
    // Route::resource('noticias', NoticiaController::class);
    
    // Rotas administrativas para Temas do Site (Sistema de Temas Dinâmicos)
    Route::resource('temas', \App\Http\Controllers\Admin\ThemeController::class, [
        'as' => 'admin',
        'parameters' => ['temas' => 'theme']
    ]);
    Route::post('temas/{theme}/activate', [\App\Http\Controllers\Admin\ThemeController::class, 'activate'])
        ->name('admin.temas.activate');
    Route::post('temas/{theme}/schedule', [\App\Http\Controllers\Admin\ThemeController::class, 'schedule'])
        ->name('admin.temas.schedule');
    Route::get('temas/{theme}/preview', [\App\Http\Controllers\Admin\ThemeController::class, 'preview'])
        ->name('admin.temas.preview');
    
    // Rotas administrativas para documentos legais (LGPD/GDPR)
    Route::resource('documentos-legais', App\Http\Controllers\Admin\LegalDocumentController::class, [
        'as' => 'admin',
        'parameters' => ['documentos-legais' => 'document']
    ]);
    Route::patch('documentos-legais/{document}/activate', [App\Http\Controllers\Admin\LegalDocumentController::class, 'activate'])
        ->name('admin.documentos-legais.activate');
    Route::patch('documentos-legais/{document}/deactivate', [App\Http\Controllers\Admin\LegalDocumentController::class, 'deactivate'])
        ->name('admin.documentos-legais.deactivate');
    Route::get('documentos-legais/{document}/consents', [App\Http\Controllers\Admin\LegalDocumentController::class, 'consents'])
        ->name('admin.documentos-legais.consents');
    Route::get('documentos-legais/{document}/create-version', [App\Http\Controllers\Admin\LegalDocumentController::class, 'createVersion'])
        ->name('admin.documentos-legais.create-version');
    Route::post('documentos-legais/{document}/store-version', [App\Http\Controllers\Admin\LegalDocumentController::class, 'storeVersion'])
        ->name('admin.documentos-legais.store-version');
    
    // Rotas administrativas para auditoria LGPD
    Route::prefix('auditoria')->name('admin.auditoria.')->group(function () {
        Route::get('/', [App\Http\Controllers\Admin\DataAccessLogController::class, 'index'])
            ->name('index');
        Route::get('/dashboard', [App\Http\Controllers\Admin\DataAccessLogController::class, 'dashboard'])
            ->name('dashboard');
        Route::get('/logs/{log}', [App\Http\Controllers\Admin\DataAccessLogController::class, 'show'])
            ->name('show');
        Route::get('/export', [App\Http\Controllers\Admin\DataAccessLogController::class, 'export'])
            ->name('export');
        Route::patch('/logs/{log}/mark-reviewed', [App\Http\Controllers\Admin\DataAccessLogController::class, 'markReviewed'])
            ->name('mark-reviewed');
        Route::get('/stats', [App\Http\Controllers\Admin\DataAccessLogController::class, 'getStats'])
            ->name('stats');
    });
});

// ========================================
// ROTAS DO SISTEMA DE LEIS
// ========================================

// Rotas públicas para visualização de leis
Route::prefix('leis')->name('leis.')->group(function () {
    Route::get('/', [LeisController::class, 'index'])->name('index');
    Route::get('/download/{id}', [LeisController::class, 'downloadPdf'])->name('download');
    Route::get('/{slug}', [LeisController::class, 'show'])->name('show');
});

// Rota AJAX para busca de leis (integração com motor de busca geral)
Route::get('/api/leis/buscar', [LeisController::class, 'buscarAjax'])->name('leis.buscar.ajax');

// Rotas administrativas para gestão de leis (protegidas por autenticação)
Route::middleware(['auth'])->prefix('admin/leis')->name('admin.leis.')->group(function () {
    Route::get('/', [LeisController::class, 'index'])->name('index');
    Route::get('/create', [LeisController::class, 'create'])->name('create');
    Route::post('/', [LeisController::class, 'store'])->name('store');
    Route::get('/{id}', [LeisController::class, 'adminShow'])->name('show');
    Route::get('/{id}/edit', [LeisController::class, 'edit'])->name('edit');
    Route::put('/{id}', [LeisController::class, 'update'])->name('update');
    Route::delete('/{id}', [LeisController::class, 'destroy'])->name('destroy');
});

// Rotas para servir arquivos CSS e JS
Route::get('/css/{file}', function ($file) {
    $path = public_path('css/' . $file);
    if (file_exists($path)) {
        return response()->file($path, [
            'Content-Type' => 'text/css'
        ]);
    }
    abort(404);
})->where('file', '.*\.css');

Route::get('/js/{file}', function ($file) {
    $path = public_path('js/' . $file);
    if (file_exists($path)) {
        return response()->file($path, [
            'Content-Type' => 'application/javascript'
        ]);
    }
    abort(404);
})->where('file', '.*\.js');

// Rota para servir arquivos de mídia
Route::get('/media/{filename}', [App\Http\Controllers\MediaController::class, 'serve'])
    ->name('media.serve')
    ->where('filename', '.*');



// Rota pública para download de PDF de fiscalização
Route::get('/contratos/{contrato}/fiscalizacoes/{fiscalizacao}/pdf', [App\Http\Controllers\Admin\ContratoController::class, 'downloadFiscalizacaoPdfPublico'])->name('contratos.fiscalizacoes.pdf.publico');

// Páginas institucionais dinâmicas
Route::get('/pagina/{slug}', [App\Http\Controllers\PaginaController::class, 'show'])->name('paginas.show');

// Páginas institucionais (rotas antigas mantidas para compatibilidade)
Route::get('/sobre/historia', [App\Http\Controllers\PaginaController::class, 'historia'])->name('paginas.historia');
Route::get('/sobre/estrutura', [App\Http\Controllers\PaginaController::class, 'estrutura'])->name('paginas.estrutura');
Route::get('/sobre/regimento', [App\Http\Controllers\PaginaController::class, 'regimento'])->name('paginas.regimento');
Route::get('/sobre/missao', [App\Http\Controllers\PaginaController::class, 'missao'])->name('paginas.missao');
Route::get('/contato', [App\Http\Controllers\PaginaController::class, 'contato'])->name('paginas.contato');



// SEO - Sitemap
Route::get('/sitemap.xml', [App\Http\Controllers\SitemapController::class, 'index'])->name('sitemap');



// Rotas específicas do Ouvidor (protegidas por middleware de ouvidor)
Route::middleware(['auth', 'ouvidor'])->prefix('ouvidor')->group(function () {
    // Dashboard do Ouvidor
    Route::get('/dashboard', [App\Http\Controllers\Ouvidor\DashboardController::class, 'index'])->name('ouvidor.dashboard');
    
    // Manifestações da Ouvidoria
    Route::get('/manifestacoes', [App\Http\Controllers\Ouvidor\ManifestacaoController::class, 'index'])->name('ouvidor.manifestacoes.index');
    Route::get('/manifestacoes/{manifestacao}', [App\Http\Controllers\Ouvidor\ManifestacaoController::class, 'show'])->name('ouvidor.manifestacoes.show');
    Route::patch('/manifestacoes/{manifestacao}/responder', [App\Http\Controllers\Ouvidor\ManifestacaoController::class, 'responder'])->name('ouvidor.manifestacoes.responder');
    Route::patch('/manifestacoes/{manifestacao}/status', [App\Http\Controllers\Ouvidor\ManifestacaoController::class, 'alterarStatus'])->name('ouvidor.manifestacoes.alterar-status');
    Route::patch('/manifestacoes/{manifestacao}/atribuir', [App\Http\Controllers\Ouvidor\ManifestacaoController::class, 'atribuir'])->name('ouvidor.manifestacoes.atribuir');
    Route::post('/manifestacoes/{manifestacao}/tramitacao', [App\Http\Controllers\Ouvidor\ManifestacaoController::class, 'adicionarTramitacao'])->name('ouvidor.manifestacoes.tramitacao');
    Route::post('/manifestacoes/{manifestacao}/arquivar', [App\Http\Controllers\Ouvidor\ManifestacaoController::class, 'arquivar'])->name('ouvidor.manifestacoes.arquivar');
    
    // Solicitações E-SIC (para ouvidores)
    Route::get('/esic', [App\Http\Controllers\Ouvidor\EsicController::class, 'index'])->name('ouvidor.esic.index');
    Route::get('/esic/{solicitacao}', [App\Http\Controllers\Ouvidor\EsicController::class, 'show'])->name('ouvidor.esic.show');
    Route::patch('/esic/{solicitacao}/responder', [App\Http\Controllers\Ouvidor\EsicController::class, 'responder'])->name('ouvidor.esic.responder');
    Route::patch('/esic/{solicitacao}/status', [App\Http\Controllers\Ouvidor\EsicController::class, 'alterarStatus'])->name('ouvidor.esic.alterar-status');
    Route::post('/esic/{solicitacao}/tramitacao', [App\Http\Controllers\Ouvidor\EsicController::class, 'adicionarTramitacao'])->name('ouvidor.esic.tramitacao');
    Route::post('/esic/{solicitacao}/arquivar', [App\Http\Controllers\Ouvidor\EsicController::class, 'arquivar'])->name('ouvidor.esic.arquivar');
    Route::patch('/esic/{solicitacao}/solicitar-finalizacao', [App\Http\Controllers\Ouvidor\EsicController::class, 'solicitarFinalizacao'])->name('ouvidor.esic.solicitar-finalizacao');
    
    // Rotas para sistema de mensagens do E-SIC (ouvidor)
    Route::post('/esic/{solicitacao}/mensagem', [App\Http\Controllers\Ouvidor\EsicController::class, 'enviarMensagem'])->name('ouvidor.esic.enviar-mensagem');
    Route::get('/esic/mensagem/{mensagem}/anexo', [App\Http\Controllers\Ouvidor\EsicController::class, 'downloadAnexoMensagem'])->name('ouvidor.esic.download-anexo-mensagem');
    
    // Relatórios (apenas para ouvidores com permissão)
    Route::middleware('can:visualizar-relatorios')->group(function () {
        Route::get('/relatorios', [App\Http\Controllers\Ouvidor\RelatorioController::class, 'index'])->name('ouvidor.relatorios.index');
        Route::get('/relatorios/manifestacoes', [App\Http\Controllers\Ouvidor\RelatorioController::class, 'manifestacoes'])->name('ouvidor.relatorios.manifestacoes');
        Route::get('/relatorios/esic', [App\Http\Controllers\Ouvidor\RelatorioController::class, 'esic'])->name('ouvidor.relatorios.esic');
        Route::get('/relatorios/performance', [App\Http\Controllers\Ouvidor\RelatorioController::class, 'performance'])->name('ouvidor.relatorios.performance');
        Route::get('/relatorios/exportar', [App\Http\Controllers\Ouvidor\RelatorioController::class, 'exportar'])->name('ouvidor.relatorios.exportar');
    });
    
    // Perfil e Configurações do Ouvidor
    Route::get('/perfil', [App\Http\Controllers\Ouvidor\PerfilController::class, 'edit'])->name('ouvidor.perfil.edit');
    Route::patch('/perfil', [App\Http\Controllers\Ouvidor\PerfilController::class, 'update'])->name('ouvidor.perfil.update');
    Route::get('/configuracoes', [App\Http\Controllers\Ouvidor\ConfiguracaoController::class, 'index'])->name('ouvidor.configuracoes');
    Route::patch('/configuracoes', [App\Http\Controllers\Ouvidor\ConfiguracaoController::class, 'update'])->name('ouvidor.configuracoes.update');
    
    // Notificações
    Route::get('/notificacoes', [App\Http\Controllers\Ouvidor\NotificacaoController::class, 'index'])->name('ouvidor.notificacoes.index');
    Route::patch('/notificacoes/{notificacao}/marcar-lida', [App\Http\Controllers\Ouvidor\NotificacaoController::class, 'marcarLida'])->name('ouvidor.notificacoes.marcar-lida');
    Route::patch('/notificacoes/marcar-todas-lidas', [App\Http\Controllers\Ouvidor\NotificacaoController::class, 'marcarTodasLidas'])->name('ouvidor.notificacoes.marcar-todas-lidas');
    
    // API Routes para dados dinâmicos do dashboard
    Route::prefix('api')->group(function () {
        Route::get('/stats', [App\Http\Controllers\Ouvidor\DashboardController::class, 'getStats'])->name('ouvidor.api.stats');
        Route::get('/performance-data', [App\Http\Controllers\Ouvidor\DashboardController::class, 'getPerformanceData'])->name('ouvidor.api.performance-data');
        Route::get('/status-data', [App\Http\Controllers\Ouvidor\DashboardController::class, 'getStatusData'])->name('ouvidor.api.status-data');
        Route::get('/tipo-data', [App\Http\Controllers\Ouvidor\DashboardController::class, 'getTipoData'])->name('ouvidor.api.tipo-data');
        Route::get('/notifications', [App\Http\Controllers\Ouvidor\DashboardController::class, 'getNotifications'])->name('ouvidor.api.notifications');
        Route::post('/notifications/{id}/read', [App\Http\Controllers\Ouvidor\DashboardController::class, 'markNotificationAsRead'])->name('ouvidor.api.notifications.read');
        Route::get('/manifestacoes/search', [App\Http\Controllers\Ouvidor\DashboardController::class, 'searchManifestacoes'])->name('ouvidor.api.manifestacoes.search');
    });
});

// Rotas públicas para documentos
Route::prefix('documentos')->group(function () {
    Route::get('/', [App\Http\Controllers\DocumentoController::class, 'index'])->name('documentos.index');
    Route::get('/{documento}', [App\Http\Controllers\DocumentoController::class, 'show'])->name('documentos.show');
    Route::get('/{documento}/download', [App\Http\Controllers\DocumentoController::class, 'download'])->name('documentos.download');
    Route::get('/{documento}/visualizar', [App\Http\Controllers\DocumentoController::class, 'visualizar'])->name('documentos.visualizar');
    Route::get('/api/search', [App\Http\Controllers\DocumentoController::class, 'api'])->name('documentos.api');
});

// Rotas de autenticação para cidadãos
// Rotas para cidadãos autenticados (apenas dashboard e logout específicos)
Route::middleware('cidadao.auth')->group(function () {
    Route::get('/cidadao/dashboard', [App\Http\Controllers\CidadaoAuthController::class, 'dashboard'])->name('cidadao.dashboard');
    Route::post('/cidadao/logout', [App\Http\Controllers\CidadaoAuthController::class, 'logout'])->name('cidadao.logout');
    Route::post('/cidadao/solicitar-verificacao', [App\Http\Controllers\CidadaoAuthController::class, 'solicitarVerificacao'])->name('cidadao.solicitar-verificacao');
    
    // Rotas para comitês de iniciativa popular
    Route::get('/cidadao/comites/criar', [App\Http\Controllers\CidadaoComiteController::class, 'create'])->name('cidadao.comites.create');
    Route::post('/cidadao/comites', [App\Http\Controllers\CidadaoComiteController::class, 'store'])->name('cidadao.comites.store');
    Route::get('/cidadao/comites/{comite}', [App\Http\Controllers\CidadaoComiteController::class, 'show'])->name('cidadao.comites.show');
    Route::get('/cidadao/comites/{comite}/editar', [App\Http\Controllers\CidadaoComiteController::class, 'edit'])->name('cidadao.comites.edit');
    Route::put('/cidadao/comites/{comite}', [App\Http\Controllers\CidadaoComiteController::class, 'update'])->name('cidadao.comites.update');
    Route::post('/cidadao/comites/{comite}/assinar', [App\Http\Controllers\CidadaoComiteController::class, 'assinar'])->name('cidadao.comites.assinar');
    Route::patch('/cidadao/comites/{comite}/resubmeter', [App\Http\Controllers\CidadaoComiteController::class, 'resubmeter'])->name('cidadao.comites.resubmeter');
});

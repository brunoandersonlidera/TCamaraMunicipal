<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Menu;
use Illuminate\Support\Facades\DB;

class MenusConsolidatedSeeder extends Seeder
{
    /**
     * Run the database seeds.
     * 
     * Este seeder consolida o estado atual dos menus do sistema,
     * incluindo o novo menu "Sala de Imprensa" e todos os itens existentes.
     */
    public function run(): void
    {
        // Desabilitar verificações de chave estrangeira
        DB::statement('SET FOREIGN_KEY_CHECKS=0;');
        
        // Limpar menus existentes
        Menu::truncate();
        
        // Reabilitar verificações de chave estrangeira
        DB::statement('SET FOREIGN_KEY_CHECKS=1;');

        // Criar todos os menus baseados no estado atual
        $this->createMenusFromCurrentState();
    }

    private function createMenusFromCurrentState()
    {
        // 1. Início (ID: 1)
        Menu::create([
            'id' => 1,
            'titulo' => 'Início',
            'slug' => 'inicio',
            'tipo' => 'link',
            'url' => '/',
            'icone' => 'fas fa-home',
            'posicao' => 'header',
            'ordem' => 1,
            'ativo' => true,
        ]);

        // 2. Sobre (ID: 2) - Dropdown
        Menu::create([
            'id' => 2,
            'titulo' => 'Sobre',
            'slug' => 'sobre',
            'tipo' => 'dropdown',
            'icone' => 'fas fa-info-circle',
            'posicao' => 'header',
            'ordem' => 2,
            'ativo' => true,
        ]);

        // 3. História (ID: 3) - Submenu do Sobre
        Menu::create([
            'id' => 3,
            'titulo' => 'História',
            'slug' => 'historia',
            'tipo' => 'link',
            'url' => '/sobre/historia',
            'icone' => 'fas fa-book',
            'posicao' => 'header',
            'parent_id' => 2,
            'ordem' => 1,
            'ativo' => true,
        ]);

        // 4. Estrutura (ID: 4) - Submenu do Sobre
        Menu::create([
            'id' => 4,
            'titulo' => 'Estrutura',
            'slug' => 'estrutura',
            'tipo' => 'link',
            'url' => '/sobre/estrutura',
            'icone' => 'fas fa-building',
            'posicao' => 'header',
            'parent_id' => 2,
            'ordem' => 2,
            'ativo' => true,
        ]);

        // 5. Regimento Interno (ID: 5) - Submenu do Sobre
        Menu::create([
            'id' => 5,
            'titulo' => 'Regimento Interno',
            'slug' => 'regimento-interno',
            'tipo' => 'link',
            'url' => '/sobre/regimento',
            'icone' => 'fas fa-gavel',
            'posicao' => 'header',
            'parent_id' => 2,
            'ordem' => 3,
            'ativo' => true,
        ]);

        // 6. Missão, Visão e Valores (ID: 6) - Submenu do Sobre
        Menu::create([
            'id' => 6,
            'titulo' => 'Missão, Visão e Valores',
            'slug' => 'missao-visao-valores',
            'tipo' => 'link',
            'url' => '/sobre/missao',
            'icone' => 'fas fa-bullseye',
            'posicao' => 'header',
            'parent_id' => 2,
            'ordem' => 4,
            'ativo' => true,
        ]);

        // 7. Legislativo (ID: 7) - Dropdown
        Menu::create([
            'id' => 7,
            'titulo' => 'Legislativo',
            'slug' => 'legislativo',
            'tipo' => 'dropdown',
            'icone' => 'fas fa-university',
            'posicao' => 'header',
            'ordem' => 3,
            'ativo' => true,
        ]);

        // 8. Vereadores (ID: 8) - Submenu do Legislativo
        Menu::create([
            'id' => 8,
            'titulo' => 'Vereadores',
            'slug' => 'vereadores',
            'tipo' => 'link',
            'rota' => 'vereadores.index',
            'icone' => 'fas fa-users',
            'posicao' => 'header',
            'parent_id' => 7,
            'ordem' => 1,
            'ativo' => true,
        ]);

        // 9. Projetos de Lei (ID: 9) - Submenu do Legislativo
        Menu::create([
            'id' => 9,
            'titulo' => 'Projetos de Lei',
            'slug' => 'projetos-lei',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-file-alt',
            'posicao' => 'header',
            'parent_id' => 7,
            'ordem' => 2,
            'ativo' => true,
        ]);

        // 10. Sessões (ID: 10) - Submenu do Legislativo
        Menu::create([
            'id' => 10,
            'titulo' => 'Sessões',
            'slug' => 'sessoes',
            'tipo' => 'link',
            'rota' => 'sessoes.index',
            'icone' => 'fas fa-calendar-alt',
            'posicao' => 'header',
            'parent_id' => 7,
            'ordem' => 3,
            'ativo' => true,
        ]);

        // 11. Transparência (ID: 11) - Dropdown
        Menu::create([
            'id' => 11,
            'titulo' => 'Transparência',
            'slug' => 'transparencia',
            'tipo' => 'dropdown',
            'icone' => 'fas fa-eye',
            'posicao' => 'header',
            'ordem' => 4,
            'ativo' => true,
        ]);

        // 12. Portal da Transparência (ID: 12) - Submenu da Transparência
        Menu::create([
            'id' => 12,
            'titulo' => 'Portal da Transparência',
            'slug' => 'portal-transparencia',
            'tipo' => 'link',
            'url' => '/transparencia/portal',
            'icone' => 'fas fa-globe',
            'posicao' => 'header',
            'parent_id' => 11,
            'ordem' => 1,
            'ativo' => true,
        ]);

        // 13. Receitas e Despesas (ID: 13) - Submenu da Transparência
        Menu::create([
            'id' => 13,
            'titulo' => 'Receitas e Despesas',
            'slug' => 'receitas-despesas',
            'tipo' => 'link',
            'url' => '/transparencia/financeiro',
            'icone' => 'fas fa-dollar-sign',
            'posicao' => 'header',
            'parent_id' => 11,
            'ordem' => 2,
            'ativo' => true,
        ]);

        // 14. Licitações (ID: 14) - Submenu da Transparência
        Menu::create([
            'id' => 14,
            'titulo' => 'Licitações',
            'slug' => 'licitacoes',
            'tipo' => 'link',
            'url' => '/transparencia/licitacoes',
            'icone' => 'fas fa-file-contract',
            'posicao' => 'header',
            'parent_id' => 11,
            'ordem' => 3,
            'ativo' => true,
        ]);

        // 15. Contratos (ID: 15) - Submenu da Transparência
        Menu::create([
            'id' => 15,
            'titulo' => 'Contratos',
            'slug' => 'contratos',
            'tipo' => 'link',
            'url' => '/transparencia/contratos',
            'icone' => 'fas fa-handshake',
            'posicao' => 'header',
            'parent_id' => 11,
            'ordem' => 4,
            'ativo' => true,
        ]);

        // 16. Ouvidoria (ID: 16) - Submenu da Transparência
        Menu::create([
            'id' => 16,
            'titulo' => 'Ouvidoria',
            'slug' => 'ouvidoria',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-comments',
            'posicao' => 'header',
            'parent_id' => 11,
            'ordem' => 5,
            'ativo' => true,
        ]);

        // 17. Contato (ID: 17)
        Menu::create([
            'id' => 17,
            'titulo' => 'Contato',
            'slug' => 'contato',
            'tipo' => 'link',
            'url' => '/contato',
            'icone' => 'fas fa-envelope',
            'posicao' => 'header',
            'ordem' => 5,
            'ativo' => true,
        ]);

        // 18. Entrar (ID: 18) - Inativo
        Menu::create([
            'id' => 18,
            'titulo' => 'Entrar',
            'slug' => 'entrar',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-sign-in-alt',
            'posicao' => 'header',
            'ordem' => 6,
            'ativo' => false,
        ]);

        // 19. Cadastrar (ID: 19) - Inativo
        Menu::create([
            'id' => 19,
            'titulo' => 'Cadastrar',
            'slug' => 'cadastrar',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-user-plus',
            'posicao' => 'header',
            'ordem' => 7,
            'ativo' => false,
        ]);

        // 20. Vereadores (ID: 20) - Menu duplicado
        Menu::create([
            'id' => 20,
            'titulo' => 'Vereadores',
            'slug' => 'vereadores-dup',
            'tipo' => 'link',
            'rota' => 'vereadores.index',
            'icone' => 'fas fa-users',
            'posicao' => 'header',
            'ordem' => 1,
            'ativo' => true,
        ]);

        // 21. Projetos de Lei (ID: 21) - Menu duplicado
        Menu::create([
            'id' => 21,
            'titulo' => 'Projetos de Lei',
            'slug' => 'projetos-lei-dup',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-file-alt',
            'posicao' => 'header',
            'ordem' => 2,
            'ativo' => true,
        ]);

        // 22. Sessões (ID: 22) - Menu duplicado
        Menu::create([
            'id' => 22,
            'titulo' => 'Sessões',
            'slug' => 'sessoes-dup',
            'tipo' => 'link',
            'rota' => 'sessoes.index',
            'icone' => 'fas fa-calendar-alt',
            'posicao' => 'header',
            'ordem' => 3,
            'ativo' => true,
        ]);

        // 23. Atas (ID: 23)
        Menu::create([
            'id' => 23,
            'titulo' => 'Atas',
            'slug' => 'atas',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-file-text',
            'posicao' => 'header',
            'ordem' => 4,
            'ativo' => true,
        ]);

        // NOVO: 33. Sala de Imprensa (ID: 33) - Dropdown
        Menu::create([
            'id' => 33,
            'titulo' => 'Sala de Imprensa',
            'slug' => 'sala-imprensa',
            'tipo' => 'dropdown',
            'icone' => 'fas fa-newspaper',
            'posicao' => 'header',
            'ordem' => 6,
            'ativo' => true,
        ]);

        // NOVO: 34. Notícias (ID: 34) - Submenu da Sala de Imprensa
        Menu::create([
            'id' => 34,
            'titulo' => 'Notícias',
            'slug' => 'noticias',
            'tipo' => 'link',
            'rota' => 'noticias.index',
            'icone' => 'fas fa-newspaper',
            'posicao' => 'header',
            'parent_id' => 33,
            'ordem' => 1,
            'ativo' => true,
        ]);

        // NOVO: 35. Comunicados (ID: 35) - Submenu da Sala de Imprensa
        Menu::create([
            'id' => 35,
            'titulo' => 'Comunicados',
            'slug' => 'comunicados',
            'tipo' => 'link',
            'url' => '/sala-imprensa/comunicados',
            'icone' => 'fas fa-bullhorn',
            'posicao' => 'header',
            'parent_id' => 33,
            'ordem' => 2,
            'ativo' => true,
        ]);

        // NOVO: 36. Releases (ID: 36) - Submenu da Sala de Imprensa
        Menu::create([
            'id' => 36,
            'titulo' => 'Releases',
            'slug' => 'releases',
            'tipo' => 'link',
            'url' => '/sala-imprensa/releases',
            'icone' => 'fas fa-file-alt',
            'posicao' => 'header',
            'parent_id' => 33,
            'ordem' => 3,
            'ativo' => true,
        ]);

        // NOVO: 37. Galeria de Fotos (ID: 37) - Submenu da Sala de Imprensa
        Menu::create([
            'id' => 37,
            'titulo' => 'Galeria de Fotos',
            'slug' => 'galeria-fotos',
            'tipo' => 'link',
            'url' => '/sala-imprensa/galeria',
            'icone' => 'fas fa-images',
            'posicao' => 'header',
            'parent_id' => 33,
            'ordem' => 4,
            'ativo' => true,
        ]);

        // NOVO: 38. Vídeos (ID: 38) - Submenu da Sala de Imprensa
        Menu::create([
            'id' => 38,
            'titulo' => 'Vídeos',
            'slug' => 'videos',
            'tipo' => 'link',
            'url' => '/sala-imprensa/videos',
            'icone' => 'fas fa-video',
            'posicao' => 'header',
            'parent_id' => 33,
            'ordem' => 5,
            'ativo' => true,
        ]);

        // NOVO: 39. Agenda de Eventos (ID: 39) - Submenu da Sala de Imprensa
        Menu::create([
            'id' => 39,
            'titulo' => 'Agenda de Eventos',
            'slug' => 'agenda-eventos',
            'tipo' => 'link',
            'rota' => 'eventos.index',
            'icone' => 'fas fa-calendar-check',
            'posicao' => 'header',
            'parent_id' => 33,
            'ordem' => 6,
            'ativo' => true,
        ]);

        // Menus do Footer (mantendo os existentes)
        
        // 24. Portal da Transparência (ID: 24) - Footer
        Menu::create([
            'id' => 24,
            'titulo' => 'Portal da Transparência',
            'slug' => 'footer-portal-transparencia',
            'tipo' => 'link',
            'url' => '#',
            'posicao' => 'footer',
            'ordem' => 11,
            'ativo' => true,
        ]);

        // 25. e-SIC (ID: 25) - Footer
        Menu::create([
            'id' => 25,
            'titulo' => 'e-SIC',
            'slug' => 'footer-esic',
            'tipo' => 'link',
            'url' => '#',
            'posicao' => 'footer',
            'ordem' => 12,
            'ativo' => true,
        ]);

        // 26. Lei de Acesso (ID: 26) - Footer
        Menu::create([
            'id' => 26,
            'titulo' => 'Lei de Acesso',
            'slug' => 'footer-lei-acesso',
            'tipo' => 'link',
            'url' => '#',
            'posicao' => 'footer',
            'ordem' => 13,
            'ativo' => true,
        ]);

        // 27. Ouvidoria (ID: 27) - Footer
        Menu::create([
            'id' => 27,
            'titulo' => 'Ouvidoria',
            'slug' => 'footer-ouvidoria',
            'tipo' => 'link',
            'url' => '#',
            'posicao' => 'footer',
            'ordem' => 14,
            'ativo' => true,
        ]);

        // 28. LGPD (ID: 28) - Footer
        Menu::create([
            'id' => 28,
            'titulo' => 'LGPD',
            'slug' => 'footer-lgpd',
            'tipo' => 'link',
            'rota' => 'lgpd.index',
            'icone' => 'fas fa-shield-alt',
            'posicao' => 'footer',
            'ordem' => 15,
            'ativo' => true,
        ]);

        // 29. Política de Privacidade (ID: 29) - Footer
        Menu::create([
            'id' => 29,
            'titulo' => 'Política de Privacidade',
            'slug' => 'footer-politica-privacidade',
            'tipo' => 'link',
            'rota' => 'politica-privacidade',
            'icone' => 'fas fa-user-shield',
            'posicao' => 'footer',
            'ordem' => 16,
            'ativo' => true,
        ]);

        // 30. Termos de Uso (ID: 30) - Footer
        Menu::create([
            'id' => 30,
            'titulo' => 'Termos de Uso',
            'slug' => 'footer-termos-uso',
            'tipo' => 'link',
            'rota' => 'termos-uso',
            'icone' => 'fas fa-file-contract',
            'posicao' => 'footer',
            'ordem' => 17,
            'ativo' => true,
        ]);

        // 31. Leis (ID: 31) - Submenu do Legislativo
        Menu::create([
            'id' => 31,
            'titulo' => 'Leis',
            'slug' => 'leis',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-balance-scale',
            'posicao' => 'header',
            'parent_id' => 7,
            'ordem' => 4,
            'ativo' => true,
        ]);

        // 32. LGPD (ID: 32) - Submenu do Legislativo
        Menu::create([
            'id' => 32,
            'titulo' => 'LGPD',
            'slug' => 'lgpd-legislativo',
            'tipo' => 'link',
            'url' => '#',
            'icone' => 'fas fa-shield-alt',
            'posicao' => 'header',
            'parent_id' => 7,
            'ordem' => 5,
            'ativo' => true,
        ]);
    }
}

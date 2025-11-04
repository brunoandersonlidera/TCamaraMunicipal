<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Menu;

class LgpdMenuSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Adicionar menus de LGPD ao grupo "Transparência" no footer
        
        Menu::create([
            'titulo' => 'LGPD',
            'slug' => 'footer-lgpd',
            'tipo' => 'link',
            'rota' => 'lgpd.index',
            'posicao' => 'footer',
            'ordem' => 15,
            'ativo' => true,
            'icone' => 'fas fa-shield-alt',
            'configuracoes' => json_encode(['grupo_footer' => 'Transparência']),
        ]);

        Menu::create([
            'titulo' => 'Política de Privacidade',
            'slug' => 'footer-politica-privacidade',
            'tipo' => 'link',
            'rota' => 'politica-privacidade',
            'posicao' => 'footer',
            'ordem' => 16,
            'ativo' => true,
            'icone' => 'fas fa-user-shield',
            'configuracoes' => json_encode(['grupo_footer' => 'Transparência']),
        ]);

        Menu::create([
            'titulo' => 'Termos de Uso',
            'slug' => 'footer-termos-uso',
            'tipo' => 'link',
            'rota' => 'termos-uso',
            'posicao' => 'footer',
            'ordem' => 17,
            'ativo' => true,
            'icone' => 'fas fa-file-contract',
            'configuracoes' => json_encode(['grupo_footer' => 'Transparência']),
        ]);
    }
}
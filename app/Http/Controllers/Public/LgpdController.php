<?php

namespace App\Http\Controllers\Public;

use App\Http\Controllers\Controller;
use App\Models\LegalDocument;
use Illuminate\Http\Request;

class LgpdController extends Controller
{
    /**
     * Exibe a página principal de LGPD
     */
    public function index()
    {
        return view('public.lgpd.index', [
            'title' => 'LGPD - Lei Geral de Proteção de Dados',
            'meta_description' => 'Informações sobre a Lei Geral de Proteção de Dados (LGPD) na Câmara Municipal. Conheça seus direitos e como protegemos seus dados pessoais.'
        ]);
    }

    /**
     * Exibe a política de privacidade
     */
    public function politicaPrivacidade()
    {
        // Buscar o documento legal ativo do tipo 'privacy'
        $privacyDocument = LegalDocument::active()
            ->byType(LegalDocument::TYPE_PRIVACY)
            ->first();

        return view('public.lgpd.politica-privacidade', [
            'title' => 'Política de Privacidade - Câmara Municipal',
            'meta_description' => 'Política de Privacidade da Câmara Municipal. Saiba como coletamos, utilizamos e protegemos seus dados pessoais em conformidade com a LGPD.',
            'document' => $privacyDocument
        ]);
    }

    /**
     * Exibe os termos de uso
     */
    public function termosUso()
    {
        // Buscar o documento legal ativo do tipo 'terms'
        $termsDocument = LegalDocument::active()
            ->byType(LegalDocument::TYPE_TERMS)
            ->first();

        return view('public.lgpd.termos-uso', [
            'title' => 'Termos de Uso - Câmara Municipal',
            'meta_description' => 'Termos de Uso do portal da Câmara Municipal. Conheça as condições de uso dos nossos serviços digitais e suas responsabilidades como usuário.',
            'document' => $termsDocument
        ]);
    }
}
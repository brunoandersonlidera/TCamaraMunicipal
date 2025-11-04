<?php

namespace App\Http\Controllers;

use App\Models\LegalDocument;
use App\Models\UserConsent;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LegalController extends Controller
{
    /**
     * Exibir termos de uso
     */
    public function terms()
    {
        $document = LegalDocument::getCurrentDocument(LegalDocument::TYPE_TERMS);
        
        if (!$document) {
            abort(404, 'Termos de uso não encontrados');
        }

        return view('legal.terms', compact('document'));
    }

    /**
     * Exibir política de privacidade
     */
    public function privacy()
    {
        $document = LegalDocument::getCurrentDocument(LegalDocument::TYPE_PRIVACY);
        
        if (!$document) {
            abort(404, 'Política de privacidade não encontrada');
        }

        return view('legal.privacy', compact('document'));
    }

    /**
     * Exibir política de cookies
     */
    public function cookies()
    {
        $document = LegalDocument::getCurrentDocument(LegalDocument::TYPE_COOKIES);
        
        if (!$document) {
            abort(404, 'Política de cookies não encontrada');
        }

        return view('legal.cookies', compact('document'));
    }

    /**
     * Registrar consentimento do usuário
     */
    public function consent(Request $request)
    {
        $request->validate([
            'document_type' => 'required|in:' . implode(',', array_keys(LegalDocument::getTypes())),
            'accept' => 'required|boolean'
        ]);

        if (!Auth::check()) {
            return response()->json(['error' => 'Usuário não autenticado'], 401);
        }

        $document = LegalDocument::getCurrentDocument($request->document_type);
        
        if (!$document) {
            return response()->json(['error' => 'Documento não encontrado'], 404);
        }

        if ($request->accept) {
            // Verificar se já existe consentimento ativo
            $existingConsent = UserConsent::where('user_id', Auth::id())
                ->where('document_id', $document->id)
                ->active()
                ->first();

            if (!$existingConsent) {
                UserConsent::recordConsent(
                    Auth::id(),
                    $document->id,
                    $request->ip(),
                    $request->userAgent(),
                    [
                        'page_url' => $request->header('referer'),
                        'timestamp' => now()->toISOString()
                    ]
                );
            }

            return response()->json(['success' => true, 'message' => 'Consentimento registrado']);
        } else {
            // Revogar consentimento existente se houver
            $existingConsent = UserConsent::where('user_id', Auth::id())
                ->where('document_id', $document->id)
                ->active()
                ->first();

            if ($existingConsent) {
                $existingConsent->revoke();
            }

            return response()->json(['success' => true, 'message' => 'Consentimento revogado']);
        }
    }

    /**
     * Verificar status de consentimentos do usuário
     */
    public function consentStatus()
    {
        if (!Auth::check()) {
            return response()->json(['error' => 'Usuário não autenticado'], 401);
        }

        $consents = UserConsent::getUserConsents(Auth::id());

        return response()->json($consents);
    }

    /**
     * Revogar todos os consentimentos do usuário
     */
    public function revokeAllConsents(Request $request)
    {
        if (!Auth::check()) {
            return response()->json(['error' => 'Usuário não autenticado'], 401);
        }

        UserConsent::where('user_id', Auth::id())
            ->active()
            ->update(['revoked_at' => now()]);

        return response()->json(['success' => true, 'message' => 'Todos os consentimentos foram revogados']);
    }

    /**
     * Página de gerenciamento de privacidade do usuário
     */
    public function privacySettings()
    {
        if (!Auth::check()) {
            return redirect()->route('login');
        }

        $consents = UserConsent::getUserConsents(Auth::id());
        
        return view('legal.privacy-settings', compact('consents'));
    }

    /**
     * Exportar dados pessoais do usuário (LGPD)
     */
    public function exportData(Request $request)
    {
        if (!Auth::check()) {
            return response()->json(['error' => 'Usuário não autenticado'], 401);
        }

        $user = Auth::user();
        
        // Coletar dados do usuário
        $userData = [
            'informacoes_pessoais' => [
                'nome' => $user->name,
                'email' => $user->email,
                'cpf' => $user->cpf ?? null,
                'telefone' => $user->telefone ?? null,
                'data_nascimento' => $user->data_nascimento ?? null,
                'endereco' => $user->endereco ?? null,
                'rg' => $user->rg ?? null,
                'sexo' => $user->sexo ?? null,
                'estado_civil' => $user->estado_civil ?? null,
                'profissao' => $user->profissao ?? null,
                'created_at' => $user->created_at,
                'updated_at' => $user->updated_at
            ],
            'consentimentos' => UserConsent::where('user_id', $user->id)
                ->with('document')
                ->get()
                ->map(function ($consent) {
                    return [
                        'documento' => $consent->document->title,
                        'tipo' => $consent->document->type_name,
                        'versao' => $consent->document->version,
                        'consentimento_em' => $consent->consented_at,
                        'revogado_em' => $consent->revoked_at,
                        'ip_address' => $consent->ip_address,
                        'dados_adicionais' => $consent->consent_data
                    ];
                }),
            'exportado_em' => now()->toISOString(),
            'formato' => 'JSON'
        ];

        $filename = 'dados_pessoais_' . $user->id . '_' . now()->format('Y-m-d_H-i-s') . '.json';

        return response()->json($userData)
            ->header('Content-Disposition', 'attachment; filename="' . $filename . '"')
            ->header('Content-Type', 'application/json');
    }

    /**
     * Solicitar exclusão de dados (LGPD)
     */
    public function requestDataDeletion(Request $request)
    {
        if (!Auth::check()) {
            return response()->json(['error' => 'Usuário não autenticado'], 401);
        }

        $request->validate([
            'reason' => 'required|string|max:500'
        ]);

        // Aqui você implementaria a lógica para processar a solicitação de exclusão
        // Por exemplo, criar um ticket, enviar email para admin, etc.
        
        return response()->json([
            'success' => true, 
            'message' => 'Solicitação de exclusão de dados registrada. Entraremos em contato em até 30 dias.'
        ]);
    }
}

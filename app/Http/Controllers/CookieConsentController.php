<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\DataAccessLog;
use Illuminate\Support\Facades\Log;

class CookieConsentController extends Controller
{
    /**
     * Log cookie consent for LGPD compliance
     */
    public function logConsent(Request $request)
    {
        try {
            $request->validate([
                'consent_type' => 'required|string|in:all,essential,custom',
                'timestamp' => 'required|date',
                'user_agent' => 'nullable|string'
            ]);

            // Create audit log entry
            DataAccessLog::create([
                'user_id' => auth()->id(),
                'action' => 'cookie_consent',
                'resource_type' => 'cookie_preferences',
                'resource_id' => null,
                'ip_address' => $request->ip(),
                'user_agent' => $request->input('user_agent', $request->userAgent()),
                'details' => json_encode([
                    'consent_type' => $request->input('consent_type'),
                    'timestamp' => $request->input('timestamp'),
                    'session_id' => session()->getId(),
                    'referer' => $request->header('referer')
                ]),
                'created_at' => now()
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Consentimento registrado com sucesso'
            ]);

        } catch (\Exception $e) {
            Log::error('Erro ao registrar consentimento de cookies: ' . $e->getMessage());
            
            return response()->json([
                'success' => false,
                'message' => 'Erro interno do servidor'
            ], 500);
        }
    }
}
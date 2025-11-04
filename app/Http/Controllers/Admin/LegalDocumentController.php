<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\LegalDocument;
use App\Models\UserConsent;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class LegalDocumentController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth');
        $this->middleware('admin'); // Assumindo que existe middleware de admin
    }

    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        $query = LegalDocument::with('creator');

        if ($request->filled('type')) {
            $query->where('type', $request->type);
        }

        if ($request->filled('status')) {
            if ($request->status === 'active') {
                $query->where('is_active', true);
            } elseif ($request->status === 'inactive') {
                $query->where('is_active', false);
            }
        }

        $documents = $query->orderBy('type')
            ->orderBy('effective_date', 'desc')
            ->paginate(15);

        $types = LegalDocument::getTypes();

        return view('admin.documentos-legais.index', compact('documents', 'types'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $types = LegalDocument::getTypes();
        return view('admin.documentos-legais.create', compact('types'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'type' => 'required|in:' . implode(',', array_keys(LegalDocument::getTypes())),
            'title' => 'required|string|max:255',
            'content' => 'required|string',
            'summary' => 'nullable|string|max:500',
            'effective_date' => 'required|date|after_or_equal:today',
            'is_active' => 'boolean'
        ]);

        DB::transaction(function () use ($request) {
            $document = new LegalDocument();
            $document->type = $request->type;
            $document->title = $request->title;
            $document->content = $request->content;
            $document->summary = $request->summary;
            $document->effective_date = $request->effective_date;
            $document->created_by = Auth::id();
            $document->is_active = $request->boolean('is_active', false);
            
            // Gerar próxima versão
            $document->version = $document->getNextVersion();
            
            $document->save();

            // Se marcado como ativo, desativar outros do mesmo tipo
            if ($document->is_active) {
                $document->activate();
            }
        });

        return redirect()->route('admin.documentos-legais.index')
            ->with('success', 'Documento legal criado com sucesso!');
    }

    /**
     * Display the specified resource.
     */
    public function show(LegalDocument $document)
    {
        $document->load('creator');
        
        // Estatísticas de consentimento
        $consentStats = UserConsent::where('document_id', $document->id)
            ->selectRaw('
                COUNT(*) as total_consents,
                COUNT(CASE WHEN revoked_at IS NULL THEN 1 END) as active_consents,
                COUNT(CASE WHEN revoked_at IS NOT NULL THEN 1 END) as revoked_consents
            ')
            ->first();

        return view('admin.documentos-legais.show', compact('document', 'consentStats'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(LegalDocument $document)
    {
        $types = LegalDocument::getTypes();
        return view('admin.documentos-legais.edit', compact('document', 'types'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, LegalDocument $document)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'content' => 'required|string',
            'summary' => 'nullable|string|max:500',
            'effective_date' => 'required|date',
            'is_active' => 'boolean'
        ]);

        DB::transaction(function () use ($request, $document) {
            $document->update([
                'title' => $request->title,
                'content' => $request->content,
                'summary' => $request->summary,
                'effective_date' => $request->effective_date,
                'is_active' => $request->boolean('is_active', false)
            ]);

            // Se marcado como ativo, desativar outros do mesmo tipo
            if ($document->is_active) {
                $document->activate();
            }
        });

        return redirect()->route('admin.documentos-legais.index')
            ->with('success', 'Documento legal atualizado com sucesso!');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(LegalDocument $document)
    {
        // Verificar se há consentimentos associados
        $hasConsents = UserConsent::where('document_id', $document->id)->exists();
        
        if ($hasConsents) {
            return redirect()->route('admin.documentos-legais.index')
                ->with('error', 'Não é possível excluir um documento que possui consentimentos associados.');
        }

        $document->delete();

        return redirect()->route('admin.documentos-legais.index')
            ->with('success', 'Documento legal excluído com sucesso!');
    }

    /**
     * Ativar um documento específico
     */
    public function activate(LegalDocument $document)
    {
        $document->activate();

        return redirect()->route('admin.documentos-legais.index')
            ->with('success', 'Documento ativado com sucesso!');
    }

    /**
     * Desativar um documento específico
     */
    public function deactivate(LegalDocument $document)
    {
        $document->update(['is_active' => false]);

        return redirect()->route('admin.documentos-legais.index')
            ->with('success', 'Documento desativado com sucesso!');
    }

    /**
     * Visualizar histórico de consentimentos
     */
    public function consents(LegalDocument $document)
    {
        $consents = UserConsent::where('document_id', $document->id)
            ->with('user')
            ->orderBy('consented_at', 'desc')
            ->paginate(20);

        return view('admin.documentos-legais.consents', compact('document', 'consents'));
    }

    /**
     * Criar nova versão de um documento
     */
    public function createVersion(LegalDocument $document)
    {
        $types = LegalDocument::getTypes();
        return view('admin.documentos-legais.create-version', compact('document', 'types'));
    }

    /**
     * Armazenar nova versão de um documento
     */
    public function storeVersion(Request $request, LegalDocument $document)
    {
        $request->validate([
            'title' => 'nullable|string|max:255',
            'content' => 'nullable|string',
            'summary' => 'nullable|string|max:500',
            'effective_date' => 'nullable|date',
            'version_notes' => 'nullable|string|max:1000',
        ]);

        // Verificar se o documento foi carregado corretamente
        if (!$document || !$document->exists || empty($document->type)) {
            return redirect()->route('admin.documentos-legais.index')
                ->with('error', 'Documento não encontrado ou inválido.');
        }

        // Desativar a versão atual
        LegalDocument::where('type', $document->type)
            ->where('is_active', true)
            ->update(['is_active' => false]);

        // Criar nova versão
        $newDocument = LegalDocument::create([
            'type' => $document->type,
            'title' => $request->title ?: $document->title,
            'content' => $request->content ?: $document->content,
            'summary' => $request->summary ?: $document->summary,
            'version' => $document->getNextVersion(),
            'effective_date' => $request->effective_date ?: now()->addDay(),
            'created_by' => auth()->id(),
            'is_active' => true,
        ]);

        return redirect()->route('admin.documentos-legais.index')
            ->with('success', 'Nova versão criada com sucesso!');
    }
}

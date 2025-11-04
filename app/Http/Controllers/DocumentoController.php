<?php

namespace App\Http\Controllers;

use App\Models\Documento;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Response;

class DocumentoController extends Controller
{
    /**
     * Exibe a listagem pública de documentos
     */
    public function index(Request $request)
    {
        $query = Documento::where('publico', true)
                          ->where('status', 'publicado')
                          ->orderBy('data_documento', 'desc');

        // Filtro por categoria
        if ($request->filled('categoria')) {
            $query->where('categoria', $request->categoria);
        }

        // Filtro por ano
        if ($request->filled('ano')) {
            $query->whereYear('data_documento', $request->ano);
        }

        // Filtro por busca
        if ($request->filled('busca')) {
            $busca = $request->busca;
            $query->where(function($q) use ($busca) {
                $q->where('titulo', 'LIKE', "%{$busca}%")
                  ->orWhere('descricao', 'LIKE', "%{$busca}%")
                  ->orWhere('numero_documento', 'LIKE', "%{$busca}%");
            });
        }

        $documentos = $query->paginate(12);

        // Obter categorias disponíveis para o filtro
        $categorias = Documento::where('publico', true)
                               ->where('status', 'publicado')
                               ->distinct()
                               ->pluck('categoria')
                               ->sort();

        // Obter anos disponíveis para o filtro
        $anos = Documento::where('publico', true)
                         ->where('status', 'publicado')
                         ->selectRaw('YEAR(data_documento) as ano')
                         ->distinct()
                         ->orderBy('ano', 'desc')
                         ->pluck('ano');

        return view('public.documentos.index', compact('documentos', 'categorias', 'anos'));
    }

    /**
     * Exibe um documento específico
     */
    public function show(Documento $documento)
    {
        // Verificar se o documento é público e publicado
        if (!$documento->publico || $documento->status !== 'publicado') {
            abort(404);
        }

        // Incrementar visualizações
        $documento->incrementarVisualizacoes();

        // Documentos relacionados (mesma categoria)
        $relacionados = Documento::where('publico', true)
                                ->where('status', 'publicado')
                                ->where('categoria', $documento->categoria)
                                ->where('id', '!=', $documento->id)
                                ->orderBy('data_documento', 'desc')
                                ->limit(5)
                                ->get();

        return view('public.documentos.show', compact('documento', 'relacionados'));
    }

    /**
     * Download do arquivo do documento
     */
    public function download(Documento $documento)
    {
        // Verificar se o documento é público e publicado
        if (!$documento->publico || $documento->status !== 'publicado') {
            abort(404);
        }

        if (!$documento->temArquivo()) {
            abort(404, 'Arquivo não encontrado');
        }

        $filePath = Storage::disk('public')->path($documento->arquivo_path);

        if (!file_exists($filePath)) {
            abort(404, 'Arquivo não encontrado no servidor');
        }

        // Incrementar downloads
        $documento->incrementarDownloads();

        return Response::download($filePath, $documento->arquivo_nome_original, [
            'Content-Type' => $documento->arquivo_mime_type,
        ]);
    }

    /**
     * Visualizar documento (para PDFs)
     */
    public function visualizar(Documento $documento)
    {
        // Verificar se o documento é público e publicado
        if (!$documento->publico || $documento->status !== 'publicado') {
            abort(404);
        }

        if (!$documento->temArquivo()) {
            abort(404, 'Arquivo não encontrado');
        }

        $filePath = Storage::disk('public')->path($documento->arquivo_path);

        if (!file_exists($filePath)) {
            abort(404, 'Arquivo não encontrado no servidor');
        }

        // Incrementar visualizações
        $documento->incrementarVisualizacoes();

        return Response::file($filePath, [
            'Content-Type' => $documento->arquivo_mime_type,
            'Content-Disposition' => 'inline; filename="' . $documento->arquivo_nome_original . '"'
        ]);
    }

    /**
     * API para busca de documentos (AJAX)
     */
    public function api(Request $request)
    {
        $query = Documento::where('publico', true)
                          ->where('status', 'publicado');

        if ($request->filled('categoria')) {
            $query->where('categoria', $request->categoria);
        }

        if ($request->filled('ano')) {
            $query->whereYear('data_documento', $request->ano);
        }

        if ($request->filled('busca')) {
            $busca = $request->busca;
            $query->where(function($q) use ($busca) {
                $q->where('titulo', 'LIKE', "%{$busca}%")
                  ->orWhere('descricao', 'LIKE', "%{$busca}%")
                  ->orWhere('numero_documento', 'LIKE', "%{$busca}%");
            });
        }

        $documentos = $query->orderBy('data_documento', 'desc')
                           ->paginate(12);

        return response()->json([
            'data' => $documentos->items(),
            'pagination' => [
                'current_page' => $documentos->currentPage(),
                'last_page' => $documentos->lastPage(),
                'per_page' => $documentos->perPage(),
                'total' => $documentos->total(),
            ]
        ]);
    }
}
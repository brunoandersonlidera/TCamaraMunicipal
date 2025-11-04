@extends('layouts.admin')

@section('title', 'Nova Versão - ' . $document->title)

@section('content')
<div class="container-fluid">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-code-branch mr-2"></i>
                        Criar Nova Versão - {{ $document->title }}
                    </h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.documentos-legais.show', $document) }}" class="btn btn-info btn-sm">
                            <i class="fas fa-eye mr-1"></i>
                            Visualizar Original
                        </a>
                        <a href="{{ route('admin.documentos-legais.index') }}" class="btn btn-secondary btn-sm">
                            <i class="fas fa-arrow-left mr-1"></i>
                            Voltar
                        </a>
                    </div>
                </div>

                <form action="{{ route('admin.documentos-legais.store-version', $document) }}" method="POST">
                    @csrf
                    
                    <div class="card-body">
                        <!-- Informações da versão base -->
                        <div class="alert alert-info">
                            <h5><i class="fas fa-info-circle mr-2"></i>Versão Base</h5>
                            <div class="row">
                                <div class="col-md-3">
                                    <strong>Tipo:</strong> {{ $document->type_name }}
                                </div>
                                <div class="col-md-3">
                                    <strong>Versão Atual:</strong> {{ $document->version }}
                                </div>
                                <div class="col-md-3">
                                    <strong>Nova Versão:</strong> {{ $document->getNextVersion() }}
                                </div>
                                <div class="col-md-3">
                                    <strong>Data Efetiva:</strong> {{ $document->effective_date->format('d/m/Y') }}
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="title">Título <span class="text-danger">*</span></label>
                                    <input type="text" class="form-control @error('title') is-invalid @enderror" 
                                           id="title" name="title" value="{{ old('title', $document->title) }}" required>
                                    @error('title')
                                        <div class="invalid-feedback">{{ $message }}</div>
                                    @enderror
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="effective_date">Data de Vigência <span class="text-danger">*</span></label>
                                    <input type="date" class="form-control @error('effective_date') is-invalid @enderror" 
                                           id="effective_date" name="effective_date" 
                                           value="{{ old('effective_date', now()->addDays(7)->format('Y-m-d')) }}" required>
                                    @error('effective_date')
                                        <div class="invalid-feedback">{{ $message }}</div>
                                    @enderror
                                    <small class="form-text text-muted">
                                        Data em que esta nova versão entrará em vigor
                                    </small>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="summary">Resumo das Alterações</label>
                            <textarea class="form-control @error('summary') is-invalid @enderror" 
                                      id="summary" name="summary" rows="3" 
                                      placeholder="Descreva brevemente as principais alterações desta versão...">{{ old('summary') }}</textarea>
                            @error('summary')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <div class="form-group">
                            <label for="content">Conteúdo <span class="text-danger">*</span></label>
                            <div class="quill-wrapper">
                                <div id="content-editor"></div>
                            </div>
                            <textarea class="form-control d-none @error('content') is-invalid @enderror" 
                                      id="content" name="content" required>{{ old('content', $document->content) }}</textarea>
                            <div class="editor-stats">
                                <span id="char-count">0</span> caracteres | <span id="word-count">0</span> palavras
                            </div>
                            @error('content')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <div class="form-check">
                            <input type="checkbox" class="form-check-input" id="is_active" name="is_active" value="1" 
                                   {{ old('is_active', true) ? 'checked' : '' }}>
                            <label class="form-check-label" for="is_active">
                                Ativar esta versão imediatamente
                            </label>
                            <small class="form-text text-muted">
                                Se marcado, esta versão será ativada e a versão anterior será desativada.
                            </small>
                        </div>

                        <div class="alert alert-warning mt-3">
                            <h6><i class="fas fa-exclamation-triangle mr-2"></i>Importante</h6>
                            <ul class="mb-0">
                                <li>Uma nova versão será criada baseada no documento atual</li>
                                <li>A versão anterior será mantida para histórico</li>
                                <li>Se ativada, esta versão substituirá a atual no site público</li>
                                <li>Usuários precisarão consentir novamente com a nova versão</li>
                            </ul>
                        </div>
                    </div>

                    <div class="card-footer">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-code-branch mr-1"></i>
                            Criar Nova Versão
                        </button>
                        <a href="{{ route('admin.documentos-legais.show', $document) }}" class="btn btn-secondary">
                            Cancelar
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
@endsection

@push('styles')
<!-- Quill Editor CSS -->
<link href="https://cdn.quilljs.com/1.3.6/quill.snow.css" rel="stylesheet">
<style>
    .ql-editor {
        min-height: 400px;
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        font-size: 14px;
        line-height: 1.6;
    }
    .quill-wrapper {
        background: white;
        border-radius: 8px;
        border: 1px solid #dee2e6;
    }
    .quill-wrapper .ql-toolbar.ql-snow {
        border-top: none;
        border-left: none;
        border-right: none;
        border-bottom: 1px solid #dee2e6;
        border-radius: 8px 8px 0 0;
    }
    .quill-wrapper .ql-container.ql-snow {
        border: none;
        border-radius: 0 0 8px 8px;
    }
    .editor-stats {
        font-size: 0.875rem;
        color: #6c757d;
        margin-top: 0.5rem;
    }
</style>
@endpush

@push('scripts')
<!-- Quill Editor JS -->
<script src="https://cdn.quilljs.com/1.3.6/quill.min.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    // Configurar Quill Editor
    var quill = new Quill('#content-editor', {
        theme: 'snow',
        modules: {
            toolbar: [
                [{ 'header': [1, 2, 3, 4, 5, 6, false] }],
                ['bold', 'italic', 'underline', 'strike'],
                [{ 'color': [] }, { 'background': [] }],
                [{ 'list': 'ordered'}, { 'list': 'bullet' }],
                [{ 'indent': '-1'}, { 'indent': '+1' }],
                [{ 'align': [] }],
                ['link', 'image'],
                ['blockquote', 'code-block'],
                [{ 'script': 'sub'}, { 'script': 'super' }],
                ['clean']
            ]
        }
    });

    // Carregar conteúdo existente no editor
    var existingContent = document.getElementById('content').value;
    if (existingContent) {
        quill.root.innerHTML = existingContent;
    }

    // Sincronizar conteúdo do editor com o campo hidden
    quill.on('text-change', function() {
        var conteudo = quill.root.innerHTML;
        document.getElementById('content').value = conteudo;
        
        // Atualizar estatísticas
        var texto = quill.getText();
        var charCount = texto.length;
        var wordCount = texto.trim() ? texto.trim().split(/\s+/).length : 0;
        
        document.getElementById('char-count').textContent = charCount;
        document.getElementById('word-count').textContent = wordCount;
    });

    // Inicializar estatísticas
    var initialText = quill.getText();
    var initialCharCount = initialText.length;
    var initialWordCount = initialText.trim() ? initialText.trim().split(/\s+/).length : 0;
    
    document.getElementById('char-count').textContent = initialCharCount;
    document.getElementById('word-count').textContent = initialWordCount;
});
</script>
@endpush
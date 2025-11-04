<?php

require_once __DIR__ . '/vendor/autoload.php';

// Carregar o Laravel
$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);

use Illuminate\Support\Facades\DB;

echo "=== INSERINDO VEREADORES AUSENTES NA SESSÃO 8 ===\n\n";

try {
    // 1. Listar todos os vereadores
    echo "Vereadores no sistema:\n";
    $vereadores = DB::table('vereadores')->select('id', 'nome')->get();
    
    foreach ($vereadores as $vereador) {
        echo "- ID: {$vereador->id} - {$vereador->nome}\n";
    }
    
    echo "\nTotal de vereadores: " . $vereadores->count() . "\n\n";
    
    // 2. Verificar se já existem registros para a sessão 8
    $existentes = DB::table('sessao_vereador')->where('sessao_id', 8)->count();
    echo "Registros existentes na sessao_vereador para sessão 8: {$existentes}\n\n";
    
    // 3. Inserir todos os vereadores como ausentes na sessão 8
    echo "Inserindo vereadores como ausentes na sessão 8...\n";
    
    $inseridos = 0;
    foreach ($vereadores as $vereador) {
        // Verificar se já existe registro para este vereador na sessão 8
        $existe = DB::table('sessao_vereador')
            ->where('sessao_id', 8)
            ->where('vereador_id', $vereador->id)
            ->exists();
            
        if (!$existe) {
            DB::table('sessao_vereador')->insert([
                'sessao_id' => 8,
                'vereador_id' => $vereador->id,
                'presente' => false,
                'justificativa_ausencia' => null,
                'observacoes' => null,
                'created_at' => now(),
                'updated_at' => now()
            ]);
            
            echo "✅ Inserido: {$vereador->nome} (ID: {$vereador->id}) - AUSENTE\n";
            $inseridos++;
        } else {
            echo "⚠️  Já existe: {$vereador->nome} (ID: {$vereador->id})\n";
        }
    }
    
    echo "\n=== RESULTADO ===\n";
    echo "Total de vereadores inseridos como ausentes: {$inseridos}\n";
    
    // 4. Verificar o resultado final
    $totalFinal = DB::table('sessao_vereador')->where('sessao_id', 8)->count();
    echo "Total de registros na sessao_vereador para sessão 8: {$totalFinal}\n";
    
    echo "\n✅ Processo concluído! Agora os vereadores devem aparecer na página da sessão.\n";
    
} catch (Exception $e) {
    echo "❌ Erro: " . $e->getMessage() . "\n";
}
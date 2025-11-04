<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\Documento;
use Illuminate\Support\Str;

class GenerateDocumentSlugs extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'documentos:generate-slugs';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Gera slugs para documentos que não possuem slug';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('Gerando slugs para documentos...');

        $documentos = Documento::whereNull('slug')->orWhere('slug', '')->get();
        
        if ($documentos->isEmpty()) {
            $this->info('Todos os documentos já possuem slugs.');
            return;
        }

        $bar = $this->output->createProgressBar($documentos->count());
        $bar->start();

        foreach ($documentos as $documento) {
            if (!empty($documento->titulo)) {
                $slug = Str::slug($documento->titulo);
                
                // Garantir que o slug seja único
                $originalSlug = $slug;
                $counter = 1;
                while (Documento::where('slug', $slug)->where('id', '!=', $documento->id)->exists()) {
                    $slug = $originalSlug . '-' . $counter;
                    $counter++;
                }
                
                $documento->slug = $slug;
                $documento->save();
            }
            
            $bar->advance();
        }

        $bar->finish();
        $this->newLine();
        $this->info("Slugs gerados para {$documentos->count()} documentos.");
    }
}

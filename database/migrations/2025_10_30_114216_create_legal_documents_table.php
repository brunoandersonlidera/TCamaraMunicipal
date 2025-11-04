<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('legal_documents', function (Blueprint $table) {
            $table->id();
            $table->enum('type', ['terms', 'privacy', 'cookies'])->comment('Tipo do documento legal');
            $table->string('title')->comment('Título do documento');
            $table->longText('content')->comment('Conteúdo do documento');
            $table->string('version', 20)->comment('Versão do documento');
            $table->datetime('effective_date')->comment('Data de vigência');
            $table->unsignedBigInteger('created_by')->comment('Usuário que criou');
            $table->boolean('is_active')->default(false)->comment('Se está ativo');
            $table->text('summary')->nullable()->comment('Resumo das mudanças');
            $table->timestamps();
            
            $table->foreign('created_by')->references('id')->on('users');
            $table->index(['type', 'is_active']);
            $table->index('effective_date');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('legal_documents');
    }
};

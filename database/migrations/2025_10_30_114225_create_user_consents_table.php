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
        Schema::create('user_consents', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('user_id')->comment('ID do usuário');
            $table->unsignedBigInteger('document_id')->comment('ID do documento legal');
            $table->string('ip_address', 45)->comment('IP do usuário');
            $table->text('user_agent')->comment('User agent do navegador');
            $table->timestamp('consented_at')->comment('Data do consentimento');
            $table->timestamp('revoked_at')->nullable()->comment('Data da revogação');
            $table->json('consent_data')->nullable()->comment('Dados adicionais do consentimento');
            $table->timestamps();
            
            $table->foreign('user_id')->references('id')->on('users')->onDelete('cascade');
            $table->foreign('document_id')->references('id')->on('legal_documents');
            $table->index(['user_id', 'document_id']);
            $table->index('consented_at');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_consents');
    }
};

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
        Schema::create('data_access_logs', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('user_id')->nullable()->comment('ID do usuário cujos dados foram acessados');
            $table->unsignedBigInteger('accessed_by')->comment('ID do usuário que acessou');
            $table->string('data_type', 100)->comment('Tipo de dados acessados');
            $table->enum('action', ['view', 'edit', 'delete', 'export', 'create'])->comment('Ação realizada');
            $table->string('ip_address', 45)->comment('IP de origem');
            $table->text('user_agent')->nullable()->comment('User agent');
            $table->json('additional_data')->nullable()->comment('Dados adicionais do acesso');
            $table->timestamps();
            
            $table->foreign('user_id')->references('id')->on('users')->onDelete('set null');
            $table->foreign('accessed_by')->references('id')->on('users');
            $table->index(['user_id', 'action']);
            $table->index('created_at');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('data_access_logs');
    }
};

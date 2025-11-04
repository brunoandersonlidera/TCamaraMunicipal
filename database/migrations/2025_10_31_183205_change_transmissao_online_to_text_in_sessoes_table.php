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
        Schema::table('sessoes', function (Blueprint $table) {
            // Alterar o campo transmissao_online de boolean para text para armazenar URLs
            $table->text('transmissao_online')->nullable()->change();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('sessoes', function (Blueprint $table) {
            // Reverter para boolean
            $table->boolean('transmissao_online')->default(false)->change();
        });
    }
};

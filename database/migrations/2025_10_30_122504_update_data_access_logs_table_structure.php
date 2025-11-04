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
        Schema::table('data_access_logs', function (Blueprint $table) {
            // Adicionar novas colunas se não existirem
            if (!Schema::hasColumn('data_access_logs', 'url')) {
                $table->string('url', 500)->nullable()->after('user_agent');
            }
            if (!Schema::hasColumn('data_access_logs', 'method')) {
                $table->string('method', 10)->nullable()->after('url');
            }
            if (!Schema::hasColumn('data_access_logs', 'route_name')) {
                $table->string('route_name')->nullable()->after('method');
            }
            if (!Schema::hasColumn('data_access_logs', 'data_types')) {
                $table->json('data_types')->nullable()->after('route_name');
            }
            if (!Schema::hasColumn('data_access_logs', 'request_data')) {
                $table->json('request_data')->nullable()->after('data_types');
            }
            if (!Schema::hasColumn('data_access_logs', 'session_id')) {
                $table->string('session_id')->nullable()->after('request_data');
            }
            if (!Schema::hasColumn('data_access_logs', 'referer')) {
                $table->string('referer', 500)->nullable()->after('session_id');
            }
            if (!Schema::hasColumn('data_access_logs', 'access_type')) {
                $table->enum('access_type', ['view', 'create', 'update', 'delete', 'export', 'search'])->default('view')->after('referer');
            }
            if (!Schema::hasColumn('data_access_logs', 'data_sensitivity')) {
                $table->enum('data_sensitivity', ['low', 'medium', 'high', 'critical'])->default('medium')->after('access_type');
            }
            if (!Schema::hasColumn('data_access_logs', 'is_suspicious')) {
                $table->boolean('is_suspicious')->default(false)->after('data_sensitivity');
            }
            if (!Schema::hasColumn('data_access_logs', 'suspicious_reason')) {
                $table->text('suspicious_reason')->nullable()->after('is_suspicious');
            }
            if (!Schema::hasColumn('data_access_logs', 'response_status')) {
                $table->integer('response_status')->nullable()->after('suspicious_reason');
            }
            if (!Schema::hasColumn('data_access_logs', 'response_time')) {
                $table->decimal('response_time', 8, 3)->nullable()->after('response_status');
            }
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('data_access_logs', function (Blueprint $table) {
            // Remover novas colunas
            $columnsToRemove = [
                'response_time',
                'response_status',
                'suspicious_reason',
                'is_suspicious',
                'data_sensitivity',
                'access_type',
                'referer',
                'session_id',
                'request_data',
                'data_types',
                'route_name',
                'method',
                'url'
            ];

            foreach ($columnsToRemove as $column) {
                if (Schema::hasColumn('data_access_logs', $column)) {
                    $table->dropColumn($column);
                }
            }
        });
    }
};

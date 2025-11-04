# Sistema de Auditoria LGPD - Câmara Municipal

## Visão Geral

Este documento descreve o sistema de auditoria implementado para atender aos requisitos da Lei Geral de Proteção de Dados (LGPD) na aplicação da Câmara Municipal. O sistema monitora e registra todos os acessos a dados pessoais sensíveis, fornecendo relatórios detalhados e alertas de segurança.

## Componentes Implementados

### 1. Modelo de Dados (`DataAccessLog`)

**Arquivo:** `app/Models/DataAccessLog.php`

O modelo representa os logs de acesso a dados pessoais com os seguintes campos:

- `id`: Identificador único do log
- `user_id`: ID do usuário que acessou os dados (nullable para usuários não autenticados)
- `session_id`: ID da sessão
- `ip_address`: Endereço IP do usuário
- `user_agent`: User agent do navegador
- `url`: URL acessada
- `method`: Método HTTP (GET, POST, etc.)
- `route_name`: Nome da rota Laravel
- `controller_action`: Controller e método executado
- `request_data`: Dados da requisição (JSON)
- `response_status`: Status HTTP da resposta
- `response_time`: Tempo de resposta em milissegundos
- `data_types`: Tipos de dados acessados (JSON)
- `access_type`: Tipo de acesso (read, write, delete, export)
- `data_sensitivity`: Nível de sensibilidade (low, medium, high, critical)
- `is_suspicious`: Flag indicando atividade suspeita
- `suspicious_reason`: Motivo da suspeita
- `reviewed_at`: Data/hora da revisão
- `reviewed_by`: ID do usuário que revisou
- `referer`: URL de origem da requisição
- `created_at`: Data/hora de criação
- `updated_at`: Data/hora de atualização

### 2. Middleware de Auditoria (`DataAccessAuditMiddleware`)

**Arquivo:** `app/Http/Middleware/DataAccessAuditMiddleware.php`

O middleware intercepta requisições para rotas sensíveis e registra automaticamente:

#### Funcionalidades:
- **Detecção automática de rotas sensíveis**: Identifica rotas que lidam com dados pessoais
- **Classificação de sensibilidade**: Categoriza dados como baixa, média, alta ou crítica sensibilidade
- **Detecção de atividades suspeitas**: Identifica padrões anômalos como:
  - Múltiplos acessos em curto período
  - Acessos fora do horário comercial
  - IPs suspeitos
  - User agents suspeitos
  - Tentativas de acesso negadas

#### Configuração:
O middleware está registrado no `bootstrap/app.php` com o alias `data.access.audit`.

### 3. Controller de Administração (`DataAccessLogController`)

**Arquivo:** `app/Http/Controllers/Admin/DataAccessLogController.php`

Fornece interface administrativa para gerenciar logs de auditoria:

#### Métodos disponíveis:
- `index()`: Lista logs com filtros avançados
- `show($id)`: Exibe detalhes de um log específico
- `dashboard()`: Dashboard com estatísticas e gráficos
- `export()`: Exporta logs para CSV
- `markReviewed($id)`: Marca atividade suspeita como revisada
- `getStats()`: API para estatísticas em tempo real

### 4. Views Administrativas

**Diretório:** `resources/views/admin/auditoria/`

#### Dashboard (`dashboard.blade.php`)
- Estatísticas em tempo real
- Gráficos de acessos por hora
- Top tipos de dados acessados
- Atividades suspeitas recentes
- Distribuição por nível de sensibilidade

#### Listagem de Logs (`index.blade.php`)
- Tabela paginada com todos os logs
- Filtros por usuário, tipo de acesso, sensibilidade, data
- Busca por texto livre
- Ações para visualizar detalhes e marcar como revisado

#### Detalhes do Log (`show.blade.php`)
- Informações completas da requisição
- Dados do usuário
- Detalhes de segurança
- Logs relacionados
- Ação para marcar como revisado

## Rotas Implementadas

### Rotas Administrativas
```php
Route::prefix('admin/auditoria')->name('auditoria.')->group(function () {
    Route::get('/', [DataAccessLogController::class, 'index'])->name('index');
    Route::get('/dashboard', [DataAccessLogController::class, 'dashboard'])->name('dashboard');
    Route::get('/logs/{log}', [DataAccessLogController::class, 'show'])->name('show');
    Route::get('/export', [DataAccessLogController::class, 'export'])->name('export');
    Route::patch('/logs/{log}/mark-reviewed', [DataAccessLogController::class, 'markReviewed'])->name('mark-reviewed');
    Route::get('/stats', [DataAccessLogController::class, 'getStats'])->name('stats');
});
```

### Rotas Monitoradas
O middleware foi aplicado nas seguintes rotas sensíveis:

#### Administração de Usuários
- Todas as rotas de CRUD de usuários (`admin/users/*`)
- Impersonificação de usuários
- Gerenciamento de roles e permissões

#### Sistema ESIC
- Rotas públicas de consulta
- Dashboard do usuário
- Criação e gerenciamento de solicitações
- Sistema de mensagens

#### Ouvidoria
- Criação de manifestações
- Consulta de protocolos
- Download de anexos

#### Usuários ESIC (Administrativo)
- CRUD de usuários ESIC
- Relatórios e exportações

#### Manifestações da Ouvidoria (Administrativo)
- Gerenciamento de manifestações
- Respostas e tramitações

## Estrutura do Banco de Dados

### Tabela: `data_access_logs`

```sql
CREATE TABLE `data_access_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` text,
  `url` text NOT NULL,
  `method` varchar(10) NOT NULL,
  `route_name` varchar(255) DEFAULT NULL,
  `controller_action` varchar(255) DEFAULT NULL,
  `request_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`request_data`)),
  `response_status` int(11) DEFAULT NULL,
  `response_time` int(11) DEFAULT NULL,
  `data_types` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data_types`)),
  `access_type` enum('read','write','delete','export') NOT NULL DEFAULT 'read',
  `data_sensitivity` enum('low','medium','high','critical') NOT NULL DEFAULT 'low',
  `is_suspicious` tinyint(1) NOT NULL DEFAULT 0,
  `suspicious_reason` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `referer` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `data_access_logs_user_id_index` (`user_id`),
  KEY `data_access_logs_created_at_index` (`created_at`),
  KEY `data_access_logs_is_suspicious_index` (`is_suspicious`),
  KEY `data_access_logs_data_sensitivity_index` (`data_sensitivity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

## Configuração e Instalação

### 1. Migração do Banco de Dados
```bash
php artisan migrate
```

### 2. Limpeza de Cache
```bash
php artisan route:clear
php artisan config:clear
```

### 3. Verificação das Rotas
```bash
php artisan route:list | findstr auditoria
```

## Funcionalidades de Segurança

### Detecção de Atividades Suspeitas

O sistema identifica automaticamente:

1. **Múltiplos Acessos**: Mais de 10 acessos em 5 minutos
2. **Acessos Fora do Horário**: Entre 22h e 6h
3. **IPs Suspeitos**: Lista de IPs conhecidamente maliciosos
4. **User Agents Suspeitos**: Bots e ferramentas automatizadas
5. **Tentativas de Acesso Negadas**: Status HTTP 403/401

### Classificação de Sensibilidade

- **Crítica**: Dados de CPF, senhas, documentos pessoais
- **Alta**: Informações de contato, endereços
- **Média**: Nomes, dados públicos com contexto pessoal
- **Baixa**: Dados públicos gerais

## Relatórios e Exportação

### Dashboard Executivo
- Acessos por período
- Distribuição por tipo de dados
- Atividades suspeitas
- Usuários mais ativos

### Exportação CSV
Inclui todos os campos do log para análise externa e conformidade com auditorias.

## Conformidade LGPD

O sistema atende aos seguintes requisitos da LGPD:

1. **Art. 37**: Registro de operações de tratamento de dados pessoais
2. **Art. 38**: Comunicação de incidentes de segurança
3. **Art. 46**: Adoção de medidas de segurança técnicas
4. **Art. 50**: Relatórios de impacto à proteção de dados pessoais

## Manutenção e Monitoramento

### Limpeza Automática
Recomenda-se implementar rotina de limpeza de logs antigos (>2 anos) conforme política de retenção.

### Monitoramento Contínuo
- Verificação diária de atividades suspeitas
- Análise semanal de padrões de acesso
- Revisão mensal de configurações de sensibilidade

## Acesso ao Sistema

### URLs de Acesso
- **Dashboard**: `https://localhost/admin/auditoria/dashboard`
- **Listagem de Logs**: `https://localhost/admin/auditoria`
- **Exportação**: `https://localhost/admin/auditoria/export`

### Permissões Necessárias
O acesso às funcionalidades de auditoria requer permissões administrativas apropriadas configuradas no sistema de roles e permissões do Laravel.

## Suporte e Troubleshooting

### Problemas Comuns

1. **Middleware não está registrando logs**
   - Verificar se o middleware está registrado no `bootstrap/app.php`
   - Confirmar se as rotas têm o middleware aplicado

2. **Dashboard não carrega**
   - Verificar permissões do usuário
   - Confirmar se as rotas estão registradas

3. **Logs não aparecem**
   - Verificar conexão com banco de dados
   - Confirmar se a tabela foi criada corretamente

### Logs de Sistema
Verificar logs do Laravel em `storage/logs/laravel.log` para erros relacionados ao sistema de auditoria.

---

**Data de Implementação**: Janeiro 2025  
**Versão**: 1.0  
**Responsável**: Sistema de Auditoria LGPD - Câmara Municipal
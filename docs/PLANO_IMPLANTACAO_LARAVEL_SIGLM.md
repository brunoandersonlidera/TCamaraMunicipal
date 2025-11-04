# Plano detalhado para implantar um painel administrativo em Laravel integrado à API do SIGLM

## Objetivo

Implantar, em Laravel, um painel administrativo que replique o que existe no SIGLM, espelhando menus, funcionalidades e níveis de acesso. O painel deve consumir a API REST do SIGLM (`http://siglm.lidera.app.br/api/`) com autenticação por Token, respeitar papéis e permissões (RBAC), e ter as configurações de acesso centralizadas no `.env`.

## Escopo

- Replicar menus e módulos: Parlamentares, Matérias Legislativas, Sessões Plenárias, Comissões, Normas/Compilação, Protocolos Administrativos, Audiências Públicas, LEXML/OAI, Relatórios e Administração.
- Garantir níveis de acesso: Admin (controle total) e roles específicas para os demais níveis.
- Consumir endpoints REST do SIGLM (CRUD, paginação, filtros).
- Implementar fluxo de autenticação com a API (obtenção e uso de token).
- Observabilidade (logs, auditoria), testes e desempenho (cache e retry).

## Referências

- Base da API: `http://siglm.lidera.app.br/api/`
- Autenticação: `POST /auth/token/` (username, password) -> Token DRF
- Exemplos de endpoints (confirmar no `documentacao_api.md` e no schema):
  - Parlamentares: `/parlamentares/parlamentar/`
  - Matérias Legislativas: `/materia/materialegislativa/`
  - Sessões Plenárias: `/sessao/sessaoplenaria/`
  - Comissões: `/comissoes/comissao/`
  - Normas/Compilação: `/norma/...` (ajustar conforme schema)
  - Protocolos Administrativos: `/protocoloadm/...` (ajustar conforme schema)
  - Audiências Públicas: `/audiencia/...` (ajustar conforme schema)
  - Relatórios: `/relatorios/...` (ajustar conforme schema)

> Observação: confirme campos obrigatórios, filtros e paginação em `documentacao_api.md` e via `OPTIONS`/`schema` da API.

## Arquitetura proposta

- Laravel 10+, PHP 8.2+
- Cliente HTTP: Guzzle
- RBAC local: Spatie Laravel Permission (roles e permissões)
- Sessão do painel: Laravel Sanctum (opcional)
- Frontend: Blade + Livewire ou Inertia + Vue 3
- Cache: Redis/Memória para listas e contadores
- Jobs e Scheduler: para sincronizações e atualizações de cache
- Logs/Auditoria: Monolog + registros de ações críticas

## Configurações em `.env`

Exemplo sugerido de variáveis:

```env
# App
APP_NAME="Painel SIGLM"
APP_ENV=production
APP_DEBUG=false
APP_URL=https://painel.example.com

# Integração SIGLM API
SIGLM_API_BASE_URL=http://siglm.lidera.app.br/api
SIGLM_API_USERNAME=admin
SIGLM_API_PASSWORD=admin
SIGLM_API_TOKEN=03102e57f89c71e15de25ff82c0ad595e44558f7
SIGLM_API_TIMEOUT=30
SIGLM_API_MAX_RETRIES=3
SIGLM_API_VERIFY_SSL=true

# RBAC: Roles e Permissões (JSON em string, parse no Laravel)
SIGLM_ROLES=admin,gestor,editor,leitura,parlamentar,comunicacao,comissao,protocolo,juridico,visitante

# Mapeamento de permissões por role (exemplo)
SIGLM_ROLE_PERMISSIONS='{
  "admin": ["*"],
  "gestor": [
    "parlamentares:crud", "materias:crud", "sessoes:crud",
    "comissoes:crud", "normas:crud", "protocolos:crud",
    "audiencias:crud", "relatorios:gerar"
  ],
  "editor": ["materias:create", "materias:update", "audiencias:create", "audiencias:update"],
  "leitura": ["*:list", "*:view"],
  "parlamentar": ["materias:create", "materias:view", "materias:list"],
  "comunicacao": ["audiencias:crud", "relatorios:gerar"],
  "comissao": ["comissoes:crud"],
  "protocolo": ["protocolos:crud", "protocolos:tramitar"],
  "juridico": ["normas:crud", "normas:publicar"],
  "visitante": ["dashboard:view"]
}'

# Visibilidade de menus por role (exemplo)
SIGLM_MENU_VISIBILITY='{
  "dashboard": ["admin","gestor","editor","leitura","parlamentar","comunicacao","comissao","protocolo","juridico","visitante"],
  "parlamentares": ["admin","gestor","editor","leitura"],
  "materias": ["admin","gestor","editor","leitura","parlamentar"],
  "sessoes": ["admin","gestor","editor","leitura"],
  "comissoes": ["admin","gestor","comissao","leitura"],
  "normas": ["admin","gestor","juridico","leitura"],
  "protocolos": ["admin","gestor","protocolo","leitura"],
  "audiencias": ["admin","gestor","comunicacao","leitura"],
  "relatorios": ["admin","gestor","comunicacao","leitura"],
  "administracao": ["admin"]
}'
```

> Dica: para valores JSON no `.env`, use aspas simples e parse com `json_decode(env('VAR'), true)`.

## Estrutura do projeto Laravel

```
app/
  Http/
    Controllers/
      Admin/
        DashboardController.php
        ParlamentaresController.php
        MateriasController.php
        SessoesController.php
        ComissoesController.php
        NormasController.php
        ProtocolosController.php
        AudienciasController.php
        RelatoriosController.php
        AdministracaoController.php
    Middleware/
      SiglmTokenMiddleware.php
  Policies/
  Services/
    SiglmApiService.php
config/
  siglm.php
resources/
  views/
    admin/...
routes/
  admin.php
database/
  seeders/
    SiglmRolesAndMenusSeeder.php
tests/
  Feature/Admin/...  Unit/Services/...
```

## Catálogo de menus e módulos (espelho do SIGLM)

### Painel (Dashboard)
- Visão geral com contadores: matérias, sessões, comissões, protocolos, audiências.
- Acesso: todos autenticados; ações avançadas restritas por role.

### Parlamentares
- Endpoint: `/parlamentares/parlamentar/`
- Ações: listar, detalhe, criar, editar, excluir.
- Filtros: nome, legislatura, partido, situação.
- Roles: gestor (CRUD), editor (create/update), leitura (list/view).

### Matérias Legislativas
- Endpoint: `/materia/materialegislativa/`
- Subrecursos: autoria, tramitação, anexos (conforme API).
- Ações: listar, detalhe, criar, editar, anexar, excluir.
- Filtros: tipo, número, ano, situação, autor, data de apresentação.
- Roles: gestor (CRUD completo), editor (create/update), parlamentar (create para suas matérias), leitura (list/view).

### Sessões Plenárias
- Endpoint: `/sessao/sessaoplenaria/`
- Subrecursos: pauta, votação, presença.
- Ações: listar, detalhe, criar/editar sessão, registrar resultados.
- Filtros: data, tipo, status.
- Roles: gestor/sessao (CRUD), editor (update limitado), leitura (list/view).

### Comissões
- Endpoint: `/comissoes/comissao/`
- Subrecursos: membros, reuniões, pautas.
- Ações: listar, detalhe, criar, editar, excluir.
- Roles: gestor/comissao (CRUD), leitura (list/view).

### Normas / Compilação
- Endpoint: `/norma/...` (confirmar no schema)
- Subrecursos: consolidação, dispositivos.
- Ações: listar, detalhe, criar/editar, publicar.
- Roles: jurídico (CRUD/publicar), gestor (CRUD), leitura (list/view).

### Protocolos Administrativos
- Endpoint: `/protocoloadm/...` (confirmar no schema)
- Subrecursos: processos, despachos, tramitação.
- Ações: listar, detalhe, criar/editar, tramitar.
- Roles: protocolo (CRUD/tramitar), gestor (CRUD), leitura (list/view).

### Audiências Públicas
- Endpoint: `/audiencia/...` (confirmar no schema)
- Ações: listar, detalhe, criar/editar, publicar.
- Roles: comunicação (CRUD/publicar), gestor (CRUD), leitura (list/view).

### LEXML / OAI Server
- Endpoint: `/lexml/OAIServer` e correlatos (confirmar)
- Ações: visualizar status e publicar quando aplicável.
- Roles: jurídico/comunicação (conforme política), leitura (status).

### Relatórios
- Endpoint: `/relatorios/...` (confirmar)
- Ações: gerar, filtrar, baixar.
- Roles: gestor/comunicação/leitura (conforme necessidade).

### Administração
- Gestão local do painel (Laravel): usuários, roles, menus e integrações.
- Ações: CRUD de usuários do painel, vincular roles, ajustar visibilidade de menus.
- Roles: admin (apenas).

## RBAC: papéis e permissões

- `admin`: controle total.
- `gestor`: CRUD completo nos principais módulos; publicar quando aplicável.
- `editor`: criar/editar sem excluir; sem publicar.
- `leitura`: somente list/view.
- `parlamentar`: propor/criar suas matérias; leitura ampliada.
- `comunicacao`: gerenciar audiências/publicações; relatórios.
- `comissao`: gerenciar comissões; leitura geral.
- `protocolo`: gerenciar protocolos; tramitação.
- `juridico`: gerenciar normas/compilação; publicar.
- `visitante`: acesso mínimo (dashboard/view público).

Permissões (exemplos):

- `materias:list|view|create|update|delete|anexar|publicar`
- `sessoes:list|view|create|update|registrar_votacao`
- `comissoes:list|view|create|update|delete`
- `normas:list|view|create|update|publicar`
- `protocolos:list|view|create|update|tramitar`
- `parlamentares:list|view|create|update|delete`
- `audiencias:list|view|create|update|publicar`
- `relatorios:gerar|baixar`

O seed das roles e suas permissões será lido do `.env` (`SIGLM_ROLE_PERMISSIONS`).

## Fluxo de autenticação e autorização

1. Login no painel Laravel: usuário informa credenciais SIGLM ou token.
2. O painel chama `POST /auth/token/` para obter o token DRF e o armazena (session/DB encriptado).
3. Cada requisição SIGLM usa `Authorization: Token <token>`.
4. Policies/Gates no Laravel controlam a UI e protegem rotas conforme roles do painel (Spatie).
5. A API é a última barreira: respostas 401/403 são tratadas (relogin, mensagens, ocultação de ações).

## Mapeamento de rotas e controladores (Laravel)

`routes/admin.php` (prefixo `/admin`):

- `/admin/dashboard` -> `Admin\DashboardController@index`
- `/admin/parlamentares` -> `Admin\ParlamentaresController@index|create|store|edit|update|destroy`
- `/admin/materias` -> `Admin\MateriasController@...`
- `/admin/sessoes` -> `Admin\SessoesController@...`
- `/admin/comissoes` -> `Admin\ComissoesController@...`
- `/admin/normas` -> `Admin\NormasController@...`
- `/admin/protocolos` -> `Admin\ProtocolosController@...`
- `/admin/audiencias` -> `Admin\AudienciasController@...`
- `/admin/relatorios` -> `Admin\RelatoriosController@...`
- `/admin/administracao` -> `Admin\AdministracaoController@usuarios|roles|menus|configs`

## Integração com a API: Service Layer e tratamento de erros

Crie `app/Services/SiglmApiService.php` com Guzzle e suporte a retry/backoff:

```php
<?php
namespace App\Services;

use GuzzleHttp\Client;
use GuzzleHttp\Exception\RequestException;

class SiglmApiService {
    protected Client $client;
    protected string $baseUrl;
    protected ?string $token;
    protected int $timeout;
    protected int $maxRetries;

    public function __construct() {
        $this->baseUrl = config('siglm.base_url');
        $this->token = config('siglm.token');
        $this->timeout = (int) config('siglm.timeout', 30);
        $this->maxRetries = (int) config('siglm.max_retries', 3);

        $this->client = new Client([
            'base_uri' => $this->baseUrl,
            'timeout'  => $this->timeout,
            'verify'   => (bool) config('siglm.verify_ssl', true),
        ]);
    }

    public function authToken(string $username, string $password): array {
        return $this->post('/auth/token/', ['username' => $username, 'password' => $password], false);
    }

    public function get(string $endpoint, array $params = []): array {
        return $this->request('GET', $endpoint, ['query' => $params]);
    }

    public function post(string $endpoint, array $payload = [], bool $useToken = true): array {
        return $this->request('POST', $endpoint, ['json' => $payload], $useToken);
    }

    public function put(string $endpoint, array $payload = []): array {
        return $this->request('PUT', $endpoint, ['json' => $payload]);
    }

    protected function request(string $method, string $endpoint, array $options = [], bool $useToken = true): array {
        $options['headers']['Accept'] = 'application/json';
        if ($useToken && $this->token) {
            $options['headers']['Authorization'] = 'Token '.$this->token;
        }

        $attempts = 0; $last = null;
        while ($attempts <= $this->maxRetries) {
            try {
                $res = $this->client->request($method, $endpoint, $options);
                return [
                    'status' => $res->getStatusCode(),
                    'data' => json_decode((string) $res->getBody(), true)
                ];
            } catch (RequestException $e) {
                $last = $e;
                $code = $e->getResponse() ? $e->getResponse()->getStatusCode() : 0;
                // Backoff simples para 429/5xx
                if (in_array($code, [429,500,502,503,504]) && $attempts < $this->maxRetries) {
                    usleep(pow(2, $attempts) * 250000); // exponencial
                    $attempts++;
                    continue;
                }
                return [
                    'status' => $code,
                    'error' => $e->getMessage(),
                    'data' => $e->getResponse() ? json_decode((string) $e->getResponse()->getBody(), true) : null,
                ];
            }
        }
        return ['status' => 500, 'error' => $last?->getMessage()];
    }
}
```

## Cache, sincronização e desempenho

- Cachear listagens pesadas (materias:list, parlamentares:list) por role e filtros.
- Invalidar cache após operações de escrita (create/update/delete).
- Paginação server-side conforme parâmetros da API (`page`, `page_size`, `ordering`).
- Scheduler: atualizar contadores do dashboard a cada 15 minutos; revalidar caches críticos diariamente.
- Rate limiting defensivo para evitar 429.

## Uploads e anexos

- Se multipart for suportado: usar `Guzzle` com `multipart/form-data`.
- Respeitar limites de tamanho, tipos permitidos e validar retorno da API.

## Observabilidade

- Logs estruturados: endpoint, status, usuário, tempo de resposta, tamanho do payload.
- Auditoria: registrar ações sensíveis (publicar norma, tramitar protocolo, registrar votação).
- Métricas: taxa de erro, tempo médio por módulo, acertos de cache.

## Testes

- Unitários: `SiglmApiService` (mocks), policies.
- Integração: controladores e rotas (`Feature`), RBAC (Spatie).
- E2E: criar matéria, pauta de sessão, tramitação de protocolo.
- Fixtures: respostas da API simuladas (cassettes).

## Seed: roles e menus via `.env`

- `SiglmRolesAndMenusSeeder` deve:
  - Ler `SIGLM_ROLES` e criar roles base no Spatie.
  - Ler `SIGLM_ROLE_PERMISSIONS` (JSON) e atribuir permissões a cada role.
  - Ler `SIGLM_MENU_VISIBILITY` (JSON) e persistir visibilidade de menus.

Exemplo de parse no seeder:

```php
$roles = array_map('trim', explode(',', env('SIGLM_ROLES', 'admin')));
$rolePerms = json_decode(env('SIGLM_ROLE_PERMISSIONS', '{}'), true) ?? [];
$menuVisibility = json_decode(env('SIGLM_MENU_VISIBILITY', '{}'), true) ?? [];
```

## Roadmap e cronograma sugeridos

- Semana 1 — Fundamentos
  - Catálogo de endpoints e campos obrigatórios.
  - Setup projeto Laravel, `.env`, RBAC, `SiglmApiService`.
  - Seeder de roles/menus lendo `.env`.
- Semana 2 — Autenticação e módulos-base
  - Fluxo de login com obtenção de token.
  - Dashboard com contadores.
  - Módulo Parlamentares (CRUD).
- Semana 3 — Matérias e Sessões
  - Módulo Matérias (CRUD + anexos se aplicável).
  - Módulo Sessões (CRUD + registrar votações/pauta).
- Semana 4 — Comissões e Normas
  - Comissões (CRUD).
  - Normas/Compilação (CRUD + publicar).
- Semana 5 — Protocolos e Audiências
  - Protocolos (CRUD + tramitar).
  - Audiências (CRUD + publicar).
- Semana 6 — Relatórios, Administração e acabamento
  - Relatórios (gerar/baixar).
  - Administração (usuários do painel, roles, menus, integrações).
  - Observabilidade, testes E2E, ajustes finais.

## Critérios de aceite

- Menus e submenus espelhando o SIGLM, com visibilidade condicionada por roles via `.env`.
- Autenticação via token DRF; chamadas à API com retry/backoff.
- CRUDs funcionais em módulos principais.
- Logs/auditoria implementados; métricas básicas.
- Testes cobrindo fluxos críticos.
- Sem credenciais sensíveis versionadas fora do `.env`.

## Riscos e mitigação

- Divergência de schema/endpoints: mitigar com inspeção de `documentacao_api.md` e testes de integração.
- Limites da API (429/5xx): implementar retry/backoff e cache agressivo de listagens.
- Diferenças de permissão entre SIGLM e painel: tratar 403/401 e refletir na UI; documentar restrições.

## Próximos passos

1. Confirmar endpoints e campos obrigatórios (OPTIONS/schema).
2. Criar projeto Laravel, configurar `.env` com variáveis acima.
3. Implementar `SiglmApiService` e o fluxo de login (token).
4. Semear roles e menus a partir do `.env`.
5. Iniciar pelos módulos: Parlamentares, Matérias, Sessões.
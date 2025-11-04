# Configuração SSL para Produção

## Quando adquirir o certificado SSL

### 1. Preparação dos arquivos de certificado

Coloque os arquivos do certificado SSL no diretório:
```
C:\nginx-1.28.0\ssl\
```

Arquivos necessários:
- `camara.lidera.app.br.crt` (certificado)
- `camara.lidera.app.br.key` (chave privada)

### 2. Ativação da configuração SSL

No arquivo `nginx-laravel.conf`, descomente as linhas da configuração SSL:

1. Remova os comentários (`#`) das linhas 139-167
2. Comente o servidor HTTP de produção (linhas 1-67)

### 3. Configuração final

Após ativar o SSL:

```bash
# Parar o servidor
.\stop-laravel-nginx.ps1

# Iniciar com SSL
.\start-laravel-nginx.ps1
```

### 4. Verificação

- HTTP será redirecionado automaticamente para HTTPS
- Site acessível em: https://camara.lidera.app.br
- Certificado válido e seguro

### 5. Configurações de segurança ativadas

Com SSL ativo, os seguintes recursos de segurança estarão funcionando:
- ✅ HSTS (HTTP Strict Transport Security)
- ✅ Redirecionamento automático HTTP → HTTPS
- ✅ Criptografia TLS 1.2 e 1.3
- ✅ Cabeçalhos de segurança completos

## Configurações atuais (sem SSL)

### Status atual:
- ✅ Servidor HTTP funcionando na porta 80
- ✅ Cabeçalhos de segurança básicos
- ✅ Rate limiting configurado
- ✅ Compressão gzip ativa
- ✅ Cache de arquivos estáticos
- ✅ Proteção contra ataques básicos
- ⏳ SSL/HTTPS (aguardando certificado)

### Acesso atual:
- Local: http://localhost
- Produção: http://camara.lidera.app.br
- Rede local: http://[IP_DA_MAQUINA]
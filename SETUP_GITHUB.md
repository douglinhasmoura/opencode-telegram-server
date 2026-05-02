# 🔧 Como configurar o GitHub no OpenCode Bot

## 📝 Passo a Passo

### 1️⃣ Criar Personal Access Token no GitHub

1. Acesse: [https://github.com/settings/tokens](https://github.com/settings/tokens)
2. Clique em **"Generate new token"** → **"Generate new token (classic)"**
3. Configure o token:
   - **Note**: `OpenCode Bot` (ou qualquer nome descritivo)
   - **Expiration**: Escolha a duração (recomendado: 90 dias ou mais)
   - **Select scopes**: ✅ Marque **`repo`** (Full control of private repositories)
     - Isso dá acesso para clonar, push, pull, etc.
4. Clique em **"Generate token"** no final da página
5. **⚠️ COPIE O TOKEN AGORA** - Você só verá ele uma vez!

### 2️⃣ Atualizar o arquivo .env

Edite o arquivo `.env` e preencha:

```bash
# Substitua pelos seus dados:
GITHUB_USERNAME=seu_usuario_github
GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

**Exemplo:**
```bash
GITHUB_USERNAME=dougl
GITHUB_TOKEN=ghp_1a2b3c4d5e6f7g8h9i0j1k2l3m4n5o6p7q8r9s0
```

### 3️⃣ Recriar o container

Execute:

```bash
docker-compose down
docker-compose up -d
```

Aguarde alguns minutos para a instalação do git e opencode.

### 4️⃣ Verificar se está funcionando

```bash
# Ver logs do servidor
docker-compose logs opencode-server

# Verificar se git está configurado
docker exec opencode-server-instance git config --global user.name
```

## ✅ Pronto!

Agora o OpenCode conseguirá:
- ✅ Clonar repositórios públicos
- ✅ Clonar repositórios privados (se você tiver acesso)
- ✅ Fazer commits
- ✅ Fazer push de alterações
- ✅ Criar branches

## 🔐 Segurança

⚠️ **IMPORTANTE:**
- Nunca compartilhe seu `.env` ou token
- Adicione `.env` ao `.gitignore`
- Use tokens com escopo mínimo necessário
- Revogue tokens antigos quando não precisar mais

## 🆘 Problemas?

**Erro "Authentication failed":**
- Verifique se o token está correto no `.env`
- Certifique-se de que marcou o scope `repo` ao criar o token
- Verifique se o token não expirou

**Container não inicia:**
```bash
# Ver logs detalhados
docker-compose logs -f opencode-server
```

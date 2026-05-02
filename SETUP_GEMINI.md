# 🤖 Como configurar o Google Gemini no OpenCode

## 📝 Passo a Passo

### 1️⃣ Obter API Key do Google Gemini

1. Acesse: [Google AI Studio](https://aistudio.google.com/app/apikey)
2. Clique em **"Get API Key"** ou **"Create API Key"**
3. Escolha um projeto do Google Cloud (ou crie um novo)
4. Copie a API key gerada (formato: `AIzaSy...`)

### 2️⃣ Atualizar o arquivo .env

Edite o arquivo `.env` e adicione sua API key:

```bash
GOOGLE_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
```

### 3️⃣ Recriar os containers

Execute:

```bash
docker-compose down
docker-compose up -d
```

Aguarde alguns minutos para a instalação.

### 4️⃣ Usar o Gemini via Telegram

Agora você pode usar os modelos Gemini no bot:

```
/model google/gemini-2.5-pro
```

Ou especificar no prompt:

```
Usando Gemini, me explique como funciona...
```

## 📋 Modelos Gemini Disponíveis

Os seguintes modelos estão configurados:

- ✅ `gemini-2.0-flash-exp` - Mais rápido (experimental)
- ✅ `gemini-2.0-flash-thinking-exp-1219` - Com raciocínio (experimental)
- ✅ `gemini-exp-1206` - Experimental
- ✅ `gemini-2.0-flash-thinking-exp` - Com raciocínio
- ✅ `gemini-2.5-flash` - Flash otimizado
- ✅ `gemini-2.5-pro` - Modelo Pro mais capaz

## ⚙️ Personalizar Modelos

Para adicionar/remover modelos, edite `opencode.json`:

```json
{
  "provider": {
    "google": {
      "options": {
        "apiKey": "{env:GOOGLE_API_KEY}"
      },
      "whitelist": [
        "gemini-2.5-flash",
        "gemini-2.5-pro"
      ]
    }
  }
}
```

## 🔐 Segurança

⚠️ **IMPORTANTE:**
- Nunca compartilhe sua API key do Google
- Adicione `.env` ao `.gitignore`
- Monitore o uso em: [Google Cloud Console](https://console.cloud.google.com/apis/dashboard)

## 💰 Custos

O Google Gemini tem:
- **Free tier generoso** para testes
- Veja preços em: [Google AI Pricing](https://ai.google.dev/pricing)

## 🆘 Problemas?

**Erro "API key not valid":**
- Verifique se copiou a key completa
- Certifique-se de que a API está habilitada no projeto
- Aguarde alguns minutos após criar a key

**Container não inicia:**
```bash
# Ver logs
docker-compose logs -f opencode-server
```

**Verificar se a variável está carregada:**
```bash
docker exec opencode-server-instance env | grep GOOGLE_API_KEY
```

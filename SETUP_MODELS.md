# 🤖 Como usar múltiplos modelos no OpenCode Bot

## 📋 Modelos disponíveis

### ✅ Já configurado:
- **Google Gemini** (6 modelos)

### ⚙️ Disponível para configurar:
- **Anthropic Claude** (3 modelos)
- **OpenAI GPT** (5 modelos)

---

## 🔑 Como adicionar API Keys

### 1️⃣ **Anthropic Claude**

**Obter API Key:**
1. Acesse: https://console.anthropic.com/
2. Crie uma conta ou faça login
3. Vá em **API Keys** → **Create Key**
4. Copie a key (formato: `sk-ant-...`)

**Adicionar ao .env:**
```bash
ANTHROPIC_API_KEY=sk-ant-api03-xxxxxxxxxxxxxxxxxxxxx
```

**Modelos disponíveis:**
- `claude-opus-4-6` - Mais capaz 🌟
- `claude-sonnet-4-5-20250929` - Balanceado
- `claude-haiku-4-5-20251001` - Mais rápido

---

### 2️⃣ **OpenAI GPT**

**Obter API Key:**
1. Acesse: https://platform.openai.com/api-keys
2. Crie uma conta ou faça login
3. Clique em **Create new secret key**
4. Copie a key (formato: `sk-proj-...`)

**Adicionar ao .env:**
```bash
OPENAI_API_KEY=sk-proj-xxxxxxxxxxxxxxxxxxxxxxxxxx
```

**Modelos disponíveis:**
- `gpt-5-2` - Mais novo 🌟
- `gpt-4o` - GPT-4 Optimized
- `gpt-4o-mini` - Mais barato
- `o1` - Raciocínio avançado
- `o1-mini` - Raciocínio rápido

---

## 🚀 Como usar no Telegram

### **Método 1: Comando /model**

Envie `/model` no bot e escolha o modelo:

```
/model
```

O bot vai mostrar todos os modelos disponíveis dos providers configurados.

### **Método 2: Especificar no prompt**

```
Usando Claude Opus, me explique como funciona...
```

```
Com GPT-4, crie um script Python que...
```

### **Método 3: Definir modelo padrão**

No `.env`, altere:
```bash
OPENCODE_MODEL_PROVIDER=anthropic
OPENCODE_MODEL_ID=claude-opus-4-6
```

---

## 🔄 Aplicar configurações

Depois de adicionar as API keys:

```bash
docker-compose down
docker-compose up -d
```

Aguarde ~10 segundos e pronto!

---

## 📊 Comparação de modelos

| Provider | Modelo | Uso recomendado | Velocidade | Custo |
|----------|--------|-----------------|------------|-------|
| **Google** | gemini-2.5-pro | Geral | ⚡⚡ | 💰 |
| **Google** | gemini-2.0-flash-exp | Rápido | ⚡⚡⚡ | 💰 |
| **Anthropic** | claude-opus-4-6 | Tarefas complexas | ⚡ | 💰💰💰 |
| **Anthropic** | claude-sonnet-4-5 | Balanceado | ⚡⚡ | 💰💰 |
| **Anthropic** | claude-haiku-4-5 | Rápido | ⚡⚡⚡ | 💰 |
| **OpenAI** | gpt-5-2 | Mais novo | ⚡⚡ | 💰💰💰 |
| **OpenAI** | gpt-4o | Multimodal | ⚡⚡ | 💰💰 |
| **OpenAI** | o1 | Raciocínio | ⚡ | 💰💰💰💰 |

---

## 💡 Dicas

### Para economizar:
- Use modelos "mini" ou "flash" para tarefas simples
- Use modelos premium apenas quando necessário

### Para melhor resultado:
- Claude Opus: Tarefas complexas, análise profunda
- GPT-5: Tarefas gerais, mais atualizado
- Gemini 2.5 Pro: Boa relação custo-benefício

### Quando usar cada um:
- **Código complexo**: Claude Opus ou GPT-5
- **Código simples**: Claude Haiku ou Gemini Flash
- **Raciocínio/matemática**: OpenAI o1
- **Multimodal (imagens)**: GPT-4o
- **Grátis/teste**: Gemini (tem free tier)

---

## 🆘 Problemas?

**Modelo não aparece:**
- Verifique se a API key está no `.env`
- Reinicie os containers

**Erro de autenticação:**
- Verifique se a key está correta
- Confirme que tem créditos na conta

**Bot não responde:**
```bash
docker-compose logs -f opencode-bot
```

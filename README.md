# 🤖 OpenCode Telegram Server

Bot do Telegram integrado com OpenCode que permite executar tarefas de desenvolvimento com IA diretamente pelo Telegram. Suporta múltiplos modelos de IA e integração com GitHub.

## ✨ Características

- 🤖 **Bot do Telegram** com interface conversacional
- 🧠 **Múltiplos modelos de IA**: Gemini, Claude, GPT e mais via OpenRouter
- 🆓 **Modo gratuito**: Usa limites diários do OpenCode (sem necessidade de API keys)
- 🔧 **Extensível**: Suporte a skills customizadas
- 🐙 **Integração GitHub**: Clone, commit e push direto pelo bot
- 🐳 **Docker**: Deploy simplificado com docker-compose

---

## 🚀 Início Rápido (Modo Gratuito)

### Pré-requisitos

- Docker e Docker Compose instalados
- Conta no Telegram
- Bot do Telegram criado (veja abaixo)

### 0. Criar o Bot do Telegram

**Passo a passo completo:**

1. **Abra o Telegram** e busque por `@BotFather`

2. **Crie um novo bot:**
   ```
   /newbot
   ```

3. **Escolha um nome** (ex: "Meu OpenCode Assistant")

4. **Escolha um username** (ex: "meu_opencode_bot")
   - Deve terminar com "bot" (ex: `my_awesome_bot`)
   - Deve ser único no Telegram

5. **Copie o Token** que aparece (formato: `123456789:ABCdefGHIjklMNOpqrsTUVwxyz`)
   - ⚠️ **GUARDE BEM ESSE TOKEN!** Você vai precisar dele no `.env`

6. **Configure permissões do bot** (opcional mas recomendado):
   ```
   /setprivacy - Defina como DISABLED para o bot ler todas mensagens
   /setjoingroups - Defina se o bot pode ser adicionado em grupos
   /setcommands - Configure comandos personalizados
   ```

7. **Obtenha seu User ID** (para restringir acesso):
   - Busque por `@userinfobot` no Telegram
   - Envie `/start`
   - Copie o seu User ID (ex: `123456789`)
   - Use isso no `.env` como `TELEGRAM_ALLOWED_USER_ID`

**Comandos úteis do BotFather:**

| Comando | Descrição |
|---------|-----------|
| `/mybots` | Ver e gerenciar seus bots |
| `/setname` | Alterar nome do bot |
| `/setdescription` | Definir descrição |
| `/setabouttext` | Definir texto "About" |
| `/setuserpic` | Definir foto do bot |
| `/deletebot` | Deletar o bot |

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/opencode-telegram-server.git
cd opencode-telegram-server
```

### 2. Configure as variáveis de ambiente

⚠️ **IMPORTANTE DE SEGURANÇA**: O arquivo `.env` contém informações sensíveis (tokens, senhas). Ele já está no `.gitignore` para não ser commitado. **NUNCA** remova `.env` do `.gitignore` ou compartilhe este arquivo!

Copie o arquivo de exemplo:

```bash
cp .env.example .env
```

Edite o `.env` com suas configurações:

#### 🔐 Configurações Obrigatórias

```bash
# Token do bot (obtido no passo anterior com @BotFather)
TELEGRAM_BOT_TOKEN=123456789:ABCdefGHIjklMNOpqrsTUVwxyz

# Senha para acessar o servidor OpenCode (escolha uma senha forte)
OPENCODE_SERVER_PASSWORD=sua_senha_segura_aqui

# URL do servidor (não altere se usar docker-compose)
OPENCODE_API_URL=http://opencode-server:4096

# Porta do servidor (não altere se usar docker-compose)
OPENCODE_PORT=4096

# Username padrão do servidor
OPENCODE_SERVER_USERNAME=opencode
```

#### 👤 Segurança (Altamente Recomendado)

```bash
# Seu User ID do Telegram (obtido com @userinfobot)
# Isso restringe o bot para APENAS você usar
TELEGRAM_ALLOWED_USER_ID=123456789

# Se deixar em branco, QUALQUER PESSOA pode usar seu bot!
# ⚠️ SEMPRE preencha isso para evitar uso não autorizado
```

#### 🌍 Idioma do Bot

```bash
# Idioma das respostas (en, pt, es, etc)
BOT_LOCALE=pt
```

#### 🐙 Integração com GitHub (Opcional)

```bash
# Seu username do GitHub
GITHUB_USERNAME=seu_usuario_github

# Personal Access Token (veja SETUP_GITHUB.md)
GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx
```

**Quando configurar GitHub:**
- ✅ Você quer que o bot clone repositórios privados
- ✅ Você quer que o bot faça commits/push automaticamente
- ✅ Você quer trabalhar com seus repositórios pelo bot

#### 💰 API Keys de IA (Opcional - Deixe em branco para modo FREE)

```bash
# OpenRouter - Acesso a 100+ modelos (RECOMENDADO)
OPENROUTER_API_KEY=sk-or-v1-xxxxxxxxxxxxxxxx

# Qual provedor usar por padrão
OPENCODE_MODEL_PROVIDER=openrouter

# Qual modelo usar por padrão
OPENCODE_MODEL_ID=deepseek/deepseek-v3.2

# Outras API Keys (use se preferir provedor direto)
GOOGLE_API_KEY=
ANTHROPIC_API_KEY=
OPENAI_API_KEY=
```

**Quando usar API Keys:**
- ✅ Você quer usar modelos premium sem limites
- ✅ Você está usando em produção
- ✅ Você precisa de respostas mais rápidas/prioritárias
- ❌ Para testar/estudar, deixe em branco (modo free)

> **💡 Modo Free**: Se você **não** preencher as API keys, o OpenCode usará os limites diários gratuitos dos provedores. Ideal para começar!

### 3. Inicie os containers

```bash
docker-compose up -d
```

Aguarde ~30 segundos para os serviços iniciarem.

### 4. Teste o bot

Abra o Telegram, encontre seu bot e envie:

```
/start
```

🎉 Pronto! Seu bot está funcionando.

---

## 🎯 Primeiros Passos com o Bot

### Comandos Essenciais

```bash
/start          # Iniciar/reiniciar o bot
/help           # Ver ajuda e comandos disponíveis
/model          # Escolher modelo de IA
/clear          # Limpar contexto da conversa
/reset          # Resetar completamente a sessão
```

### Testando o Bot

**1. Teste básico de conversação:**
```
Olá! Você está funcionando?
```

**2. Teste de código:**
```
Crie uma função Python que calcula fatorial
```

**3. Teste de skill (se tiver find-skills):**
```
Como faço para criar uma interface bonita?
```

**4. Teste com GitHub (se configurado):**
```
Clone o repositório github.com/torvalds/linux e me mostre a estrutura básica
```

### Dicas de Uso

**💬 Conversação Natural**
- Fale naturalmente, como se estivesse conversando com um colega desenvolvedor
- O bot entende contexto de mensagens anteriores
- Use `/clear` quando mudar completamente de assunto

**🧠 Escolhendo o Modelo Certo**

| Tarefa | Modelo Recomendado | Por quê |
|--------|-------------------|---------|
| Código simples | DeepSeek V3, Gemini Flash | Rápido e gratuito |
| Código complexo | Claude Opus, GPT-4 | Mais inteligente |
| Explicações | Claude Sonnet | Balanceado |
| Debugging | GPT-4o | Bom em análise |
| Matemática | OpenAI o1 | Raciocínio avançado |

**📝 Exemplos Práticos**

```
# Análise de código
Analise este código e sugira melhorias:
[cole seu código]

# Criação de scripts
Crie um script bash que faça backup de um diretório

# Debugging
Estou tendo este erro: [erro]
Como resolver?

# Refatoração
Refatore esta função para ficar mais legível:
[código]

# Documentação
Gere documentação JSDoc para esta função:
[código]

# Revisão de código
Revise este pull request e aponte problemas:
[link do PR ou código]
```

**🎨 Usando Skills**

```
# UI/UX Design
Crie um card de produto estilo glassmorphism em React

# Planejamento
/make-plan Implementar autenticação JWT com refresh token

# Documentação
Busque a documentação do React Router v6

# Code Review
Revise meu código seguindo as guidelines da Vercel
```

**⚙️ Personalizando o Bot**

```bash
# Mudar idioma para inglês
BOT_LOCALE=en

# Mudar modelo padrão
OPENCODE_MODEL_PROVIDER=openrouter
OPENCODE_MODEL_ID=anthropic/claude-sonnet-4-5
```

Edite o `.env` e reinicie: `docker-compose restart`

---

## ⚙️ Configuração Avançada

### 🔑 Usando API Keys Próprias

Se você quiser usar suas próprias API keys (sem limites ou para produção), veja os guias:

#### OpenRouter (Recomendado - Acesso a 100+ modelos)

1. Crie uma conta em https://openrouter.ai/
2. Gere uma API key
3. Adicione ao `.env`:
   ```bash
   OPENROUTER_API_KEY=sk-or-v1-xxxxxxxxxxxxx
   ```

**Modelos disponíveis via OpenRouter:**
- Anthropic Claude (Opus, Sonnet, Haiku)
- OpenAI GPT (GPT-4, GPT-5, o1)
- Google Gemini
- Meta Llama
- Mistral
- E muito mais...

#### Provedores Diretos

Você também pode usar API keys diretas:

- **Google Gemini**: [Ver guia](SETUP_GEMINI.md)
- **Anthropic Claude**: [Ver guia](SETUP_MODELS.md#anthropic-claude)
- **OpenAI GPT**: [Ver guia](SETUP_MODELS.md#openai-gpt)

### 🐙 Integração com GitHub

Para clonar repositórios privados e fazer commits:

[Ver guia completo de configuração do GitHub](SETUP_GITHUB.md)

### 🔌 Skills (Funcionalidades Extras)

O OpenCode suporta **skills** - extensões que adicionam capacidades especializadas ao bot.

#### ✅ Skills já instaladas

Este projeto já vem com as seguintes skills pré-instaladas no Dockerfile:

| Skill | Descrição | Tipo |
|-------|-----------|------|
| `oh-my-openagent` | Framework base para skills do OpenCode | Core |
| `opencode-agent-skills` | Coleção de skills para agentes | Toolkit |
| `opencode-dynamic-skills` | Skills dinâmicas e extensíveis | Toolkit |
| `@obra/superpowers` | Super poderes extras para o bot | Extra |
| `@openagent/find-skills` | 🔍 Descobre e sugere skills automaticamente | Essencial |

> 💡 **Dica**: Use o `find-skills` para descobrir automaticamente qual skill usar! Basta perguntar "como faço X?" e ele sugere a skill ideal.

#### 🎯 Skills disponíveis para uso

**🌟 Skill Essencial:**

| Skill | Descrição | Quando usar |
|-------|-----------|-------------|
| `find-skills` | 🔍 Descobre qual skill usar automaticamente | Sempre que não souber qual skill usar! |

**Outras Skills populares:**

| Skill | Descrição |
|-------|-----------|
| `context7-cli` | Fetch de documentação de bibliotecas |
| `ui-ux-pro-max` | Design de interfaces web e mobile |
| `web-design-guidelines` | Auditoria de UI/UX |
| `vercel-react-best-practices` | Otimização React/Next.js |
| `claude-mem:make-plan` | Criar planos de implementação |
| `claude-mem:smart-explore` | Exploração eficiente de código |

#### 🚀 Como usar skills

**Forma 1: Deixe o find-skills descobrir automaticamente (Recomendado)**

Apenas pergunte naturalmente e o bot vai sugerir a skill certa:

```
Como faço para criar uma interface bonita?
→ Bot sugere: ui-ux-pro-max

Preciso otimizar meu código React
→ Bot sugere: vercel-react-best-practices

Quero planejar uma feature complexa
→ Bot sugere: claude-mem:make-plan
```

**Forma 2: Especificar a skill manualmente**

```
Usando a skill ui-ux-pro-max, crie um landing page minimalista
```

**Forma 3: Comandos específicos (se a skill suportar)**

```
/make-plan Implementar autenticação JWT
```

#### ➕ Como adicionar novas skills

Para instalar skills adicionais, edite o `Dockerfile`:

**1. Adicione o pacote npm:**

```dockerfile
# Linha 13-18 do Dockerfile
RUN npm install -g \
    oh-my-openagent@latest \
    opencode-agent-skills@latest \
    opencode-dynamic-skills@latest \
    @obra/superpowers@latest \
    @openagent/find-skills@latest \
    sua-nova-skill@latest
```

**2. Configure no opencode.json (se necessário):**

```dockerfile
# Linha 23-39 do Dockerfile - adicione na lista de plugins
"plugin": [
  "oh-my-openagent",
  "opencode-agent-skills",
  "opencode-dynamic-skills",
  "sua-nova-skill"
]
```

**3. Rebuilde a imagem:**

```bash
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

#### 📦 Encontrando mais skills

- **NPM**: https://www.npmjs.com/search?q=opencode-skill
- **GitHub**: Busque por `opencode-skill` ou `openagent-skill`
- **Documentação**: https://docs.opencode.ai/skills

> **Nota**: Algumas skills podem exigir configurações adicionais ou API keys. Consulte a documentação de cada skill.

---

## 📖 Como Usar

### Comandos básicos

```bash
/start          # Iniciar o bot
/model          # Escolher modelo de IA
/clear          # Limpar contexto da conversa
/help           # Ajuda
```

### Exemplos de uso

**Análise de código:**
```
Analise este arquivo e sugira melhorias:
[cole o código]
```

**Criar script:**
```
Crie um script Python que faça web scraping de notícias
```

**Debugging:**
```
Estou tendo este erro: [cole o erro]
Como resolver?
```

**Com GitHub:**
```
Clone o repositório github.com/user/repo e me mostre a estrutura
```

---

## 🔧 Administração

### Ver logs

```bash
# Logs do servidor OpenCode
docker-compose logs -f opencode-server

# Logs do bot do Telegram
docker-compose logs -f opencode-bot
```

### Reiniciar serviços

```bash
docker-compose restart
```

### Atualizar configurações

Após editar o `.env`:

```bash
docker-compose down
docker-compose up -d
```

### Backup de dados

Os dados persistentes ficam em volumes Docker:

```bash
# Listar volumes
docker volume ls | grep opencode

# Backup manual
docker run --rm -v opencode-data:/data -v $(pwd):/backup alpine tar czf /backup/opencode-backup.tar.gz /data
```

---

## 🏗️ Arquitetura

```
┌─────────────────┐
│  Telegram Bot   │
│   (Node.js)     │
└────────┬────────┘
         │ HTTP
         ↓
┌─────────────────┐
│ OpenCode Server │
│   (Python)      │
└────────┬────────┘
         │
         ├→ Google Gemini (free tier)
         ├→ OpenRouter (100+ modelos)
         ├→ Anthropic Claude
         ├→ OpenAI GPT
         └→ GitHub API
```

---

## 🔒 Segurança

- ⚠️ **NUNCA** commite o arquivo `.env`
- 🔐 Use senhas fortes no `OPENCODE_SERVER_PASSWORD`
- 🔑 Revogue tokens não utilizados
- 🚫 Não compartilhe seu bot token publicamente
- 📦 Mantenha os containers atualizados

---

## 🆘 Troubleshooting

### Bot não responde mensagens

**Sintomas**: Você envia mensagem mas o bot não responde.

**Soluções:**

```bash
# 1. Verifique se os containers estão rodando
docker ps
# Deve mostrar: opencode-server-instance e opencode-bot-instance

# 2. Veja os logs do bot
docker-compose logs -f opencode-bot

# 3. Veja os logs do servidor
docker-compose logs -f opencode-server

# 4. Reinicie tudo
docker-compose restart
```

**Causas comuns:**
- ❌ `TELEGRAM_BOT_TOKEN` incorreto ou inválido
- ❌ `TELEGRAM_ALLOWED_USER_ID` não é o seu User ID
- ❌ Servidor OpenCode não está rodando
- ❌ Bot não tem permissão para ler mensagens (veja `/setprivacy` no BotFather)

### Erro "Forbidden: bot was blocked by the user"

**Solução**: Você bloqueou o bot no Telegram.
1. Abra o chat com o bot
2. Clique em "Desbloquear" ou "Unblock"
3. Envie `/start` novamente

### Erro "Unauthorized" nos logs

**Causa**: Token do bot inválido.

**Solução:**
1. Verifique se copiou o token completo do BotFather
2. Verifique se não tem espaços extras no `.env`
3. Gere um novo token: `/token` no @BotFather
4. Atualize o `.env` e reinicie: `docker-compose restart`

### Bot responde para outras pessoas

**Causa**: `TELEGRAM_ALLOWED_USER_ID` não está configurado ou está vazio.

**Solução:**
1. Obtenha seu User ID com @userinfobot
2. Adicione ao `.env`:
   ```bash
   TELEGRAM_ALLOWED_USER_ID=123456789
   ```
3. Reinicie: `docker-compose restart`

### Erro "Authentication failed" (GitHub)

**Causa**: Token do GitHub inválido ou sem permissões.

**Solução:**
- Verifique se o token está correto no `.env`
- Certifique-se de que marcou o scope `repo` ao criar o token
- Verifique se o token não expirou
- Veja: [SETUP_GITHUB.md](SETUP_GITHUB.md)

### Modelo não aparece no /model

**Causa**: API key não configurada ou inválida.

**Solução:**
- Verifique se a API key está no `.env`
- Verifique se tem créditos na conta do provedor
- Reinicie os containers: `docker-compose restart`
- Teste com modo free primeiro: `OPENCODE_MODEL_PROVIDER=opencode`

### Rate limit atingido (modo free)

**Causa**: Limite diário do provedor free atingido.

**Soluções:**
- ⏰ Aguarde o reset diário (geralmente à meia-noite UTC), ou
- 💰 Configure uma API key própria (veja [Configuração Avançada](#configuração-avançada))

### Container não inicia

```bash
# Ver logs detalhados
docker-compose logs

# Verificar se tem outro serviço usando a porta 4096
netstat -an | grep 4096

# Rebuildar do zero
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d
```

### Erro "Cannot find module" nos logs

**Causa**: Skills ou dependências não instaladas.

**Solução:**
```bash
# Rebuildar imagem com --no-cache
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Bot está lento / demora para responder

**Causas e soluções:**
- 🐌 **Modo free**: Modelos gratuitos têm prioridade baixa
  - Solução: Use OpenRouter com modelos mais rápidos
- 🧠 **Modelo pesado**: Claude Opus, GPT-4, etc são lentos
  - Solução: Use modelos mais rápidos (Haiku, GPT-4o-mini, DeepSeek)
- 📦 **Container com poucos recursos**: Docker com pouca RAM/CPU
  - Solução: Aumente recursos do Docker nas configurações

### Como resetar tudo

```bash
# ATENÇÃO: Isso apaga TODOS os dados do bot!
docker-compose down -v
docker volume rm opencode-data opencode-workspace
docker-compose up -d
```

---

## 📋 Referência Rápida

### Variáveis de Ambiente Importantes

| Variável | Obrigatório? | Descrição | Exemplo |
|----------|-------------|-----------|---------|
| `TELEGRAM_BOT_TOKEN` | ✅ Sim | Token do bot (BotFather) | `123456789:ABC...` |
| `OPENCODE_SERVER_PASSWORD` | ✅ Sim | Senha do servidor | `minhasenha123` |
| `TELEGRAM_ALLOWED_USER_ID` | ⚠️ Recomendado | Seu User ID (segurança) | `123456789` |
| `BOT_LOCALE` | ❌ Não | Idioma do bot | `pt`, `en`, `es` |
| `GITHUB_USERNAME` | ❌ Não | Username do GitHub | `seu_usuario` |
| `GITHUB_TOKEN` | ❌ Não | Token do GitHub | `ghp_xxxxx` |
| `OPENROUTER_API_KEY` | ❌ Não | API Key OpenRouter | `sk-or-v1-xxxxx` |
| `OPENCODE_MODEL_PROVIDER` | ❌ Não | Provedor padrão | `opencode`, `openrouter` |
| `OPENCODE_MODEL_ID` | ❌ Não | Modelo padrão | `big-pickle`, `deepseek/v3.2` |

### Comandos Docker Úteis

```bash
# Iniciar
docker-compose up -d

# Parar
docker-compose down

# Ver logs
docker-compose logs -f
docker-compose logs -f opencode-bot
docker-compose logs -f opencode-server

# Reiniciar
docker-compose restart

# Rebuildar
docker-compose build --no-cache
docker-compose up -d

# Ver status
docker-compose ps

# Entrar no container
docker exec -it opencode-server-instance sh
docker exec -it opencode-bot-instance sh

# Limpar tudo (CUIDADO!)
docker-compose down -v
docker system prune -a
```

### Estrutura de Diretórios

```
opencode-telegram-server/
├── .env                    # Suas configurações (NÃO COMMITAR!)
├── .env.example           # Exemplo de configuração
├── docker-compose.yaml    # Configuração dos containers
├── Dockerfile             # Imagem do servidor OpenCode
├── opencode.json          # Config do OpenCode (opcional)
├── SETUP_GITHUB.md        # Guia GitHub
├── SETUP_GEMINI.md        # Guia Gemini
├── SETUP_MODELS.md        # Guia de modelos
└── README.md              # Este arquivo
```

### Volumes Docker

```bash
# Dados persistentes
opencode-data              # Configurações e cache do OpenCode
opencode-workspace         # Arquivos e repositórios clonados
```

## 📚 Documentação Adicional

- [Configuração do GitHub](SETUP_GITHUB.md)
- [Configuração do Gemini](SETUP_GEMINI.md)
- [Múltiplos Modelos de IA](SETUP_MODELS.md)

---

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se livre para:

- 🐛 Reportar bugs
- 💡 Sugerir novas features
- 📖 Melhorar a documentação
- 🔧 Enviar pull requests

---

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

---

## 👨‍💻 Autores

**Setup e Configuração:**
- Douglas Moura ([@douglinhasmoura](https://github.com/douglinhasmoura))

**Bot Original:**
- [@grinev](https://github.com/grinev) - Criador do [opencode-telegram-bot](https://www.npmjs.com/package/@grinev/opencode-telegram-bot)

---

## 🙏 Agradecimentos

- [OpenCode](https://opencode.ai/) - Framework base
- [@grinev](https://github.com/grinev) - Desenvolvedor do bot do Telegram

---

**Feito com ❤️ para desenvolvedores que amam automação**

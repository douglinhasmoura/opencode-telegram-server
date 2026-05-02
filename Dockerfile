FROM node:20-slim

# Instalar git e dependências
RUN apt-get update -qq && \
    apt-get install -y -qq git curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Configurar git globalmente
RUN git config --global init.defaultBranch main && \
    git config --global credential.helper store

# Instalar opencode-ai globalmente
RUN npm install -g opencode-ai@latest

# Instalar skills populares globalmente (usando nome atualizado oh-my-openagent)
RUN npm install -g \
    oh-my-openagent@latest \
    opencode-agent-skills@latest \
    opencode-dynamic-skills@latest \
    @obra/superpowers@latest \
    @openagent/find-skills@latest 2>/dev/null || true

# Criar diretórios de configuração
RUN mkdir -p /root/.config/opencode

# Criar configuração inicial do OpenCode com plugins e provider OpenRouter
RUN echo '{\n\
  "$schema": "https://opencode.ai/config.json",\n\
  "plugin": [\n\
    "oh-my-openagent",\n\
    "opencode-agent-skills",\n\
    "opencode-dynamic-skills"\n\
  ],\n\
  "provider": {\n\
    "openrouter": {\n\
      "options": {\n\
        "apiKey": "{env:OPENROUTER_API_KEY}",\n\
        "maxTokens": 2000,\n\
        "systemPrompt": "Be extremely concise and direct. Use short responses. Only explain when absolutely necessary. Focus on code and actions, not explanations."\n\
      }\n\
    }\n\
  }\n\
}' > /root/.config/opencode/opencode.json

# Criar diretório de trabalho e workspace
WORKDIR /app
RUN mkdir -p /app/workspace && chmod -R 777 /app/workspace

# Volume para configurações e dados
VOLUME ["/root/.config/opencode", "/root/.local/share/opencode"]

# Porta do servidor
EXPOSE 4096

# Comando padrão (será sobrescrito pelo docker-compose)
# Usar exec para substituir o processo sh pelo opencode, evitando problemas de sinal
CMD ["sh", "-c", "exec opencode serve --port 4096 --hostname 0.0.0.0"]

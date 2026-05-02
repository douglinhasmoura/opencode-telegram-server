# Helper script para executar comandos no container opencode-server
param(
    [Parameter(Mandatory=$false)]
    [string]$Command
)

if ($Command) {
    # Executar comando diretamente
    docker exec -it opencode-server-instance bash -c $Command
} else {
    # Entrar no bash interativo com suporte a paste
    $env:COMPOSE_INTERACTIVE_NO_CLI = 1
    docker exec -it opencode-server-instance bash
}

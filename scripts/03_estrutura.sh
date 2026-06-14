#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/03_estrutura.log"
BASE_DIR="/app/pmsa"

registrar_log() {
    local status=$1
    local mensagem=$2

    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

remover_estrutura_antiga() {
    echo "======================================"
    echo "  PMSA - Estrutura de Diretórios"
    echo "======================================"
    echo ""
    echo "[INFO] Verificando estrutura antiga..."
    echo "[AVISO] Apenas o diretório $BASE_DIR será removido, caso exista."

    if [ -d "$BASE_DIR" ]; then
        rm -rf "$BASE_DIR"

        if [ $? -eq 0 ]; then
            echo "[OK] Estrutura antiga removida com segurança!"
            registrar_log "OK" "Estrutura antiga removida: $BASE_DIR"
        else
            echo "[ERRO] Falha ao remover estrutura antiga!"
            registrar_log "ERRO" "Falha ao remover estrutura antiga: $BASE_DIR"
            exit 1
        fi
    else
        echo "[INFO] Nenhuma estrutura antiga encontrada em $BASE_DIR"
        registrar_log "INFO" "Nenhuma estrutura antiga encontrada"
    fi
}

criar_estrutura() {
    echo ""
    echo "[INFO] Criando estrutura de diretórios PMSA..."

    mkdir -p "$BASE_DIR/servidores/minecraft"
    mkdir -p "$BASE_DIR/servidores/counter-strike"
    mkdir -p "$BASE_DIR/servidores/fortnite"
    mkdir -p "$BASE_DIR/servidores/rocket-league"
    mkdir -p "$BASE_DIR/jogadores"
    mkdir -p "$BASE_DIR/matchmaking"
    mkdir -p "$BASE_DIR/logs"
    mkdir -p "$BASE_DIR/backups"
    mkdir -p "$BASE_DIR/deploy"

    if [ $? -eq 0 ]; then
        echo "[OK] Diretórios criados com sucesso!"
        registrar_log "OK" "Estrutura de diretórios criada em $BASE_DIR"
    else
        echo "[ERRO] Falha ao criar diretórios!"
        registrar_log "ERRO" "Falha ao criar estrutura em $BASE_DIR"
        exit 1
    fi
}

criar_arquivos_iniciais() {
    echo ""
    echo "[INFO] Criando arquivos iniciais..."

    echo "Servidor Minecraft - PMSA Platform - $(date)" > "$BASE_DIR/servidores/minecraft/servidor.conf"
    echo "Servidor Counter-Strike - PMSA Platform - $(date)" > "$BASE_DIR/servidores/counter-strike/servidor.conf"
    echo "Servidor Fortnite - PMSA Platform - $(date)" > "$BASE_DIR/servidores/fortnite/servidor.conf"
    echo "Servidor Rocket League - PMSA Platform - $(date)" > "$BASE_DIR/servidores/rocket-league/servidor.conf"
    echo "Registro de jogadores PMSA - $(date)" > "$BASE_DIR/jogadores/jogadores.txt"
    echo "Fila de matchmaking PMSA - $(date)" > "$BASE_DIR/matchmaking/fila.txt"
    echo "Logs operacionais dos servidores PMSA - $(date)" > "$BASE_DIR/logs/operacional.log"
    echo "Diretório de deploy da PMSA Platform - $(date)" > "$BASE_DIR/deploy/README.txt"

    if [ $? -eq 0 ]; then
        echo "[OK] Arquivos iniciais criados!"
        registrar_log "OK" "Arquivos iniciais criados"
    else
        echo "[ERRO] Falha ao criar arquivos iniciais!"
        registrar_log "ERRO" "Falha ao criar arquivos iniciais"
        exit 1
    fi
}

exibir_estrutura() {
    echo ""
    echo "[INFO] Estrutura criada:"
    find "$BASE_DIR" -type d | sed 's|[^/]*/|  |g'

    echo ""
    echo "[INFO] Arquivos iniciais:"
    find "$BASE_DIR" -type f

    echo ""
    echo "Estrutura criada em: $(date)"
    echo "======================================"

    registrar_log "OK" "Estrutura exibida com sucesso"
}

remover_estrutura_antiga
criar_estrutura
criar_arquivos_iniciais
exibir_estrutura
#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/01_update.log"

atualizar_sistema() {
    echo "======================================"
    echo "  PMSA - Atualização do Sistema"
    echo "======================================"
    echo "Iniciando atualização em: $(date)"
    echo ""

    echo "[INFO] Atualizando lista de pacotes..."
    apt update -y

    if [ $? -eq 0 ]; then
        echo "[OK] Lista de pacotes atualizada com sucesso!"
    else
        echo "[ERRO] Falha ao atualizar lista de pacotes!"
        registrar_log "ERRO" "Falha ao atualizar lista de pacotes"
        exit 1
    fi

    echo ""
    echo "[INFO] Atualizando pacotes instalados..."
    apt upgrade -y

    if [ $? -eq 0 ]; then
        echo "[OK] Pacotes atualizados com sucesso!"
        registrar_log "OK" "Sistema atualizado com sucesso"
    else
        echo "[ERRO] Falha ao atualizar pacotes!"
        registrar_log "ERRO" "Falha ao atualizar pacotes"
        exit 1
    fi

    echo ""
    echo "Atualização concluída em: $(date)"
    echo "======================================"
}

registrar_log() {
    local status=$1
    local mensagem=$2
    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

# Execução
atualizar_sistema
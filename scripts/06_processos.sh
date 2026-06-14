#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/06_processos.log"

registrar_log() {
    local status=$1
    local mensagem=$2
    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

listar_processos() {
    echo "======================================"
    echo "  PMSA - Gerenciamento de Processos"
    echo "======================================"
    echo ""
    echo "[INFO] Processos ativos no sistema:"
    echo ""
    ps aux --no-headers | head -20
    echo ""
    echo "[INFO] Total de processos: $(ps aux --no-headers | wc -l)"
    registrar_log "OK" "Processos listados com sucesso"
    echo "======================================"
}

buscar_processo() {
    local nome=$1

    if [ -z "$nome" ]; then
        echo "[ERRO] Informe o nome do processo para buscar!"
        echo "Uso: ./06_processos.sh buscar <nome>"
        exit 1
    fi

    echo "======================================"
    echo "  PMSA - Buscar Processo: $nome"
    echo "======================================"
    echo ""

    RESULTADO=$(ps aux | grep -i "$nome" | grep -v grep)

    if [ -z "$RESULTADO" ]; then
        echo "[INFO] Nenhum processo encontrado com o nome: $nome"
        registrar_log "INFO" "Processo não encontrado: $nome"
    else
        echo "[OK] Processos encontrados:"
        echo ""
        echo "$RESULTADO"
        registrar_log "OK" "Processo encontrado: $nome"
    fi
    echo "======================================"
}

matar_processo() {
    local pid=$1

    if [ -z "$pid" ]; then
        echo "[ERRO] Informe o PID do processo para encerrar!"
        echo "Uso: ./06_processos.sh matar <PID>"
        registrar_log "ERRO" "Tentativa de encerrar processo sem PID"
        exit 1
    fi

    echo "======================================"
    echo "  PMSA - Encerrar Processo PID: $pid"
    echo "======================================"
    echo ""

    if ! ps -p "$pid" > /dev/null 2>&1; then
        echo "[ERRO] Processo com PID $pid não encontrado!"
        registrar_log "ERRO" "PID não encontrado: $pid"
        exit 1
    fi

    echo "[AVISO] Encerrando processo PID: $pid"
    kill -15 "$pid"

    if [ $? -eq 0 ]; then
        echo "[OK] Processo $pid encerrado com sucesso!"
        registrar_log "OK" "Processo encerrado: PID $pid"
    else
        echo "[ERRO] Falha ao encerrar processo $pid!"
        registrar_log "ERRO" "Falha ao encerrar PID: $pid"
        exit 1
    fi
    echo "======================================"
}

ACAO=$1
PARAMETRO=$2

case "$ACAO" in
    listar)
        listar_processos
        ;;
    buscar)
        buscar_processo "$PARAMETRO"
        ;;
    matar)
        matar_processo "$PARAMETRO"
        ;;
    *)
        echo "======================================"
        echo "  PMSA - Gerenciamento de Processos"
        echo "======================================"
        echo ""
        echo "Uso: ./06_processos.sh <acao> [parametro]"
        echo ""
        echo "Ações disponíveis:"
        echo "  listar          - Lista todos os processos ativos"
        echo "  buscar <nome>   - Busca processo por nome"
        echo "  matar  <PID>    - Encerra processo pelo PID"
        echo ""
        echo "Exemplos:"
        echo "  ./06_processos.sh listar"
        echo "  ./06_processos.sh buscar apache"
        echo "  ./06_processos.sh matar 1234"
        echo "======================================"
        ;;
esac
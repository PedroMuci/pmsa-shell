#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/05_deploy.log"
ORIGEM="/app/source"
DESTINO="/var/www/html"

registrar_log() {
    local status=$1
    local mensagem=$2

    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

verificar_origem() {
    echo "======================================"
    echo "  PMSA - Deploy do Site Estático"
    echo "======================================"
    echo ""
    echo "[INFO] Verificando arquivos de origem em: $ORIGEM"

    if [ ! -d "$ORIGEM" ]; then
        echo "[ERRO] Diretório de origem não encontrado: $ORIGEM"
        registrar_log "ERRO" "Diretório de origem não encontrado: $ORIGEM"
        exit 1
    fi

    if [ ! -f "$ORIGEM/index.html" ]; then
        echo "[ERRO] Arquivo index.html não encontrado em $ORIGEM"
        registrar_log "ERRO" "index.html não encontrado em $ORIGEM"
        exit 1
    fi

    echo "[OK] Arquivos de origem encontrados!"
    registrar_log "OK" "Arquivos de origem encontrados"
}

preparar_destino() {
    echo ""
    echo "[INFO] Preparando diretório de destino: $DESTINO"

    mkdir -p "$DESTINO"

    if [ $? -ne 0 ]; then
        echo "[ERRO] Falha ao criar/verificar diretório de destino!"
        registrar_log "ERRO" "Falha ao preparar diretório de destino: $DESTINO"
        exit 1
    fi

    echo "[INFO] Limpando arquivos antigos do destino..."
    rm -rf "$DESTINO"/*

    if [ $? -eq 0 ]; then
        echo "[OK] Diretório de destino preparado com sucesso!"
        registrar_log "OK" "Diretório de destino preparado e limpo"
    else
        echo "[ERRO] Falha ao limpar diretório de destino!"
        registrar_log "ERRO" "Falha ao limpar diretório de destino: $DESTINO"
        exit 1
    fi
}

realizar_deploy() {
    echo ""
    echo "[INFO] Copiando arquivos para $DESTINO..."

    cp -r "$ORIGEM"/* "$DESTINO"/

    if [ $? -eq 0 ]; then
        echo "[OK] Arquivos copiados com sucesso!"
        registrar_log "OK" "Arquivos copiados para $DESTINO"
    else
        echo "[ERRO] Falha ao copiar arquivos!"
        registrar_log "ERRO" "Falha ao copiar arquivos para $DESTINO"
        exit 1
    fi
}

validar_deploy() {
    echo ""
    echo "[INFO] Validando deploy..."

    if [ -f "$DESTINO/index.html" ]; then
        echo "[OK] index.html encontrado no destino!"
        registrar_log "OK" "Deploy validado com sucesso"
    else
        echo "[ERRO] index.html não encontrado no destino!"
        registrar_log "ERRO" "Deploy falhou - index.html ausente no destino"
        exit 1
    fi

    echo ""
    echo "[INFO] Arquivos publicados em $DESTINO:"
    ls -lh "$DESTINO"

    echo ""
    echo "Deploy concluído em: $(date)"
    echo "======================================"
}

verificar_origem
preparar_destino
realizar_deploy
validar_deploy
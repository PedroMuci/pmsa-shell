#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/04_backup.log"
ORIGEM="/app/pmsa"
DESTINO="/app/backups"
DATA=$(date '+%Y-%m-%d_%H-%M')
NOME_BACKUP="backup_pmsa_$DATA.tar.gz"

registrar_log() {
    local status=$1
    local mensagem=$2

    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

verificar_origem() {
    echo "======================================"
    echo "  PMSA - Backup Automatizado"
    echo "======================================"
    echo ""
    echo "[INFO] Verificando diretório de origem: $ORIGEM"

    if [ ! -d "$ORIGEM" ]; then
        echo "[ERRO] Diretório de origem não encontrado: $ORIGEM"
        echo "[INFO] Execute primeiro o script 03_estrutura.sh"
        registrar_log "ERRO" "Diretório de origem não encontrado: $ORIGEM"
        exit 1
    fi

    echo "[OK] Diretório de origem encontrado!"
    registrar_log "OK" "Diretório de origem encontrado: $ORIGEM"
}

preparar_destino() {
    echo ""
    echo "[INFO] Preparando diretório de destino: $DESTINO"

    mkdir -p "$DESTINO"

    if [ $? -eq 0 ]; then
        echo "[OK] Diretório de destino pronto!"
        registrar_log "OK" "Diretório de destino preparado: $DESTINO"
    else
        echo "[ERRO] Falha ao criar diretório de destino: $DESTINO"
        registrar_log "ERRO" "Falha ao preparar diretório de destino: $DESTINO"
        exit 1
    fi
}

realizar_backup() {
    echo ""
    echo "[INFO] Criando backup: $NOME_BACKUP"

    tar -czf "$DESTINO/$NOME_BACKUP" -C /app pmsa

    if [ $? -eq 0 ]; then
        echo "[OK] Backup criado com sucesso!"
        registrar_log "OK" "Backup criado: $NOME_BACKUP"
    else
        echo "[ERRO] Falha ao criar backup!"
        registrar_log "ERRO" "Falha ao criar backup: $NOME_BACKUP"
        exit 1
    fi
}

validar_backup() {
    echo ""
    echo "[INFO] Validando backup gerado..."

    if [ -s "$DESTINO/$NOME_BACKUP" ]; then
        TAMANHO=$(du -sh "$DESTINO/$NOME_BACKUP" | cut -f1)

        echo "[OK] Backup validado com sucesso!"
        echo "[INFO] Arquivo: $NOME_BACKUP"
        echo "[INFO] Tamanho: $TAMANHO"
        echo "[INFO] Local: $DESTINO"

        registrar_log "OK" "Backup validado: $NOME_BACKUP | Tamanho: $TAMANHO"
    else
        echo "[ERRO] Backup não encontrado ou arquivo vazio!"
        registrar_log "ERRO" "Backup não encontrado ou vazio: $NOME_BACKUP"
        exit 1
    fi

    echo ""
    echo "[INFO] Backups disponíveis em $DESTINO:"
    ls -lh "$DESTINO"/*.tar.gz 2>/dev/null || echo "Nenhum backup .tar.gz encontrado."

    echo ""
    echo "Backup concluído em: $(date)"
    echo "======================================"
}

verificar_origem
preparar_destino
realizar_backup
validar_backup
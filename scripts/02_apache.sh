#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/02_apache.log"

registrar_log() {
    local status=$1
    local mensagem=$2

    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

instalar_apache() {
    echo "======================================"
    echo "  PMSA - Instalação do Apache"
    echo "======================================"
    echo ""

    if command -v apache2 &> /dev/null; then
        echo "[OK] Apache já está instalado no sistema."
        registrar_log "OK" "Apache já estava instalado"
        return 0
    fi

    echo "[INFO] Apache não encontrado. Instalando Apache..."
    apt update
    apt install -y apache2

    if [ $? -eq 0 ]; then
        echo "[OK] Apache instalado com sucesso!"
        registrar_log "OK" "Apache instalado com sucesso"
    else
        echo "[ERRO] Falha ao instalar Apache!"
        registrar_log "ERRO" "Falha ao instalar Apache"
        exit 1
    fi
}

verificar_apache() {
    echo ""
    echo "[INFO] Verificando instalação do Apache..."

    if command -v apache2 &> /dev/null; then
        echo "[OK] Apache está instalado no sistema."
        registrar_log "OK" "Apache verificado e presente no sistema"
    else
        echo "[ERRO] Apache não encontrado após a instalação."
        registrar_log "ERRO" "Apache não encontrado após tentativa de instalação"
        exit 1
    fi

    echo ""
    echo "[INFO] Iniciando serviço Apache..."

    service apache2 start

    if [ $? -eq 0 ]; then
        echo "[OK] Apache iniciado com sucesso!"
        registrar_log "OK" "Serviço Apache iniciado"
    else
        echo "[AVISO] Não foi possível iniciar o Apache via service."
        registrar_log "AVISO" "Falha ao iniciar serviço Apache"
    fi
}

versao_apache() {
    echo ""
    echo "[INFO] Versão do Apache instalada:"

    if command -v apache2 &> /dev/null; then
        apache2 -v
        registrar_log "INFO" "Versão do Apache verificada"
    else
        echo "[ERRO] Não foi possível exibir a versão, pois o Apache não está instalado."
        registrar_log "ERRO" "Falha ao verificar versão do Apache"
    fi

    echo "======================================"
}

instalar_apache
verificar_apache
versao_apache
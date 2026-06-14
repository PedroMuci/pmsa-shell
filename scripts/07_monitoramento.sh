#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/07_monitoramento.log"

registrar_log() {
    local status=$1
    local mensagem=$2

    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

verificar_cpu() {
    echo "[INFO] Uso de CPU:"

    CPU=$(top -bn1 | awk '/Cpu\(s\)/ {print $2}' | cut -d'%' -f1)

    if [ -z "$CPU" ]; then
        CPU="0"
    fi

    echo "  CPU em uso: ${CPU}%"

    if (( $(echo "$CPU > 80" | bc -l) )); then
        echo "  [ALERTA] Uso de CPU acima de 80%!"
        registrar_log "ALERTA" "CPU acima de 80%: ${CPU}%"
    else
        echo "  [OK] Uso de CPU normal"
        registrar_log "OK" "CPU normal: ${CPU}%"
    fi
}

verificar_memoria() {
    echo ""
    echo "[INFO] Uso de Memória RAM:"

    TOTAL=$(free -m | awk '/Mem:/ {print $2}')
    USADO=$(free -m | awk '/Mem:/ {print $3}')
    PERCENTUAL=$(awk "BEGIN {printf \"%.0f\", ($USADO/$TOTAL)*100}")

    echo "  Total: ${TOTAL}MB | Usado: ${USADO}MB | Percentual: ${PERCENTUAL}%"

    if [ "$PERCENTUAL" -gt 80 ]; then
        echo "  [ALERTA] Uso de memória acima de 80%!"
        registrar_log "ALERTA" "Memória acima de 80%: ${PERCENTUAL}%"
    else
        echo "  [OK] Uso de memória normal"
        registrar_log "OK" "Memória normal: ${PERCENTUAL}%"
    fi
}

verificar_disco() {
    echo ""
    echo "[INFO] Uso de Disco:"

    USO_DISCO=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
    TOTAL_DISCO=$(df -h / | awk 'NR==2 {print $2}')
    USADO_DISCO=$(df -h / | awk 'NR==2 {print $3}')

    echo "  Total: ${TOTAL_DISCO} | Usado: ${USADO_DISCO} | Percentual: ${USO_DISCO}%"

    if [ "$USO_DISCO" -gt 80 ]; then
        echo "  [ALERTA] Uso de disco acima de 80%!"
        registrar_log "ALERTA" "Disco acima de 80%: ${USO_DISCO}%"
    else
        echo "  [OK] Uso de disco normal"
        registrar_log "OK" "Disco normal: ${USO_DISCO}%"
    fi
}

verificar_apache() {
    echo ""
    echo "[INFO] Status do Apache:"

    if command -v apache2 &> /dev/null; then
        if service apache2 status > /dev/null 2>&1; then
            echo "  [OK] Apache em execução"
            registrar_log "OK" "Apache em execução"
        else
            echo "  [ALERTA] Apache instalado, porém não está em execução!"
            registrar_log "ALERTA" "Apache instalado mas parado"
        fi
    else
        echo "  [ALERTA] Apache não está instalado!"
        registrar_log "ALERTA" "Apache não instalado"
    fi
}

monitorar() {
    echo "======================================"
    echo " PMSA - Monitoramento do Sistema"
    echo "======================================"
    echo " Data/Hora: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "======================================"
    echo ""

    registrar_log "INFO" "Monitoramento iniciado"

    verificar_cpu
    verificar_memoria
    verificar_disco
    verificar_apache

    echo ""
    echo "Monitoramento concluído em: $(date)"
    echo "======================================"

    registrar_log "OK" "Monitoramento executado com sucesso"
}

monitorar
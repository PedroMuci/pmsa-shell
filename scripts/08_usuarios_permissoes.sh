#!/bin/bash

LOG_DIR="/app/logs"
LOG_FILE="$LOG_DIR/08_usuarios_permissoes.log"

registrar_log() {
    local status=$1
    local mensagem=$2
    mkdir -p "$LOG_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$status] $mensagem" >> "$LOG_FILE"
}

criar_grupos() {
    echo "======================================"
    echo "  PMSA - Usuários e Permissões"
    echo "======================================"
    echo ""
    echo "[INFO] Criando grupos do sistema PMSA..."

    if ! getent group pmsa_ops > /dev/null 2>&1; then
        groupadd pmsa_ops
        echo "[OK] Grupo pmsa_ops criado!"
        registrar_log "OK" "Grupo pmsa_ops criado"
    else
        echo "[INFO] Grupo pmsa_ops já existe"
        registrar_log "INFO" "Grupo pmsa_ops já existe"
    fi

    if ! getent group pmsa_servidores > /dev/null 2>&1; then
        groupadd pmsa_servidores
        echo "[OK] Grupo pmsa_servidores criado!"
        registrar_log "OK" "Grupo pmsa_servidores criado"
    else
        echo "[INFO] Grupo pmsa_servidores já existe"
        registrar_log "INFO" "Grupo pmsa_servidores já existe"
    fi
}

criar_usuarios() {
    echo ""
    echo "[INFO] Criando usuários do sistema PMSA..."

    if ! id "pmsa_admin" > /dev/null 2>&1; then
        useradd -r -g pmsa_ops -s /bin/bash -m pmsa_admin
        echo "[OK] Usuário pmsa_admin criado!"
        registrar_log "OK" "Usuário pmsa_admin criado"
    else
        echo "[INFO] Usuário pmsa_admin já existe"
        registrar_log "INFO" "Usuário pmsa_admin já existe"
    fi

    if ! id "pmsa_servidor" > /dev/null 2>&1; then
        useradd -r -g pmsa_servidores -s /bin/bash -m pmsa_servidor
        echo "[OK] Usuário pmsa_servidor criado!"
        registrar_log "OK" "Usuário pmsa_servidor criado"
    else
        echo "[INFO] Usuário pmsa_servidor já existe"
        registrar_log "INFO" "Usuário pmsa_servidor já existe"
    fi
}

aplicar_permissoes() {
    echo ""
    echo "[INFO] Aplicando permissões nos diretórios PMSA..."

    mkdir -p /app/pmsa

    chown -R pmsa_admin:pmsa_ops /app/pmsa
    chmod -R 750 /app/pmsa
    echo "[OK] Permissões aplicadas em /app/pmsa (750 - pmsa_admin:pmsa_ops)"
    registrar_log "OK" "Permissões 750 aplicadas em /app/pmsa"

    mkdir -p /app/pmsa/servidores
    chown -R pmsa_servidor:pmsa_servidores /app/pmsa/servidores
    chmod -R 770 /app/pmsa/servidores
    echo "[OK] Permissões aplicadas em /app/pmsa/servidores (770 - pmsa_servidor:pmsa_servidores)"
    registrar_log "OK" "Permissões 770 aplicadas em /app/pmsa/servidores"

    mkdir -p /app/logs
    chmod -R 755 /app/logs
    echo "[OK] Permissões aplicadas em /app/logs (755)"
    registrar_log "OK" "Permissões 755 aplicadas em /app/logs"

    mkdir -p /app/backups
    chmod -R 750 /app/backups
    echo "[OK] Permissões aplicadas em /app/backups (750)"
    registrar_log "OK" "Permissões 750 aplicadas em /app/backups"
}

exibir_resultado() {
    echo ""
    echo "[INFO] Grupos criados:"
    getent group pmsa_ops pmsa_servidores

    echo ""
    echo "[INFO] Usuários criados:"
    id pmsa_admin
    id pmsa_servidor

    echo ""
    echo "[INFO] Permissões aplicadas:"
    ls -la /app/pmsa
    echo ""
    echo "Configuração concluída em: $(date)"
    echo "======================================"
    registrar_log "OK" "Configuração de usuários e permissões concluída"
}

criar_grupos
criar_usuarios
aplicar_permissoes
exibir_resultado
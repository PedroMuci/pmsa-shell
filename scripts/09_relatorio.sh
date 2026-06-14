#!/bin/bash

LOG_DIR="/app/logs"
RELATORIO="$LOG_DIR/relatorio_execucao.txt"

gerar_relatorio() {
    mkdir -p "$LOG_DIR"

    echo "======================================"
    echo "  PMSA - Relatório Operacional"
    echo "======================================"
    echo ""

    {
        echo "======================================"
        echo "  PMSA - RELATÓRIO OPERACIONAL"
        echo "======================================"
        echo "  Projeto: PMSA Multiplayer Server Platform"
        echo "  Tema: Servidor de Jogos Multiplayer"
        echo "  Aluno: Pedro Muci Saraiva Abdonur"
        echo "  Instituição: Unidavi"
        echo "  Data/Hora: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "======================================"
        echo ""

        echo "--- ESPAÇO EM DISCO ---"
        df -h /
        echo ""

        echo "--- USO DOS DIRETÓRIOS DO PROJETO ---"
        if [ -d "/app/pmsa" ]; then
            du -sh /app/pmsa 2>/dev/null
            du -sh /app/pmsa/* 2>/dev/null
        else
            echo "Diretório /app/pmsa não encontrado"
            echo "Execute primeiro o script 03_estrutura.sh"
        fi
        echo ""

        echo "--- STATUS DO APACHE ---"
        if command -v apache2 > /dev/null 2>&1; then
            if service apache2 status > /dev/null 2>&1; then
                echo "Apache: EM EXECUÇÃO"
            else
                echo "Apache: INSTALADO, MAS PARADO"
            fi

            echo ""
            echo "Versão do Apache:"
            apache2 -v
        else
            echo "Apache: NÃO INSTALADO"
            echo "Execute primeiro o script 02_apache.sh"
        fi
        echo ""

        echo "--- ÚLTIMOS BACKUPS ---"
        if [ -d "/app/backups" ] && ls /app/backups/*.tar.gz > /dev/null 2>&1; then
            ls -lht /app/backups/*.tar.gz | head -n 5
        else
            echo "Nenhum backup .tar.gz encontrado"
            echo "Execute o script 04_backup.sh após criar a estrutura do projeto"
        fi
        echo ""

        echo "--- ÚLTIMOS LOGS ---"
        if [ -d "$LOG_DIR" ] && [ "$(ls -A "$LOG_DIR")" ]; then
            ls -lht "$LOG_DIR" | head -n 10
        else
            echo "Nenhum log encontrado"
        fi
        echo ""

        echo "--- ARQUIVOS PUBLICADOS NO APACHE ---"
        if [ -d "/var/www/html" ] && [ "$(ls -A /var/www/html)" ]; then
            ls -lh /var/www/html
        else
            echo "Nenhum arquivo publicado em /var/www/html"
            echo "Execute primeiro o script 05_deploy.sh"
        fi
        echo ""

        echo "--- USUÁRIOS DO PROJETO ---"
        if id pmsa_admin > /dev/null 2>&1; then
            echo "Usuário pmsa_admin:"
            id pmsa_admin
        else
            echo "Usuário pmsa_admin não encontrado"
        fi

        echo ""

        if id pmsa_servidor > /dev/null 2>&1; then
            echo "Usuário pmsa_servidor:"
            id pmsa_servidor
        else
            echo "Usuário pmsa_servidor não encontrado"
        fi
        echo ""

        echo "--- GRUPOS DO PROJETO ---"
        if getent group pmsa_ops > /dev/null 2>&1; then
            echo "Grupo pmsa_ops:"
            getent group pmsa_ops
        else
            echo "Grupo pmsa_ops não encontrado"
        fi
        echo ""

        echo "--- PERMISSÕES DOS DIRETÓRIOS ---"
        if [ -d "/app/pmsa" ]; then
            ls -la /app/pmsa
        else
            echo "Diretório /app/pmsa não encontrado"
        fi
        echo ""

        echo "======================================"
        echo "  Relatório gerado em: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "======================================"

    } | tee "$RELATORIO"

    echo ""
    echo "[OK] Relatório salvo em: $RELATORIO"
}

gerar_relatorio
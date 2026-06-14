#!/bin/bash

SCRIPTS_DIR="/app/scripts"

exibir_cabecalho() {
    clear
    echo "======================================"
    echo "  PMSA - Multiplayer Server Platform"
    echo "  DevOps Automation Menu"
    echo "======================================"
    echo "  Criado por: Pedro Muci Saraiva Abdonur"
    echo "  Instituição: Unidavi"
    echo "  Tema: Servidor de Jogos Multiplayer"
    echo "======================================"
    echo ""
}

exibir_menu() {
    echo "  ===== MENU DEVOPS CLOUD ====="
    echo ""
    echo "  1 - Atualizar sistema"
    echo "  2 - Instalar Apache"
    echo "  3 - Criar estrutura do projeto"
    echo "  4 - Realizar backup"
    echo "  5 - Fazer deploy"
    echo "  6 - Ver processos"
    echo "  7 - Monitorar sistema"
    echo "  8 - Configurar usuários e permissões"
    echo "  9 - Gerar relatório"
    echo "  0 - Sair"
    echo ""
    echo "======================================"
    echo -n "  Escolha uma opção: "
}

executar_script() {
    local script=$1

    if [ ! -f "$script" ]; then
        echo "[ERRO] Script não encontrado: $script"
        return 1
    fi

    bash "$script"
}

executar_opcao() {
    local opcao=$1

    case "$opcao" in
        1)
            echo ""
            echo "[INFO] Executando atualização do sistema..."
            executar_script "$SCRIPTS_DIR/01_update.sh"
            ;;
        2)
            echo ""
            echo "[INFO] Executando instalação do Apache..."
            executar_script "$SCRIPTS_DIR/02_apache.sh"
            ;;
        3)
            echo ""
            echo "[INFO] Criando estrutura de diretórios..."
            executar_script "$SCRIPTS_DIR/03_estrutura.sh"
            ;;
        4)
            echo ""
            echo "[INFO] Realizando backup..."
            executar_script "$SCRIPTS_DIR/04_backup.sh"
            ;;
        5)
            echo ""
            echo "[INFO] Realizando deploy..."
            executar_script "$SCRIPTS_DIR/05_deploy.sh"
            ;;
        6)
            echo ""
            echo "  Opções de processos:"
            echo "  a) Listar processos"
            echo "  b) Buscar processo"
            echo "  c) Encerrar processo"
            echo -n "  Escolha: "
            read SUB_OPCAO

            case "$SUB_OPCAO" in
                a)
                    executar_script "$SCRIPTS_DIR/06_processos.sh" listar
                    ;;
                b)
                    echo -n "  Nome do processo: "
                    read NOME

                    if [ -z "$NOME" ]; then
                        echo "[ERRO] Nenhum nome de processo informado."
                    else
                        bash "$SCRIPTS_DIR/06_processos.sh" buscar "$NOME"
                    fi
                    ;;
                c)
                    echo -n "  PID do processo: "
                    read PID

                    if [ -z "$PID" ]; then
                        echo "[ERRO] Nenhum PID informado."
                    else
                        bash "$SCRIPTS_DIR/06_processos.sh" matar "$PID"
                    fi
                    ;;
                *)
                    echo "[ERRO] Opção inválida!"
                    ;;
            esac
            ;;
        7)
            echo ""
            echo "[INFO] Monitorando sistema..."
            executar_script "$SCRIPTS_DIR/07_monitoramento.sh"
            ;;
        8)
            echo ""
            echo "[INFO] Configurando usuários e permissões..."
            executar_script "$SCRIPTS_DIR/08_usuarios_permissoes.sh"
            ;;
        9)
            echo ""
            echo "[INFO] Gerando relatório operacional..."
            executar_script "$SCRIPTS_DIR/09_relatorio.sh"
            ;;
        0)
            echo ""
            echo "  Encerrando PMSA DevOps Menu..."
            echo "  Até logo!"
            echo "======================================"
            exit 0
            ;;
        *)
            echo ""
            echo "  [ERRO] Opção inválida! Escolha entre 0 e 9."
            ;;
    esac
}

while true; do
    exibir_cabecalho
    exibir_menu
    read OPCAO
    executar_opcao "$OPCAO"
    echo ""
    echo -n "  Pressione ENTER para continuar..."
    read
done
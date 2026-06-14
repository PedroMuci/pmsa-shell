# Trabalho 03 - Linux, Shell Script e Cloud Computing

## Aluno

Pedro Muci Saraiva Abdonur

## Instituição

Unidavi

## Tema

Servidor de Jogos Multiplayer

## Descrição do Projeto

A PMSA (Multiplayer Server Platform) foi desenvolvida como um projeto acadêmico para aplicação prática dos conceitos estudados na disciplina de Cloud Computing. O trabalho utiliza um cenário fictício de gerenciamento de servidores de jogos multiplayer como contexto para implementação das atividades propostas.

O projeto foi construído utilizando Docker, Apache e Shell Script, permitindo explorar conceitos relacionados à virtualização, automação de tarefas, administração de sistemas Linux e gerenciamento de serviços. Por meio dos scripts desenvolvidos, é possível executar operações como atualização do sistema, criação de estruturas de diretórios, gerenciamento de usuários e permissões, geração de backups, deploy de aplicações web e monitoramento do ambiente.

Além das rotinas automatizadas, foi criada uma página web estática com temática voltada a servidores de jogos multiplayer, utilizada para demonstrar o processo de publicação de conteúdo por meio do Apache executado dentro do container Docker.

Dessa forma, o projeto tem como principal finalidade demonstrar, em um ambiente controlado de estudos, a utilização integrada das tecnologias e ferramentas abordadas durante a disciplina.

## Tecnologias Utilizadas

* Ubuntu
* Docker
* Docker Compose
* Apache HTTP Server
* Shell Script
* HTML
* CSS
* GitHub
* Docker Hub

## Estrutura do Projeto

```text
pmsa-shell/
├── Dockerfile
├── docker-compose.yml
├── README.md
├── scripts/
│   ├── 01_update.sh
│   ├── 02_apache.sh
│   ├── 03_estrutura.sh
│   ├── 04_backup.sh
│   ├── 05_deploy.sh
│   ├── 06_processos.sh
│   ├── 07_monitoramento.sh
│   ├── 08_usuarios_permissoes.sh
│   ├── 09_relatorio.sh
│   └── menu.sh
├── source/
│   ├── index.html
│   ├── sobre.html
│   └── assets/
├── backups/
├── logs/
└── evidencias/
```

## Descrição das Pastas

| Pasta            | Descrição                                                                    |
| ---------------- | ---------------------------------------------------------------------------- |
| `scripts/`       | Contém os scripts Shell responsáveis pela automação operacional do ambiente. |
| `source/`        | Contém os arquivos estáticos do site da PMSA Platform.                       |
| `source/assets/` | Diretório reservado para arquivos estáticos adicionais do site.              |
| `backups/`       | Diretório onde são armazenados os backups gerados em formato `.tar.gz`.      |
| `logs/`          | Contém os logs gerados pelos scripts e o relatório operacional final.        |
| `evidencias/`    | Contém as evidências de execução e validação do projeto.                     |

## Estrutura Temática da PMSA Platform

O script `03_estrutura.sh` cria a estrutura operacional da plataforma em `/app/pmsa`.

```text
/app/pmsa/
├── backups/
├── deploy/
├── jogadores/
├── logs/
├── matchmaking/
└── servidores/
    ├── minecraft/
    ├── counter-strike/
    ├── fortnite/
    └── rocket-league/
```

Essa estrutura representa áreas comuns de uma plataforma de gerenciamento de servidores multiplayer, incluindo servidores de jogos, gerenciamento de jogadores, matchmaking, logs operacionais, deploy e backups.

## Como Executar o Projeto

### 1. Clonar o repositório

```bash
git clone https://github.com/PedroMuci/pmsa-shell.git
cd pmsa-shell
```

### 2. Construir e iniciar o container

```bash
docker compose up -d --build
```

### 3. Verificar se o container está em execução

```bash
docker ps
```

O container esperado é:

```text
pmsa-shell
```

### 4. Acessar o container

```bash
docker exec -it pmsa-shell bash
```

### 5. Entrar na pasta dos scripts

```bash
cd /app/scripts
```

## Como Acessar o Apache no Navegador

Após executar o deploy, o site estará disponível em:

```text
http://localhost:9090
```

Para publicar os arquivos da PMSA Platform:

```bash
cd /app/scripts
./05_deploy.sh
```

Depois disso, basta acessar novamente:

```text
http://localhost:9090
```

## Scripts Disponíveis

| Script                      | Finalidade                                                                |
| --------------------------- | ------------------------------------------------------------------------- |
| `01_update.sh`              | Atualiza os pacotes do sistema com `apt update` e `apt upgrade`.          |
| `02_apache.sh`              | Instala, valida e exibe a versão do Apache.                               |
| `03_estrutura.sh`           | Cria a estrutura temática da PMSA Platform.                               |
| `04_backup.sh`              | Gera backup compactado `.tar.gz` da estrutura da PMSA Platform.           |
| `05_deploy.sh`              | Publica os arquivos da pasta `source/` no diretório `/var/www/html`.      |
| `06_processos.sh`           | Lista, busca e controla processos ativos no ambiente Linux.               |
| `07_monitoramento.sh`       | Exibe uso de CPU, memória, disco e status do Apache.                      |
| `08_usuarios_permissoes.sh` | Cria usuários, grupos e aplica permissões nos diretórios.                 |
| `09_relatorio.sh`           | Gera relatório operacional automatizado em `logs/relatorio_execucao.txt`. |
| `menu.sh`                   | Menu principal para executar as principais rotinas do projeto.            |

## Como Executar Cada Script

### Atualização do sistema

```bash
./01_update.sh
```

### Instalação e validação do Apache

```bash
./02_apache.sh
```

### Criação da estrutura temática

```bash
./03_estrutura.sh
```

### Backup automatizado

```bash
./04_backup.sh
```

O backup é gerado em:

```text
/app/backups/
```

Exemplo de nome gerado:

```text
backup_pmsa_2026-06-14_19-02.tar.gz
```

### Deploy do site estático

```bash
./05_deploy.sh
```

Os arquivos são copiados de:

```text
/app/source
```

para:

```text
/var/www/html
```

### Gerenciamento de processos

Listar processos:

```bash
./06_processos.sh listar
```

Buscar processo pelo nome:

```bash
./06_processos.sh buscar apache
```

Encerrar processo por PID:

```bash
./06_processos.sh matar <PID>
```

### Monitoramento do sistema

```bash
./07_monitoramento.sh
```

O script exibe:

* uso de CPU;
* uso de memória RAM;
* uso de disco;
* status do Apache;
* alertas operacionais.

### Usuários, grupos e permissões

```bash
./08_usuarios_permissoes.sh
```

O script cria/configura:

```text
Grupo: pmsa_ops
Grupo: pmsa_servidores

Usuário: pmsa_admin
Usuário: pmsa_servidor
```

Também aplica permissões utilizando `chown` e `chmod`, sem utilização de permissões inseguras como `chmod 777`.

### Relatório operacional

```bash
./09_relatorio.sh
```

O relatório é salvo em:

```text
/app/logs/relatorio_execucao.txt
```

## Como Executar o Menu Principal

O menu principal centraliza a execução das rotinas do projeto.

```bash
cd /app/scripts
./menu.sh
```

O menu apresenta as seguintes opções:

```text
1 - Atualizar sistema
2 - Instalar Apache
3 - Criar estrutura do projeto
4 - Realizar backup
5 - Fazer deploy
6 - Ver processos
7 - Monitorar sistema
8 - Configurar usuários e permissões
9 - Gerar relatório
0 - Sair
```

## Logs Gerados

Os scripts registram logs na pasta:

```text
/app/logs/
```

Exemplos de arquivos gerados:

```text
01_update.log
02_apache.log
03_estrutura.log
04_backup.log
05_deploy.log
06_processos.log
07_monitoramento.log
08_usuarios_permissoes.log
relatorio_execucao.txt
```

## Evidências de Funcionamento

As evidências foram registradas na pasta `evidencias/`, demonstrando:

* container em execução;
* volumes Docker configurados;
* scripts com permissão de execução;
* execução da atualização do sistema;
* instalação e validação do Apache;
* criação da estrutura temática;
* geração de backup `.tar.gz`;
* deploy realizado para `/var/www/html`;
* site acessível no navegador;
* monitoramento do sistema;
* usuários e permissões configurados;
* relatório operacional gerado;
* imagem publicada no Docker Hub.

## Docker Hub

Imagem publicada:

```text
pedromuci/pmsa-shell:latest
```

Link da imagem:

```text
https://hub.docker.com/r/pedromuci/pmsa-shell
```

Comando para download da imagem:

```bash
docker pull pedromuci/pmsa-shell:latest
```

## GitHub

Repositório do projeto:

```text
https://github.com/PedroMuci/pmsa-shell
```

## Principais Dificuldades Encontradas

Um dos desafios encontrados durante o desenvolvimento foi compreender o comportamento dos containers Docker e a forma como os dados são persistidos através de volumes. Alguns testes precisaram ser realizados para garantir que arquivos, logs e backups permanecessem disponíveis mesmo após reconstruções do ambiente.

Outro ponto que exigiu atenção foi a integração entre os scripts Shell. Como cada script executa uma responsabilidade específica, foi necessário validar a ordem correta de execução e garantir que os resultados produzidos por uma etapa fossem utilizados adequadamente pelas etapas seguintes.

Também foram realizados diversos testes relacionados ao Apache e ao processo de deploy do site, verificando a correta publicação dos arquivos HTML e o acesso ao conteúdo pelo navegador através da porta configurada no container.

Além disso, a documentação do projeto demandou uma etapa de organização das evidências, permitindo registrar de forma clara o funcionamento dos recursos implementados e a validação dos requisitos definidos para a atividade.

## Uso de Inteligência Artificial

Foi utilizada inteligência artificial como apoio para correção dos códigos, esclarecimento de dúvidas relacionadas a comandos Linux, Docker e Shell Script, além da validação dos scripts desenvolvidos para verificar se os requisitos propostos pelo professor estavam sendo atendidos.

A inteligência artificial também foi utilizada como suporte na revisão da documentação e na estruturação do README do projeto.

Todos os comandos foram executados manualmente no ambiente Docker e os resultados foram validados por meio de logs, testes realizados no terminal, acesso ao Apache pelo navegador e registros presentes na pasta `evidencias/`.

O uso da IA ocorreu exclusivamente como ferramenta de apoio ao desenvolvimento, revisão e validação do projeto.

## Comandos de Teste para Avaliação

Sequência recomendada para validação do projeto:

```bash
git clone https://github.com/PedroMuci/pmsa-shell.git
cd pmsa-shell
docker compose up -d --build
docker ps
docker exec -it pmsa-shell bash
cd /app/scripts
./menu.sh
```

Fluxo recomendado dentro do menu:

```text
1
2
3
8
5
4
7
9
```

O site pode ser validado em:

```text
http://localhost:9090
```

## Observações Finais

O desenvolvimento deste projeto permitiu aplicar conceitos relacionados à administração de sistemas Linux, automação de tarefas e computação em nuvem em um ambiente controlado e reproduzível.

A utilização de Docker facilitou a criação de um ambiente padronizado para execução da aplicação, enquanto os scripts Shell possibilitaram automatizar operações comuns de gerenciamento e manutenção. A integração dessas tecnologias resultou em uma solução capaz de demonstrar práticas frequentemente utilizadas em cenários reais de infraestrutura.

A temática de servidores de jogos multiplayer foi incorporada em toda a estrutura do projeto, incluindo diretórios, usuários, grupos, relatórios, logs e conteúdo web, mantendo consistência entre os requisitos técnicos e o contexto escolhido para a atividade.

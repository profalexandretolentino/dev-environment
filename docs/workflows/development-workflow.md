# Development Workflow

> Standard workflow for developing, versioning, synchronizing, and deploying projects.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines the standard development workflow used across the development environment.

The workflow separates four responsibilities:

1. local development;
2. source-code version control;
3. workspace synchronization;
4. infrastructure deployment.

### Workflow overview

```text
Local development
        ↓
Validation and testing
        ↓
Git add
        ↓
Git commit
        ↓
Git push
        ↓
GitHub
        ↓
SSH into Homelab
        ↓
Git pull
        ↓
Docker Compose deployment
        ↓
Validation and monitoring
```

### Local development

Development is performed primarily on the desktop or laptop using:

- Windows;
- Ubuntu WSL;
- Visual Studio Code;
- Git;
- Node.js;
- Python;
- project-specific tools.

Institutional computers may be used when authorized and necessary.

Each project must remain inside its own Git repository.

### Before starting work

Before editing a project:

```bash
git status
git branch
git pull
```

This confirms the current branch, checks local changes, and synchronizes the repository.

### During development

Changes should be small, focused, and easy to review.

Recommended sequence:

```bash
git status
git diff
```

Run relevant tests and validation commands before creating a commit.

### Staging changes

Review files before staging:

```bash
git status
git diff
```

Stage all intended changes:

```bash
git add .
```

Or stage specific files:

```bash
git add README.md
git add docs/
```

### Commits

Commits must follow the Conventional Commits standard.

Examples:

```text
docs: add development environment architecture
feat: add environment validation script
fix: correct windows ssh configuration
chore: create repository structure
```

Create the commit:

```bash
git commit -m "docs: add development environment architecture"
```

### Push to GitHub

Send the commit to the remote repository:

```bash
git push
```

GitHub is the official source of truth for code, documentation, scripts, and infrastructure definitions.

### Workspace synchronization

Cloud synchronization may provide access to the workspace across authorized computers.

However:

- synchronization does not replace Git;
- GitHub remains the source of truth;
- generated folders should not be synchronized whenever possible;
- the same repository should not be edited simultaneously on multiple computers;
- Git operations should be completed before changing machines.

Recommended machine transition:

```text
Save files
    ↓
Run tests
    ↓
Commit
    ↓
Push
    ↓
Wait for synchronization
    ↓
Open the project on the other computer
    ↓
Pull
```

### Deployment to the Homelab

Infrastructure and deployed services run primarily in the Homelab.

Standard deployment sequence:

```bash
ssh <homelab-user>@<homelab-host>
cd <project-directory>
git pull
docker compose up -d
docker compose ps
```

Logs may be inspected with:

```bash
docker compose logs --tail=100
```

### Portainer

Portainer is used for:

- service inspection;
- container status;
- logs;
- operational troubleshooting;
- basic lifecycle management.

Portainer should not become the exclusive source of infrastructure configuration.

Docker Compose files must remain version-controlled.

### Validation

After deployment:

```bash
docker compose ps
docker compose logs --tail=100
```

Validate:

- containers are running;
- expected ports are available;
- logs show no critical errors;
- databases and APIs are reachable;
- application health checks succeed.

### End of sprint

A sprint is considered complete only after:

1. implementation;
2. testing;
3. documentation;
4. final commit;
5. push to GitHub;
6. release or development log when applicable;
7. public technical publication on GitHub and LinkedIn.

---

## Português

### Objetivo

Este documento define o fluxo padrão de desenvolvimento utilizado no ambiente.

O fluxo separa quatro responsabilidades:

1. desenvolvimento local;
2. versionamento do código-fonte;
3. sincronização do workspace;
4. deploy da infraestrutura.

### Visão geral do fluxo

```text
Desenvolvimento local
        ↓
Validação e testes
        ↓
Git add
        ↓
Git commit
        ↓
Git push
        ↓
GitHub
        ↓
SSH no Homelab
        ↓
Git pull
        ↓
Deploy com Docker Compose
        ↓
Validação e monitoramento
```

### Desenvolvimento local

O desenvolvimento é realizado prioritariamente no desktop ou no laptop utilizando:

- Windows;
- Ubuntu WSL;
- Visual Studio Code;
- Git;
- Node.js;
- Python;
- ferramentas específicas de cada projeto.

Computadores institucionais poderão ser utilizados quando autorizados e necessários.

Cada projeto deve permanecer dentro de seu próprio repositório Git.

### Antes de iniciar o trabalho

Antes de editar um projeto:

```bash
git status
git branch
git pull
```

Esses comandos confirmam a branch atual, verificam alterações locais e sincronizam o repositório.

### Durante o desenvolvimento

As alterações devem ser pequenas, focadas e fáceis de revisar.

Sequência recomendada:

```bash
git status
git diff
```

Execute os testes e comandos de validação relevantes antes de criar um commit.

### Preparação das alterações

Revise os arquivos antes de adicioná-los:

```bash
git status
git diff
```

Adicione todas as alterações desejadas:

```bash
git add .
```

Ou arquivos específicos:

```bash
git add README.md
git add docs/
```

### Commits

Os commits devem seguir o padrão Conventional Commits.

Exemplos:

```text
docs: add development environment architecture
feat: add environment validation script
fix: correct windows ssh configuration
chore: create repository structure
```

Crie o commit:

```bash
git commit -m "docs: add development environment architecture"
```

### Envio ao GitHub

Envie o commit ao repositório remoto:

```bash
git push
```

O GitHub é a fonte oficial para código, documentação, scripts e definições de infraestrutura.

### Sincronização do workspace

A sincronização em nuvem poderá disponibilizar o workspace entre computadores autorizados.

Porém:

- a sincronização não substitui o Git;
- o GitHub permanece como fonte oficial;
- pastas geradas não devem ser sincronizadas sempre que possível;
- o mesmo repositório não deve ser editado simultaneamente em computadores diferentes;
- as operações Git devem ser concluídas antes da troca de máquina.

Transição recomendada entre máquinas:

```text
Salvar arquivos
    ↓
Executar testes
    ↓
Commit
    ↓
Push
    ↓
Aguardar a sincronização
    ↓
Abrir o projeto no outro computador
    ↓
Pull
```

### Deploy no Homelab

A infraestrutura e os serviços publicados executam prioritariamente no Homelab.

Sequência padrão de deploy:

```bash
ssh <usuario-homelab>@<host-homelab>
cd <diretorio-do-projeto>
git pull
docker compose up -d
docker compose ps
```

Os logs podem ser consultados com:

```bash
docker compose logs --tail=100
```

### Portainer

O Portainer será utilizado para:

- inspeção dos serviços;
- situação dos containers;
- consulta de logs;
- diagnóstico operacional;
- gerenciamento básico do ciclo de vida.

O Portainer não deve se tornar a única fonte de configuração da infraestrutura.

Os arquivos Docker Compose devem permanecer versionados.

### Validação

Após o deploy:

```bash
docker compose ps
docker compose logs --tail=100
```

Valide:

- os containers estão em execução;
- as portas esperadas estão disponíveis;
- os logs não apresentam erros críticos;
- bancos e APIs estão acessíveis;
- os health checks da aplicação foram concluídos.

### Encerramento da sprint

Uma sprint somente será considerada concluída após:

1. implementação;
2. testes;
3. documentação;
4. commit final;
5. push para o GitHub;
6. release ou diário de desenvolvimento, quando aplicável;
7. publicação técnica pública no GitHub e no LinkedIn.

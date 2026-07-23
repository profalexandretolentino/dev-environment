# Ubuntu WSL Setup

> Standard setup guide for the Ubuntu development environment running on Windows Subsystem for Linux.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines the standard Ubuntu WSL environment used as the primary development and automation environment.

The objective is to provide a consistent Linux-compatible workspace while keeping project files accessible from Windows.

### Current architecture

The current development architecture is:

```text
Windows
├── Documents/workspace/projects
├── Visual Studio Code
├── Git Bash
└── Tailscale
    │
    ▼
Ubuntu WSL 2
├── Git
├── GitHub CLI
├── SSH
├── Node.js
├── npm
├── pnpm
├── Python
├── pip
├── uv
├── Bash scripts
└── VS Code Server
    │
    ▼
Homelab
├── Docker
├── Docker Compose
├── Portainer
└── infrastructure services
```

### Supported environment

The current standard environment is based on:

- Windows Subsystem for Linux 2;
- Ubuntu 26.04 LTS;
- Linux kernel provided by WSL;
- Bash as the primary shell;
- project files stored in the Windows workspace;
- Visual Studio Code connected through VS Code Server.

### Current validated environment

The current workstation was validated with:

```text
Distribution: Ubuntu 26.04 LTS
Platform: WSL 2
Architecture: x86_64
Shell: Bash
Workspace: /mnt/c/Users/<windows-username>/Documents/workspace/projects
```

The development environment includes:

- Git 2.53.0;
- OpenSSH 10.2;
- GitHub CLI 2.96.0;
- Node.js 24.18.0;
- npm 11.16.0;
- pnpm 11.15.1;
- Python 3.14.4;
- pip 25.1.1;
- uv 0.11.30;
- Visual Studio Code 1.129.1;
- VS Code Server.

Versions may change over time. The `dev-check.sh` script should be used to validate the current environment instead of relying only on this list.

### Starting Ubuntu WSL

From Git Bash, PowerShell, Windows Terminal, or Command Prompt:

```bash
wsl
```

The terminal prompt should change to a Linux user prompt similar to:

```text
<wsl-username>@<workstation-hostname>:~$
```

Check the current environment:

```bash
uname -a
cat /etc/os-release
```

### Workspace access

The workspace is stored on the Windows file system:

```text
C:\Users\<windows-username>\Documents\workspace\projects
```

Inside WSL, the same directory is available at:

```text
/mnt/c/Users/<windows-username>/Documents/workspace/projects
```

To access the project:

```bash
cd /mnt/c/Users/<windows-username>/Documents/workspace/projects/dev-environment
```

### Workspace strategy

The current strategy keeps project files in the Windows `Documents` directory while using WSL as the primary development environment.

Advantages:

- files remain directly accessible from Windows;
- Visual Studio Code can open the same workspace;
- Git Bash and WSL can access the same repositories;
- backup and future cloud synchronization remain possible;
- no duplicated project directories are required.

Important rule:

Do not edit the same files simultaneously from multiple terminals or applications when Git operations are in progress.

### Git configuration

Git inside WSL has its own configuration, independent from Git for Windows.

Current standard configuration:

```bash
git config --global user.name "Alexandre Tolentino"
git config --global user.email "<github-email>"
git config --global init.defaultBranch main
git config --global core.autocrlf input
```

Validate:

```bash
git config --global user.name
git config --global user.email
git config --global init.defaultBranch
git config --global core.autocrlf
```

Expected line-ending configuration:

```text
input
```

This configuration preserves Linux `LF` line endings and avoids introducing Windows `CRLF` into Bash scripts.

### SSH configuration

SSH keys inside WSL are stored separately from Windows SSH keys.

Current standard key:

```text
~/.ssh/id_ed25519
```

Expected files:

```text
~/.ssh/
├── id_ed25519
├── id_ed25519.pub
└── known_hosts
```

The private key must never be shared or committed.

Validate SSH:

```bash
ssh -V
ls -la ~/.ssh
```

Test GitHub authentication:

```bash
ssh -T git@github.com
```

Expected result:

```text
You've successfully authenticated, but GitHub does not provide shell access.
```

### GitHub CLI

The GitHub CLI is installed and authenticated inside WSL.

Validate:

```bash
gh --version
gh auth status
```

The standard Git operations protocol is:

```text
ssh
```

Useful commands:

```bash
gh repo view
gh repo clone <repository>
gh issue list
gh pr list
gh auth status
```

### Node.js environment

Validate Node.js:

```bash
node --version
npm --version
pnpm --version
```

The standard JavaScript package managers are:

- npm;
- pnpm.

The preferred package manager may depend on each project.

Projects must declare their expected package manager when necessary.

Example:

```json
{
  "packageManager": "pnpm@11.15.1"
}
```

### Python environment

Validate Python:

```bash
python3 --version
pip3 --version
uv --version
```

Inside WSL, the standard Python command is:

```bash
python3
```

The preferred environment and package management tool is `uv` when supported by the project.

Example:

```bash
uv venv
source .venv/bin/activate
uv pip install -r requirements.txt
```

System-wide Python package installation should be avoided when a virtual environment can be used.

### Visual Studio Code integration

Visual Studio Code runs on Windows and connects to Ubuntu through VS Code Server.

Open the current project from WSL:

```bash
code .
```

The first execution may install or update the VS Code Server automatically.

Validate:

```bash
code --version
```

The lower-left corner of Visual Studio Code should indicate that the project is connected to WSL.

Example:

```text
WSL: Ubuntu
```

### Development environment validation

Run:

```bash
./scripts/dev-check.sh
```

Expected status:

```text
Environment status: READY WITH RECOMMENDATIONS
```

The current expected warnings are:

```text
Tailscale not installed in WSL
Docker not installed locally
Docker Compose not installed locally
```

These warnings are intentional and do not indicate an incomplete development environment.

### Tailscale strategy

Tailscale is installed on Windows and is not required inside WSL at this time.

The Windows Tailscale client provides network connectivity for the workstation.

WSL can use the Windows networking layer to access private resources when supported by the current network configuration.

Tailscale should only be installed inside WSL if a future requirement specifically depends on a separate Linux Tailscale node.

### Docker strategy

Docker is not installed inside WSL.

This is an intentional architecture decision.

The Homelab is the primary Docker host and provides:

- Docker Engine;
- Docker Compose;
- Portainer;
- containerized services;
- infrastructure workloads.

WSL is responsible for:

- source-code development;
- configuration files;
- Dockerfile creation;
- Compose file creation;
- validation of syntax and structure;
- remote deployment operations.

Docker may be installed locally in a future sprint only if offline or isolated container testing becomes necessary.

### Homelab access

The Homelab should be accessed remotely through SSH.

Example:

```bash
ssh <user>@<homelab-host>
```

Project deployments should follow this flow:

```text
WSL development
      │
      ▼
Git commit and push
      │
      ▼
GitHub repository
      │
      ▼
Homelab pull or deployment
      │
      ▼
Docker and Portainer
```

Application source code should not be copied manually when Git can be used.

### Package updates

Update Ubuntu packages:

```bash
sudo apt update
sudo apt upgrade
```

Remove unused packages:

```bash
sudo apt autoremove
```

Package updates should be reviewed before execution on critical environments.

### Security guidelines

- Protect the WSL user account.
- Never commit SSH private keys.
- Never commit tokens or credentials.
- Use `.env.example` instead of real `.env` files.
- Review GitHub CLI authentication periodically.
- Use SSH for GitHub and Homelab access.
- Avoid running development tools as `root`.
- Use virtual environments for Python projects.
- Keep Ubuntu packages updated.
- Avoid exposing development services unnecessarily.
- Keep infrastructure services centralized in the Homelab.

### Completion checklist

The Ubuntu WSL environment is ready when:

- WSL 2 is enabled;
- Ubuntu starts correctly;
- Bash works;
- the Windows workspace is accessible under `/mnt/c`;
- Git is installed and configured;
- `core.autocrlf` is set to `input`;
- SSH authentication works;
- GitHub CLI is authenticated;
- Node.js works;
- npm works;
- pnpm works;
- Python works;
- pip works;
- uv works;
- VS Code Server works;
- `code .` opens the project;
- `dev-check.sh` finishes without failures;
- Homelab access works when required.

---

## Português

### Objetivo

Este documento define o ambiente padrão Ubuntu WSL utilizado como ambiente principal de desenvolvimento e automação.

O objetivo é fornecer um ambiente consistente e compatível com Linux, mantendo os arquivos dos projetos acessíveis pelo Windows.

### Arquitetura atual

A arquitetura atual de desenvolvimento é:

```text
Windows
├── Documents/workspace/projects
├── Visual Studio Code
├── Git Bash
└── Tailscale
    │
    ▼
Ubuntu WSL 2
├── Git
├── GitHub CLI
├── SSH
├── Node.js
├── npm
├── pnpm
├── Python
├── pip
├── uv
├── scripts Bash
└── VS Code Server
    │
    ▼
Homelab
├── Docker
├── Docker Compose
├── Portainer
└── serviços de infraestrutura
```

### Ambiente suportado

O ambiente padrão atual é baseado em:

- Windows Subsystem for Linux 2;
- Ubuntu 26.04 LTS;
- kernel Linux fornecido pelo WSL;
- Bash como shell principal;
- arquivos dos projetos armazenados no workspace do Windows;
- Visual Studio Code conectado pelo VS Code Server.

### Ambiente atual validado

A estação atual foi validada com:

```text
Distribuição: Ubuntu 26.04 LTS
Plataforma: WSL 2
Arquitetura: x86_64
Shell: Bash
Workspace: /mnt/c/Users/<windows-username>/Documents/workspace/projects
```

O ambiente de desenvolvimento inclui:

- Git 2.53.0;
- OpenSSH 10.2;
- GitHub CLI 2.96.0;
- Node.js 24.18.0;
- npm 11.16.0;
- pnpm 11.15.1;
- Python 3.14.4;
- pip 25.1.1;
- uv 0.11.30;
- Visual Studio Code 1.129.1;
- VS Code Server.

As versões podem mudar ao longo do tempo. O script `dev-check.sh` deve ser utilizado para validar o ambiente atual, em vez de depender apenas desta lista.

### Iniciando o Ubuntu WSL

No Git Bash, PowerShell, Windows Terminal ou Prompt de Comando:

```bash
wsl
```

O terminal deverá mudar para um prompt de usuário Linux semelhante a:

```text
<wsl-username>@<workstation-hostname>:~$
```

Verifique o ambiente:

```bash
uname -a
cat /etc/os-release
```

### Acesso ao workspace

O workspace está armazenado no sistema de arquivos do Windows:

```text
C:\Users\<windows-username>\Documents\workspace\projects
```

Dentro do WSL, o mesmo diretório está disponível em:

```text
/mnt/c/Users/<windows-username>/Documents/workspace/projects
```

Para acessar o projeto:

```bash
cd /mnt/c/Users/<windows-username>/Documents/workspace/projects/dev-environment
```

### Estratégia do workspace

A estratégia atual mantém os projetos no diretório `Documents` do Windows enquanto utiliza o WSL como ambiente principal de desenvolvimento.

Vantagens:

- os arquivos permanecem acessíveis diretamente pelo Windows;
- o Visual Studio Code pode abrir o mesmo workspace;
- Git Bash e WSL podem acessar os mesmos repositórios;
- backup e sincronização em nuvem permanecem possíveis;
- não é necessário duplicar diretórios de projetos.

Regra importante:

Não edite os mesmos arquivos simultaneamente em vários terminais ou aplicações enquanto operações Git estiverem sendo realizadas.

### Configuração do Git

O Git dentro do WSL possui configuração própria, independente do Git for Windows.

Configuração padrão atual:

```bash
git config --global user.name "Alexandre Tolentino"
git config --global user.email "<github-email>"
git config --global init.defaultBranch main
git config --global core.autocrlf input
```

Valide:

```bash
git config --global user.name
git config --global user.email
git config --global init.defaultBranch
git config --global core.autocrlf
```

Configuração esperada para finais de linha:

```text
input
```

Essa configuração preserva os finais de linha Linux `LF` e evita que o Git do WSL introduza `CRLF` nos scripts Bash.

### Configuração SSH

As chaves SSH do WSL são armazenadas separadamente das chaves SSH do Windows.

Chave padrão atual:

```text
~/.ssh/id_ed25519
```

Arquivos esperados:

```text
~/.ssh/
├── id_ed25519
├── id_ed25519.pub
└── known_hosts
```

A chave privada nunca deve ser compartilhada ou versionada.

Valide o SSH:

```bash
ssh -V
ls -la ~/.ssh
```

Teste a autenticação no GitHub:

```bash
ssh -T git@github.com
```

Resultado esperado:

```text
You've successfully authenticated, but GitHub does not provide shell access.
```

### GitHub CLI

O GitHub CLI está instalado e autenticado dentro do WSL.

Valide:

```bash
gh --version
gh auth status
```

O protocolo padrão para operações Git é:

```text
ssh
```

Comandos úteis:

```bash
gh repo view
gh repo clone <repositorio>
gh issue list
gh pr list
gh auth status
```

### Ambiente Node.js

Valide o Node.js:

```bash
node --version
npm --version
pnpm --version
```

Os gerenciadores de pacotes JavaScript padrão são:

- npm;
- pnpm.

O gerenciador preferencial poderá variar conforme o projeto.

Os projetos devem declarar seu gerenciador esperado quando necessário.

Exemplo:

```json
{
  "packageManager": "pnpm@11.15.1"
}
```

### Ambiente Python

Valide o Python:

```bash
python3 --version
pip3 --version
uv --version
```

Dentro do WSL, o comando padrão do Python é:

```bash
python3
```

A ferramenta preferencial para ambientes e pacotes é o `uv`, quando suportada pelo projeto.

Exemplo:

```bash
uv venv
source .venv/bin/activate
uv pip install -r requirements.txt
```

A instalação global de pacotes Python deve ser evitada quando um ambiente virtual puder ser utilizado.

### Integração com o Visual Studio Code

O Visual Studio Code é executado no Windows e se conecta ao Ubuntu pelo VS Code Server.

Abra o projeto atual pelo WSL:

```bash
code .
```

A primeira execução poderá instalar ou atualizar automaticamente o VS Code Server.

Valide:

```bash
code --version
```

O canto inferior esquerdo do Visual Studio Code deverá indicar que o projeto está conectado ao WSL.

Exemplo:

```text
WSL: Ubuntu
```

### Validação do ambiente

Execute:

```bash
./scripts/dev-check.sh
```

Status esperado:

```text
Environment status: READY WITH RECOMMENDATIONS
```

Os avisos atuais esperados são:

```text
Tailscale não instalado no WSL
Docker não instalado localmente
Docker Compose não instalado localmente
```

Esses avisos são intencionais e não indicam que o ambiente esteja incompleto.

### Estratégia do Tailscale

O Tailscale está instalado no Windows e não é necessário dentro do WSL neste momento.

O cliente Tailscale do Windows fornece conectividade de rede para a estação.

O WSL pode utilizar a camada de rede do Windows para acessar recursos privados quando suportado pela configuração atual.

O Tailscale somente deverá ser instalado dentro do WSL caso um requisito futuro dependa especificamente de um nó Linux separado.

### Estratégia Docker

O Docker não está instalado dentro do WSL.

Essa é uma decisão intencional de arquitetura.

O Homelab é o host Docker principal e fornece:

- Docker Engine;
- Docker Compose;
- Portainer;
- serviços em containers;
- cargas de infraestrutura.

O WSL é responsável por:

- desenvolvimento de código-fonte;
- arquivos de configuração;
- criação de Dockerfiles;
- criação de arquivos Compose;
- validação de sintaxe e estrutura;
- operações remotas de deploy.

O Docker poderá ser instalado localmente em uma sprint futura apenas se testes offline ou isolados de containers se tornarem necessários.

### Acesso ao Homelab

O Homelab deve ser acessado remotamente por SSH.

Exemplo:

```bash
ssh <usuario>@<host-homelab>
```

Os deploys devem seguir este fluxo:

```text
Desenvolvimento no WSL
        │
        ▼
Commit e push
        │
        ▼
Repositório GitHub
        │
        ▼
Pull ou deploy no Homelab
        │
        ▼
Docker e Portainer
```

O código-fonte das aplicações não deve ser copiado manualmente quando o Git puder ser utilizado.

### Atualização de pacotes

Atualize os pacotes do Ubuntu:

```bash
sudo apt update
sudo apt upgrade
```

Remova pacotes não utilizados:

```bash
sudo apt autoremove
```

As atualizações devem ser revisadas antes da execução em ambientes críticos.

### Diretrizes de segurança

- Proteja a conta do usuário WSL.
- Nunca versione chaves privadas SSH.
- Nunca versione tokens ou credenciais.
- Utilize `.env.example` em vez de arquivos `.env` reais.
- Revise periodicamente a autenticação do GitHub CLI.
- Utilize SSH para acesso ao GitHub e ao Homelab.
- Evite executar ferramentas de desenvolvimento como `root`.
- Utilize ambientes virtuais nos projetos Python.
- Mantenha os pacotes do Ubuntu atualizados.
- Evite expor serviços de desenvolvimento desnecessariamente.
- Mantenha os serviços de infraestrutura centralizados no Homelab.

### Checklist de conclusão

O ambiente Ubuntu WSL estará pronto quando:

- o WSL 2 estiver habilitado;
- o Ubuntu iniciar corretamente;
- o Bash funcionar;
- o workspace do Windows estiver acessível em `/mnt/c`;
- o Git estiver instalado e configurado;
- `core.autocrlf` estiver configurado como `input`;
- a autenticação SSH funcionar;
- o GitHub CLI estiver autenticado;
- o Node.js funcionar;
- o npm funcionar;
- o pnpm funcionar;
- o Python funcionar;
- o pip funcionar;
- o uv funcionar;
- o VS Code Server funcionar;
- `code .` abrir o projeto;
- `dev-check.sh` terminar sem falhas;
- o acesso ao Homelab funcionar quando necessário.

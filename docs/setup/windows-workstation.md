# Windows Workstation Setup

> Standard setup guide for Windows development workstations.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines the standard configuration for Windows development workstations used in the development environment.

The objective is to ensure that desktop and laptop computers provide a consistent, documented, secure, and reproducible environment.

### Supported environment

The standard workstation environment is based on:

- Windows 10 or Windows 11;
- 64-bit architecture;
- an updated operating system;
- a user account with permission to install development tools;
- internet access;
- GitHub access;
- optional access to the Homelab through Tailscale.

### Workstation responsibilities

Windows development workstations are responsible for:

- source-code editing;
- Git operations;
- GitHub integration;
- local execution of Node.js and Python applications;
- documentation;
- testing;
- remote Homelab administration;
- workspace access;
- Visual Studio Code operation.

Infrastructure services should remain centralized in the Homelab whenever possible.

### Standard workspace

The current local workspace is:

```text
Documents/
└── workspace/
    └── projects/
```

Current project example:

```text
Documents/
└── workspace/
    └── projects/
        └── dev-environment/
```

The long-term target structure is:

```text
workspace/
├── projects/
├── docs/
├── assets/
├── templates/
├── scripts/
├── notes/
└── archive/
```

Each project inside `projects` must remain an independent Git repository.

### Workspace rules

The following rules apply:

- source-code repositories must remain inside `workspace/projects`;
- each project must have its own `.git` directory;
- GitHub is the official source of truth;
- the workspace directory should not become a single Git repository;
- generated files should not be stored permanently in the workspace;
- sensitive files must not be committed;
- projects should use lowercase names separated by hyphens.

Example:

```text
workspace/projects/dev-environment
workspace/projects/project-kaizen
workspace/projects/school-management-system
```

### Recommended Windows tools

The standard Windows workstation should provide:

- Windows Terminal;
- Git for Windows;
- Git Bash;
- OpenSSH Client;
- Visual Studio Code;
- GitHub CLI;
- Node.js;
- npm;
- pnpm;
- Python;
- pip;
- uv;
- Ubuntu WSL;
- Tailscale.

Optional tools:

- Docker Desktop;
- GitHub Desktop;
- PowerShell 7;
- Windows Package Manager;
- database clients;
- API testing tools.

### Terminal strategy

Git Bash is currently the preferred terminal for Git and repository operations on Windows.

Examples:

```bash
pwd
ls -la
git status
git pull
git add .
git commit
git push
```

Ubuntu WSL is available for:

- Linux-compatible development;
- Bash automation;
- package management with `apt`;
- testing scripts intended for Linux servers;
- SSH and remote administration;
- compatibility with Homelab workflows.

PowerShell may be used for Windows-specific configuration and automation.

### Git Bash

Git Bash provides a Unix-like shell on Windows and is the default terminal for the current repository workflow.

Recommended validation:

```bash
git --version
ssh -V
pwd
```

Expected workspace path format:

```text
/c/Users/<username>/Documents/workspace/projects
```

### Windows Terminal

Windows Terminal may be configured with profiles for:

- PowerShell;
- Git Bash;
- Ubuntu WSL;
- Command Prompt.

The preferred default profile may depend on the task:

| Task                          | Preferred terminal |
| ----------------------------- | ------------------ |
| Git and repository operations | Git Bash           |
| Linux development             | Ubuntu WSL         |
| Windows administration        | PowerShell         |
| Legacy Windows commands       | Command Prompt     |

### File-system considerations

Windows and Linux use different path formats.

Windows:

```text
C:\Users\<username>\Documents\workspace
```

Git Bash:

```text
/c/Users/<username>/Documents/workspace
```

WSL:

```text
/mnt/c/Users/<username>/Documents/workspace
```

Avoid hardcoding absolute user-specific paths in shared documentation and scripts.

Prefer:

```text
workspace/projects
```

Instead of:

```text
C:\Users\SpecificUser\Documents\workspace\projects
```

### Line endings

Windows commonly uses CRLF line endings, while Linux uses LF.

Git should normalize text files consistently.

Recommended Git configuration:

```bash
git config --global core.autocrlf true
```

For shell scripts, LF should be preserved whenever possible.

A future `.gitattributes` file may enforce project-specific line-ending rules.

### SSH

Windows OpenSSH is used by Git Bash for GitHub and remote server access.

Validate:

```bash
ssh -V
```

List local keys:

```bash
ls -la ~/.ssh
```

Test GitHub authentication:

```bash
ssh -T git@github.com
```

Test Homelab access:

```bash
ssh <user>@<homelab-host>
```

SSH private keys must never be committed to Git repositories.

### Environment variables

User-specific configuration should use environment variables when appropriate.

Examples:

```text
HOMELAB_HOST
HOMELAB_USER
GITHUB_USER
WORKSPACE_HOME
```

Secrets must not be stored in version-controlled files.

Use `.env.example` files to document required variables without exposing real values.

### Cloud synchronization

The workspace may be migrated to a cloud-synchronized directory in a future sprint.

Cloud synchronization must not replace Git.

Before changing computers:

1. save all files;
2. run tests;
3. commit changes;
4. push to GitHub;
5. wait for synchronization;
6. open the repository on the other computer;
7. run `git pull`.

Avoid editing the same repository simultaneously on multiple computers.

### Docker strategy

Docker is not mandatory on Windows development workstations.

The Homelab is the primary Docker host.

Local Docker may be retained on the laptop for:

- offline testing;
- temporary container validation;
- testing Docker Compose files before deployment;
- development when Homelab access is unavailable.

Docker configuration used for production-like deployment must remain version-controlled.

### Security guidelines

- Keep Windows updated.
- Use a protected user account.
- Enable device encryption when available.
- Protect SSH private keys.
- Do not commit secrets.
- Use Tailscale for private remote access.
- Avoid exposing Homelab services directly to the internet.
- Review installed software periodically.
- Remove unused development credentials.
- Use separate accounts when institutional policies require it.

### Initial validation

Run:

```bash
git --version
ssh -V
node --version
npm --version
python --version
code --version
```

Optional tools:

```bash
gh --version
pnpm --version
uv --version
tailscale version
docker --version
```

Missing optional tools should be documented and installed according to project requirements.

### Completion checklist

The workstation is considered ready when:

- the operating system is updated;
- the standard workspace exists;
- Git is configured;
- GitHub access works;
- SSH works;
- Visual Studio Code opens the workspace;
- Node.js works;
- Python works;
- WSL is available;
- Tailscale access works when required;
- repositories can be cloned, committed, and pushed;
- Homelab access works when required.

---

## Português

### Objetivo

Este documento define a configuração padrão das estações de desenvolvimento Windows utilizadas no ambiente.

O objetivo é garantir que desktop e laptop ofereçam um ambiente consistente, documentado, seguro e reproduzível.

### Ambiente suportado

O ambiente padrão da estação é baseado em:

- Windows 10 ou Windows 11;
- arquitetura de 64 bits;
- sistema operacional atualizado;
- conta de usuário com permissão para instalar ferramentas;
- acesso à internet;
- acesso ao GitHub;
- acesso opcional ao Homelab por meio do Tailscale.

### Responsabilidades da estação

As estações Windows são responsáveis por:

- edição de código-fonte;
- operações Git;
- integração com o GitHub;
- execução local de aplicações Node.js e Python;
- documentação;
- testes;
- administração remota do Homelab;
- acesso ao workspace;
- operação do Visual Studio Code.

Os serviços de infraestrutura devem permanecer centralizados no Homelab sempre que possível.

### Workspace padrão

O workspace local atual é:

```text
Documents/
└── workspace/
    └── projects/
```

Exemplo do projeto atual:

```text
Documents/
└── workspace/
    └── projects/
        └── dev-environment/
```

A estrutura pretendida para o longo prazo é:

```text
workspace/
├── projects/
├── docs/
├── assets/
├── templates/
├── scripts/
├── notes/
└── archive/
```

Cada projeto dentro de `projects` deve permanecer como um repositório Git independente.

### Regras do workspace

Aplicam-se as seguintes regras:

- os repositórios de código-fonte devem permanecer em `workspace/projects`;
- cada projeto deve possuir seu próprio diretório `.git`;
- o GitHub é a fonte oficial;
- o diretório workspace não deve se transformar em um único repositório Git;
- arquivos gerados não devem ser armazenados permanentemente no workspace;
- arquivos sensíveis não devem ser versionados;
- os projetos devem utilizar nomes em letras minúsculas separados por hífens.

Exemplo:

```text
workspace/projects/dev-environment
workspace/projects/project-kaizen
workspace/projects/school-management-system
```

### Ferramentas recomendadas

A estação Windows padrão deve disponibilizar:

- Windows Terminal;
- Git for Windows;
- Git Bash;
- OpenSSH Client;
- Visual Studio Code;
- GitHub CLI;
- Node.js;
- npm;
- pnpm;
- Python;
- pip;
- uv;
- Ubuntu WSL;
- Tailscale.

Ferramentas opcionais:

- Docker Desktop;
- GitHub Desktop;
- PowerShell 7;
- Windows Package Manager;
- clientes de banco de dados;
- ferramentas de teste de APIs.

### Estratégia de terminais

O Git Bash é atualmente o terminal preferencial para operações Git e de repositório no Windows.

Exemplos:

```bash
pwd
ls -la
git status
git pull
git add .
git commit
git push
```

O Ubuntu WSL está disponível para:

- desenvolvimento compatível com Linux;
- automação Bash;
- gerenciamento de pacotes com `apt`;
- testes de scripts destinados a servidores Linux;
- SSH e administração remota;
- compatibilidade com os fluxos do Homelab.

O PowerShell poderá ser utilizado para configuração e automação específicas do Windows.

### Git Bash

O Git Bash oferece um shell semelhante ao Unix no Windows e é o terminal padrão do fluxo atual do repositório.

Validação recomendada:

```bash
git --version
ssh -V
pwd
```

Formato esperado do caminho do workspace:

```text
/c/Users/<usuario>/Documents/workspace/projects
```

### Windows Terminal

O Windows Terminal poderá ser configurado com perfis para:

- PowerShell;
- Git Bash;
- Ubuntu WSL;
- Prompt de Comando.

O perfil preferencial depende da tarefa:

| Tarefa                       | Terminal preferencial |
| ---------------------------- | --------------------- |
| Operações Git e repositórios | Git Bash              |
| Desenvolvimento Linux        | Ubuntu WSL            |
| Administração Windows        | PowerShell            |
| Comandos legados do Windows  | Prompt de Comando     |

### Considerações sobre o sistema de arquivos

Windows e Linux utilizam formatos diferentes de caminhos.

Windows:

```text
C:\Users\<usuario>\Documents\workspace
```

Git Bash:

```text
/c/Users/<usuario>/Documents/workspace
```

WSL:

```text
/mnt/c/Users/<usuario>/Documents/workspace
```

Evite caminhos absolutos específicos de um usuário em scripts e documentação compartilhada.

Prefira:

```text
workspace/projects
```

Em vez de:

```text
C:\Users\UsuarioEspecifico\Documents\workspace\projects
```

### Finais de linha

O Windows normalmente utiliza CRLF, enquanto o Linux utiliza LF.

O Git deve normalizar os arquivos de texto de maneira consistente.

Configuração recomendada:

```bash
git config --global core.autocrlf true
```

Para scripts shell, o formato LF deve ser preservado sempre que possível.

Um futuro arquivo `.gitattributes` poderá impor regras específicas de finais de linha.

### SSH

O OpenSSH do Windows é utilizado pelo Git Bash para acesso ao GitHub e aos servidores remotos.

Valide:

```bash
ssh -V
```

Liste as chaves locais:

```bash
ls -la ~/.ssh
```

Teste a autenticação do GitHub:

```bash
ssh -T git@github.com
```

Teste o acesso ao Homelab:

```bash
ssh <usuario>@<host-homelab>
```

Chaves SSH privadas nunca devem ser adicionadas aos repositórios Git.

### Variáveis de ambiente

Configurações específicas de usuário devem utilizar variáveis de ambiente quando apropriado.

Exemplos:

```text
HOMELAB_HOST
HOMELAB_USER
GITHUB_USER
WORKSPACE_HOME
```

Segredos não devem ser armazenados em arquivos versionados.

Utilize arquivos `.env.example` para documentar as variáveis necessárias sem expor valores reais.

### Sincronização em nuvem

O workspace poderá ser migrado para um diretório sincronizado em nuvem durante uma sprint futura.

A sincronização em nuvem não substitui o Git.

Antes de mudar de computador:

1. salve todos os arquivos;
2. execute os testes;
3. realize o commit;
4. envie para o GitHub;
5. aguarde a sincronização;
6. abra o repositório no outro computador;
7. execute `git pull`.

Evite editar o mesmo repositório simultaneamente em computadores diferentes.

### Estratégia Docker

O Docker não é obrigatório nas estações Windows.

O Homelab é o host Docker principal.

O Docker local poderá permanecer instalado no laptop para:

- testes offline;
- validação temporária de containers;
- testes de arquivos Docker Compose antes do deploy;
- desenvolvimento quando o Homelab estiver indisponível.

As configurações Docker utilizadas em ambientes semelhantes à produção devem permanecer versionadas.

### Diretrizes de segurança

- Mantenha o Windows atualizado.
- Utilize uma conta de usuário protegida.
- Ative a criptografia do dispositivo quando disponível.
- Proteja as chaves SSH privadas.
- Não versionar segredos.
- Utilize Tailscale para acesso remoto privado.
- Evite expor serviços do Homelab diretamente à internet.
- Revise periodicamente os programas instalados.
- Remova credenciais de desenvolvimento que não são mais utilizadas.
- Utilize contas separadas quando as políticas institucionais exigirem.

### Validação inicial

Execute:

```bash
git --version
ssh -V
node --version
npm --version
python --version
code --version
```

Ferramentas opcionais:

```bash
gh --version
pnpm --version
uv --version
tailscale version
docker --version
```

Ferramentas opcionais ausentes devem ser documentadas e instaladas conforme os requisitos dos projetos.

### Checklist de conclusão

A estação será considerada pronta quando:

- o sistema operacional estiver atualizado;
- o workspace padrão existir;
- o Git estiver configurado;
- o acesso ao GitHub funcionar;
- o SSH funcionar;
- o Visual Studio Code abrir o workspace;
- o Node.js funcionar;
- o Python funcionar;
- o WSL estiver disponível;
- o acesso pelo Tailscale funcionar quando necessário;
- for possível clonar, commitar e enviar repositórios;
- o acesso ao Homelab funcionar quando necessário.

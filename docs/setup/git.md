# Git Setup

> Standard Git configuration and workflow for development environments based on Windows and Ubuntu WSL.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines the standard Git configuration and workflow used in this development environment.

The goal is to provide:

- consistent Git behavior across machines;
- predictable line endings;
- secure authentication through SSH;
- clear branch and commit conventions;
- compatibility between Windows and Ubuntu WSL;
- a reproducible setup for future workstations.

Git is installed both on Windows and inside Ubuntu WSL, but Ubuntu WSL is the primary development environment.

---

### Environment strategy

The standard environment uses two separate Git installations:

```text
Windows
└── Git for Windows
    └── Git Bash

Ubuntu WSL
└── Git for Linux
    └── Primary development environment
```

Each installation has its own:

- executable;
- global configuration;
- SSH directory;
- credential storage;
- environment variables.

Configuring Git on Windows does not automatically configure Git inside WSL.

The primary development workflow should use Git from Ubuntu WSL.

Git Bash remains available for:

- basic repository navigation;
- emergency access;
- simple verification;
- Windows-specific operations.

Avoid mixing Git operations from Windows and WSL during the same task.

---

### Installation

#### Ubuntu WSL

Update the package index:

```bash
sudo apt update
```

Install Git:

```bash
sudo apt install git
```

Validate:

```bash
git --version
```

#### Windows

Git for Windows can be installed through the official installer or a supported package manager.

Validate in Git Bash:

```bash
git --version
```

The Windows installation is optional for the primary workflow but useful as a secondary environment.

---

### Global identity

Git requires a user name and email to identify commit authorship.

Configure the values using your own identity:

```bash
git config --global user.name "<your-name>"
git config --global user.email "<your-email>"
```

Validate:

```bash
git config --global user.name
git config --global user.email
```

These values are stored in:

```text
~/.gitconfig
```

inside Ubuntu WSL.

The same commands must be executed separately in Git Bash when Git for Windows is used.

Do not include personal email addresses in reusable public setup instructions unless intentionally publishing them.

---

### Default branch

The standard default branch is:

```text
main
```

Configure:

```bash
git config --global init.defaultBranch main
```

Validate:

```bash
git config --global init.defaultBranch
```

This affects new repositories created with:

```bash
git init
```

Existing repositories are not automatically renamed.

---

### Line-ending strategy

Windows and Linux use different line-ending conventions:

```text
Windows: CRLF
Linux:   LF
```

Bash scripts, container configuration files, CI workflows, and most modern development tools should use `LF`.

Because Ubuntu WSL is the primary environment, configure:

```bash
git config --global core.autocrlf input
```

Validate:

```bash
git config --global core.autocrlf
```

Expected result:

```text
input
```

This setting:

- converts `CRLF` to `LF` when committing;
- does not convert `LF` to `CRLF` when checking files out;
- helps preserve Linux-compatible files.

---

### Repository line-ending policy

Global Git configuration alone is not sufficient for every contributor.

Repositories should also define a `.gitattributes` file.

Recommended base configuration:

```gitattributes
* text=auto

*.sh text eol=lf
*.bash text eol=lf
*.zsh text eol=lf

*.yml text eol=lf
*.yaml text eol=lf

*.json text eol=lf
*.md text eol=lf

Dockerfile text eol=lf
*.dockerfile text eol=lf

*.bat text eol=crlf
*.cmd text eol=crlf
*.ps1 text eol=crlf
```

This policy ensures that:

- Linux scripts use `LF`;
- Windows command scripts use `CRLF`;
- text files are normalized consistently;
- contributors receive predictable file formats.

After creating or changing `.gitattributes`, existing files may need normalization:

```bash
git add --renormalize .
git status
```

Review all changes before committing.

---

### SSH authentication

SSH is the preferred protocol for GitHub access.

Expected SSH directory:

```text
~/.ssh/
├── id_ed25519
├── id_ed25519.pub
└── known_hosts
```

Generate an Ed25519 key when necessary:

```bash
ssh-keygen -t ed25519 -C "<your-email>"
```

Use the default location:

```text
~/.ssh/id_ed25519
```

Start the SSH agent:

```bash
eval "$(ssh-agent -s)"
```

Add the key:

```bash
ssh-add ~/.ssh/id_ed25519
```

Display the public key:

```bash
cat ~/.ssh/id_ed25519.pub
```

Only the public key should be added to Git hosting services.

Never:

- share the private key;
- commit the private key;
- store the private key inside a repository;
- send the private key by email or messaging applications.

---

### Testing SSH authentication

Test GitHub authentication:

```bash
ssh -T git@github.com
```

A successful response should confirm authentication and explain that GitHub does not provide shell access.

Check loaded SSH keys:

```bash
ssh-add -l
```

Check SSH file permissions:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
chmod 644 ~/.ssh/known_hosts
```

---

### SSH and HTTPS comparison

SSH is the standard protocol for this environment.

SSH advantages:

- no password prompt for every operation;
- strong key-based authentication;
- convenient use in automation;
- compatible with GitHub CLI;
- suitable for access to remote development hosts.

HTTPS may still be appropriate for:

- temporary environments;
- restricted corporate networks;
- systems where SSH is blocked;
- read-only cloning.

SSH repository URL example:

```text
git@github.com:<account>/<repository>.git
```

HTTPS repository URL example:

```text
https://github.com/<account>/<repository>.git
```

Check the current remote:

```bash
git remote -v
```

Change an existing remote to SSH:

```bash
git remote set-url origin git@github.com:<account>/<repository>.git
```

---

### Repository initialization

Create a new directory:

```bash
mkdir <repository-name>
cd <repository-name>
```

Initialize Git:

```bash
git init
```

Create an initial README:

```bash
touch README.md
```

Check status:

```bash
git status
```

Add files:

```bash
git add .
```

Create the initial commit:

```bash
git commit -m "chore: initialize repository"
```

---

### Cloning repositories

Clone through SSH:

```bash
git clone git@github.com:<account>/<repository>.git
```

Enter the repository:

```bash
cd <repository>
```

Validate:

```bash
git status
git remote -v
```

When working from WSL with a Windows-hosted workspace:

```bash
cd /mnt/c/Users/<username>/Documents/workspace/projects
```

Then clone the repository there.

---

### Branch strategy

The default permanent branch is:

```text
main
```

Development work should be performed in short-lived branches.

Recommended branch prefixes:

```text
feature/
fix/
docs/
refactor/
test/
chore/
release/
```

Examples:

```text
feature/add-user-authentication
fix/login-validation
docs/workstation-setup
refactor/database-service
test/api-integration
chore/update-dependencies
```

Create a branch:

```bash
git switch -c docs/workstation-setup
```

List branches:

```bash
git branch
```

Switch branches:

```bash
git switch main
```

Delete a merged local branch:

```bash
git branch -d docs/workstation-setup
```

Force deletion should only be used after confirming that work is no longer required:

```bash
git branch -D <branch-name>
```

---

### Updating the main branch

Before starting new work:

```bash
git switch main
git pull --ff-only
```

The `--ff-only` option prevents Git from creating an unexpected merge commit.

Create a new branch only after updating `main`:

```bash
git switch -c <branch-name>
```

---

### Daily workflow

A standard development session should follow this sequence:

```bash
git status
git switch main
git pull --ff-only
git switch -c <branch-name>
```

During development:

```bash
git status
git diff
git add <file>
git diff --staged
git commit -m "<type>: <description>"
```

Publish the branch:

```bash
git push -u origin <branch-name>
```

After the first push:

```bash
git push
```

Before opening a pull request:

```bash
git status
git diff main...HEAD
git log --oneline main..HEAD
```

---

### Staging changes

Add one file:

```bash
git add <file>
```

Add multiple files:

```bash
git add <file-1> <file-2>
```

Add all tracked and untracked changes:

```bash
git add .
```

Use `git add .` only after reviewing the repository status.

Inspect staged changes:

```bash
git diff --staged
```

Remove a file from staging:

```bash
git restore --staged <file>
```

This does not delete the working file.

---

### Reviewing changes

Check the repository state:

```bash
git status
```

Review unstaged changes:

```bash
git diff
```

Review staged changes:

```bash
git diff --staged
```

Check for whitespace problems:

```bash
git diff --check
```

Review recent commits:

```bash
git log --oneline --decorate --graph -10
```

A commit should not be created before reviewing staged content.

---

### Commit convention

Use clear and consistent commit messages.

Recommended format:

```text
<type>: <short description>
```

Common types:

```text
feat      New functionality
fix       Bug fix
docs      Documentation
refactor  Internal code restructuring
test      Tests
chore     Maintenance
build     Build system or dependencies
ci        Continuous integration
perf      Performance improvement
style     Formatting without logic changes
revert    Revert a previous change
```

Examples:

```text
docs: add Ubuntu WSL setup guide
feat: add environment validation script
fix: preserve LF line endings in Bash scripts
refactor: simplify platform detection
test: add shell script validation
chore: remove placeholder files
```

Recommended rules:

- use the imperative mood;
- keep the subject concise;
- do not end the subject with a period;
- describe one logical change;
- avoid vague messages such as `update`, `changes`, or `fix stuff`.

---

### Atomic commits

A commit should represent one coherent change.

Good examples:

```text
docs: add Git setup guide
feat: add workstation validation script
chore: add repository line-ending policy
```

Avoid combining unrelated work such as:

```text
docs + scripts + dependency updates + random fixes
```

Atomic commits make it easier to:

- review changes;
- revert problems;
- understand history;
- isolate regressions;
- create meaningful releases.

A sprint may contain multiple atomic commits or one carefully reviewed release commit, depending on the project workflow.

---

### Commit body

For complex changes, include a commit body:

```bash
git commit
```

Example:

```text
docs: define public documentation policy

Document the separation between reusable public configuration and
private machine inventory.

Exclude hostnames, network addresses and infrastructure credentials
from the public repository.
```

The body should explain:

- why the change was needed;
- what important decision was made;
- any relevant limitation.

---

### Tags

Tags identify important repository states.

Create an annotated tag:

```bash
git tag -a v1.0.0 -m "Release v1.0.0"
```

Push the tag:

```bash
git push origin v1.0.0
```

Push all local tags:

```bash
git push origin --tags
```

List tags:

```bash
git tag
```

Annotated tags are preferred for releases because they include:

- author;
- date;
- message;
- tag metadata.

Do not create a version tag for every commit.

---

### Semantic versioning

When applicable, use:

```text
MAJOR.MINOR.PATCH
```

Example:

```text
1.4.2
```

Meaning:

- `MAJOR`: incompatible changes;
- `MINOR`: backward-compatible functionality;
- `PATCH`: backward-compatible corrections.

Pre-release examples:

```text
v1.0.0-alpha.1
v1.0.0-beta.1
v1.0.0-rc.1
```

---

### Useful aliases

Aliases may improve productivity, but documentation should not depend on them.

Optional examples:

```bash
git config --global alias.st status
git config --global alias.sw switch
git config --global alias.br branch
git config --global alias.co checkout
git config --global alias.cm commit
git config --global alias.lg "log --oneline --decorate --graph --all"
git config --global alias.last "log -1 HEAD --stat"
```

Use:

```bash
git st
git lg
git last
```

Avoid excessive aliases that make commands difficult for other contributors to understand.

---

### Git ignore policy

Every repository should contain a `.gitignore` appropriate for its technology stack.

Common exclusions:

```gitignore
.env
.env.*
!.env.example

node_modules/
dist/
build/
coverage/

.venv/
__pycache__/
*.pyc

.vscode/settings.json
.idea/

*.log
.DS_Store
Thumbs.db
```

Rules:

- never commit real secrets;
- commit `.env.example` when environment variables must be documented;
- review ignored files periodically;
- do not ignore files required to reproduce the project;
- use global ignores only for personal operating-system artifacts.

Check whether a file is ignored:

```bash
git check-ignore -v <file>
```

---

### Secret protection

Never commit:

- passwords;
- access tokens;
- private SSH keys;
- API keys;
- private certificates;
- cloud credentials;
- VPN credentials;
- database connection secrets;
- private hostnames or IP addresses when not necessary;
- detailed private infrastructure inventories.

Before committing:

```bash
git diff --staged
```

Search suspicious content when necessary:

```bash
git grep -n -i "password"
git grep -n -i "token"
git grep -n -i "secret"
git grep -n -i "api_key"
```

These commands are simple checks and do not replace dedicated secret-scanning tools.

If a secret is committed, deleting it in a later commit is not sufficient. The secret must be revoked and replaced.

---

### Public repository sanitization

Public repositories should use placeholders instead of real private infrastructure values.

Prefer:

```text
<username>
<hostname>
<homelab-host>
<private-ip>
<repository>
<account>
```

Avoid publishing:

```text
real workstation hostnames
real server hostnames
private IP addresses
VPN topology
internal domains
router configuration
open port inventories
private infrastructure credentials
```

Public documentation should explain the pattern without exposing the implementation.

---

### Windows and WSL usage rules

Because the repository is stored on the Windows file system and accessed through WSL, follow these rules:

- prefer Git operations from WSL;
- avoid committing simultaneously from Git Bash and WSL;
- use `LF` for Linux-oriented files;
- run Bash scripts from WSL;
- verify file permissions after cloning;
- avoid tools that silently rewrite line endings;
- keep global Git configuration consistent;
- use one environment per task.

Check which Git executable is active:

```bash
which git
```

Expected inside WSL:

```text
/usr/bin/git
```

Check repository path:

```bash
pwd
```

A Windows-hosted repository should appear under:

```text
/mnt/c/Users/<username>/Documents/workspace/projects/<repository>
```

---

### File permissions

Windows-mounted files do not always behave exactly like files stored in a native Linux filesystem.

For Bash scripts, set execution permission:

```bash
chmod +x scripts/<script>.sh
```

Validate:

```bash
ls -l scripts/
```

Git tracks the executable bit.

Check staged mode changes:

```bash
git diff --summary
```

If executable permissions are not preserved correctly, verify the WSL mount configuration before changing repository policy.

---

### Safe commands and destructive commands

Generally safe inspection commands:

```bash
git status
git diff
git diff --staged
git log
git branch
git remote -v
```

Commands requiring attention:

```bash
git restore
git reset
git clean
git rebase
git commit --amend
git push --force
```

Potentially destructive examples:

```bash
git reset --hard
git clean -fd
git push --force
```

Before using them:

- confirm the current branch;
- inspect `git status`;
- verify that no required work is uncommitted;
- prefer safer alternatives;
- create a backup branch when uncertain.

Prefer:

```bash
git push --force-with-lease
```

instead of:

```bash
git push --force
```

---

### Troubleshooting

#### Git reports modified files without visible changes

Possible cause:

- line-ending conversion;
- file permission changes;
- formatting tools;
- generated files.

Inspect:

```bash
git diff
git diff --summary
git config --show-origin --get core.autocrlf
```

#### Bash script returns `bad interpreter`

Possible cause:

```text
CRLF line endings
```

Inspect:

```bash
file scripts/<script>.sh
```

Convert:

```bash
sed -i 's/\r$//' scripts/<script>.sh
```

Then ensure `.gitattributes` enforces `LF`.

#### GitHub SSH authentication fails

Check:

```bash
ssh -V
ls -la ~/.ssh
ssh-add -l
ssh -vT git@github.com
```

Confirm that the public key was added to the correct GitHub account.

#### Wrong author appears in commits

Check:

```bash
git config user.name
git config user.email
git config --global user.name
git config --global user.email
```

Repository-level configuration overrides global configuration.

Correct locally:

```bash
git config user.name "<your-name>"
git config user.email "<your-email>"
```

#### Remote uses HTTPS instead of SSH

Check:

```bash
git remote -v
```

Update:

```bash
git remote set-url origin git@github.com:<account>/<repository>.git
```

#### Branch has diverged

Inspect:

```bash
git status
git log --oneline --graph --decorate --all
```

Do not immediately force-push or reset.

Determine whether the correct action is:

- pull with rebase;
- merge;
- rebase;
- preserve both histories;
- create a backup branch.

---

### Validation commands

Run:

```bash
git --version
git config --global user.name
git config --global user.email
git config --global init.defaultBranch
git config --global core.autocrlf
ssh -T git@github.com
git status
git remote -v
```

Run the repository environment check:

```bash
./scripts/dev-check.sh
```

Expected Git-related checks:

```text
Git installed
Git user.name configured
Git user.email configured
Default branch configured as main
core.autocrlf configured as input
SSH private key detected
GitHub authentication valid
```

---

### Completion checklist

Git is correctly configured when:

- Git is installed inside WSL;
- Git reports the expected version;
- user name is configured;
- user email is configured;
- the default branch is `main`;
- `core.autocrlf` is set to `input`;
- `.gitattributes` defines repository line endings;
- an Ed25519 SSH key exists;
- the private SSH key is protected;
- GitHub SSH authentication works;
- repository remotes use the intended protocol;
- commits follow a consistent convention;
- secrets and private infrastructure data are excluded;
- `dev-check.sh` reports no Git-related failures.

---

## Português

### Objetivo

Este documento define a configuração e o fluxo padrão do Git utilizados neste ambiente de desenvolvimento.

O objetivo é fornecer:

- comportamento consistente do Git entre máquinas;
- finais de linha previsíveis;
- autenticação segura por SSH;
- convenções claras de branches e commits;
- compatibilidade entre Windows e Ubuntu WSL;
- configuração reproduzível para futuras estações.

O Git está instalado tanto no Windows quanto dentro do Ubuntu WSL, mas o Ubuntu WSL é o ambiente principal de desenvolvimento.

---

### Estratégia de ambiente

O ambiente padrão utiliza duas instalações separadas do Git:

```text
Windows
└── Git for Windows
    └── Git Bash

Ubuntu WSL
└── Git para Linux
    └── Ambiente principal de desenvolvimento
```

Cada instalação possui seus próprios:

- executável;
- configuração global;
- diretório SSH;
- armazenamento de credenciais;
- variáveis de ambiente.

Configurar o Git no Windows não configura automaticamente o Git dentro do WSL.

O fluxo principal deve utilizar o Git do Ubuntu WSL.

O Git Bash permanece disponível para:

- navegação básica nos repositórios;
- acesso emergencial;
- verificações simples;
- operações específicas do Windows.

Evite misturar operações Git do Windows e do WSL durante a mesma tarefa.

---

### Instalação

#### Ubuntu WSL

Atualize o índice de pacotes:

```bash
sudo apt update
```

Instale o Git:

```bash
sudo apt install git
```

Valide:

```bash
git --version
```

#### Windows

O Git for Windows pode ser instalado pelo instalador oficial ou por um gerenciador de pacotes compatível.

Valide no Git Bash:

```bash
git --version
```

A instalação no Windows é opcional para o fluxo principal, mas útil como ambiente secundário.

---

### Identidade global

O Git exige um nome e um e-mail para identificar a autoria dos commits.

Configure utilizando sua própria identidade:

```bash
git config --global user.name "<seu-nome>"
git config --global user.email "<seu-email>"
```

Valide:

```bash
git config --global user.name
git config --global user.email
```

Esses valores são armazenados em:

```text
~/.gitconfig
```

dentro do Ubuntu WSL.

Os mesmos comandos devem ser executados separadamente no Git Bash quando o Git for Windows for utilizado.

Não inclua endereços pessoais de e-mail em instruções públicas reutilizáveis, exceto quando a publicação for intencional.

---

### Branch padrão

A branch padrão é:

```text
main
```

Configure:

```bash
git config --global init.defaultBranch main
```

Valide:

```bash
git config --global init.defaultBranch
```

Essa configuração afeta novos repositórios criados com:

```bash
git init
```

Repositórios existentes não são renomeados automaticamente.

---

### Estratégia de finais de linha

Windows e Linux utilizam convenções diferentes:

```text
Windows: CRLF
Linux:   LF
```

Scripts Bash, arquivos de containers, workflows de CI e a maioria das ferramentas modernas devem utilizar `LF`.

Como o Ubuntu WSL é o ambiente principal, configure:

```bash
git config --global core.autocrlf input
```

Valide:

```bash
git config --global core.autocrlf
```

Resultado esperado:

```text
input
```

Essa configuração:

- converte `CRLF` para `LF` no commit;
- não converte `LF` para `CRLF` no checkout;
- ajuda a preservar arquivos compatíveis com Linux.

---

### Política de finais de linha do repositório

A configuração global do Git não é suficiente para todos os colaboradores.

Os repositórios também devem possuir um arquivo `.gitattributes`.

Configuração-base recomendada:

```gitattributes
* text=auto

*.sh text eol=lf
*.bash text eol=lf
*.zsh text eol=lf

*.yml text eol=lf
*.yaml text eol=lf

*.json text eol=lf
*.md text eol=lf

Dockerfile text eol=lf
*.dockerfile text eol=lf

*.bat text eol=crlf
*.cmd text eol=crlf
*.ps1 text eol=crlf
```

Essa política garante que:

- scripts Linux utilizem `LF`;
- scripts de comandos do Windows utilizem `CRLF`;
- arquivos de texto sejam normalizados;
- os colaboradores recebam formatos previsíveis.

Após criar ou alterar o `.gitattributes`, arquivos existentes podem precisar de normalização:

```bash
git add --renormalize .
git status
```

Revise todas as alterações antes do commit.

---

### Autenticação SSH

O SSH é o protocolo preferencial para acesso ao GitHub.

Diretório SSH esperado:

```text
~/.ssh/
├── id_ed25519
├── id_ed25519.pub
└── known_hosts
```

Gere uma chave Ed25519 quando necessário:

```bash
ssh-keygen -t ed25519 -C "<seu-email>"
```

Utilize o local padrão:

```text
~/.ssh/id_ed25519
```

Inicie o agente SSH:

```bash
eval "$(ssh-agent -s)"
```

Adicione a chave:

```bash
ssh-add ~/.ssh/id_ed25519
```

Exiba a chave pública:

```bash
cat ~/.ssh/id_ed25519.pub
```

Apenas a chave pública deve ser adicionada aos serviços de hospedagem Git.

Nunca:

- compartilhe a chave privada;
- versione a chave privada;
- armazene a chave privada dentro de um repositório;
- envie a chave privada por e-mail ou aplicativos de mensagem.

---

### Testando a autenticação SSH

Teste a autenticação no GitHub:

```bash
ssh -T git@github.com
```

Uma resposta bem-sucedida deverá confirmar a autenticação e informar que o GitHub não fornece acesso de shell.

Verifique as chaves carregadas:

```bash
ssh-add -l
```

Verifique as permissões:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
chmod 644 ~/.ssh/known_hosts
```

---

### Comparação entre SSH e HTTPS

O SSH é o protocolo padrão deste ambiente.

Vantagens do SSH:

- não solicita senha a cada operação;
- utiliza autenticação forte por chave;
- facilita automações;
- é compatível com GitHub CLI;
- permite acesso conveniente a hosts remotos.

HTTPS ainda pode ser apropriado para:

- ambientes temporários;
- redes corporativas restritas;
- sistemas onde SSH esteja bloqueado;
- clonagem somente para leitura.

Exemplo de URL SSH:

```text
git@github.com:<conta>/<repositorio>.git
```

Exemplo de URL HTTPS:

```text
https://github.com/<conta>/<repositorio>.git
```

Verifique o remoto atual:

```bash
git remote -v
```

Altere um remoto existente para SSH:

```bash
git remote set-url origin git@github.com:<conta>/<repositorio>.git
```

---

### Inicialização de repositório

Crie um diretório:

```bash
mkdir <nome-do-repositorio>
cd <nome-do-repositorio>
```

Inicialize:

```bash
git init
```

Crie um README inicial:

```bash
touch README.md
```

Verifique o status:

```bash
git status
```

Adicione os arquivos:

```bash
git add .
```

Crie o commit inicial:

```bash
git commit -m "chore: initialize repository"
```

---

### Clonando repositórios

Clone por SSH:

```bash
git clone git@github.com:<conta>/<repositorio>.git
```

Entre no repositório:

```bash
cd <repositorio>
```

Valide:

```bash
git status
git remote -v
```

Ao trabalhar pelo WSL com workspace hospedado no Windows:

```bash
cd /mnt/c/Users/<usuario>/Documents/workspace/projects
```

Depois, clone o repositório nesse diretório.

---

### Estratégia de branches

A branch permanente padrão é:

```text
main
```

O desenvolvimento deve ocorrer em branches temporárias.

Prefixos recomendados:

```text
feature/
fix/
docs/
refactor/
test/
chore/
release/
```

Exemplos:

```text
feature/add-user-authentication
fix/login-validation
docs/workstation-setup
refactor/database-service
test/api-integration
chore/update-dependencies
```

Crie uma branch:

```bash
git switch -c docs/workstation-setup
```

Liste as branches:

```bash
git branch
```

Troque de branch:

```bash
git switch main
```

Exclua uma branch local já integrada:

```bash
git branch -d docs/workstation-setup
```

A exclusão forçada só deve ser utilizada após confirmar que o trabalho não será mais necessário:

```bash
git branch -D <nome-da-branch>
```

---

### Atualizando a branch principal

Antes de iniciar um novo trabalho:

```bash
git switch main
git pull --ff-only
```

A opção `--ff-only` impede que o Git crie um commit de merge inesperado.

Crie a nova branch somente depois de atualizar a `main`:

```bash
git switch -c <nome-da-branch>
```

---

### Fluxo diário

Uma sessão padrão deve seguir esta sequência:

```bash
git status
git switch main
git pull --ff-only
git switch -c <nome-da-branch>
```

Durante o desenvolvimento:

```bash
git status
git diff
git add <arquivo>
git diff --staged
git commit -m "<tipo>: <descricao>"
```

Publique a branch:

```bash
git push -u origin <nome-da-branch>
```

Após o primeiro push:

```bash
git push
```

Antes de abrir um pull request:

```bash
git status
git diff main...HEAD
git log --oneline main..HEAD
```

---

### Preparando alterações

Adicione um arquivo:

```bash
git add <arquivo>
```

Adicione vários arquivos:

```bash
git add <arquivo-1> <arquivo-2>
```

Adicione todas as alterações:

```bash
git add .
```

Utilize `git add .` somente após revisar o status do repositório.

Inspecione o conteúdo preparado:

```bash
git diff --staged
```

Remova um arquivo da área de staging:

```bash
git restore --staged <arquivo>
```

Isso não exclui o arquivo do diretório de trabalho.

---

### Revisando alterações

Verifique o estado:

```bash
git status
```

Revise alterações não preparadas:

```bash
git diff
```

Revise alterações preparadas:

```bash
git diff --staged
```

Verifique problemas de espaços:

```bash
git diff --check
```

Revise os commits recentes:

```bash
git log --oneline --decorate --graph -10
```

Nenhum commit deve ser criado antes da revisão do conteúdo preparado.

---

### Convenção de commits

Utilize mensagens claras e consistentes.

Formato recomendado:

```text
<tipo>: <descricao curta>
```

Tipos comuns:

```text
feat      Nova funcionalidade
fix       Correção
docs      Documentação
refactor  Reestruturação interna
test      Testes
chore     Manutenção
build     Build ou dependências
ci        Integração contínua
perf      Melhoria de desempenho
style     Formatação sem mudança de lógica
revert    Reversão de alteração
```

Exemplos:

```text
docs: add Ubuntu WSL setup guide
feat: add environment validation script
fix: preserve LF line endings in Bash scripts
refactor: simplify platform detection
test: add shell script validation
chore: remove placeholder files
```

Regras recomendadas:

- utilize o modo imperativo;
- mantenha o assunto curto;
- não termine o assunto com ponto;
- descreva uma alteração lógica;
- evite mensagens vagas como `update`, `changes` ou `fix stuff`.

---

### Commits atômicos

Um commit deve representar uma alteração coerente.

Bons exemplos:

```text
docs: add Git setup guide
feat: add workstation validation script
chore: add repository line-ending policy
```

Evite misturar trabalhos não relacionados:

```text
documentação + scripts + dependências + correções aleatórias
```

Commits atômicos facilitam:

- revisão;
- reversão;
- compreensão do histórico;
- isolamento de regressões;
- criação de releases.

Uma sprint pode conter vários commits atômicos ou um único commit de release cuidadosamente revisado, dependendo do fluxo do projeto.

---

### Corpo do commit

Para alterações complexas, utilize um corpo:

```bash
git commit
```

Exemplo:

```text
docs: define public documentation policy

Document the separation between reusable public configuration and
private machine inventory.

Exclude hostnames, network addresses and infrastructure credentials
from the public repository.
```

O corpo deve explicar:

- por que a alteração foi necessária;
- qual decisão importante foi tomada;
- limitações relevantes.

---

### Tags

Tags identificam estados importantes do repositório.

Crie uma tag anotada:

```bash
git tag -a v1.0.0 -m "Release v1.0.0"
```

Envie a tag:

```bash
git push origin v1.0.0
```

Envie todas as tags:

```bash
git push origin --tags
```

Liste as tags:

```bash
git tag
```

Tags anotadas são preferidas para releases porque incluem:

- autor;
- data;
- mensagem;
- metadados.

Não crie uma tag de versão para cada commit.

---

### Versionamento semântico

Quando aplicável, utilize:

```text
MAJOR.MINOR.PATCH
```

Exemplo:

```text
1.4.2
```

Significado:

- `MAJOR`: alterações incompatíveis;
- `MINOR`: funcionalidades compatíveis;
- `PATCH`: correções compatíveis.

Exemplos de pré-release:

```text
v1.0.0-alpha.1
v1.0.0-beta.1
v1.0.0-rc.1
```

---

### Aliases úteis

Aliases podem melhorar a produtividade, mas a documentação não deve depender deles.

Exemplos opcionais:

```bash
git config --global alias.st status
git config --global alias.sw switch
git config --global alias.br branch
git config --global alias.co checkout
git config --global alias.cm commit
git config --global alias.lg "log --oneline --decorate --graph --all"
git config --global alias.last "log -1 HEAD --stat"
```

Uso:

```bash
git st
git lg
git last
```

Evite aliases excessivos que dificultem a compreensão por outros colaboradores.

---

### Política de `.gitignore`

Cada repositório deve possuir um `.gitignore` adequado à tecnologia utilizada.

Exclusões comuns:

```gitignore
.env
.env.*
!.env.example

node_modules/
dist/
build/
coverage/

.venv/
__pycache__/
*.pyc

.vscode/settings.json
.idea/

*.log
.DS_Store
Thumbs.db
```

Regras:

- nunca versione segredos reais;
- versione `.env.example` quando as variáveis precisarem ser documentadas;
- revise periodicamente os arquivos ignorados;
- não ignore arquivos necessários à reprodução do projeto;
- utilize regras globais apenas para artefatos pessoais do sistema operacional.

Verifique se um arquivo está ignorado:

```bash
git check-ignore -v <arquivo>
```

---

### Proteção de segredos

Nunca versione:

- senhas;
- tokens de acesso;
- chaves privadas SSH;
- chaves de API;
- certificados privados;
- credenciais de nuvem;
- credenciais de VPN;
- segredos de conexão com banco;
- hostnames ou IPs privados sem necessidade;
- inventários detalhados de infraestrutura privada.

Antes do commit:

```bash
git diff --staged
```

Pesquise conteúdo suspeito quando necessário:

```bash
git grep -n -i "password"
git grep -n -i "token"
git grep -n -i "secret"
git grep -n -i "api_key"
```

Esses comandos são verificações simples e não substituem ferramentas especializadas.

Quando um segredo é versionado, apagá-lo em um commit posterior não é suficiente. O segredo deve ser revogado e substituído.

---

### Sanitização de repositórios públicos

Repositórios públicos devem utilizar placeholders no lugar de valores reais da infraestrutura privada.

Prefira:

```text
<usuario>
<hostname>
<host-homelab>
<ip-privado>
<repositorio>
<conta>
```

Evite publicar:

```text
hostnames reais das estações
hostnames reais dos servidores
endereços IP privados
topologia de VPN
domínios internos
configuração do roteador
inventários de portas abertas
credenciais de infraestrutura
```

A documentação pública deve ensinar o padrão sem expor a implementação.

---

### Regras de uso entre Windows e WSL

Como o repositório fica no sistema de arquivos do Windows e é acessado pelo WSL:

- prefira operações Git pelo WSL;
- evite commits simultâneos pelo Git Bash e WSL;
- utilize `LF` em arquivos orientados a Linux;
- execute scripts Bash pelo WSL;
- valide permissões após clonar;
- evite ferramentas que reescrevam finais de linha;
- mantenha as configurações globais consistentes;
- utilize um ambiente por tarefa.

Verifique qual Git está ativo:

```bash
which git
```

Resultado esperado dentro do WSL:

```text
/usr/bin/git
```

Verifique o diretório:

```bash
pwd
```

Um repositório hospedado no Windows deverá aparecer em:

```text
/mnt/c/Users/<usuario>/Documents/workspace/projects/<repositorio>
```

---

### Permissões de arquivos

Arquivos montados a partir do Windows nem sempre se comportam exatamente como arquivos de um sistema Linux nativo.

Para scripts Bash:

```bash
chmod +x scripts/<script>.sh
```

Valide:

```bash
ls -l scripts/
```

O Git registra o bit executável.

Verifique alterações de modo:

```bash
git diff --summary
```

Caso as permissões não sejam preservadas corretamente, revise a configuração de montagem do WSL antes de mudar a política do repositório.

---

### Comandos seguros e destrutivos

Comandos normalmente seguros:

```bash
git status
git diff
git diff --staged
git log
git branch
git remote -v
```

Comandos que exigem atenção:

```bash
git restore
git reset
git clean
git rebase
git commit --amend
git push --force
```

Exemplos potencialmente destrutivos:

```bash
git reset --hard
git clean -fd
git push --force
```

Antes de utilizá-los:

- confirme a branch atual;
- inspecione `git status`;
- verifique se não há trabalho necessário sem commit;
- prefira alternativas mais seguras;
- crie uma branch de backup quando houver dúvida.

Prefira:

```bash
git push --force-with-lease
```

em vez de:

```bash
git push --force
```

---

### Solução de problemas

#### O Git mostra arquivos modificados sem alterações visíveis

Possíveis causas:

- conversão de finais de linha;
- alteração de permissões;
- ferramentas de formatação;
- arquivos gerados.

Inspecione:

```bash
git diff
git diff --summary
git config --show-origin --get core.autocrlf
```

#### Script Bash retorna `bad interpreter`

Possível causa:

```text
finais de linha CRLF
```

Inspecione:

```bash
file scripts/<script>.sh
```

Converta:

```bash
sed -i 's/\r$//' scripts/<script>.sh
```

Depois garanta que o `.gitattributes` imponha `LF`.

#### A autenticação SSH no GitHub falha

Verifique:

```bash
ssh -V
ls -la ~/.ssh
ssh-add -l
ssh -vT git@github.com
```

Confirme que a chave pública foi adicionada à conta correta.

#### Autor incorreto nos commits

Verifique:

```bash
git config user.name
git config user.email
git config --global user.name
git config --global user.email
```

A configuração local do repositório sobrescreve a configuração global.

Corrija localmente:

```bash
git config user.name "<seu-nome>"
git config user.email "<seu-email>"
```

#### O remoto utiliza HTTPS em vez de SSH

Verifique:

```bash
git remote -v
```

Atualize:

```bash
git remote set-url origin git@github.com:<conta>/<repositorio>.git
```

#### A branch divergiu

Inspecione:

```bash
git status
git log --oneline --graph --decorate --all
```

Não execute imediatamente `force-push` ou `reset`.

Determine se a ação correta é:

- pull com rebase;
- merge;
- rebase;
- preservar ambos os históricos;
- criar uma branch de backup.

---

### Comandos de validação

Execute:

```bash
git --version
git config --global user.name
git config --global user.email
git config --global init.defaultBranch
git config --global core.autocrlf
ssh -T git@github.com
git status
git remote -v
```

Execute também:

```bash
./scripts/dev-check.sh
```

Verificações esperadas relacionadas ao Git:

```text
Git instalado
Git user.name configurado
Git user.email configurado
Branch padrão configurada como main
core.autocrlf configurado como input
Chave privada SSH detectada
Autenticação GitHub válida
```

---

### Checklist de conclusão

O Git estará corretamente configurado quando:

- o Git estiver instalado no WSL;
- o Git informar a versão esperada;
- o nome do usuário estiver configurado;
- o e-mail estiver configurado;
- a branch padrão for `main`;
- `core.autocrlf` estiver como `input`;
- `.gitattributes` definir os finais de linha;
- existir uma chave SSH Ed25519;
- a chave privada estiver protegida;
- a autenticação SSH no GitHub funcionar;
- os remotos utilizarem o protocolo pretendido;
- os commits seguirem uma convenção consistente;
- segredos e dados privados de infraestrutura estiverem excluídos;
- `dev-check.sh` não apresentar falhas relacionadas ao Git.

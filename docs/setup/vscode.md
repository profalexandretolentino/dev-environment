# Visual Studio Code Setup

> Standard Visual Studio Code configuration for a Windows host with Ubuntu WSL as the primary development environment.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines the standard Visual Studio Code configuration used in this development environment.

The goal is to provide:

- consistent editor behavior;
- integration with Ubuntu WSL;
- reproducible extensions and settings;
- secure handling of local files and credentials;
- predictable formatting and line endings;
- compatibility with Git, GitHub CLI, Node.js and Python.

Visual Studio Code runs on Windows, while projects are opened and executed through Ubuntu WSL.

---

### Architecture

The standard editor architecture is:

```text
Windows
└── Visual Studio Code
      │
      └── Remote - WSL
            │
            ▼
Ubuntu WSL
├── Git
├── GitHub CLI
├── Node.js
├── npm
├── pnpm
├── Python
├── pip
├── uv
├── Bash
└── VS Code Server
```

The graphical application runs on Windows.

The development tools, terminals, extensions and project processes run inside Ubuntu WSL.

Docker is not required locally because container services are hosted in the Homelab.

---

### Installation

Install Visual Studio Code on Windows.

After installation, validate from PowerShell or Git Bash:

```bash
code --version
```

Inside Ubuntu WSL, validate:

```bash
code --version
```

The command should open the Windows application connected to WSL.

If `code` is not available inside WSL:

1. open Visual Studio Code on Windows;
2. install the Remote Development extension pack or Remote - WSL extension;
3. restart WSL;
4. test the command again.

---

### Primary workflow

Open the WSL terminal:

```bash
wsl
```

Navigate to the workspace:

```bash
cd /mnt/c/Users/<username>/Documents/workspace/projects
```

Enter a project:

```bash
cd <repository>
```

Open Visual Studio Code:

```bash
code .
```

The lower-left corner should indicate a WSL connection.

Expected example:

```text
WSL: Ubuntu
```

Do not open the same repository simultaneously in:

- normal Windows mode;
- WSL mode;
- Git Bash with competing file operations.

Use one environment per development task.

---

### VS Code Server

When a project is opened through WSL, Visual Studio Code installs and uses VS Code Server inside the Linux environment.

The server enables:

- Linux terminals;
- Linux extensions;
- language servers;
- debugging;
- Git integration;
- WSL file access;
- project-local tool execution.

Validate the server directory:

```bash
ls -la ~/.vscode-server
```

The exact internal version directories may change after Visual Studio Code updates.

These internal directories should not be manually versioned or copied between machines.

---

### Extension strategy

Visual Studio Code extensions may be installed in two locations:

```text
Windows
└── User Interface extensions

Ubuntu WSL
└── Development extensions
```

Extensions that interact with project tools should normally be installed in WSL.

Examples:

- JavaScript and TypeScript tools;
- Python;
- linters;
- formatters;
- Git tools;
- shell tools;
- language servers.

Extensions related only to the user interface may remain installed locally on Windows.

---

### Recommended extensions

#### Core

```text
ms-vscode-remote.remote-wsl
eamodio.gitlens
editorconfig.editorconfig
```

#### JavaScript and Node.js

```text
dbaeumer.vscode-eslint
esbenp.prettier-vscode
```

#### Python

```text
ms-python.python
ms-python.vscode-pylance
ms-python.debugpy
```

#### Shell and configuration

```text
timonwong.shellcheck
redhat.vscode-yaml
yzhang.markdown-all-in-one
```

Install an extension through the command line:

```bash
code --install-extension <extension-id>
```

Example:

```bash
code --install-extension ms-vscode-remote.remote-wsl
```

List installed extensions:

```bash
code --list-extensions
```

Avoid installing many overlapping extensions that provide the same functionality.

---

### Extension portability

Export the extension list:

```bash
code --list-extensions > extensions.txt
```

Install extensions from a list:

```bash
cat extensions.txt | xargs -L 1 code --install-extension
```

For public repositories, prefer a curated recommendation file instead of exporting every personal extension.

Recommended repository file:

```text
.vscode/extensions.json
```

Example:

```json
{
  "recommendations": [
    "editorconfig.editorconfig",
    "dbaeumer.vscode-eslint",
    "esbenp.prettier-vscode",
    "ms-python.python",
    "ms-python.vscode-pylance",
    "timonwong.shellcheck",
    "redhat.vscode-yaml"
  ]
}
```

Only recommend extensions that are directly useful to the project.

---

### User settings and workspace settings

Visual Studio Code supports:

```text
User settings
Workspace settings
Remote WSL settings
```

Use user settings for personal preferences:

- theme;
- font size;
- interface layout;
- accessibility;
- personal keyboard shortcuts.

Use workspace settings for project standards:

- formatter;
- linting;
- file exclusions;
- language-specific formatting;
- test configuration;
- interpreter selection when portable.

Use remote settings for behavior specific to WSL.

Avoid committing personal preferences that do not affect project reproducibility.

---

### Recommended base settings

Example user or remote settings:

```json
{
  "files.eol": "\n",
  "files.insertFinalNewline": true,
  "files.trimTrailingWhitespace": true,
  "editor.formatOnSave": true,
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": "explicit"
  },
  "terminal.integrated.defaultProfile.linux": "bash",
  "git.autofetch": true,
  "git.confirmSync": true,
  "security.workspace.trust.enabled": true
}
```

These settings:

- preserve `LF`;
- add a final newline;
- remove trailing whitespace;
- format files consistently;
- use Bash inside WSL;
- retain repository safety prompts.

Workspace settings should be reviewed before being committed.

---

### Line endings

The standard line-ending strategy is:

```text
Linux-oriented files: LF
Windows command files: CRLF
```

Visual Studio Code should use:

```json
{
  "files.eol": "\n"
}
```

The repository should also contain a `.gitattributes` file.

Git line-ending configuration is documented in:

```text
docs/setup/git.md
```

If the status bar shows `CRLF` for a Bash script:

1. click `CRLF`;
2. choose `LF`;
3. save the file;
4. review the Git diff.

---

### EditorConfig

Projects may include:

```text
.editorconfig
```

Example:

```ini
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true
indent_style = space
indent_size = 2

[*.py]
indent_size = 4

[*.{bat,cmd,ps1}]
end_of_line = crlf
```

EditorConfig helps maintain formatting consistency across editors.

It complements, but does not replace:

- `.gitattributes`;
- formatter configuration;
- lint rules;
- project conventions.

---

### Integrated terminal

Inside a WSL window, the default terminal should be Bash.

Validate:

```bash
echo $SHELL
which bash
uname -a
```

Expected environment:

```text
Ubuntu WSL
```

The integrated terminal should resolve tools from Linux:

```bash
which git
which node
which python3
which gh
```

Expected examples:

```text
/usr/bin/git
/home/<username>/.nvm/versions/node/...
/usr/bin/python3
/usr/bin/gh
```

Do not rely on Windows executables when the project is running in WSL.

---

### Git integration

Visual Studio Code uses the Git installation available in the active environment.

Inside WSL:

```bash
which git
git --version
```

The Source Control panel should show the same repository status as:

```bash
git status
```

Before committing through the interface:

- review changed files;
- review staged files;
- inspect the diff;
- confirm no secrets are present;
- use the repository commit convention.

Git configuration is documented in:

```text
docs/setup/git.md
```

---

### GitHub integration

GitHub authentication should use:

- SSH for Git operations;
- GitHub CLI for repository and pull request operations;
- browser authentication when necessary.

Validate:

```bash
gh auth status
ssh -T git@github.com
```

GitHub configuration is documented in:

```text
docs/setup/github.md
```

Avoid storing GitHub tokens directly in VS Code settings.

---

### Node.js projects

Validate Node.js inside the integrated WSL terminal:

```bash
node --version
npm --version
pnpm --version
```

Visual Studio Code should use the Node.js installation inside WSL.

Recommended project files may include:

```text
package.json
package-lock.json
pnpm-lock.yaml
.eslintrc
eslint.config.js
.prettierrc
```

Do not mix package managers in the same project unless intentionally documented.

Use the lock file that matches the selected package manager.

---

### Python projects

Validate Python inside WSL:

```bash
python3 --version
pip --version
uv --version
```

Create a virtual environment:

```bash
python3 -m venv .venv
```

Activate:

```bash
source .venv/bin/activate
```

Or use `uv` when defined by the project.

Visual Studio Code should detect the environment.

Select it manually when necessary:

```text
Python: Select Interpreter
```

Prefer project-local virtual environments:

```text
.venv/
```

Do not commit the virtual environment.

---

### Debugging

Visual Studio Code may use:

```text
.vscode/launch.json
```

Use it for:

- Node.js debugging;
- Python debugging;
- application arguments;
- environment configuration;
- test debugging.

Do not store secrets directly in `launch.json`.

Use:

- environment variables;
- ignored local files;
- secret managers;
- safe placeholder values.

Commit `launch.json` only when it is portable and useful to other contributors.

---

### Tasks

Visual Studio Code tasks are stored in:

```text
.vscode/tasks.json
```

Tasks may automate:

- tests;
- linting;
- formatting;
- build commands;
- validation scripts;
- application startup.

Example:

```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Validate environment",
      "type": "shell",
      "command": "./scripts/dev-check.sh",
      "problemMatcher": []
    }
  ]
}
```

Tasks should call project commands rather than duplicate complex logic.

---

### Workspace Trust

Workspace Trust should remain enabled.

It protects against repositories containing:

- automatic tasks;
- malicious extensions;
- debug configurations;
- shell commands;
- executable scripts.

Before trusting a repository:

- review its source;
- inspect `.vscode/`;
- inspect scripts;
- inspect package configuration;
- inspect GitHub Actions;
- confirm the repository origin.

Do not automatically trust unknown repositories.

---

### Security rules

Never store secrets in:

```text
.vscode/settings.json
.vscode/launch.json
.vscode/tasks.json
.code-workspace
```

Avoid committing:

- passwords;
- access tokens;
- API keys;
- SSH private keys;
- private hostnames;
- IP addresses;
- internal URLs;
- credentials in terminal profiles.

Use placeholders:

```text
<username>
<hostname>
<private-ip>
<repository>
<token>
```

Public documentation should explain configuration without exposing private infrastructure.

---

### `.vscode` repository policy

Recommended files that may be committed:

```text
.vscode/
├── extensions.json
├── settings.json
├── tasks.json
└── launch.json
```

Commit only files that are:

- project-specific;
- portable;
- reviewed;
- free from secrets;
- useful to contributors.

Personal workspace state should not be committed.

A `.gitignore` may exclude personal settings when necessary:

```gitignore
.vscode/*
!.vscode/extensions.json
!.vscode/settings.json
!.vscode/tasks.json
!.vscode/launch.json
```

Adjust the policy according to each repository.

---

### Sync Settings

Visual Studio Code Settings Sync may synchronize:

- settings;
- extensions;
- keybindings;
- snippets;
- UI state.

It is convenient for personal use but should not replace repository documentation.

A reproducible project should still define:

- extension recommendations;
- workspace settings;
- setup documentation;
- validation scripts.

Do not assume every contributor uses the same Microsoft or GitHub account.

---

### Updating Visual Studio Code

Visual Studio Code and its extensions change frequently.

The documentation should not depend on exact editor version numbers unless required.

After updates:

```bash
code --version
code --list-extensions
./scripts/dev-check.sh
```

If an update introduces a problem:

- verify WSL connectivity;
- restart Visual Studio Code;
- restart WSL;
- review extension compatibility;
- inspect logs;
- temporarily disable recently updated extensions.

---

### Performance guidelines

To reduce unnecessary resource usage:

- avoid duplicate extensions;
- disable unused workspace extensions;
- exclude large generated directories;
- avoid opening the entire workspace root unnecessarily;
- keep `node_modules`, build folders and virtual environments out of search.

Example:

```json
{
  "files.watcherExclude": {
    "**/node_modules/**": true,
    "**/.git/**": true,
    "**/.venv/**": true,
    "**/dist/**": true,
    "**/build/**": true
  },
  "search.exclude": {
    "**/node_modules": true,
    "**/.venv": true,
    "**/dist": true,
    "**/build": true
  }
}
```

Apply only exclusions appropriate to the project.

---

### Troubleshooting

#### VS Code opens in Windows mode

Close the window.

Open the WSL terminal and run:

```bash
code .
```

Confirm the lower-left corner shows:

```text
WSL: Ubuntu
```

#### `code` command not found

Check whether Remote - WSL is installed.

Restart WSL:

```powershell
wsl --shutdown
```

Open Ubuntu again and test:

```bash
code --version
```

#### Extension is installed but unavailable

The extension may be installed only on Windows.

Open the Extensions panel and install it in:

```text
WSL: Ubuntu
```

#### Terminal uses the wrong tools

Check:

```bash
which git
which node
which python3
which gh
```

If a Windows path appears, reopen the project through WSL.

#### Git changes do not match the terminal

Confirm that both the interface and terminal are using the same repository and environment:

```bash
pwd
git status
which git
```

#### Bash script fails with `bad interpreter`

Check line endings:

```bash
file scripts/<script>.sh
```

Convert to `LF` and validate `.gitattributes`.

#### VS Code Server fails

Restart WSL:

```powershell
wsl --shutdown
```

Open Ubuntu and run:

```bash
code .
```

If necessary, review:

```bash
ls -la ~/.vscode-server
```

Avoid deleting server directories unless normal restart procedures fail.

---

### Validation commands

Run inside the WSL-integrated terminal:

```bash
code --version
which git
which node
which npm
which python3
which gh
git status
gh auth status
```

Validate the environment:

```bash
./scripts/dev-check.sh
```

Expected VS Code-related checks:

```text
Visual Studio Code available
VS Code Server detected
Ubuntu WSL detected
Git available
GitHub CLI available
Node.js available
Python available
```

---

### Completion checklist

Visual Studio Code is correctly configured when:

- the application is installed on Windows;
- `code` is available inside WSL;
- projects open through `code .`;
- the lower-left corner identifies Ubuntu WSL;
- VS Code Server is detected;
- development extensions run inside WSL;
- the integrated terminal uses Bash;
- Git resolves to the WSL installation;
- Node.js and Python resolve inside WSL;
- files use the intended line endings;
- workspace settings contain no secrets;
- extension recommendations are curated;
- Workspace Trust remains enabled;
- `dev-check.sh` reports no VS Code-related failures.

---

## Português

### Objetivo

Este documento define a configuração padrão do Visual Studio Code utilizada neste ambiente de desenvolvimento.

O objetivo é fornecer:

- comportamento consistente do editor;
- integração com Ubuntu WSL;
- extensões e configurações reproduzíveis;
- tratamento seguro de arquivos e credenciais;
- formatação e finais de linha previsíveis;
- compatibilidade com Git, GitHub CLI, Node.js e Python.

O Visual Studio Code é executado no Windows, enquanto os projetos são abertos e executados pelo Ubuntu WSL.

---

### Arquitetura

A arquitetura padrão do editor é:

```text
Windows
└── Visual Studio Code
      │
      └── Remote - WSL
            │
            ▼
Ubuntu WSL
├── Git
├── GitHub CLI
├── Node.js
├── npm
├── pnpm
├── Python
├── pip
├── uv
├── Bash
└── VS Code Server
```

A aplicação gráfica é executada no Windows.

As ferramentas de desenvolvimento, terminais, extensões e processos do projeto são executados dentro do Ubuntu WSL.

O Docker não é necessário localmente porque os serviços de containers permanecem no Homelab.

---

### Instalação

Instale o Visual Studio Code no Windows.

Depois, valide no PowerShell ou Git Bash:

```bash
code --version
```

Dentro do Ubuntu WSL:

```bash
code --version
```

O comando deve abrir a aplicação do Windows conectada ao WSL.

Caso `code` não esteja disponível no WSL:

1. abra o Visual Studio Code no Windows;
2. instale Remote Development ou Remote - WSL;
3. reinicie o WSL;
4. teste novamente.

---

### Fluxo principal

Abra o terminal WSL:

```bash
wsl
```

Acesse o workspace:

```bash
cd /mnt/c/Users/<usuario>/Documents/workspace/projects
```

Entre no projeto:

```bash
cd <repositorio>
```

Abra o Visual Studio Code:

```bash
code .
```

O canto inferior esquerdo deve indicar a conexão WSL.

Exemplo esperado:

```text
WSL: Ubuntu
```

Não abra o mesmo repositório simultaneamente em:

- modo normal do Windows;
- modo WSL;
- Git Bash realizando operações concorrentes.

Utilize um ambiente por tarefa.

---

### VS Code Server

Quando um projeto é aberto pelo WSL, o Visual Studio Code utiliza o VS Code Server dentro do Linux.

Ele permite:

- terminais Linux;
- extensões Linux;
- servidores de linguagem;
- depuração;
- integração com Git;
- acesso aos arquivos pelo WSL;
- execução das ferramentas do projeto.

Valide:

```bash
ls -la ~/.vscode-server
```

Os diretórios internos podem mudar após atualizações.

Eles não devem ser versionados nem copiados manualmente entre máquinas.

---

### Estratégia de extensões

As extensões podem ser instaladas em dois ambientes:

```text
Windows
└── Extensões de interface

Ubuntu WSL
└── Extensões de desenvolvimento
```

Extensões que interagem com ferramentas do projeto devem normalmente ser instaladas no WSL.

Exemplos:

- ferramentas JavaScript e TypeScript;
- Python;
- linters;
- formatadores;
- ferramentas Git;
- ferramentas de shell;
- servidores de linguagem.

Extensões apenas de interface podem permanecer no Windows.

---

### Extensões recomendadas

#### Base

```text
ms-vscode-remote.remote-wsl
eamodio.gitlens
editorconfig.editorconfig
```

#### JavaScript e Node.js

```text
dbaeumer.vscode-eslint
esbenp.prettier-vscode
```

#### Python

```text
ms-python.python
ms-python.vscode-pylance
ms-python.debugpy
```

#### Shell e configuração

```text
timonwong.shellcheck
redhat.vscode-yaml
yzhang.markdown-all-in-one
```

Instale uma extensão:

```bash
code --install-extension <id-da-extensao>
```

Liste as extensões:

```bash
code --list-extensions
```

Evite extensões sobrepostas que realizem a mesma função.

---

### Portabilidade das extensões

Exporte a lista:

```bash
code --list-extensions > extensions.txt
```

Instale a partir da lista:

```bash
cat extensions.txt | xargs -L 1 code --install-extension
```

Para repositórios públicos, prefira uma lista selecionada em:

```text
.vscode/extensions.json
```

Exemplo:

```json
{
  "recommendations": [
    "editorconfig.editorconfig",
    "dbaeumer.vscode-eslint",
    "esbenp.prettier-vscode",
    "ms-python.python",
    "ms-python.vscode-pylance",
    "timonwong.shellcheck",
    "redhat.vscode-yaml"
  ]
}
```

Recomende apenas extensões realmente úteis ao projeto.

---

### Configurações de usuário e workspace

O Visual Studio Code possui:

```text
Configurações do usuário
Configurações do workspace
Configurações remotas do WSL
```

Use configurações do usuário para preferências pessoais:

- tema;
- tamanho de fonte;
- layout;
- acessibilidade;
- atalhos pessoais.

Use configurações do workspace para padrões do projeto:

- formatador;
- lint;
- exclusões;
- configuração por linguagem;
- testes;
- seleção portátil de interpretador.

Use configurações remotas para comportamentos específicos do WSL.

Não versione preferências pessoais que não contribuam para a reprodução do projeto.

---

### Configuração-base recomendada

Exemplo:

```json
{
  "files.eol": "\n",
  "files.insertFinalNewline": true,
  "files.trimTrailingWhitespace": true,
  "editor.formatOnSave": true,
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": "explicit"
  },
  "terminal.integrated.defaultProfile.linux": "bash",
  "git.autofetch": true,
  "git.confirmSync": true,
  "security.workspace.trust.enabled": true
}
```

Essas configurações:

- preservam `LF`;
- adicionam linha final;
- removem espaços finais;
- formatam arquivos;
- utilizam Bash no WSL;
- mantêm confirmações de segurança.

Configurações do workspace devem ser revisadas antes do commit.

---

### Finais de linha

A estratégia padrão é:

```text
Arquivos Linux: LF
Scripts Windows: CRLF
```

O Visual Studio Code deve utilizar:

```json
{
  "files.eol": "\n"
}
```

O repositório também deve possuir `.gitattributes`.

A configuração do Git está documentada em:

```text
docs/setup/git.md
```

Caso a barra de status mostre `CRLF` em um script Bash:

1. clique em `CRLF`;
2. selecione `LF`;
3. salve;
4. revise o diff.

---

### EditorConfig

Projetos podem possuir:

```text
.editorconfig
```

Exemplo:

```ini
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true
indent_style = space
indent_size = 2

[*.py]
indent_size = 4

[*.{bat,cmd,ps1}]
end_of_line = crlf
```

O EditorConfig ajuda a manter consistência entre diferentes editores.

Ele complementa:

- `.gitattributes`;
- configurações do formatador;
- regras de lint;
- convenções do projeto.

---

### Terminal integrado

Dentro de uma janela WSL, o terminal padrão deve ser Bash.

Valide:

```bash
echo $SHELL
which bash
uname -a
```

Verifique as ferramentas:

```bash
which git
which node
which python3
which gh
```

As ferramentas devem ser resolvidas dentro do Linux.

Evite executáveis do Windows quando o projeto estiver sendo executado no WSL.

---

### Integração com Git

O Visual Studio Code utiliza o Git disponível no ambiente ativo.

Dentro do WSL:

```bash
which git
git --version
```

O painel Source Control deve mostrar o mesmo estado que:

```bash
git status
```

Antes de realizar commits pela interface:

- revise os arquivos;
- revise o staging;
- inspecione o diff;
- confirme a ausência de segredos;
- utilize a convenção de commits.

A configuração está em:

```text
docs/setup/git.md
```

---

### Integração com GitHub

A autenticação deve utilizar:

- SSH para operações Git;
- GitHub CLI para repositórios e pull requests;
- navegador quando necessário.

Valide:

```bash
gh auth status
ssh -T git@github.com
```

A configuração está em:

```text
docs/setup/github.md
```

Não armazene tokens diretamente nas configurações do Visual Studio Code.

---

### Projetos Node.js

Valide no terminal WSL:

```bash
node --version
npm --version
pnpm --version
```

O Visual Studio Code deve utilizar a instalação Node.js do WSL.

Não misture gerenciadores de pacotes sem uma decisão explícita do projeto.

Utilize o lock file correspondente ao gerenciador adotado.

---

### Projetos Python

Valide:

```bash
python3 --version
pip --version
uv --version
```

Crie um ambiente virtual:

```bash
python3 -m venv .venv
```

Ative:

```bash
source .venv/bin/activate
```

Ou utilize `uv` quando definido pelo projeto.

Selecione o interpretador quando necessário:

```text
Python: Select Interpreter
```

Prefira ambientes locais:

```text
.venv/
```

Não versione o ambiente virtual.

---

### Depuração

Configurações de depuração podem ficar em:

```text
.vscode/launch.json
```

Utilize para:

- Node.js;
- Python;
- argumentos;
- variáveis de ambiente;
- testes.

Não armazene segredos diretamente no arquivo.

Use:

- variáveis de ambiente;
- arquivos locais ignorados;
- cofres de segredos;
- placeholders.

Versione somente configurações portáteis e úteis.

---

### Tarefas

Tarefas ficam em:

```text
.vscode/tasks.json
```

Elas podem automatizar:

- testes;
- lint;
- formatação;
- build;
- scripts de validação;
- inicialização de aplicações.

Exemplo:

```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Validate environment",
      "type": "shell",
      "command": "./scripts/dev-check.sh",
      "problemMatcher": []
    }
  ]
}
```

As tarefas devem chamar comandos do projeto, evitando duplicar lógica complexa.

---

### Workspace Trust

O Workspace Trust deve permanecer habilitado.

Ele protege contra repositórios com:

- tarefas automáticas;
- extensões maliciosas;
- configurações de debug;
- comandos shell;
- scripts executáveis.

Antes de confiar em um repositório:

- revise o código;
- inspecione `.vscode/`;
- inspecione scripts;
- inspecione arquivos de pacote;
- inspecione workflows;
- confirme a origem.

Não confie automaticamente em repositórios desconhecidos.

---

### Regras de segurança

Nunca armazene segredos em:

```text
.vscode/settings.json
.vscode/launch.json
.vscode/tasks.json
.code-workspace
```

Evite versionar:

- senhas;
- tokens;
- chaves de API;
- chaves SSH privadas;
- hostnames privados;
- endereços IP;
- URLs internas;
- credenciais em perfis de terminal.

Use placeholders:

```text
<usuario>
<hostname>
<ip-privado>
<repositorio>
<token>
```

A documentação pública deve ensinar a configuração sem expor a infraestrutura.

---

### Política para `.vscode`

Arquivos que podem ser versionados:

```text
.vscode/
├── extensions.json
├── settings.json
├── tasks.json
└── launch.json
```

Versione somente arquivos:

- específicos do projeto;
- portáteis;
- revisados;
- sem segredos;
- úteis para colaboradores.

Estados pessoais do workspace não devem ser versionados.

---

### Settings Sync

O Settings Sync pode sincronizar:

- configurações;
- extensões;
- atalhos;
- snippets;
- estado da interface.

Ele é útil para uso pessoal, mas não substitui a documentação do projeto.

Um projeto reproduzível ainda deve definir:

- extensões recomendadas;
- configurações de workspace;
- documentação;
- scripts de validação.

---

### Atualizações

As versões do Visual Studio Code e das extensões mudam com frequência.

A documentação não deve depender de versões exatas, salvo quando necessário.

Após atualizações:

```bash
code --version
code --list-extensions
./scripts/dev-check.sh
```

Caso surja algum problema:

- verifique a conexão WSL;
- reinicie o Visual Studio Code;
- reinicie o WSL;
- revise extensões;
- consulte logs;
- desabilite temporariamente extensões atualizadas.

---

### Desempenho

Para reduzir consumo desnecessário:

- evite extensões duplicadas;
- desabilite extensões não utilizadas;
- exclua diretórios gerados;
- evite abrir workspaces excessivamente amplos;
- exclua dependências e ambientes virtuais da busca.

Exemplo:

```json
{
  "files.watcherExclude": {
    "**/node_modules/**": true,
    "**/.git/**": true,
    "**/.venv/**": true,
    "**/dist/**": true,
    "**/build/**": true
  },
  "search.exclude": {
    "**/node_modules": true,
    "**/.venv": true,
    "**/dist": true,
    "**/build": true
  }
}
```

Utilize apenas exclusões adequadas ao projeto.

---

### Solução de problemas

#### Visual Studio Code abriu no modo Windows

Feche a janela.

No terminal WSL:

```bash
code .
```

Confirme:

```text
WSL: Ubuntu
```

#### Comando `code` não encontrado

Verifique Remote - WSL.

Reinicie:

```powershell
wsl --shutdown
```

Abra o Ubuntu e teste novamente.

#### Extensão indisponível

Ela pode estar instalada apenas no Windows.

Instale também em:

```text
WSL: Ubuntu
```

#### Terminal utiliza ferramentas incorretas

Valide:

```bash
which git
which node
which python3
which gh
```

Reabra o projeto pelo WSL quando necessário.

#### Git apresenta estado diferente

Confirme:

```bash
pwd
git status
which git
```

A interface e o terminal devem usar o mesmo repositório e ambiente.

#### Script Bash apresenta `bad interpreter`

Verifique:

```bash
file scripts/<script>.sh
```

Converta para `LF` e valide `.gitattributes`.

#### VS Code Server falha

Reinicie o WSL:

```powershell
wsl --shutdown
```

Abra o Ubuntu e execute:

```bash
code .
```

Evite excluir diretórios do servidor antes de tentar os procedimentos normais.

---

### Comandos de validação

Execute no terminal integrado ao WSL:

```bash
code --version
which git
which node
which npm
which python3
which gh
git status
gh auth status
```

Execute também:

```bash
./scripts/dev-check.sh
```

Verificações esperadas:

```text
Visual Studio Code disponível
VS Code Server detectado
Ubuntu WSL detectado
Git disponível
GitHub CLI disponível
Node.js disponível
Python disponível
```

---

### Checklist de conclusão

O Visual Studio Code estará corretamente configurado quando:

- estiver instalado no Windows;
- `code` funcionar dentro do WSL;
- os projetos forem abertos com `code .`;
- o canto inferior esquerdo indicar Ubuntu WSL;
- o VS Code Server estiver disponível;
- extensões de desenvolvimento forem executadas no WSL;
- o terminal integrado utilizar Bash;
- o Git for resolvido pelo WSL;
- Node.js e Python forem resolvidos pelo WSL;
- os arquivos utilizarem os finais de linha corretos;
- configurações do workspace não contiverem segredos;
- recomendações de extensões forem selecionadas;
- Workspace Trust estiver habilitado;
- `dev-check.sh` não apresentar falhas relacionadas ao editor.

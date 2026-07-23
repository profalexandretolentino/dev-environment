# GitHub Setup

> Standard GitHub configuration and collaboration workflow for public and private repositories.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines the standard GitHub configuration and workflow used in this development environment.

The goal is to provide:

- secure GitHub authentication;
- consistent repository creation;
- clear branch and pull request workflows;
- reusable issue and release practices;
- safe separation between public and private information;
- compatibility with Ubuntu WSL and GitHub CLI.

GitHub is used as the central platform for:

- source-code hosting;
- version control collaboration;
- documentation publishing;
- issue tracking;
- pull requests;
- releases;
- project history;
- portfolio presentation.

Git configuration, line endings and local commit conventions are documented separately in:

```text
docs/setup/git.md
```

---

### Platform strategy

The standard development flow is:

```text
Ubuntu WSL
    │
    ├── Git
    ├── SSH
    └── GitHub CLI
          │
          ▼
GitHub
    │
    ├── repositories
    ├── branches
    ├── pull requests
    ├── issues
    ├── releases
    └── documentation
```

Ubuntu WSL is the primary environment for GitHub operations.

The recommended tools are:

- Git;
- OpenSSH;
- GitHub CLI;
- Visual Studio Code;
- web browser for repository administration.

---

### GitHub account

A GitHub account should use:

- a professional username;
- a recognizable profile name;
- a professional profile image;
- a concise biography;
- verified email addresses;
- two-factor authentication;
- secure recovery methods.

Recommended profile information:

```text
Name
Professional role
Main technologies
Current focus
Portfolio repositories
Professional contact
```

Avoid publishing unnecessary personal information such as:

- residential address;
- personal phone number;
- private infrastructure details;
- internal company information;
- private email addresses not intended for public use.

---

### Email privacy

GitHub may expose the email address used in commits.

To reduce unnecessary exposure, GitHub provides a private no-reply email.

Example format:

```text
<account-id>+<username>@users.noreply.github.com
```

The exact value can be found in GitHub account settings.

A user may configure Git with:

```bash
git config --global user.email "<github-noreply-email>"
```

This is optional.

A professional public email may also be used when publishing it is intentional.

Before changing the Git email, remember:

- previous commits keep their original authorship metadata;
- contribution recognition depends on verified GitHub emails;
- local repository configuration may override the global value.

Validate:

```bash
git config --global user.email
git config user.email
```

---

### Account security

GitHub account security should include:

- two-factor authentication;
- passkeys or security keys when available;
- recovery codes stored safely;
- active session review;
- connected application review;
- SSH key review;
- personal access token review;
- periodic removal of unused credentials.

Never store recovery codes inside a public repository.

Do not store tokens in:

- source code;
- Markdown documents;
- shell history;
- committed `.env` files;
- screenshots;
- issue descriptions;
- pull request comments.

---

### SSH authentication

SSH is the preferred authentication protocol.

Validate GitHub authentication:

```bash
ssh -T git@github.com
```

Expected behavior:

- GitHub confirms the authenticated account;
- GitHub explains that shell access is not provided.

GitHub SSH keys are managed in account settings.

Only public SSH keys should be added.

Never upload or publish:

```text
~/.ssh/id_ed25519
```

The public key is normally:

```text
~/.ssh/id_ed25519.pub
```

SSH setup details are documented in:

```text
docs/setup/git.md
```

---

### GitHub CLI authentication

GitHub CLI is installed inside Ubuntu WSL.

Validate:

```bash
gh --version
gh auth status
```

Authenticate when necessary:

```bash
gh auth login
```

Recommended choices:

```text
GitHub.com
SSH
Authenticate with browser
```

After authentication, confirm:

```bash
gh auth status
```

The output should identify the correct GitHub account and the SSH protocol.

---

### Useful GitHub CLI commands

View the current repository:

```bash
gh repo view
```

Open the repository in a browser:

```bash
gh repo view --web
```

List repositories:

```bash
gh repo list
```

Create a repository:

```bash
gh repo create
```

List issues:

```bash
gh issue list
```

Create an issue:

```bash
gh issue create
```

List pull requests:

```bash
gh pr list
```

Create a pull request:

```bash
gh pr create
```

View the current pull request:

```bash
gh pr view
```

Open the pull request in a browser:

```bash
gh pr view --web
```

Check authentication:

```bash
gh auth status
```

---

### Creating repositories

Repositories may be:

```text
public
private
internal
```

For personal accounts, the most common choices are public and private.

Create a public repository:

```bash
gh repo create <repository-name> --public
```

Create a private repository:

```bash
gh repo create <repository-name> --private
```

Create and clone:

```bash
gh repo create <repository-name> --public --clone
```

Create a remote repository from the current directory:

```bash
gh repo create <repository-name> --public --source=. --remote=origin --push
```

Before creating a public repository, review all content for:

- secrets;
- personal data;
- hostnames;
- internal domains;
- IP addresses;
- credentials;
- private architecture details;
- organization-confidential information.

---

### Public and private repository strategy

The standard strategy is:

```text
Public repository
├── reusable documentation
├── generic architecture
├── sanitized examples
├── public scripts
├── templates
└── portfolio content
```

```text
Private repository
├── real machine inventory
├── hostnames
├── private network information
├── infrastructure details
├── operational procedures
└── private configuration
```

Secrets should not be stored in either repository.

Secrets belong in secure credential stores or ignored local files.

A public repository should describe the method without exposing the real implementation.

---

### Repository naming

Repository names should be:

- lowercase;
- concise;
- descriptive;
- separated with hyphens;
- stable over time.

Recommended examples:

```text
dev-environment
school-management-system
project-kaizen
sineflix
private-connections
```

Avoid:

```text
final-project
new-project
test123
project-final-final
my-code
```

A good repository name should communicate its purpose without opening the README.

---

### Repository description

Every public repository should have a concise description.

Example:

```text
Reproducible Windows and Ubuntu WSL development environment with setup guides, validation scripts and automation.
```

The description should explain:

- what the repository contains;
- who it is useful for;
- its main technical focus.

Avoid descriptions that are vague or promotional without technical meaning.

---

### Recommended repository metadata

A public repository should define:

- description;
- topics;
- website when applicable;
- license;
- README;
- default branch;
- visibility;
- issue settings;
- release strategy.

Example topics:

```text
developer-environment
wsl
ubuntu
git
github
devops
automation
developer-experience
```

Topics should be relevant and limited.

---

### README strategy

The root `README.md` should provide:

- project purpose;
- architecture summary;
- key features;
- prerequisites;
- quick start;
- repository structure;
- documentation links;
- current status;
- roadmap;
- license;
- contribution guidance when applicable.

Detailed instructions should remain in dedicated documents.

The README should guide navigation rather than duplicate all documentation.

---

### Default branch

The standard default branch is:

```text
main
```

The `main` branch should represent the stable repository state.

Normal development should occur in temporary branches such as:

```text
feature/
fix/
docs/
refactor/
test/
chore/
```

Branch conventions are documented in:

```text
docs/setup/git.md
```

---

### Branch protection

Important repositories should protect the `main` branch.

Recommended protection rules:

- require a pull request before merging;
- prevent force pushes;
- prevent branch deletion;
- require status checks when CI exists;
- require conversation resolution;
- require review when multiple contributors exist.

For a personal repository, review requirements may remain optional during early development.

The minimum useful protection is:

```text
No force push to main
No direct destructive changes
Use branches for planned work
```

---

### Pull request workflow

The standard flow is:

```text
main
  │
  └── create branch
          │
          └── make changes
                  │
                  └── commit
                          │
                          └── push
                                  │
                                  └── pull request
                                          │
                                          └── review
                                                  │
                                                  └── merge
```

Create a branch:

```bash
git switch -c docs/workstation-setup
```

Push:

```bash
git push -u origin docs/workstation-setup
```

Create a pull request:

```bash
gh pr create
```

A pull request should explain:

- what changed;
- why it changed;
- how it was validated;
- known limitations;
- related issues.

---

### Pull request title

Use a concise title aligned with the commit convention.

Examples:

```text
docs: add workstation setup documentation
feat: add development environment validation
fix: preserve Linux line endings
chore: add public documentation policy
```

Avoid:

```text
updates
changes
finished
new files
sprint work
```

---

### Pull request description

Recommended structure:

```markdown
## Summary

Describe the change.

## Changes

- List the main changes.
- Keep the list focused.

## Validation

Describe the commands or tests executed.

## Notes

Add relevant decisions or limitations.
```

Example:

```markdown
## Summary

Adds the standard Windows and Ubuntu WSL workstation documentation.

## Changes

- Documents the Windows host role.
- Defines Ubuntu WSL as the primary development environment.
- Adds environment validation scripts.
- Records Docker as a Homelab responsibility.

## Validation

- Ran `./scripts/dev-check.sh`.
- Ran `git diff --check`.
- Confirmed zero environment failures.

## Notes

Docker and Tailscale warnings are intentional.
```

---

### Reviewing pull requests

Before merging, review:

```bash
git status
git diff main...HEAD
git log --oneline main..HEAD
```

Using GitHub CLI:

```bash
gh pr view
gh pr diff
gh pr checks
```

Review criteria:

- no secrets;
- no private infrastructure values;
- documentation is accurate;
- commands are reproducible;
- scripts are executable;
- file names follow standards;
- changes match the pull request scope;
- validation was completed.

---

### Merge strategy

Common merge methods:

```text
Merge commit
Squash and merge
Rebase and merge
```

Recommended default for small personal repositories:

```text
Squash and merge
```

Advantages:

- one clean commit per pull request;
- concise `main` history;
- easy rollback;
- simpler release notes.

Use merge commits when preserving branch history is important.

Use rebase merge when commits are already clean and atomic.

Whichever strategy is chosen, use it consistently.

---

### Deleting merged branches

After merging, delete temporary branches unless they are still needed.

Delete remotely through GitHub or:

```bash
git push origin --delete <branch-name>
```

Delete locally:

```bash
git branch -d <branch-name>
```

Then update `main`:

```bash
git switch main
git pull --ff-only
```

---

### Issues

Issues may be used for:

- bugs;
- improvements;
- technical debt;
- documentation work;
- future tasks;
- architectural decisions requiring discussion.

A good issue contains:

```text
Context
Problem
Expected result
Acceptance criteria
Relevant references
```

Example title:

```text
docs: document public repository sanitization
```

Avoid using issues only as vague reminders.

---

### Issue labels

Recommended labels:

```text
bug
documentation
enhancement
security
automation
maintenance
question
blocked
priority-high
priority-medium
priority-low
```

Use only labels that improve filtering and prioritization.

Avoid creating many overlapping labels.

---

### Milestones

Milestones may represent:

- releases;
- sprints;
- project phases;
- documentation cycles.

Examples:

```text
Sprint 2 - Workstation Setup
v1.0.0
Initial Environment Baseline
Bootstrap Automation
```

A milestone should group related issues and pull requests.

---

### Releases

GitHub releases should represent meaningful stable states.

A release may include:

- version tag;
- title;
- release notes;
- important changes;
- installation instructions;
- known limitations.

Example release:

```text
v1.0.0 — Initial Development Environment Baseline
```

Release notes should summarize value, not reproduce the full commit history.

---

### GitHub Actions

GitHub Actions may be added in future sprints for:

- Markdown validation;
- shell script validation;
- secret scanning;
- linting;
- tests;
- release automation.

Workflow files are stored in:

```text
.github/workflows/
```

Public workflows must not contain hard-coded credentials.

Sensitive values should use GitHub Actions secrets.

Workflow permissions should follow the principle of least privilege.

---

### Repository files

Useful repository governance files include:

```text
.github/
├── ISSUE_TEMPLATE/
├── PULL_REQUEST_TEMPLATE.md
├── workflows/
└── dependabot.yml

CODE_OF_CONDUCT.md
CONTRIBUTING.md
SECURITY.md
LICENSE
```

These files should only be added when they provide real value.

A small personal project does not need every governance file immediately.

---

### Security policy

A public repository may include:

```text
SECURITY.md
```

This file may explain:

- how to report vulnerabilities;
- what is in scope;
- how sensitive reports should be submitted;
- which versions are supported.

Do not ask users to publish vulnerabilities in public issues.

---

### Secret scanning

Before pushing:

```bash
git diff --staged
git grep -n -i "password"
git grep -n -i "token"
git grep -n -i "secret"
git grep -n -i "api_key"
```

Also review:

```bash
git status
```

GitHub may detect some exposed secrets automatically, but local review remains necessary.

If a secret is exposed:

1. revoke it;
2. generate a replacement;
3. remove it from the repository;
4. clean Git history when necessary;
5. review logs and access.

Removing the visible file alone is not sufficient.

---

### Public documentation sanitization

Public repository content should use placeholders.

Prefer:

```text
<username>
<account>
<repository>
<hostname>
<private-host>
<private-ip>
<email>
```

Avoid recording:

- real workstation hostnames;
- private server names;
- private IP addresses;
- internal domains;
- network topology;
- VPN structure;
- router information;
- credential paths containing sensitive names;
- detailed device inventories.

Machine-specific validation output should not be committed unless sanitized.

---

### Private repository precautions

A private repository reduces exposure but does not make secrets safe.

Private repositories may still be accessed by:

- account compromise;
- invited collaborators;
- connected applications;
- CI systems;
- backups;
- accidental visibility changes.

Therefore:

- do not commit passwords;
- do not commit private keys;
- do not commit access tokens;
- use credential managers;
- use encrypted secret stores;
- review repository access.

---

### Repository visibility changes

Changing a repository from private to public requires a complete security review.

Before changing visibility:

- inspect all branches;
- inspect tags;
- inspect Git history;
- inspect issues;
- inspect pull requests;
- inspect releases;
- inspect workflow files;
- inspect deleted historical files;
- rotate exposed credentials.

Files removed from the current branch may still exist in Git history.

---

### GitHub Pages

GitHub Pages may be used for static sites and documentation.

Appropriate use cases:

- portfolio pages;
- project documentation;
- static demonstrations;
- educational applications;
- landing pages.

Do not expose through GitHub Pages:

- credentials;
- private APIs;
- sensitive spreadsheets;
- internal dashboards;
- private user data.

Anything delivered to the browser must be treated as public.

---

### Forks

A fork creates a separate repository under another account.

Forks are useful for:

- external contributions;
- experimentation;
- upstream collaboration;
- maintaining customized versions.

Do not use a public fork for private modifications containing confidential information.

---

### Stars, watchers and social features

Stars and watchers are public signals.

They may be useful for:

- bookmarking projects;
- tracking updates;
- showing project interest.

Avoid using GitHub social features as a substitute for repository documentation or project planning.

---

### Backup strategy

GitHub is a remote source repository, but it should not be treated as the only backup for critical assets.

A repository clone contains Git history, but may not include:

- issue attachments;
- release assets;
- project boards;
- secrets;
- external service configuration.

Important repositories should have an additional backup strategy when necessary.

---

### Validation commands

Run:

```bash
gh --version
gh auth status
ssh -T git@github.com
git remote -v
gh repo view
```

For the current repository:

```bash
gh repo view --web
```

Validate the local development environment:

```bash
./scripts/dev-check.sh
```

Expected GitHub-related checks:

```text
GitHub CLI installed
GitHub authentication valid
SSH authentication available
Repository remote configured
```

---

### Completion checklist

GitHub is correctly configured when:

- the correct account is active;
- two-factor authentication is enabled;
- recovery methods are secured;
- SSH authentication works;
- GitHub CLI is authenticated;
- GitHub CLI uses the intended protocol;
- repository visibility is intentional;
- the default branch is `main`;
- public content is sanitized;
- secrets are excluded;
- pull requests use a consistent structure;
- branch and merge conventions are defined;
- repository metadata is complete;
- releases are created only for meaningful versions;
- `dev-check.sh` reports no GitHub-related failures.

---

## Português

### Objetivo

Este documento define a configuração e o fluxo padrão do GitHub utilizados neste ambiente de desenvolvimento.

O objetivo é fornecer:

- autenticação segura no GitHub;
- criação consistente de repositórios;
- fluxo claro de branches e pull requests;
- práticas reutilizáveis para issues e releases;
- separação segura entre informações públicas e privadas;
- compatibilidade com Ubuntu WSL e GitHub CLI.

O GitHub é utilizado como plataforma central para:

- hospedagem de código-fonte;
- colaboração com controle de versão;
- publicação de documentação;
- acompanhamento de issues;
- pull requests;
- releases;
- histórico dos projetos;
- apresentação de portfólio.

A configuração do Git, finais de linha e convenções locais de commits estão documentadas separadamente em:

```text
docs/setup/git.md
```

---

### Estratégia da plataforma

O fluxo padrão é:

```text
Ubuntu WSL
    │
    ├── Git
    ├── SSH
    └── GitHub CLI
          │
          ▼
GitHub
    │
    ├── repositórios
    ├── branches
    ├── pull requests
    ├── issues
    ├── releases
    └── documentação
```

O Ubuntu WSL é o ambiente principal para operações com o GitHub.

As ferramentas recomendadas são:

- Git;
- OpenSSH;
- GitHub CLI;
- Visual Studio Code;
- navegador para administração do repositório.

---

### Conta do GitHub

Uma conta do GitHub deve utilizar:

- nome de usuário profissional;
- nome de perfil reconhecível;
- imagem de perfil profissional;
- biografia objetiva;
- e-mails verificados;
- autenticação em dois fatores;
- métodos seguros de recuperação.

Informações recomendadas no perfil:

```text
Nome
Função profissional
Principais tecnologias
Foco atual
Repositórios de portfólio
Contato profissional
```

Evite publicar informações pessoais desnecessárias, como:

- endereço residencial;
- telefone pessoal;
- detalhes de infraestrutura privada;
- informações internas de empresas;
- e-mails privados não destinados à publicação.

---

### Privacidade do e-mail

O GitHub pode expor o e-mail utilizado nos commits.

Para reduzir essa exposição, o GitHub fornece um e-mail privado do tipo no-reply.

Formato de exemplo:

```text
<id-da-conta>+<usuario>@users.noreply.github.com
```

O valor exato pode ser encontrado nas configurações da conta.

O Git pode ser configurado com:

```bash
git config --global user.email "<email-noreply-do-github>"
```

Essa configuração é opcional.

Um e-mail profissional público também pode ser utilizado quando sua divulgação for intencional.

Antes de alterar o e-mail do Git, considere:

- commits anteriores preservam seus metadados originais;
- o reconhecimento de contribuições depende de e-mails verificados;
- configurações locais podem sobrescrever a configuração global.

Valide:

```bash
git config --global user.email
git config user.email
```

---

### Segurança da conta

A segurança da conta deve incluir:

- autenticação em dois fatores;
- passkeys ou chaves físicas quando disponíveis;
- códigos de recuperação armazenados com segurança;
- revisão de sessões ativas;
- revisão de aplicações conectadas;
- revisão de chaves SSH;
- revisão de tokens pessoais;
- remoção periódica de credenciais não utilizadas.

Nunca armazene códigos de recuperação em um repositório público.

Não armazene tokens em:

- código-fonte;
- documentos Markdown;
- histórico do shell;
- arquivos `.env` versionados;
- capturas de tela;
- descrições de issues;
- comentários de pull requests.

---

### Autenticação SSH

SSH é o protocolo preferencial.

Valide:

```bash
ssh -T git@github.com
```

Comportamento esperado:

- o GitHub confirma a conta autenticada;
- o GitHub informa que não fornece acesso de shell.

As chaves SSH são gerenciadas nas configurações da conta.

Apenas chaves públicas devem ser adicionadas.

Nunca publique:

```text
~/.ssh/id_ed25519
```

A chave pública normalmente é:

```text
~/.ssh/id_ed25519.pub
```

Os detalhes de configuração estão em:

```text
docs/setup/git.md
```

---

### Autenticação do GitHub CLI

O GitHub CLI está instalado dentro do Ubuntu WSL.

Valide:

```bash
gh --version
gh auth status
```

Autentique quando necessário:

```bash
gh auth login
```

Escolhas recomendadas:

```text
GitHub.com
SSH
Autenticação pelo navegador
```

Depois, confirme:

```bash
gh auth status
```

A saída deve identificar a conta correta e o protocolo SSH.

---

### Comandos úteis do GitHub CLI

Visualize o repositório atual:

```bash
gh repo view
```

Abra o repositório no navegador:

```bash
gh repo view --web
```

Liste repositórios:

```bash
gh repo list
```

Crie um repositório:

```bash
gh repo create
```

Liste issues:

```bash
gh issue list
```

Crie uma issue:

```bash
gh issue create
```

Liste pull requests:

```bash
gh pr list
```

Crie um pull request:

```bash
gh pr create
```

Visualize o pull request atual:

```bash
gh pr view
```

Abra o pull request no navegador:

```bash
gh pr view --web
```

Verifique a autenticação:

```bash
gh auth status
```

---

### Criação de repositórios

Os repositórios podem ser:

```text
públicos
privados
internos
```

Em contas pessoais, os tipos mais comuns são público e privado.

Crie um repositório público:

```bash
gh repo create <nome-do-repositorio> --public
```

Crie um repositório privado:

```bash
gh repo create <nome-do-repositorio> --private
```

Crie e clone:

```bash
gh repo create <nome-do-repositorio> --public --clone
```

Crie um remoto a partir do diretório atual:

```bash
gh repo create <nome-do-repositorio> --public --source=. --remote=origin --push
```

Antes de criar um repositório público, revise:

- segredos;
- dados pessoais;
- hostnames;
- domínios internos;
- IPs;
- credenciais;
- detalhes privados da arquitetura;
- informações confidenciais de organizações.

---

### Estratégia de repositórios públicos e privados

A estratégia padrão é:

```text
Repositório público
├── documentação reutilizável
├── arquitetura genérica
├── exemplos sanitizados
├── scripts públicos
├── templates
└── conteúdo de portfólio
```

```text
Repositório privado
├── inventário real de máquinas
├── hostnames
├── informações de rede privada
├── detalhes de infraestrutura
├── procedimentos operacionais
└── configurações privadas
```

Segredos não devem ser armazenados em nenhum dos dois.

Segredos devem permanecer em cofres de credenciais ou arquivos locais ignorados.

Um repositório público deve explicar o método sem expor a implementação real.

---

### Nome dos repositórios

Os nomes devem ser:

- em minúsculas;
- curtos;
- descritivos;
- separados por hífens;
- estáveis ao longo do tempo.

Exemplos recomendados:

```text
dev-environment
school-management-system
project-kaizen
sineflix
private-connections
```

Evite:

```text
final-project
new-project
test123
project-final-final
my-code
```

Um bom nome deve comunicar o propósito sem depender da leitura do README.

---

### Descrição do repositório

Todo repositório público deve possuir uma descrição objetiva.

Exemplo:

```text
Ambiente reproduzível de desenvolvimento com Windows e Ubuntu WSL, documentação de configuração, scripts de validação e automação.
```

A descrição deve explicar:

- o que o repositório contém;
- para quem ele é útil;
- seu foco técnico principal.

Evite descrições vagas ou excessivamente promocionais.

---

### Metadados recomendados

Um repositório público deve definir:

- descrição;
- tópicos;
- site, quando aplicável;
- licença;
- README;
- branch padrão;
- visibilidade;
- configuração de issues;
- estratégia de releases.

Exemplos de tópicos:

```text
developer-environment
wsl
ubuntu
git
github
devops
automation
developer-experience
```

Os tópicos devem ser relevantes e limitados.

---

### Estratégia do README

O `README.md` da raiz deve apresentar:

- propósito do projeto;
- resumo da arquitetura;
- principais funcionalidades;
- pré-requisitos;
- início rápido;
- estrutura do repositório;
- links para documentação;
- estado atual;
- roadmap;
- licença;
- orientações de contribuição, quando aplicável.

Instruções detalhadas devem permanecer em documentos específicos.

O README deve orientar a navegação, não duplicar toda a documentação.

---

### Branch padrão

A branch padrão é:

```text
main
```

A `main` deve representar o estado estável do repositório.

O desenvolvimento normal deve ocorrer em branches temporárias:

```text
feature/
fix/
docs/
refactor/
test/
chore/
```

As convenções estão documentadas em:

```text
docs/setup/git.md
```

---

### Proteção da branch

Repositórios importantes devem proteger a `main`.

Regras recomendadas:

- exigir pull request antes do merge;
- impedir force push;
- impedir exclusão da branch;
- exigir verificações quando existir CI;
- exigir resolução de conversas;
- exigir revisão quando houver vários colaboradores.

Em um repositório pessoal, a exigência de aprovação pode permanecer opcional inicialmente.

A proteção mínima útil é:

```text
Não utilizar force push na main
Não realizar alterações destrutivas diretamente
Utilizar branches para trabalhos planejados
```

---

### Fluxo de pull request

O fluxo padrão é:

```text
main
  │
  └── criar branch
          │
          └── realizar alterações
                  │
                  └── commit
                          │
                          └── push
                                  │
                                  └── pull request
                                          │
                                          └── revisão
                                                  │
                                                  └── merge
```

Crie uma branch:

```bash
git switch -c docs/workstation-setup
```

Publique:

```bash
git push -u origin docs/workstation-setup
```

Crie o pull request:

```bash
gh pr create
```

Um pull request deve explicar:

- o que mudou;
- por que mudou;
- como foi validado;
- limitações conhecidas;
- issues relacionadas.

---

### Título do pull request

Utilize um título conciso e alinhado à convenção de commits.

Exemplos:

```text
docs: add workstation setup documentation
feat: add development environment validation
fix: preserve Linux line endings
chore: add public documentation policy
```

Evite:

```text
updates
changes
finished
new files
sprint work
```

---

### Descrição do pull request

Estrutura recomendada:

```markdown
## Summary

Descreva a alteração.

## Changes

- Liste as principais mudanças.
- Mantenha a lista objetiva.

## Validation

Descreva os testes ou comandos executados.

## Notes

Adicione decisões ou limitações relevantes.
```

Exemplo:

```markdown
## Summary

Adiciona a documentação padrão das estações Windows e Ubuntu WSL.

## Changes

- Documenta o papel do Windows como host.
- Define o Ubuntu WSL como ambiente principal.
- Adiciona scripts de validação.
- Registra o Homelab como responsável pelo Docker.

## Validation

- Executado `./scripts/dev-check.sh`.
- Executado `git diff --check`.
- Confirmadas zero falhas de ambiente.

## Notes

Os avisos de Docker e Tailscale são intencionais.
```

---

### Revisão do pull request

Antes do merge, revise:

```bash
git status
git diff main...HEAD
git log --oneline main..HEAD
```

Usando o GitHub CLI:

```bash
gh pr view
gh pr diff
gh pr checks
```

Critérios:

- ausência de segredos;
- ausência de valores privados de infraestrutura;
- documentação correta;
- comandos reproduzíveis;
- scripts executáveis;
- nomes de arquivos padronizados;
- mudanças compatíveis com o escopo;
- validação concluída.

---

### Estratégia de merge

Métodos comuns:

```text
Merge commit
Squash and merge
Rebase and merge
```

Padrão recomendado para pequenos repositórios pessoais:

```text
Squash and merge
```

Vantagens:

- um commit limpo por pull request;
- histórico conciso na `main`;
- reversão simples;
- notas de release mais claras.

Utilize merge commit quando preservar o histórico da branch for importante.

Utilize rebase merge quando os commits já forem limpos e atômicos.

A estratégia escolhida deve ser consistente.

---

### Exclusão de branches integradas

Depois do merge, exclua branches temporárias que não forem mais necessárias.

Exclusão remota:

```bash
git push origin --delete <nome-da-branch>
```

Exclusão local:

```bash
git branch -d <nome-da-branch>
```

Depois atualize a `main`:

```bash
git switch main
git pull --ff-only
```

---

### Issues

Issues podem ser utilizadas para:

- bugs;
- melhorias;
- dívida técnica;
- documentação;
- tarefas futuras;
- decisões arquiteturais que precisam de discussão.

Uma boa issue contém:

```text
Contexto
Problema
Resultado esperado
Critérios de aceitação
Referências relevantes
```

Exemplo de título:

```text
docs: document public repository sanitization
```

Evite usar issues apenas como lembretes vagos.

---

### Labels

Labels recomendadas:

```text
bug
documentation
enhancement
security
automation
maintenance
question
blocked
priority-high
priority-medium
priority-low
```

Utilize apenas labels que melhorem filtragem e priorização.

Evite criar muitas labels sobrepostas.

---

### Milestones

Milestones podem representar:

- releases;
- sprints;
- fases do projeto;
- ciclos de documentação.

Exemplos:

```text
Sprint 2 - Workstation Setup
v1.0.0
Initial Environment Baseline
Bootstrap Automation
```

Um milestone deve agrupar issues e pull requests relacionados.

---

### Releases

Releases devem representar estados estáveis e relevantes.

Uma release pode conter:

- tag de versão;
- título;
- notas;
- principais mudanças;
- instruções;
- limitações conhecidas.

Exemplo:

```text
v1.0.0 — Initial Development Environment Baseline
```

As notas devem resumir o valor da versão, não reproduzir todo o histórico de commits.

---

### GitHub Actions

GitHub Actions poderá ser adicionado em sprints futuras para:

- validação de Markdown;
- validação de scripts shell;
- verificação de segredos;
- lint;
- testes;
- automação de releases.

Os workflows ficam em:

```text
.github/workflows/
```

Workflows públicos não devem conter credenciais fixas.

Valores sensíveis devem utilizar GitHub Actions secrets.

As permissões devem seguir o princípio do menor privilégio.

---

### Arquivos de governança

Arquivos úteis:

```text
.github/
├── ISSUE_TEMPLATE/
├── PULL_REQUEST_TEMPLATE.md
├── workflows/
└── dependabot.yml

CODE_OF_CONDUCT.md
CONTRIBUTING.md
SECURITY.md
LICENSE
```

Esses arquivos devem ser adicionados apenas quando trouxerem valor real.

Um projeto pessoal pequeno não precisa de toda essa estrutura imediatamente.

---

### Política de segurança

Um repositório público pode conter:

```text
SECURITY.md
```

O arquivo pode explicar:

- como relatar vulnerabilidades;
- o que está no escopo;
- como enviar relatos sensíveis;
- quais versões são suportadas.

Não solicite que vulnerabilidades sejam publicadas em issues públicas.

---

### Verificação de segredos

Antes do push:

```bash
git diff --staged
git grep -n -i "password"
git grep -n -i "token"
git grep -n -i "secret"
git grep -n -i "api_key"
```

Revise também:

```bash
git status
```

O GitHub pode detectar alguns segredos automaticamente, mas a revisão local continua necessária.

Se um segredo for exposto:

1. revogue;
2. gere um substituto;
3. remova do repositório;
4. limpe o histórico quando necessário;
5. revise logs e acessos.

Excluir apenas o arquivo visível não é suficiente.

---

### Sanitização da documentação pública

Conteúdo público deve utilizar placeholders.

Prefira:

```text
<usuario>
<conta>
<repositorio>
<hostname>
<host-privado>
<ip-privado>
<email>
```

Evite registrar:

- hostnames reais;
- nomes de servidores privados;
- endereços IP;
- domínios internos;
- topologia de rede;
- estrutura de VPN;
- informações do roteador;
- caminhos contendo nomes sensíveis;
- inventários detalhados de dispositivos.

Resultados de validação específicos de uma máquina não devem ser versionados sem sanitização.

---

### Cuidados com repositórios privados

Um repositório privado reduz a exposição, mas não torna os segredos seguros.

Ele ainda pode ser acessado por:

- comprometimento da conta;
- colaboradores convidados;
- aplicações conectadas;
- sistemas de CI;
- backups;
- alteração acidental de visibilidade.

Portanto:

- não versione senhas;
- não versione chaves privadas;
- não versione tokens;
- utilize gerenciadores de credenciais;
- utilize cofres de segredos;
- revise os acessos.

---

### Mudança de visibilidade

Alterar um repositório de privado para público exige revisão completa.

Antes da mudança:

- inspecione todas as branches;
- inspecione tags;
- inspecione o histórico Git;
- inspecione issues;
- inspecione pull requests;
- inspecione releases;
- inspecione workflows;
- inspecione arquivos removidos anteriormente;
- substitua credenciais expostas.

Arquivos apagados da branch atual podem permanecer no histórico.

---

### GitHub Pages

GitHub Pages pode ser utilizado para sites estáticos e documentação.

Casos adequados:

- páginas de portfólio;
- documentação;
- demonstrações estáticas;
- aplicações educacionais;
- landing pages.

Não exponha por GitHub Pages:

- credenciais;
- APIs privadas;
- planilhas sensíveis;
- dashboards internos;
- dados privados de usuários.

Tudo que chega ao navegador deve ser tratado como público.

---

### Forks

Um fork cria um repositório separado em outra conta.

Forks são úteis para:

- contribuições externas;
- experimentação;
- colaboração com projetos upstream;
- manutenção de versões personalizadas.

Não utilize um fork público para modificações privadas contendo informações confidenciais.

---

### Recursos sociais

Stars e watchers são sinais públicos.

Podem ser úteis para:

- marcar projetos;
- acompanhar atualizações;
- demonstrar interesse.

Não utilize recursos sociais como substitutos da documentação ou do planejamento do projeto.

---

### Estratégia de backup

O GitHub é um repositório remoto, mas não deve ser considerado o único backup de ativos críticos.

Um clone contém o histórico Git, mas pode não incluir:

- anexos de issues;
- arquivos de releases;
- project boards;
- segredos;
- configurações externas.

Repositórios importantes devem possuir backup adicional quando necessário.

---

### Comandos de validação

Execute:

```bash
gh --version
gh auth status
ssh -T git@github.com
git remote -v
gh repo view
```

Para o repositório atual:

```bash
gh repo view --web
```

Valide o ambiente:

```bash
./scripts/dev-check.sh
```

Verificações esperadas:

```text
GitHub CLI instalado
Autenticação GitHub válida
Autenticação SSH disponível
Remoto do repositório configurado
```

---

### Checklist de conclusão

O GitHub estará corretamente configurado quando:

- a conta correta estiver ativa;
- a autenticação em dois fatores estiver habilitada;
- os métodos de recuperação estiverem protegidos;
- a autenticação SSH funcionar;
- o GitHub CLI estiver autenticado;
- o GitHub CLI utilizar o protocolo pretendido;
- a visibilidade dos repositórios for intencional;
- a branch padrão for `main`;
- o conteúdo público estiver sanitizado;
- segredos estiverem excluídos;
- pull requests utilizarem estrutura consistente;
- convenções de branch e merge estiverem definidas;
- os metadados do repositório estiverem completos;
- releases forem criadas apenas para versões relevantes;
- `dev-check.sh` não apresentar falhas relacionadas ao GitHub.

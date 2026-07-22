# Naming Conventions

> Official naming standards for repositories, directories, files, branches, commits, tags, and environment resources.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines the naming conventions adopted across the development environment and related projects.

Consistent naming improves readability, automation, portability, navigation, and long-term maintainability.

### General Rule

Whenever technically possible, names must use:

- lowercase letters;
- English words;
- hyphens to separate words;
- clear and descriptive terminology;
- no spaces;
- no accented characters;
- no unnecessary abbreviations.

Recommended format:

```text
kebab-case
```

Examples:

```text
dev-environment
school-management-system
development-workflow.md
configure-git.sh
```

### Repositories

Repository names must use lowercase letters and hyphens.

Correct:

```text
dev-environment
project-kaizen
private-connections
school-management-system
```

Avoid:

```text
DevEnvironment
dev_environment
devEnvironment
Dev Environment
```

### Directories

Directory names must use lowercase letters and hyphens when composed of multiple words.

Examples:

```text
docs
scripts
assets
development-guides
architecture-decisions
```

### Documentation Files

Markdown files must use lowercase letters and hyphens.

Examples:

```text
ubuntu-wsl.md
development-workflow.md
naming-conventions.md
```

The main repository documentation remains:

```text
README.md
LICENSE
CHANGELOG.md
CONTRIBUTING.md
```

These conventional files may remain uppercase because they follow widely adopted repository standards.

### Scripts

Script names must be action-oriented and use lowercase letters with hyphens.

Examples:

```text
bootstrap.sh
configure-git.sh
install-node.sh
dev-check.sh
update-system.sh
```

### Branches

Branches should use a category followed by a descriptive kebab-case name.

Examples:

```text
docs/setup-guides
feat/dev-check
fix/github-authentication
refactor/bootstrap-scripts
chore/repository-structure
```

Recommended categories:

- `feat`
- `fix`
- `docs`
- `refactor`
- `test`
- `chore`
- `release`

### Commits

Commits should follow the Conventional Commits pattern.

Examples:

```text
docs: add bilingual project readme
chore: create initial repository structure
feat: add development environment validation script
fix: correct windows ssh configuration
refactor: reorganize setup documentation
```

### Tags and Releases

Version tags must follow Semantic Versioning.

Examples:

```text
v0.1.0
v0.2.0
v1.0.0
```

### Environment Variables

Environment variables must use uppercase letters and underscores.

Examples:

```text
GITHUB_TOKEN
HOMELAB_HOST
DATABASE_URL
NODE_ENV
```

### Docker Resources

Docker service, container, network, and volume names should use lowercase letters and hyphens.

Examples:

```text
project-api
postgres-database
frontend-network
application-data
```

### Exceptions

A naming exception is acceptable when required by:

- an operating system;
- a programming language;
- an official tool convention;
- an external API;
- a community standard;
- backward compatibility.

Exceptions should be documented when they affect the architecture or workflow.

---

## Português

### Objetivo

Este documento define as convenções de nomenclatura adotadas no ambiente de desenvolvimento e nos projetos relacionados.

Uma nomenclatura consistente melhora a legibilidade, a automação, a portabilidade, a navegação e a manutenção de longo prazo.

### Regra geral

Sempre que tecnicamente possível, os nomes devem utilizar:

- letras minúsculas;
- palavras em inglês;
- hífens para separar palavras;
- termos claros e descritivos;
- ausência de espaços;
- ausência de caracteres acentuados;
- ausência de abreviações desnecessárias.

Formato recomendado:

```text
kebab-case
```

Exemplos:

```text
dev-environment
school-management-system
development-workflow.md
configure-git.sh
```

### Repositórios

Os nomes dos repositórios devem utilizar letras minúsculas e hífens.

Correto:

```text
dev-environment
project-kaizen
private-connections
school-management-system
```

Evitar:

```text
DevEnvironment
dev_environment
devEnvironment
Dev Environment
```

### Diretórios

Os diretórios devem utilizar letras minúsculas e hífens quando forem compostos por mais de uma palavra.

Exemplos:

```text
docs
scripts
assets
development-guides
architecture-decisions
```

### Arquivos de documentação

Os arquivos Markdown devem utilizar letras minúsculas e hífens.

Exemplos:

```text
ubuntu-wsl.md
development-workflow.md
naming-conventions.md
```

Os principais arquivos convencionais do repositório permanecem:

```text
README.md
LICENSE
CHANGELOG.md
CONTRIBUTING.md
```

Esses arquivos podem permanecer em letras maiúsculas porque seguem padrões amplamente adotados em repositórios.

### Scripts

Os scripts devem possuir nomes orientados à ação, utilizando letras minúsculas e hífens.

Exemplos:

```text
bootstrap.sh
configure-git.sh
install-node.sh
dev-check.sh
update-system.sh
```

### Branches

As branches devem utilizar uma categoria seguida por um nome descritivo em kebab-case.

Exemplos:

```text
docs/setup-guides
feat/dev-check
fix/github-authentication
refactor/bootstrap-scripts
chore/repository-structure
```

Categorias recomendadas:

- `feat`
- `fix`
- `docs`
- `refactor`
- `test`
- `chore`
- `release`

### Commits

Os commits devem seguir o padrão Conventional Commits.

Exemplos:

```text
docs: add bilingual project readme
chore: create initial repository structure
feat: add development environment validation script
fix: correct windows ssh configuration
refactor: reorganize setup documentation
```

### Tags e releases

As tags de versão devem seguir o Versionamento Semântico.

Exemplos:

```text
v0.1.0
v0.2.0
v1.0.0
```

### Variáveis de ambiente

As variáveis de ambiente devem utilizar letras maiúsculas e sublinhados.

Exemplos:

```text
GITHUB_TOKEN
HOMELAB_HOST
DATABASE_URL
NODE_ENV
```

### Recursos Docker

Os nomes de serviços, containers, redes e volumes Docker devem utilizar letras minúsculas e hífens.

Exemplos:

```text
project-api
postgres-database
frontend-network
application-data
```

### Exceções

Uma exceção de nomenclatura é aceitável quando for exigida por:

- um sistema operacional;
- uma linguagem de programação;
- uma convenção oficial de ferramenta;
- uma API externa;
- um padrão consolidado da comunidade;
- compatibilidade retroativa.

As exceções devem ser documentadas quando afetarem a arquitetura ou o fluxo de trabalho.

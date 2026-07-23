# Dev Environment

> Standardized, reproducible, and documented development environment.

[Português](#português) | [English](#english)

---

## English

### Overview

This repository documents the architecture, tools, configuration standards, workflows, automation scripts, and engineering decisions used to maintain a consistent development environment across multiple computers.

The environment is designed around a clear separation of responsibilities:

- Development happens locally on Windows and Ubuntu WSL.
- GitHub is the source of truth for source code and documentation.
- The workspace can be synchronized between authorized computers.
- Infrastructure services are centralized in a remote Homelab.
- Docker, Portainer, databases, APIs, and deployed services run primarily in the Homelab.

The project is intended to serve both as a reproducible environment guide and as a long-term engineering knowledge base.

### Goals

- Standardize development environments across computers.
- Make new-machine setup reproducible.
- Document technical and architectural decisions.
- Automate repetitive setup and validation tasks.
- Maintain consistent versions, tools, and conventions.
- Separate application development from infrastructure operations.
- Build a reusable engineering knowledge base.
- Record the evolution of the environment over time.

### Core Technologies

#### Development workstations

- Windows
- Ubuntu WSL
- Git
- GitHub
- GitHub CLI
- SSH
- Visual Studio Code
- Node.js
- npm
- pnpm
- Python
- pip
- uv

#### Infrastructure

- Ubuntu Server
- Docker Engine
- Docker Compose
- Portainer
- Tailscale
- Homelab

#### Synchronization and version control

- GitHub for version control and source-of-truth repositories
- Cloud synchronization for workspace availability across authorized computers

### Architecture Principles

1. **Reproducibility**
   A new computer should be configurable using documented steps and automation scripts.

2. **Documentation first**
   Relevant configuration and architecture decisions must be documented.

3. **Infrastructure as code**
   Infrastructure definitions should remain version-controlled whenever possible.

4. **Separation of responsibilities**
   Development workstations are used for coding. The Homelab hosts infrastructure and deployed services.

5. **GitHub as the source of truth**
   Cloud synchronization improves file availability but does not replace Git.

6. **Security by design**
   Remote access should use authenticated and encrypted channels such as SSH and Tailscale.

7. **Continuous improvement**
   The environment evolves through documented sprints, reviews, and public technical releases.

### Repository Structure

```text
dev-environment/
├── .github/
├── assets/
│   ├── diagrams/
│   └── images/
├── docs/
│   ├── adr/
│   ├── diagrams/
│   ├── setup/
│   └── workflows/
├── scripts/
├── templates/
├── .gitignore
├── LICENSE
└── README.md
```

### Directory Responsibilities

| Directory        | Responsibility                                                |
| ---------------- | ------------------------------------------------------------- |
| `.github`        | GitHub-specific templates and repository configuration        |
| `assets`         | Images and rendered visual resources                          |
| `docs/adr`       | Architecture Decision Records                                 |
| `docs/diagrams`  | Mermaid diagrams and architecture visualizations              |
| `docs/setup`     | Installation and configuration guides                         |
| `docs/workflows` | Development, deployment, backup, and operational workflows    |
| `scripts`        | Bootstrap, configuration, validation, and maintenance scripts |
| `templates`      | Reusable configuration and project templates                  |

### Naming Convention

Repository directories and files use lowercase names separated by hyphens.

Examples:

```text
dev-environment
ubuntu-wsl.md
configure-git.sh
development-workflow.md
```

This convention is applied across repositories, directories, documentation files, scripts, and diagrams whenever technically appropriate.

### Current Status

This repository is under active development.

The initial environment foundation has been defined, and the current sprint focuses on documentation, architecture records, reusable scripts, and environment validation.

### Roadmap

- Complete workstation setup documentation
- Document the Homelab architecture
- Create Architecture Decision Records
- Add environment validation scripts
- Add machine bootstrap scripts
- Add reusable project templates
- Improve VS Code and GitHub Copilot Chat configuration
- Create public sprint releases and technical development logs

### License

This project is licensed under the MIT License.

---

## Português

### Visão geral

Este repositório documenta a arquitetura, as ferramentas, os padrões de configuração, os fluxos de trabalho, os scripts de automação e as decisões de engenharia utilizadas para manter um ambiente de desenvolvimento consistente em diferentes computadores.

O ambiente foi projetado com uma separação clara de responsabilidades:

- O desenvolvimento acontece localmente no Windows e no Ubuntu WSL.
- O GitHub é a fonte oficial do código e da documentação.
- O workspace pode ser sincronizado entre computadores autorizados.
- Os serviços de infraestrutura são centralizados em um Homelab remoto.
- Docker, Portainer, bancos de dados, APIs e serviços publicados executam prioritariamente no Homelab.

O projeto serve simultaneamente como guia de reprodução do ambiente e como uma base de conhecimento técnico de longo prazo.

### Objetivos

- Padronizar o ambiente de desenvolvimento entre computadores.
- Tornar reproduzível a configuração de uma máquina nova.
- Documentar decisões técnicas e arquiteturais.
- Automatizar tarefas repetitivas de configuração e validação.
- Manter versões, ferramentas e convenções consistentes.
- Separar desenvolvimento de aplicações e operação de infraestrutura.
- Construir uma base reutilizável de conhecimento de engenharia.
- Registrar a evolução do ambiente ao longo do tempo.

### Tecnologias principais

#### Estações de desenvolvimento

- Windows
- Ubuntu WSL
- Git
- GitHub
- GitHub CLI
- SSH
- Visual Studio Code
- Node.js
- npm
- pnpm
- Python
- pip
- uv

#### Infraestrutura

- Ubuntu Server
- Docker Engine
- Docker Compose
- Portainer
- Tailscale
- Homelab

#### Sincronização e versionamento

- GitHub para versionamento e como fonte oficial dos repositórios
- Sincronização em nuvem para disponibilizar o workspace entre computadores autorizados

### Princípios de arquitetura

1. **Reprodutibilidade**
   Um computador novo deve poder ser configurado por meio de documentação e scripts de automação.

2. **Documentação em primeiro lugar**
   Configurações e decisões arquiteturais relevantes devem ser documentadas.

3. **Infraestrutura como código**
   As definições de infraestrutura devem permanecer versionadas sempre que possível.

4. **Separação de responsabilidades**
   As estações são utilizadas para desenvolvimento. O Homelab hospeda a infraestrutura e os serviços publicados.

5. **GitHub como fonte oficial**
   A sincronização em nuvem melhora a disponibilidade dos arquivos, mas não substitui o Git.

6. **Segurança desde a concepção**
   O acesso remoto deve utilizar canais autenticados e criptografados, como SSH e Tailscale.

7. **Melhoria contínua**
   O ambiente evolui por meio de sprints documentadas, revisões e publicações técnicas.

### Estrutura do repositório

```text
dev-environment/
├── .github/
├── assets/
│   ├── diagrams/
│   └── images/
├── docs/
│   ├── adr/
│   ├── diagrams/
│   ├── setup/
│   └── workflows/
├── scripts/
├── templates/
├── .gitignore
├── LICENSE
└── README.md
```

### Responsabilidade dos diretórios

| Diretório        | Responsabilidade                                           |
| ---------------- | ---------------------------------------------------------- |
| `.github`        | Templates e configurações específicas do GitHub            |
| `assets`         | Imagens e recursos visuais renderizados                    |
| `docs/adr`       | Registros de decisões arquiteturais                        |
| `docs/diagrams`  | Diagramas Mermaid e visualizações da arquitetura           |
| `docs/setup`     | Guias de instalação e configuração                         |
| `docs/workflows` | Fluxos de desenvolvimento, deploy, backup e operação       |
| `scripts`        | Scripts de bootstrap, configuração, validação e manutenção |
| `templates`      | Templates reutilizáveis de configuração e projetos         |

### Convenção de nomenclatura

Os diretórios e arquivos utilizam nomes em letras minúsculas, com palavras separadas por hífen.

Exemplos:

```text
dev-environment
ubuntu-wsl.md
configure-git.sh
development-workflow.md
```

Essa convenção será aplicada aos repositórios, diretórios, documentos, scripts e diagramas sempre que tecnicamente adequado.

### Situação atual

Este repositório está em desenvolvimento ativo.

A fundação inicial do ambiente já foi definida, e a sprint atual está concentrada na documentação, nos registros arquiteturais, nos scripts reutilizáveis e na validação do ambiente.

### Roadmap

- Concluir a documentação das estações de trabalho
- Documentar a arquitetura do Homelab
- Criar os registros de decisões arquiteturais
- Adicionar scripts de validação do ambiente
- Adicionar scripts de configuração de novas máquinas
- Criar templates reutilizáveis para projetos
- Melhorar a configuração do VS Code e do GitHub Copilot Chat
- Criar releases públicas e diários técnicos das sprints

### Licença

Este projeto está licenciado sob a licença MIT.

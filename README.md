# Dev Environment

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
![Ubuntu](https://img.shields.io/badge/Ubuntu-WSL-E95420?logo=ubuntu&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-11-0078D6?logo=windows&logoColor=white)
![Git](https://img.shields.io/badge/Git-Version_Control-F05032?logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-Repository-181717?logo=github)
![Status](https://img.shields.io/badge/Status-Active-success)

<!-- Future -->

<!-- ![CI](https://github.com/profalexandretolentino/dev-environment/actions/workflows/validate.yml/badge.svg) -->

> **Standardized, reproducible, documented and continuously evolving development environment.**

🇺🇸 **English** | 🇧🇷 **Português**

---

# English

## Overview

This repository documents the architecture, standards, tooling, workflows, automation scripts, and engineering decisions used to maintain a consistent development environment across multiple computers.

The project follows a simple philosophy:

> **Develop → Document → Validate → Automate → Improve**

Rather than documenting a finished environment, this repository serves as a **living engineering documentation project**, evolving continuously through documented sprints and technical improvements.

---

# Architecture

```mermaid
flowchart TD

A[Windows Workstation]
B[Ubuntu WSL]
C[Developer Toolchain]
D[GitHub]
E[Homelab Infrastructure]

A --> B
B --> C
C --> D
C --> E

subgraph Toolchain
Git
GitHubCLI[GitHub CLI]
SSH
Node
npm
pnpm
Python
uv
VSCode[Visual Studio Code]
end
```

---

# Quick Start

Clone the repository:

```bash
git clone git@github.com:profalexandretolentino/dev-environment.git
cd dev-environment
```

Bootstrap a new workstation:

```bash
./scripts/bootstrap.sh
```

Validate the environment:

```bash
./scripts/dev-check.sh
```

---

# Goals

- Standardize development environments.
- Reproduce a new workstation consistently.
- Document engineering decisions.
- Automate workstation setup.
- Automate environment validation.
- Separate development from infrastructure.
- Build a reusable engineering knowledge base.
- Continuously improve the engineering workflow.

---

# Core Technologies

## Development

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

## Infrastructure

- Ubuntu Server
- Docker Engine
- Docker Compose
- Portainer
- Tailscale
- Homelab

---

# Repository Structure

```text
dev-environment/
│
├── .github/
├── assets/
│   ├── diagrams/
│   └── images/
│
├── docs/
│   ├── adr/
│   ├── diagrams/
│   ├── security/
│   ├── setup/
│   └── workflows/
│
├── scripts/
│   ├── bootstrap.sh
│   └── dev-check.sh
│
├── templates/
│
├── LICENSE
└── README.md
```

---

# Repository Workflow

```text
Develop
     │
     ▼
Document
     │
     ▼
Validate
     │
     ▼
Commit
     │
     ▼
Pull Request
     │
     ▼
GitHub Actions
     │
     ▼
Merge
     │
     ▼
Release
```

---

# Main Scripts

## bootstrap.sh

Automates the provisioning of a new workstation.

Responsibilities:

- Install required packages
- Configure Git
- Configure GitHub CLI
- Install Node.js
- Install npm
- Install pnpm
- Install Python
- Install uv
- Prepare workspace
- Validate installation

---

## dev-check.sh

Validates whether the workstation is correctly configured.

Checks include:

- Ubuntu WSL
- Git
- GitHub CLI
- SSH
- Node.js
- npm
- pnpm
- Python
- uv
- Visual Studio Code
- Workspace configuration

---

# Engineering Principles

### Reproducibility

A new machine should be configured using documented steps and automation.

### Documentation First

Configuration and architectural decisions must be documented.

### Infrastructure as Code

Infrastructure definitions should remain version controlled whenever possible.

### Separation of Responsibilities

Development happens locally.

Infrastructure runs in the Homelab.

### GitHub as the Source of Truth

Cloud synchronization improves availability but never replaces Git.

### Security by Design

Authentication and encrypted communication should always be preferred.

### Continuous Improvement

The environment evolves through documented engineering sprints.

---

# Current Status

## Completed

- ✅ Repository structure
- ✅ Workstation documentation
- ✅ Git documentation
- ✅ GitHub documentation
- ✅ Ubuntu WSL documentation
- ✅ VS Code documentation
- ✅ Bootstrap script
- ✅ Environment validation script
- ✅ Public documentation policy
- ✅ Engineering architecture
- ✅ SSH authentication

---

# Roadmap

- ✅ Standardize workstation documentation
- ✅ Create bootstrap script
- ✅ Create validation script
- ✅ Define documentation policy
- ✅ Establish repository architecture

### Next Sprint

- ⬜ GitHub Actions validation
- ⬜ ShellCheck workflow
- ⬜ Markdown lint
- ⬜ Automated documentation validation
- ⬜ Architecture Decision Records (ADR)
- ⬜ Dependabot
- ⬜ Versioned Releases
- ⬜ Expand Homelab documentation

---

# Naming Convention

Repositories, folders, scripts, documentation and diagrams follow the convention:

- lowercase
- hyphen-separated
- descriptive names

Examples:

```text
dev-environment
bootstrap.sh
ubuntu-wsl.md
development-workflow.md
```

---

# License

This project is licensed under the MIT License.

---

# Português

## Visão Geral

Este repositório documenta a arquitetura, os padrões, as ferramentas, os fluxos de trabalho, os scripts de automação e as decisões de engenharia utilizadas para manter um ambiente de desenvolvimento consistente entre diferentes computadores.

O projeto segue uma filosofia simples:

> **Desenvolver → Documentar → Validar → Automatizar → Melhorar**

Mais do que documentar um ambiente pronto, este repositório funciona como uma **documentação viva de engenharia**, evoluindo continuamente por meio de sprints e melhorias técnicas.

---

## Início Rápido

Clone o repositório:

```bash
git clone git@github.com:profalexandretolentino/dev-environment.git
cd dev-environment
```

Configure uma nova máquina:

```bash
./scripts/bootstrap.sh
```

Valide o ambiente:

```bash
./scripts/dev-check.sh
```

---

## Objetivos

- Padronizar ambientes de desenvolvimento.
- Tornar reproduzível a configuração de uma nova máquina.
- Documentar decisões de engenharia.
- Automatizar configuração e validação.
- Separar desenvolvimento de infraestrutura.
- Construir uma base reutilizável de conhecimento.
- Evoluir continuamente o ambiente.

---

## Tecnologias

### Desenvolvimento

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

### Infraestrutura

- Ubuntu Server
- Docker Engine
- Docker Compose
- Portainer
- Tailscale
- Homelab

---

## Scripts Principais

### bootstrap.sh

Responsável por preparar automaticamente uma nova estação de desenvolvimento.

### dev-check.sh

Responsável por validar se todo o ambiente está corretamente configurado.

---

## Situação Atual

### Concluído

- ✅ Estrutura do repositório
- ✅ Documentação das estações
- ✅ Documentação do Git
- ✅ Documentação do GitHub
- ✅ Documentação do Ubuntu WSL
- ✅ Documentação do VS Code
- ✅ Script de bootstrap
- ✅ Script de validação
- ✅ Política de documentação pública
- ✅ Arquitetura de engenharia
- ✅ Autenticação SSH

---

## Próxima Sprint

- GitHub Actions
- ShellCheck
- Markdown Lint
- Validação automática
- ADR
- Dependabot
- Releases versionadas
- Expansão da documentação do Homelab

---

## Licença

Este projeto está licenciado sob a licença MIT.

# ADR-001: Development Environment Architecture

> Architecture decision record for the standardized development and infrastructure environment.

[Português](#português) | [English](#english)

---

## English

### Status

Accepted

### Date

2026-07-22

### Context

The development environment is used across multiple computers, including a desktop, a laptop, and authorized institutional computers.

The environment must support:

- consistent development tooling;
- mobility between computers;
- source-code version control;
- workspace synchronization;
- remote infrastructure administration;
- reproducible machine configuration;
- clear separation between development and infrastructure;
- long-term documentation and continuous improvement.

Previously, tools, repositories, files, and infrastructure responsibilities could vary between machines. This increased configuration effort, created inconsistencies, and made environment maintenance more difficult.

A standardized architecture was therefore required.

### Decision

The development environment will follow a distributed workstation model with centralized infrastructure.

#### Development workstations

The desktop and laptop are the primary development workstations.

They are responsible for:

- source-code editing;
- Visual Studio Code;
- Git;
- GitHub;
- GitHub CLI;
- SSH;
- Node.js;
- npm;
- pnpm;
- Python;
- pip;
- uv;
- local development and testing.

Windows is the host operating system.

Ubuntu WSL is available for Linux-compatible development workflows and tools.

Docker is not mandatory on development workstations.

The laptop may retain a local Docker installation as an optional fallback for heavier local testing.

#### Source of truth

GitHub is the official source of truth for:

- source code;
- documentation;
- configuration files;
- infrastructure definitions;
- scripts;
- architecture decisions;
- project history.

Cloud file synchronization does not replace Git or GitHub.

#### Workspace

A standardized workspace will contain development projects and supporting resources.

The target structure is:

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

Each project inside `projects` remains an independent Git repository.

The workspace may be synchronized through a cloud storage service to provide availability across authorized computers.

The initial local workspace may be migrated to cloud synchronization in a future infrastructure sprint.

#### Centralized infrastructure

The Homelab is the official infrastructure host.

It is responsible for:

- Docker Engine;
- Docker Compose;
- Portainer;
- databases;
- APIs;
- application services;
- deployment;
- monitoring;
- infrastructure administration.

Infrastructure must not depend on a specific development workstation.

#### Remote access

Remote infrastructure access will use:

- Tailscale as the private network layer;
- SSH as the primary administration method;
- Portainer as a graphical operational interface.

SSH is the preferred administrative channel.

Portainer is used for inspection and operational management, but infrastructure definitions should remain version-controlled whenever possible.

#### Infrastructure as code

Docker Compose files, deployment configuration, and infrastructure-related scripts must be stored in Git repositories.

Infrastructure should not be configured exclusively through manual actions in graphical interfaces.

#### Development workflow

The standard workflow is:

```text
Local development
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
```

#### Naming standard

Repositories, directories, scripts, documents, and diagrams will use lowercase names separated by hyphens whenever technically appropriate.

Example:

```text
dev-environment
development-workflow.md
configure-git.sh
```

Exceptions are allowed for widely adopted repository files such as:

```text
README.md
LICENSE
CHANGELOG.md
CONTRIBUTING.md
```

### Architecture

```mermaid
flowchart TD
    desktop[Desktop Windows + WSL]
    laptop[Laptop Windows + WSL]
    institutional[Authorized institutional computers]
    github[GitHub]
    tailscale[Tailscale private network]
    homelab[Homelab]
    docker[Docker Engine + Compose]
    portainer[Portainer]
    services[Databases, APIs and services]

    desktop --> github
    laptop --> github
    institutional --> github

    desktop --> tailscale
    laptop --> tailscale
    institutional --> tailscale

    tailscale --> homelab
    github --> homelab

    homelab --> docker
    docker --> portainer
    docker --> services
```

### Consequences

#### Positive consequences

- Consistent development tooling across workstations.
- Reduced configuration differences between computers.
- Clear separation between development and infrastructure.
- Centralized service administration.
- Easier onboarding of new machines.
- Reproducible infrastructure definitions.
- Better documentation and architectural traceability.
- Improved security through private remote access.
- GitHub-based project history and rollback.
- Stronger public technical portfolio and engineering storytelling.

#### Negative consequences

- The Homelab becomes an important infrastructure dependency.
- Some workflows require network access to the Homelab.
- Initial documentation and automation require additional effort.
- Cloud synchronization and Git must be used carefully to avoid conflicts.
- Multiple operating environments require explicit documentation.

### Alternatives considered

#### Docker on every workstation

Rejected as the default architecture.

Installing and operating Docker on every development machine would increase maintenance effort, consume additional resources, and create differences between environments.

Local Docker remains optional for specific testing needs.

#### Infrastructure directly on development computers

Rejected.

This approach would couple application development to specific machines and reduce availability, portability, and reproducibility.

#### Cloud synchronization as the version-control system

Rejected.

Cloud synchronization improves file availability but does not provide reliable branching, commit history, code review, rollback, or release management.

GitHub remains the official source of truth.

#### Manual infrastructure configuration through Portainer

Rejected as the primary method.

Portainer may be used operationally, but infrastructure definitions should be maintained in Git through Docker Compose and configuration files.

### Validation

This decision will be considered successfully implemented when:

- desktop and laptop use consistent development tools;
- GitHub authentication works on authorized development machines;
- projects follow the standardized directory structure;
- the Homelab hosts the primary infrastructure services;
- remote access uses Tailscale and SSH;
- Docker Compose definitions are version-controlled;
- new-machine setup can be reproduced from documentation;
- environment health can be validated through scripts.

### Future work

- Create workstation setup documentation.
- Create Homelab setup documentation.
- Implement environment validation scripts.
- Implement machine bootstrap scripts.
- Document cloud workspace migration.
- Improve VS Code and GitHub Copilot Chat configuration.
- Add security and backup procedures.
- Publish public sprint releases and technical development logs.

---

## Português

### Status

Aceito

### Data

22 de julho de 2026

### Contexto

O ambiente de desenvolvimento é utilizado em diversos computadores, incluindo um desktop, um laptop e computadores institucionais autorizados.

O ambiente deve oferecer:

- ferramentas de desenvolvimento consistentes;
- mobilidade entre computadores;
- versionamento de código-fonte;
- sincronização do workspace;
- administração remota da infraestrutura;
- configuração reproduzível de máquinas;
- separação clara entre desenvolvimento e infraestrutura;
- documentação de longo prazo e melhoria contínua.

Anteriormente, as ferramentas, os repositórios, os arquivos e as responsabilidades de infraestrutura podiam variar entre as máquinas. Isso aumentava o esforço de configuração, criava inconsistências e dificultava a manutenção do ambiente.

Por esse motivo, tornou-se necessária uma arquitetura padronizada.

### Decisão

O ambiente de desenvolvimento seguirá um modelo de estações distribuídas com infraestrutura centralizada.

#### Estações de desenvolvimento

O desktop e o laptop são as principais estações de desenvolvimento.

Eles são responsáveis por:

- edição de código-fonte;
- Visual Studio Code;
- Git;
- GitHub;
- GitHub CLI;
- SSH;
- Node.js;
- npm;
- pnpm;
- Python;
- pip;
- uv;
- desenvolvimento e testes locais.

O Windows é o sistema operacional hospedeiro.

O Ubuntu WSL está disponível para fluxos e ferramentas compatíveis com Linux.

O Docker não é obrigatório nas estações de desenvolvimento.

O laptop poderá manter uma instalação local do Docker como alternativa opcional para testes locais mais pesados.

#### Fonte oficial

O GitHub é a fonte oficial para:

- código-fonte;
- documentação;
- arquivos de configuração;
- definições de infraestrutura;
- scripts;
- decisões arquiteturais;
- histórico dos projetos.

A sincronização de arquivos em nuvem não substitui o Git ou o GitHub.

#### Workspace

Um workspace padronizado armazenará os projetos de desenvolvimento e os recursos de apoio.

A estrutura pretendida é:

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

Cada projeto dentro de `projects` permanece como um repositório Git independente.

O workspace poderá ser sincronizado por meio de um serviço de armazenamento em nuvem para disponibilizar os arquivos entre computadores autorizados.

O workspace local inicial poderá ser migrado para sincronização em nuvem durante uma futura sprint de infraestrutura.

#### Infraestrutura centralizada

O Homelab é o host oficial da infraestrutura.

Ele é responsável por:

- Docker Engine;
- Docker Compose;
- Portainer;
- bancos de dados;
- APIs;
- serviços de aplicações;
- deploy;
- monitoramento;
- administração da infraestrutura.

A infraestrutura não deve depender de uma estação de desenvolvimento específica.

#### Acesso remoto

O acesso remoto à infraestrutura utilizará:

- Tailscale como camada de rede privada;
- SSH como método principal de administração;
- Portainer como interface gráfica operacional.

O SSH é o canal administrativo preferencial.

O Portainer será utilizado para inspeção e gerenciamento operacional, mas as definições de infraestrutura devem permanecer versionadas sempre que possível.

#### Infraestrutura como código

Arquivos Docker Compose, configurações de deploy e scripts relacionados à infraestrutura devem ser armazenados em repositórios Git.

A infraestrutura não deve ser configurada exclusivamente por meio de ações manuais em interfaces gráficas.

#### Fluxo de desenvolvimento

O fluxo padrão será:

```text
Desenvolvimento local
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
```

#### Padrão de nomenclatura

Repositórios, diretórios, scripts, documentos e diagramas utilizarão nomes em letras minúsculas, separados por hífens, sempre que tecnicamente adequado.

Exemplo:

```text
dev-environment
development-workflow.md
configure-git.sh
```

Serão permitidas exceções para arquivos convencionais amplamente utilizados em repositórios, como:

```text
README.md
LICENSE
CHANGELOG.md
CONTRIBUTING.md
```

### Arquitetura

```mermaid
flowchart TD
    desktop[Desktop Windows + WSL]
    laptop[Laptop Windows + WSL]
    institutional[Computadores institucionais autorizados]
    github[GitHub]
    tailscale[Rede privada Tailscale]
    homelab[Homelab]
    docker[Docker Engine + Compose]
    portainer[Portainer]
    services[Bancos, APIs e serviços]

    desktop --> github
    laptop --> github
    institutional --> github

    desktop --> tailscale
    laptop --> tailscale
    institutional --> tailscale

    tailscale --> homelab
    github --> homelab

    homelab --> docker
    docker --> portainer
    docker --> services
```

### Consequências

#### Consequências positivas

- Ferramentas de desenvolvimento consistentes entre as estações.
- Redução das diferenças de configuração entre computadores.
- Separação clara entre desenvolvimento e infraestrutura.
- Administração centralizada dos serviços.
- Configuração mais simples de novas máquinas.
- Definições de infraestrutura reproduzíveis.
- Melhor documentação e rastreabilidade arquitetural.
- Maior segurança por meio de acesso remoto privado.
- Histórico e possibilidade de rollback pelo GitHub.
- Fortalecimento do portfólio técnico público e do storytelling de engenharia.

#### Consequências negativas

- O Homelab torna-se uma dependência importante da infraestrutura.
- Alguns fluxos exigem acesso de rede ao Homelab.
- A documentação e automação iniciais exigem esforço adicional.
- A sincronização em nuvem e o Git devem ser utilizados cuidadosamente para evitar conflitos.
- Diferentes ambientes operacionais exigem documentação explícita.

### Alternativas consideradas

#### Docker em todas as estações

Rejeitado como arquitetura padrão.

A instalação e operação do Docker em todas as máquinas aumentariam o esforço de manutenção, consumiriam mais recursos e poderiam criar diferenças entre os ambientes.

O Docker local permanece opcional para necessidades específicas de teste.

#### Infraestrutura diretamente nas estações de desenvolvimento

Rejeitado.

Essa abordagem vincularia o desenvolvimento de aplicações a máquinas específicas e reduziria a disponibilidade, a portabilidade e a reprodutibilidade.

#### Sincronização em nuvem como sistema de versionamento

Rejeitado.

A sincronização em nuvem melhora a disponibilidade dos arquivos, mas não oferece branches, histórico de commits, revisão de código, rollback ou gerenciamento de releases de forma confiável.

O GitHub permanece como fonte oficial.

#### Configuração manual da infraestrutura pelo Portainer

Rejeitado como método principal.

O Portainer poderá ser utilizado operacionalmente, mas as definições de infraestrutura devem ser mantidas no Git por meio do Docker Compose e de arquivos de configuração.

### Validação

Esta decisão será considerada implementada com sucesso quando:

- desktop e laptop utilizarem ferramentas de desenvolvimento consistentes;
- a autenticação do GitHub funcionar nas máquinas autorizadas;
- os projetos seguirem a estrutura de diretórios padronizada;
- o Homelab hospedar os principais serviços de infraestrutura;
- o acesso remoto utilizar Tailscale e SSH;
- as definições Docker Compose estiverem versionadas;
- a configuração de novas máquinas puder ser reproduzida pela documentação;
- a saúde do ambiente puder ser validada por scripts.

### Trabalho futuro

- Criar a documentação de configuração das estações.
- Criar a documentação do Homelab.
- Implementar scripts de validação do ambiente.
- Implementar scripts de bootstrap de máquinas.
- Documentar a migração do workspace para a nuvem.
- Melhorar a configuração do VS Code e do GitHub Copilot Chat.
- Adicionar procedimentos de segurança e backup.
- Publicar releases públicas e diários técnicos das sprints.

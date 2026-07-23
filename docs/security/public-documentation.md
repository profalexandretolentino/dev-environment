# Public Documentation Policy

> Rules for publishing reusable technical documentation without exposing private infrastructure.

[Português](#português) | [English](#english)

---

## English

### Purpose

This document defines which information may be published in this repository and which information must remain private.

The objective is to preserve:

- technical reproducibility;
- portfolio value;
- documentation quality;
- infrastructure security;
- personal privacy.

Public documentation should explain the method without exposing the real environment.

---

### Public information

The following content may be published:

- generic architecture;
- reusable installation procedures;
- standardized workflows;
- validation scripts;
- sanitized examples;
- placeholders;
- public tool references;
- general troubleshooting procedures;
- project conventions;
- templates.

Example:

```text
Windows
    │
    ▼
Ubuntu WSL
    │
    ▼
Homelab Services
```

---

### Private information

The following information must not be published:

- real hostnames;
- private IP addresses;
- internal domains;
- network topology details;
- router configuration;
- VPN configuration;
- open port inventories;
- real machine inventories;
- serial numbers;
- device identifiers;
- private infrastructure paths;
- passwords;
- access tokens;
- private keys;
- API keys;
- recovery codes;
- confidential organizational data.

---

### Sanitization

Replace real values with placeholders.

Use:

```text
<username>
<hostname>
<workstation>
<homelab-host>
<private-ip>
<internal-domain>
<repository>
<account>
<email>
```

Example:

```text
/mnt/c/Users/<username>/Documents/workspace/projects
```

Avoid:

```text
/mnt/c/Users/real-user-name/Documents/workspace/projects
```

---

### Public and private separation

The recommended structure is:

```text
Public repository
├── reusable documentation
├── generic architecture
├── scripts
├── templates
└── sanitized examples
```

```text
Private storage
├── machine inventory
├── network details
├── hostnames
├── private procedures
└── operational configuration
```

Secrets must not be stored in either repository.

They should remain in:

- credential managers;
- secret managers;
- encrypted storage;
- ignored local files.

---

### Review before publication

Before every commit or push to a public repository, review:

```bash
git status
git diff
git diff --staged
```

Search for potentially sensitive terms when necessary:

```bash
git grep -n -i "password"
git grep -n -i "token"
git grep -n -i "secret"
git grep -n -i "api_key"
git grep -n -i "private"
```

Also inspect:

- screenshots;
- terminal outputs;
- configuration examples;
- log files;
- exported reports;
- Git history.

---

### Decision rule

Before publishing technical information, ask:

> Does this content teach the process without revealing how to access or identify the real environment?

If the answer is no, the content must be sanitized or kept private.

---

### Incident response

If sensitive information is committed:

1. revoke exposed credentials;
2. generate replacements;
3. remove the information;
4. clean Git history when necessary;
5. review access logs;
6. verify repository visibility;
7. document the incident privately.

Deleting the information in a later commit is not sufficient.

---

### Checklist

Public documentation is ready when:

- real hostnames are absent;
- private IP addresses are absent;
- credentials are absent;
- private keys are absent;
- infrastructure details are generalized;
- examples use placeholders;
- validation output is sanitized;
- screenshots contain no sensitive information;
- staged changes were reviewed;
- Git history contains no exposed secrets.

---

## Português

### Objetivo

Este documento define quais informações podem ser publicadas neste repositório e quais devem permanecer privadas.

O objetivo é preservar:

- reprodutibilidade técnica;
- valor de portfólio;
- qualidade da documentação;
- segurança da infraestrutura;
- privacidade pessoal.

A documentação pública deve explicar o método sem expor o ambiente real.

---

### Informações públicas

Podem ser publicadas:

- arquitetura genérica;
- procedimentos reutilizáveis de instalação;
- fluxos padronizados;
- scripts de validação;
- exemplos sanitizados;
- placeholders;
- referências públicas de ferramentas;
- procedimentos gerais de solução de problemas;
- convenções do projeto;
- templates.

Exemplo:

```text
Windows
    │
    ▼
Ubuntu WSL
    │
    ▼
Serviços do Homelab
```

---

### Informações privadas

Não devem ser publicadas:

- hostnames reais;
- endereços IP privados;
- domínios internos;
- detalhes da topologia de rede;
- configurações do roteador;
- configurações de VPN;
- inventários de portas abertas;
- inventários reais de máquinas;
- números de série;
- identificadores de dispositivos;
- caminhos privados da infraestrutura;
- senhas;
- tokens de acesso;
- chaves privadas;
- chaves de API;
- códigos de recuperação;
- dados confidenciais de organizações.

---

### Sanitização

Substitua valores reais por placeholders.

Use:

```text
<usuario>
<hostname>
<estacao>
<host-homelab>
<ip-privado>
<dominio-interno>
<repositorio>
<conta>
<email>
```

Exemplo:

```text
/mnt/c/Users/<usuario>/Documents/workspace/projects
```

Evite:

```text
/mnt/c/Users/nome-real/Documents/workspace/projects
```

---

### Separação entre público e privado

Estrutura recomendada:

```text
Repositório público
├── documentação reutilizável
├── arquitetura genérica
├── scripts
├── templates
└── exemplos sanitizados
```

```text
Armazenamento privado
├── inventário de máquinas
├── detalhes de rede
├── hostnames
├── procedimentos privados
└── configurações operacionais
```

Segredos não devem ser armazenados em nenhum repositório.

Eles devem permanecer em:

- gerenciadores de credenciais;
- cofres de segredos;
- armazenamento criptografado;
- arquivos locais ignorados.

---

### Revisão antes da publicação

Antes de cada commit ou push público, revise:

```bash
git status
git diff
git diff --staged
```

Pesquise termos potencialmente sensíveis quando necessário:

```bash
git grep -n -i "password"
git grep -n -i "token"
git grep -n -i "secret"
git grep -n -i "api_key"
git grep -n -i "private"
```

Revise também:

- capturas de tela;
- saídas de terminal;
- exemplos de configuração;
- arquivos de log;
- relatórios exportados;
- histórico Git.

---

### Regra de decisão

Antes de publicar uma informação técnica, pergunte:

> Este conteúdo ensina o processo sem revelar como identificar ou acessar o ambiente real?

Se a resposta for não, o conteúdo deve ser sanitizado ou permanecer privado.

---

### Resposta a incidentes

Se uma informação sensível for versionada:

1. revogue as credenciais expostas;
2. gere substitutos;
3. remova a informação;
4. limpe o histórico Git quando necessário;
5. revise logs de acesso;
6. verifique a visibilidade do repositório;
7. documente o incidente de forma privada.

Excluir a informação em um commit posterior não é suficiente.

---

### Checklist

A documentação pública estará pronta quando:

- hostnames reais estiverem ausentes;
- IPs privados estiverem ausentes;
- credenciais estiverem ausentes;
- chaves privadas estiverem ausentes;
- detalhes da infraestrutura estiverem generalizados;
- exemplos utilizarem placeholders;
- resultados de validação estiverem sanitizados;
- capturas de tela não contiverem dados sensíveis;
- alterações preparadas tiverem sido revisadas;
- o histórico Git não contiver segredos expostos.

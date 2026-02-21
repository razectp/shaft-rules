<div align="center">

# 🎯 SHAFS — Guardião da Harmonia Full-Stack

**Regras de IA independentes de stack que mantêm seu backend, frontend e configurações em perfeita sincronia.**  
Funciona com as principais ferramentas de IA. Basta instalar uma vez e usar em qualquer projeto.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Supports: Claude Code](https://img.shields.io/badge/Claude_Code-✔-purple)](https://claude.ai/code)
[![Supports: Cursor](https://img.shields.io/badge/Cursor-✔-blue)](#supported-tools)
[![Supports: Windsurf](https://img.shields.io/badge/Windsurf-✔-teal)](#supported-tools)
[![Supports: Copilot](https://img.shields.io/badge/GitHub_Copilot-✔-black)](#supported-tools)

</div>

---

## O Problema

Quando você pede para a IA "adicionar uma feature de login", geralmente ela:
- Cria endpoints que o frontend não chama da forma correta.
- Duplica tipagens entre o backend e o frontend.
- Insere valores de configuração ("hardcode") em vários lugares.
- Entrega códigos que nunca foram testados de ponta a ponta (E2E).

**SHAFS resolve este problema passando para a IA um fluxo de trabalho estruturado para que ela siga todas as vezes.**

---

## Como Funciona

Toda alteração agora seguirá um ciclo fechado de 5 passos automaticamente:

```
/sync-contract → /backend-impl → /frontend-impl → /config-sync → /validate-harmony
```

| Passo | O que Acontece |
|------|-------------|
| **sync-contract** | O contrato lógico/API é criado primeiro — ele se torna o "Single Source of Truth" |
| **backend-impl** | O backend implementa exatamente o que o contrato determinou |
| **frontend-impl** | O frontend utiliza as tipagens geradas diretamente pelo contrato |
| **config-sync** | Todas as configurações e variáveis de ambiente são centralizadas |
| **validate-harmony** | Tudo é testado em conjunto antes de realizar qualquer commit |

Apenas descreva o que você quer construir. A IA cuidará de todo o resto.

---

## Instalação

### Linux / macOS

```bash
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
bash install.sh
```

Para instalar apontando para um projeto específico:
```bash
bash install.sh --target /path/to/your/project
```

### Windows (PowerShell)

```powershell
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
.\install.ps1
```

Para instalar apontando para um projeto específico:
```powershell
.\install.ps1 -Target C:\path\to\your\project
```

O instalador irá **auto detectar** as ferramentas suportadas que você possui na máquina e copiará as regras para o lugar exato.

---

## Ferramentas Suportadas

| Ferramenta | Arquivos Instalados | Detecção |
|------|----------------|-----------|
| **Antigravity / Workflows** | `.agents/workflows/*.md` + `.agents/MAIN.md` | Instalado por padrão |
| **Claude Code** | `CLAUDE.md` + `.claude/commands/*.md` | `claude` ou `claude-cli` no PATH |
| **Cursor** | `.cursor/rules/*.mdc` | Diretório `.cursor/` ou CLI `cursor` |
| **Windsurf** | `.windsurf/rules/*.md` | Diretório `.windsurf/` ou CLI `windsurf` |
| **GitHub Copilot** | `.github/copilot-instructions.md` | CLI `gh` ou diretório `.github/` |
| **Cline** | `.clinerules/*.md` | Diretório `.clinerules/` ou CLI `cline` |
| **Aider** | `CONVENTIONS.md` | CLI `aider` no PATH |
| **Codex CLI** | `.codex/*.md` | CLI `codex` / `codex-cli` ou diretório `.codex/` |
| **Gemini CLI** | `GEMINI.md` | CLI `gemini` ou `gemini-cli` no PATH |
| **Continue** | `.continue/shafs-rules.md` | Diretório `.continue/` |

---

## Como Usar

Após instalar, abra o seu projeto no seu editor favorito (com suporte à IA) e simplesmente descreva o que você quer construir:

> *"Implemente uma feature de autenticação de usuários com e-mail e senha"*

> *"Adicione um endpoint de busca de produtos contendo paginação"*

> *"Arrume o fluxo de checkout para que ele lide com erros de pagamento da maneira correta"*

A IA irá automaticamente seguir o clico do SHAFS para qualquer um dos seus pedidos.

---

## Visão Geral das Regras

```
rules/
├── MAIN.md             ← Orquestrador Mestre (carregado por todas as IAs)
├── sync-contract.md    ← Passo 1: O contrato da API como Fonte Única da Verdade
├── backend-impl.md     ← Passo 2: O Backend implementa com base no contrato
├── frontend-impl.md    ← Passo 3: O Frontend implementa de acordo com o contrato
├── config-sync.md      ← Passo 4: Centralização total das configurações
└── validate-harmony.md ← Passo 5: Testes end-to-end
```

---

## Por Que Isso Importa Para Iniciantes

A maioria dos desenvolvedores iniciantes sofrem tentando descrever funcionalidades para os Agentes de IA por não possuirem o vocabulário técnico afiado. O SHAFS resolve isso de uma forma diferente — **você não precisa de vocabulários formais**. Basta descrever com palavras simples do dia a dia o que deseja construir, que a IA vai cuidar de injetar as práticas profissionais de engenharia utilizando as diretrizes SHAFS!

Ela aprenderá:
- Como fazer as perguntas certas antes de programar
- Como manter cada camada da sua aplicação sincronizada
- Como seguir boas práticas da engenharia automaticamente
- Produzir ponta-a-ponta códigos que, de fato, funcionam

---

## Contribuindo

As regras ficam dentro de `rules/`. Cada arquivo é desenhado para ser curto e limpo — claro, direto e livre de jargões técnicos confusos. PR's são bem-vindos para apoiar novas ferramentas de IA ou para sugerir melhorias nas regras.

💖 Se esse projeto te ajudou, considere me enviar uma doação/gorjeta. Ficarei imensamente agradecido!

SOLANA: AqfVGu1CfCFWGwdrKg5dwopFEgsiXcMma6V9sj66oxts  
ETHEREUM: 0x9960DfA7f72061dbb82d6656d05E40717C1Ae220  
BITCOIN TAPROOT: bc1pv56ckjcsvzu0vxty9kudt97lgzxrjt52fdmv7h0u4k2zt6uqu9jsz6dphk  

---

<div align="center">

Feito com ❤️ para os desenvolvedores que simplesmente querem que as coisas funcionem.

</div>

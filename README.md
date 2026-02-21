<div align="center">

# 🎯 SHAFS — Full-Stack Harmony Rules

**Stack-agnostic AI rules that keep backend, frontend and config in perfect sync.**  
Works with every major AI coding tool. One install. Any project.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Supports: Claude Code](https://img.shields.io/badge/Claude_Code-✔-purple)](https://claude.ai/code)
[![Supports: Cursor](https://img.shields.io/badge/Cursor-✔-blue)](#supported-tools)
[![Supports: Windsurf](https://img.shields.io/badge/Windsurf-✔-teal)](#supported-tools)
[![Supports: Copilot](https://img.shields.io/badge/GitHub_Copilot-✔-black)](#supported-tools)

</div>

---

## The Problem

When you ask an AI to "add a login feature", it often:
- Creates endpoints the frontend doesn't call correctly
- Duplicates types between backend and frontend
- Hardcodes config values in multiple places
- Ships code that was never tested end-to-end

**SHAFS fixes this by giving the AI a structured workflow to follow every time.**

---

## How It Works

Every change follows a 5-step cycle, automatically:

```
/sync-contract → /backend-impl → /frontend-impl → /config-sync → /validate-harmony
```

| Step | What happens |
|------|-------------|
| **sync-contract** | API contract is created/updated first — single source of truth |
| **backend-impl** | Backend implements exactly what the contract defines |
| **frontend-impl** | Frontend uses types generated from the contract |
| **config-sync** | All config variables are centralized and synced |
| **validate-harmony** | Everything is tested together before any commit |

Just describe what you want to build. The AI handles the rest.

---

## Install

### Linux / macOS

```bash
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
bash install.sh
```

To install into a specific project:
```bash
bash install.sh --target /path/to/your/project
```

### Windows (PowerShell)

```powershell
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
.\install.ps1
```

To install into a specific project:
```powershell
.\install.ps1 -Target C:\path\to\your\project
```

The installer **auto-detects** which tools you have installed and copies the rules to the right place for each one.

---

## Supported Tools

| Tool | Files installed | Detection |
|------|----------------|-----------|
| **Claude Code** | `CLAUDE.md` + `.claude/commands/*.md` | `claude` in PATH |
| **Cursor** | `.cursor/rules/*.mdc` | `.cursor/` folder or `cursor` in PATH |
| **Windsurf** | `.windsurf/rules/*.md` | `.windsurf/` folder or `windsurf` in PATH |
| **GitHub Copilot** | `.github/copilot-instructions.md` | `gh` in PATH or `.github/` folder |
| **Cline** | `.clinerules/*.md` | `.clinerules/` folder or `cline` in PATH |
| **Aider** | `CONVENTIONS.md` | `aider` in PATH |
| **Gemini CLI** | `GEMINI.md` | `gemini` in PATH |
| **Continue** | `.continue/shafs-rules.md` | `.continue/` folder |

---

## Usage

After installing, open your project in any supported editor and just describe what you want:

> *"Implement a user authentication feature with email and password"*

> *"Add a product search endpoint with pagination"*

> *"Fix the checkout flow so it handles payment errors correctly"*

The AI will automatically follow the full SHAFS cycle for any of these requests.

---

## Rules Overview

```
rules/
├── MAIN.md             ← Master orchestrator (loaded by every tool)
├── sync-contract.md    ← Step 1: API contract as single source of truth
├── backend-impl.md     ← Step 2: Implement backend from contract
├── frontend-impl.md    ← Step 3: Implement frontend with generated types
├── config-sync.md      ← Step 4: Centralize all configuration
└── validate-harmony.md ← Step 5: Test everything together
```

---

## Why This Matters for Beginners

Most developers struggle to describe features to AI tools because they don't know the technical vocabulary. SHAFS solves this differently — **you don't need to know the terms**. You just describe what you want to build in plain language, and the rules tell the AI how to do it correctly.

The AI learns to:
- Ask the right questions before writing code
- Keep every layer of your app in sync
- Follow professional engineering practices automatically
- Produce code that actually works end-to-end

---

## Contributing

Rules are in `rules/`. Each file is short by design — clear, generic, and jargon-free. PRs welcome for new tool support or rule improvements.

💖 If this project helped you, consider leaving a tip. Your support is greatly appreciated!

SOLANA: AqfVGu1CfCFWGwdrKg5dwopFEgsiXcMma6V9sj66oxts
ETHEREUM: 0x9960DfA7f72061dbb82d6656d05E40717C1Ae220
BITCOIN TAPROOT: bc1pv56ckjcsvzu0vxty9kudt97lgzxrjt52fdmv7h0u4k2zt6uqu9jsz6dphk



---

<div align="center">

Made with ❤️ for developers who just want things to work.

</div>

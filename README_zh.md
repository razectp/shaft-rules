<div align="center">

# 🎯 SHAFS — 全栈和谐规则 (Full-Stack Harmony Rules)

**与技术栈无关的 AI 规则，保持后端、前端和配置的完美同步。**  
支持所有主流 AI 编码工具。只需一次安装，适用于所有项目。

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Supports: Claude Code](https://img.shields.io/badge/Claude_Code-✔-purple)](https://claude.ai/code)
[![Supports: Cursor](https://img.shields.io/badge/Cursor-✔-blue)](#supported-tools)
[![Supports: Windsurf](https://img.shields.io/badge/Windsurf-✔-teal)](#supported-tools)
[![Supports: Copilot](https://img.shields.io/badge/GitHub_Copilot-✔-black)](#supported-tools)

</div>

---

## 解决的问题

当你要求 AI “添加登录功能” 时，它经常会：
- 创建前端无法正确调用的 API 接口
- 在后端和前端之间重复定义类型
- 在多个地方硬编码配置值
- 交付未经端到端测试的代码

**SHAFS 通过为 AI 提供一套每次都必须遵循的结构化工作流来解决这个问题。**

---

## 它是如何工作的？

每个变更自动遵循 5 步循环：

```
/sync-contract → /backend-impl → /frontend-impl → /config-sync → /validate-harmony
```

| 步骤 | 详细内容 |
|------|-------------|
| **sync-contract** | 首先创建/更新 API 契约 — 它是唯一的真相来源 (Single Source of Truth) |
| **backend-impl** | 后端严格实现契约定义的内容 |
| **frontend-impl** | 前端使用由契约生成的类型进行实现 |
| **config-sync** | 所有环境变量配置集中管理并保持同步 |
| **validate-harmony** | 在任何代码提交前，前后端会进行完整的协同测试 |

只需用自然语言描述你想构建什么。AI 会处理剩下的工作。

---

## 安装

### Linux / macOS

```bash
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
bash install.sh
```

对于特定项目安装：
```bash
bash install.sh --target /path/to/your/project
```

### Windows (PowerShell)

```powershell
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
.\install.ps1
```

对于特定项目安装：
```powershell
.\install.ps1 -Target C:\path\to\your\project
```

安装程序会 **自动检测** 你系统上已安装的工具，并将 SHAFS 规则复制到相应的配置目录。

---

## 支持的工具

| 工具 | 安装的文件 | 检测方式 |
|------|----------------|-----------|
| **Antigravity / Workflows** | `.agents/workflows/*.md` + `.agents/MAIN.md` | \`/install.sh\` 将默认安装 |
| **Claude Code** | `CLAUDE.md` + `.claude/commands/*.md` | PATH中检测到 `claude` 或 `claude-cli` |
| **Cursor** | `.cursor/rules/*.mdc` | 发现了 `.cursor/` 文件夹 或 `cursor` CLI |
| **Windsurf** | `.windsurf/rules/*.md` | 发现了 `.windsurf/` 文件夹 或 `windsurf` CLI |
| **GitHub Copilot** | `.github/copilot-instructions.md` | `gh` CLI 或 `.github/` 文件夹 |
| **Cline** | `.clinerules/*.md` | 发现了 `.clinerules/` 文件夹 或 `cline` CLI |
| **Aider** | `CONVENTIONS.md` | `aider` CLI |
| **Codex CLI** | `.codex/*.md` | `codex` 或 `codex-cli` CLI 或 `.codex/` 文件夹 |
| **Gemini CLI** | `GEMINI.md` | `gemini` 或 `gemini-cli` CLI |
| **Continue** | `.continue/shafs-rules.md` | `.continue/` 文件夹 |

---

## 如何使用

安装完成后，在你支持的任何编辑器中打开项目，并直接用自然语言输入你想做的功能：

> *"实现具有电子邮件和密码登录的用户身份验证功能"*

> *"添加一个带分页的商品搜索端点"*

> *"修复结账流程以确保正确处理支付错误"*

AI 会自动在后台执行 SHAFS 工作流。

---

## 规则目录概览

```
rules/
├── MAIN.md             ← 核心编排文件 (被每个工具加载)
├── sync-contract.md    ← 第一步: 保证 API 契约作为唯一真相来源
├── backend-impl.md     ← 第二步: 从契约实现后端
├── frontend-impl.md    ← 第三步: 生成类型并实现前端
├── config-sync.md      ← 第四步: 集中所有配置
└── validate-harmony.md ← 第五步: 一起进行完整测试
```

---

## 为什么这对初学者很重要

大多数开发者在向 AI 描述功能时会感到挣扎，因为他们不知道正确的专业术语。SHAFS 解决了这个问题 —— **你不再需要硬核的知识名词了**。你只需要用日常的大白话描述要求，SHAFS 规则会自动指挥 AI 以最佳实践写出专业级代码。

AI 学会了：
- 在写代码前提出正确的问题
- 保持应用的每一层都在完全同步的状态
- 自动遵循专业的工程规范
- 交付可以端到端正常运行的代码

---

## 贡献指南

所有规则都在 `rules/` 目录下。每个文件刻意保持简短 —— 清晰、通用、且不包含复杂术语。欢迎提交 PRs 来增加对新工具的支持或者改进规则！

💖 如果这个项目帮助了你，请考虑给我们打赏。您的支持会给予我们巨大的鼓励！

SOLANA: AqfVGu1CfCFWGwdrKg5dwopFEgsiXcMma6V9sj66oxts
ETHEREUM: 0x9960DfA7f72061dbb82d6656d05E40717C1Ae220
BITCOIN TAPROOT: bc1pv56ckjcsvzu0vxty9kudt97lgzxrjt52fdmv7h0u4k2zt6uqu9jsz6dphk

---

<div align="center">

用 ❤️ 制造，致那些只求“一键生效”的开发者。

</div>

<div align="center">

# 🎯 SHAFS — Правила Full-Stack Гармонии

**AI-правила, независимые от стека, которые поддерживают идеальную синхронизацию бэкенда, фронтенда и конфигурации.**  
Работает со всеми крупными инструментами для кодинга с помощью ИИ. Одна установка. Любой проект.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Supports: Claude Code](https://img.shields.io/badge/Claude_Code-✔-purple)](https://claude.ai/code)
[![Supports: Cursor](https://img.shields.io/badge/Cursor-✔-blue)](#supported-tools)
[![Supports: Windsurf](https://img.shields.io/badge/Windsurf-✔-teal)](#supported-tools)
[![Supports: Copilot](https://img.shields.io/badge/GitHub_Copilot-✔-black)](#supported-tools)

</div>

---

## Проблема

Когда вы просите ИИ «добавить функцию авторизации», он часто:
- Создает эндпоинты, которые фронтенд вызывает некорректно
- Дублирует типы данных между бэкендом и фронтендом
- Хардкодит параметры конфигурации в нескольких местах
- Доставляет код, который никогда не тестировался от начала до конца

**SHAFS решает эту проблему, предлагая ИИ структурированный процесс, которому нужно следовать каждый раз.**

---

## Как это работает

Любое изменение автоматически проходит 5-этапный цикл:

```
/sync-contract → /backend-impl → /frontend-impl → /config-sync → /validate-harmony
```

| Шаг | Что происходит |
|------|-------------|
| **sync-contract** | Сначала создается/обновляется контракт API — единственный источник правды (Single Source of Truth) |
| **backend-impl** | Бэкенд реализует именно то, что определено в контракте |
| **frontend-impl** | Фронтенд использует типы, сгенерированные из контракта |
| **config-sync** | Все переменные конфигурации централизованы и синхронизированы |
| **validate-harmony** | Всё тестируется вместе перед любым коммитом |

Просто опишите, что вы хотите создать. ИИ сделает всё остальное.

---

## Установка

### Linux / macOS

```bash
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
bash install.sh
```

Установка в конкретный проект:
```bash
bash install.sh --target /path/to/your/project
```

### Windows (PowerShell)

```powershell
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
.\install.ps1
```

Установка в конкретный проект:
```powershell
.\install.ps1 -Target C:\path\to\your\project
```

Установщик **автоматически распознает**, какие инструменты у вас установлены, и копирует правила в нужные места.

---

## Поддерживаемые инструменты

| Инструмент | Устанавливаемые файлы | Обнаружение |
|------|----------------|-----------|
| **Antigravity / Workflows** | `.agents/workflows/*.md` + `.agents/MAIN.md` | Устанавливается по умолчанию |
| **Claude Code** | `CLAUDE.md` + `.claude/commands/*.md` | `claude` или `claude-cli` в PATH |
| **Cursor** | `.cursor/rules/*.mdc` | Папка `.cursor/` или `cursor` в PATH |
| **Windsurf** | `.windsurf/rules/*.md` | Папка `.windsurf/` или `windsurf` в PATH |
| **GitHub Copilot** | `.github/copilot-instructions.md` | `gh` в PATH или папка `.github/` |
| **Cline** | `.clinerules/*.md` | Папка `.clinerules/` или `cline` в PATH |
| **Aider** | `CONVENTIONS.md` | `aider` в PATH |
| **Codex CLI** | `.codex/*.md` | `codex` / `codex-cli` в PATH или папка `.codex/` |
| **Gemini CLI** | `GEMINI.md` | `gemini` или `gemini-cli` в PATH |
| **Continue** | `.continue/shafs-rules.md` | Папка `.continue/` |

---

## Использование

После установки откройте проект в любом поддерживаемом редакторе и просто опишите, что вам нужно:

> *"Реализуй функцию аутентификации пользователя по email и паролю"*

> *"Добавь эндпоинт поиска товаров с пагинацией"*

> *"Исправь процесс оплаты, чтобы он корректно обрабатывал ошибки"*

ИИ автоматически будет следовать полному циклу SHAFS для любого из этих запросов.

---

## Обзор правил

```
rules/
├── MAIN.md             ← Главный оркестратор (загружается каждым инструментом)
├── sync-contract.md    ← Шаг 1: Контракт API как единственный источник правды
├── backend-impl.md     ← Шаг 2: Реализация бэкенда из контракта
├── frontend-impl.md    ← Шаг 3: Реализация фронтенда с генерацией типов
├── config-sync.md      ← Шаг 4: Централизация всей конфигурации
└── validate-harmony.md ← Шаг 5: Совместное тестирование
```

---

## Внесите вклад

Правила находятся в папке `rules/`. Каждый файл умышленно короток — ясный, общий, без излишнего жаргона. PR приветствуются!

💖 Если этот проект помог вам, пожалуйста, поддержите нас донатом. Ваша поддержка бесценна!

SOLANA: AqfVGu1CfCFWGwdrKg5dwopFEgsiXcMma6V9sj66oxts  
ETHEREUM: 0x9960DfA7f72061dbb82d6656d05E40717C1Ae220  
BITCOIN TAPROOT: bc1pv56ckjcsvzu0vxty9kudt97lgzxrjt52fdmv7h0u4k2zt6uqu9jsz6dphk  

---

<div align="center">

Сделано с ❤️ для разработчиков, которые просто хотят, чтобы всё работало.

</div>

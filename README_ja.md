<div align="center">

# 🎯 SHAFS — フルスタック・ハーモニールール (Full-Stack Harmony Rules)

**スタックに依存しないAIルールで、バックエンド、フロントエンド、設定の完全な同期を保ちます。**  
主要なAIコーディングツールと連動し、一度のインストールでどのプロジェクトでも動作します。

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Supports: Claude Code](https://img.shields.io/badge/Claude_Code-✔-purple)](https://claude.ai/code)
[![Supports: Cursor](https://img.shields.io/badge/Cursor-✔-blue)](#supported-tools)
[![Supports: Windsurf](https://img.shields.io/badge/Windsurf-✔-teal)](#supported-tools)
[![Supports: Copilot](https://img.shields.io/badge/GitHub_Copilot-✔-black)](#supported-tools)

</div>

---

## 課題

AIに「ログイン機能を追加して」と依頼すると、よく以下のような問題が起きます：
- フロントエンドが正しく呼び出せないエンドポイントを作成する
- バックエンドとフロントエンド間で型定義を二重化する
- 設定値を複数の場所にハードコードする
- エンドツーエンドのテストがされていないコードを出力する

**SHAFSは、毎回AIに従わせる構造化されたワークフローを提供することで、これを解決します。**

---

## 仕組み

すべての変更は自動的に5段階のサイクルに従います：

```
/sync-contract → /backend-impl → /frontend-impl → /config-sync → /validate-harmony
```

| ステップ | 内容 |
|------|-------------|
| **sync-contract** | 第一にAPI規約の作成/更新 — 唯一の真実となる情報源 (Single Source of Truth) |
| **backend-impl** | 規約で定義された内容と全く同じようにバックエンドを実装 |
| **frontend-impl** | 規約から生成された型定義を使ってフロントエンドを実装 |
| **config-sync** | すべての設定変数（Config）を一元化して同期 |
| **validate-harmony** | コミットする前に全体を通してテスト検証する |

構築したいものを説明するだけです。残りの作業はAIが行います。

---

## インストール

### Linux / macOS

```bash
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
bash install.sh
```

プロジェクトを指定してインストール：
```bash
bash install.sh --target /path/to/your/project
```

### Windows (PowerShell)

```powershell
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
.\install.ps1
```

プロジェクトを指定してインストール：
```powershell
.\install.ps1 -Target C:\path\to\your\project
```

インストーラーはインストールされているツールを**自動検出**し、各ツールに応じた正しい場所にルールをコピーします。

---

## 対応ツール

| ツール | インストール先ファイル | 検出方法 |
|------|----------------|-----------|
| **Antigravity / Workflows** | `.agents/workflows/*.md` + `.agents/MAIN.md` | インストーラーによるデフォルト |
| **Claude Code** | `CLAUDE.md` + `.claude/commands/*.md` | PATHの `claude` または `claude-cli` |
| **Cursor** | `.cursor/rules/*.mdc` | `.cursor/` フォルダ か `cursor` CLI |
| **Windsurf** | `.windsurf/rules/*.md` | `.windsurf/` フォルダ か `windsurf` CLI |
| **GitHub Copilot** | `.github/copilot-instructions.md` | PATHの `gh` か `.github/` フォルダ |
| **Cline** | `.clinerules/*.md` | `.clinerules/` フォルダ か `cline` CLI |
| **Aider** | `CONVENTIONS.md` | PATHの `aider` |
| **Codex CLI** | `.codex/*.md` | PATHの `codex` / `codex-cli` か `.codex/` |
| **Gemini CLI** | `GEMINI.md` | PATHの `gemini` か `gemini-cli` |
| **Continue** | `.continue/shafs-rules.md` | `.continue/` フォルダ |

---

## 使い方

インストール後、サポートされているエディタでプロジェクトを開き、要件を言葉で説明するだけです：

> *"メールとパスワードを使ったユーザー認証機能を実装して"*

> *"ページネーション付きの製品検索エンドポイントを追加して"*

> *"決済エラーを正しく処理できるよう、チェックアウトのフローを修正して"*

これらの要求に対して、AIは自動的に完全なSHAFSサイクルを実行します。

---

## 貢献

ルールは `rules/` にあります。各ファイルは仕様により意図的に短く、明確で専門用語を含まないように作られています。新しいツールのサポートやルールの改善に関するPRは歓迎します！

💖 このプロジェクトが役に立ったと感じた場合は、ご支援（投げ銭）を検討ください。皆様のサポートが大きな力になります！

SOLANA: AqfVGu1CfCFWGwdrKg5dwopFEgsiXcMma6V9sj66oxts  
ETHEREUM: 0x9960DfA7f72061dbb82d6656d05E40717C1Ae220  
BITCOIN TAPROOT: bc1pv56ckjcsvzu0vxty9kudt97lgzxrjt52fdmv7h0u4k2zt6uqu9jsz6dphk  

---

<div align="center">

とにかくきちんと動くものを作りたい開発者のために ❤️ を込めて。

</div>

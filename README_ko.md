<div align="center">

# 🎯 SHAFS — 풀스택 하모니 규칙 (Full-Stack Harmony Rules)

**백엔드, 프론트엔드 및 설정을 완벽하게 동기화 상태로 유지하는 스택에 구애받지 않는 AI 규칙입니다.**  
모든 주요 AI 코딩 도구와 연동됩니다. 한 번의 설치로 모든 프로젝트에 적용하세요.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Supports: Claude Code](https://img.shields.io/badge/Claude_Code-✔-purple)](https://claude.ai/code)
[![Supports: Cursor](https://img.shields.io/badge/Cursor-✔-blue)](#supported-tools)
[![Supports: Windsurf](https://img.shields.io/badge/Windsurf-✔-teal)](#supported-tools)
[![Supports: Copilot](https://img.shields.io/badge/GitHub_Copilot-✔-black)](#supported-tools)

</div>

---

## 해결하려는 문제점

AI에게 "로그인 기능 추가해 줘"라고 요청하면 종종 다음과 같은 문제가 발생합니다:
- 프론트엔드에서 정상적으로 호출할 수 없는 엔드포인트 생성
- 백엔드와 프론트엔드 간의 데이터 타입 중복 정의
- 여러 위치에 설정 값을 하드코딩
- 엔드투엔드 테스트를 거치지 않은 코드 배포

**SHAFS는 매번 AI가 따라야 할 체계적인 워크플로를 제공하여 이 문제를 해결합니다.**

---

## 작동 방식

모든 변경 사항은 자동으로 5단계 사이클을 따릅니다:

```
/sync-contract → /backend-impl → /frontend-impl → /config-sync → /validate-harmony
```

| 단계 | 발생 내용 |
|------|-------------|
| **sync-contract** | API 계약이 첫 번째로 생성/업데이트됩니다 — 유일한 진실의 원천(Single Source of Truth) |
| **backend-impl** | 백엔드는 계약이 정의한 내용을 정확히 구현합니다 |
| **frontend-impl** | 프론트엔드는 계약에서 생성된 타입을 사용합니다 |
| **config-sync** | 모든 설정 변수는 중앙 집중화 및 동기화됩니다 |
| **validate-harmony** | 커밋을 하기 전 모든 요소가 완전하게 통합 테스트됩니다 |

구축할 내용을 설명하기만 하면 됩니다. 나머지는 AI가 알아서 처리합니다.

---

## 설치

### Linux / macOS

```bash
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
bash install.sh
```

특정 프로젝트에 설치하려면:
```bash
bash install.sh --target /path/to/your/project
```

### Windows (PowerShell)

```powershell
git clone https://github.com/razectp/shaft-rules.git
cd shafs-rules
.\install.ps1
```

특정 프로젝트에 설치하려면:
```powershell
.\install.ps1 -Target C:\path\to\your\project
```

설치 프로그램은 설치된 도구를 **자동 감지**하고 올바른 위치에 규칙을 복사합니다.

---

## 지원되는 도구

| 도구 | 설치되는 파일 | 감지 방식 |
|------|----------------|-----------|
| **Antigravity / Workflows** | `.agents/workflows/*.md` + `.agents/MAIN.md` | 기본 설치됨 |
| **Claude Code** | `CLAUDE.md` + `.claude/commands/*.md` | PATH 내의 `claude` 또는 `claude-cli` |
| **Cursor** | `.cursor/rules/*.mdc` | `.cursor/` 폴더 또는 `cursor` CLI |
| **Windsurf** | `.windsurf/rules/*.md` | `.windsurf/` 폴더 또는 `windsurf` CLI |
| **GitHub Copilot** | `.github/copilot-instructions.md` | PATH 내 `gh` 또는 `.github/` 폴더 |
| **Cline** | `.clinerules/*.md` | `.clinerules/` 폴더 또는 `cline` CLI |
| **Aider** | `CONVENTIONS.md` | PATH 내의 `aider` |
| **Codex CLI** | `.codex/*.md` | PATH 내의 `codex` / `codex-cli` 혹은 `.codex/` |
| **Gemini CLI** | `GEMINI.md` | PATH 내의 `gemini` 또는 `gemini-cli` |
| **Continue** | `.continue/shafs-rules.md` | `.continue/` 폴더 |

---

## 사용법

설치 후 지원되는 편집기에서 프로젝트를 열고 필요한 사항을 설명하기만 하면 됩니다:

> *"이메일과 비밀번호를 이용한 사용자 인증 기능을 구현해 줘"*

> *"페이지네이션이 지원되는 상품 검색 엔드포인트를 추가해 줘"*

> *"결제 오류를 제대로 처리할 수 있도록 체크아웃 흐름을 수정해 줘"*

AI는 이러한 모든 요청에 대해 완전한 SHAFS 사이클을 자동으로 따릅니다.

---

## 규칙 개요

```
rules/
├── MAIN.md             ← 마스터 오케스트레이터 (모든 도구에서 호출)
├── sync-contract.md    ← 1단계: API 계약을 유일한 정보 출처로 사용
├── backend-impl.md     ← 2단계: 계약에서 백엔드 구현
├── frontend-impl.md    ← 3단계: 생성된 타입으로 프론트엔드 구현
├── config-sync.md      ← 4단계: 모든 설정의 중앙화
└── validate-harmony.md ← 5단계: 전체 테스트
```

---

## 💖 기여하기

모든 규칙은 `rules/` 디렉토리에 있습니다. 각 파일은 의도적으로 짧게 작성되었으며, 명쾌하고 범용적이며 전문 용어가 없습니다. 새로운 도구 지원이나 규칙 개선을 위한 PR을 환영합니다!

해당 프로젝트가 도움이 되었다면 약간의 팁을 후원해 주세요. 여러분의 관심이 큰 도움이 됩니다!

SOLANA: AqfVGu1CfCFWGwdrKg5dwopFEgsiXcMma6V9sj66oxts  
ETHEREUM: 0x9960DfA7f72061dbb82d6656d05E40717C1Ae220  
BITCOIN TAPROOT: bc1pv56ckjcsvzu0vxty9kudt97lgzxrjt52fdmv7h0u4k2zt6uqu9jsz6dphk  

---

<div align="center">

단지 코드들이 정상적으로 돌아가기만을 원하는 개발자들을 위해 ❤️ 로 만들었습니다.

</div>

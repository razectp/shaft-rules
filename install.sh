#!/usr/bin/env bash
# ============================================================
# SHAFS — Full-Stack Harmony Rules Installer
# Supports: Antigravity, Claude Code, Cursor, Windsurf, Copilot, Cline,
# Aider, Gemini CLI, Codex CLI, Continue
# Usage: bash install.sh [--target /path/to/project]
# ============================================================
set -euo pipefail
# ── Colors ───────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; BOLD='\033[1m'; RESET='\033[0m'
ok() { echo -e "${GREEN} ✔${RESET} $*"; }
info() { echo -e "${CYAN} →${RESET} $*"; }
warn() { echo -e "${YELLOW} ⚠${RESET} $*"; }
fail() { echo -e "${RED} ✖${RESET} $*"; exit 1; }
hdr() { echo -e "\n${BOLD}${CYAN}$*${RESET}"; }
# ── Args ─────────────────────────────────────────────────────
TARGET_DIR="$(pwd)"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --target|-t) TARGET_DIR="$2"; shift 2 ;;
    --help|-h)
      echo "Usage: bash install.sh [--target /path/to/project]"
      exit 0 ;;
    *) fail "Unknown argument: $1" ;;
  esac
done
RULES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/rules"
[[ -d "$RULES_DIR" ]] || fail "rules/ directory not found next to install.sh"
hdr "SHAFS Rules Installer"
info "Source: $RULES_DIR"
info "Target: $TARGET_DIR"
installed=0
# ── Helper ───────────────────────────────────────────────────
install_file() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" ]]; then
    warn "Already exists, skipping: $dst"
  else
    cp "$src" "$dst"
    ok "Installed → $dst"
    (( installed++ )) || true
  fi
}
install_workflow() {
  local src="$1" dst="$2" desc="$3"
  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" ]]; then
    warn "Already exists, skipping: $dst"
  else
    {
      echo "---"
      echo "description: $desc"
      echo "---"
      cat "$src"
    } > "$dst"
    ok "Installed Workflow → $dst"
    (( installed++ )) || true
  fi
}
concat_rules() {
  # Merge all rule files into one file for tools that expect a single file
  local dst="$1"
  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" ]]; then
    warn "Already exists, skipping: $dst"
    return
  fi
  {
    cat "$RULES_DIR/MAIN.md"
    echo -e "\n---\n"
    for f in sync-contract backend-impl frontend-impl config-sync validate-harmony; do
      cat "$RULES_DIR/$f.md"
      echo -e "\n---\n"
    done
  } > "$dst"
  ok "Installed → $dst"
  (( installed++ )) || true
}
# ── Claude Code ──────────────────────────────────────────────
hdr "Claude Code"
if command -v claude &>/dev/null || command -v claude-cli &>/dev/null; then
  CLAUDE_DIR="$TARGET_DIR/.claude/commands"
  mkdir -p "$CLAUDE_DIR"
  for f in sync-contract backend-impl frontend-impl config-sync validate-harmony; do
    install_file "$RULES_DIR/$f.md" "$CLAUDE_DIR/$f.md"
  done
  install_file "$RULES_DIR/MAIN.md" "$TARGET_DIR/CLAUDE.md"
else
  warn "claude or claude-cli not found — skipping (install: npm i -g @anthropic-ai/claude-code)"
fi
# ── Cursor ───────────────────────────────────────────────────
hdr "Cursor"
CURSOR_DIR="$TARGET_DIR/.cursor/rules"
if [[ -d "$TARGET_DIR/.cursor" ]] || command -v cursor &>/dev/null; then
  mkdir -p "$CURSOR_DIR"
  for f in MAIN sync-contract backend-impl frontend-impl config-sync validate-harmony; do
    src_name="${f}.md"
    dst_name="${f}.mdc"
    install_file "$RULES_DIR/$src_name" "$CURSOR_DIR/$dst_name"
  done
else
  warn "Cursor not detected — skipping"
fi
# ── Windsurf ─────────────────────────────────────────────────
hdr "Windsurf"
WINDSURF_DIR="$TARGET_DIR/.windsurf/rules"
if [[ -d "$TARGET_DIR/.windsurf" ]] || command -v windsurf &>/dev/null; then
  mkdir -p "$WINDSURF_DIR"
  for f in MAIN sync-contract backend-impl frontend-impl config-sync validate-harmony; do
    install_file "$RULES_DIR/$f.md" "$WINDSURF_DIR/$f.md"
  done
else
  warn "Windsurf not detected — skipping"
fi
# ── GitHub Copilot ───────────────────────────────────────────
hdr "GitHub Copilot"
COPILOT_FILE="$TARGET_DIR/.github/copilot-instructions.md"
if command -v gh &>/dev/null || [[ -d "$TARGET_DIR/.github" ]]; then
  concat_rules "$COPILOT_FILE"
else
  warn "GitHub CLI / .github not detected — skipping"
fi
# ── Cline ────────────────────────────────────────────────────
hdr "Cline"
CLINE_DIR="$TARGET_DIR/.clinerules"
if [[ -d "$CLINE_DIR" ]] || command -v cline &>/dev/null; then
  mkdir -p "$CLINE_DIR"
  for f in MAIN sync-contract backend-impl frontend-impl config-sync validate-harmony; do
    install_file "$RULES_DIR/$f.md" "$CLINE_DIR/$f.md"
  done
else
  warn "Cline not detected — skipping"
fi
# ── Aider ────────────────────────────────────────────────────
hdr "Aider"
if command -v aider &>/dev/null; then
  concat_rules "$TARGET_DIR/CONVENTIONS.md"
else
  warn "aider not found — skipping (install: pip install aider-chat)"
fi
# ── Gemini CLI ───────────────────────────────────────────────
hdr "Gemini CLI"
if command -v gemini &>/dev/null || command -v gemini-cli &>/dev/null; then
  install_file "$RULES_DIR/MAIN.md" "$TARGET_DIR/GEMINI.md"
else
  warn "Gemini CLI not detected — skipping"
fi
# ── Antigravity + Workflows ──────────────────────────────────
hdr "Antigravity + Workflows"
ANTIGRAVITY_DIR="$TARGET_DIR/.agents"
ANTIGRAVITY_WF_DIR="$ANTIGRAVITY_DIR/workflows"
mkdir -p "$ANTIGRAVITY_WF_DIR"
install_workflow "$RULES_DIR/sync-contract.md" "$ANTIGRAVITY_WF_DIR/sync-contract.md" "SYNC-CONTRACT (Single Source of Truth)"
install_workflow "$RULES_DIR/backend-impl.md" "$ANTIGRAVITY_WF_DIR/backend-impl.md" "BACKEND-IMPL (qualquer linguagem/framework)"
install_workflow "$RULES_DIR/frontend-impl.md" "$ANTIGRAVITY_WF_DIR/frontend-impl.md" "FRONTEND-IMPL (qualquer framework)"
install_workflow "$RULES_DIR/config-sync.md" "$ANTIGRAVITY_WF_DIR/config-sync.md" "CONFIG-SYNC (echo perfeito)"
install_workflow "$RULES_DIR/validate-harmony.md" "$ANTIGRAVITY_WF_DIR/validate-harmony.md" "VALIDATE-HARMONY (garantia de alinhamento)"
install_file "$RULES_DIR/MAIN.md" "$ANTIGRAVITY_DIR/MAIN.md"

# ── Codex CLI ────────────────────────────────────────────────
hdr "Codex CLI"
CODEX_DIR="$TARGET_DIR/.codex"
if [[ -d "$CODEX_DIR" ]] || command -v codex &>/dev/null || command -v codex-cli &>/dev/null; then
  mkdir -p "$CODEX_DIR"
  for f in MAIN sync-contract backend-impl frontend-impl config-sync validate-harmony; do
    install_file "$RULES_DIR/$f.md" "$CODEX_DIR/$f.md"
  done
else
  warn "Codex CLI not detected — skipping"
fi

# ── Continue ─────────────────────────────────────────────────
hdr "Continue"
CONTINUE_DIR="$TARGET_DIR/.continue"
if [[ -d "$CONTINUE_DIR" ]]; then
  concat_rules "$CONTINUE_DIR/shafs-rules.md"
else
  warn "Continue not detected — skipping"
fi
# ── Summary ──────────────────────────────────────────────────
echo ""
if (( installed > 0 )); then
  echo -e "${GREEN}${BOLD}✔ Done! $installed file(s) installed.${RESET}"
  echo -e " Open your project in any supported editor and start with:\n"
  echo -e " ${CYAN}\"Implement a user authentication feature\"${RESET}\n"
  echo -e " The agent will automatically follow the full SHAFS cycle."
else
  echo -e "${YELLOW}Nothing was installed — all files already existed or no tools were detected.${RESET}"
fi

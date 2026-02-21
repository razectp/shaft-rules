# ============================================================
# SHAFS — Full-Stack Harmony Rules Installer (PowerShell)
# Supports: Antigravity, Claude Code, Cursor, Windsurf, Copilot, Cline,
#           Aider, Gemini CLI, Codex CLI, Continue
# Usage:  .\install.ps1 [-Target C:\path\to\project]
# ============================================================

param(
  [string]$Target = (Get-Location).Path,
  [switch]$Help
)

if ($Help) {
  Write-Host "Usage: .\install.ps1 [-Target C:\path\to\project]"
  exit 0
}

$RulesDir = Join-Path $PSScriptRoot "rules"
if (-not (Test-Path $RulesDir)) {
  Write-Error "rules/ directory not found next to install.ps1"; exit 1
}

$Installed = 0

# ── Helpers ──────────────────────────────────────────────────
function Write-Ok   { param($msg) Write-Host "  " -NoNewline; Write-Host "✔" -ForegroundColor Green -NoNewline; Write-Host "  $msg" }
function Write-Info { param($msg) Write-Host "  " -NoNewline; Write-Host "→" -ForegroundColor Cyan -NoNewline;  Write-Host "  $msg" }
function Write-Warn { param($msg) Write-Host "  " -NoNewline; Write-Host "⚠" -ForegroundColor Yellow -NoNewline; Write-Host "  $msg" }
function Write-Hdr  { param($msg) Write-Host "`n$msg" -ForegroundColor Cyan }

function Install-File {
  param([string]$Src, [string]$Dst)
  $dir = Split-Path $Dst -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
  if (Test-Path $Dst) {
    Write-Warn "Already exists, skipping: $Dst"
  } else {
    Copy-Item $Src $Dst
    Write-Ok "Installed → $Dst"
    $script:Installed++
  }
}

function Install-Workflow {
  param([string]$Src, [string]$Dst, [string]$Desc)
  $dir = Split-Path $Dst -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
  if (Test-Path $Dst) {
    Write-Warn "Already exists, skipping: $Dst"
  } else {
    $content = "---`ndescription: $Desc`n---`n"
    $content += Get-Content $Src -Raw
    Set-Content -Path $Dst -Value $content -Encoding UTF8
    Write-Ok "Installed Workflow → $Dst"
    $script:Installed++
  }
}

function Concat-Rules {
  param([string]$Dst)
  $dir = Split-Path $Dst -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
  if (Test-Path $Dst) { Write-Warn "Already exists, skipping: $Dst"; return }
  $content = Get-Content "$RulesDir\MAIN.md" -Raw
  foreach ($f in @("sync-contract","backend-impl","frontend-impl","config-sync","validate-harmony")) {
    $content += "`n---`n"
    $content += Get-Content "$RulesDir\$f.md" -Raw
    $content += "`n---`n"
  }
  Set-Content -Path $Dst -Value $content -Encoding UTF8
  Write-Ok "Installed → $Dst"
  $script:Installed++
}

function Command-Exists {
  param([string]$cmd)
  return ($null -ne (Get-Command $cmd -ErrorAction SilentlyContinue))
}

$ruleFiles = @("sync-contract","backend-impl","frontend-impl","config-sync","validate-harmony")

# ── Header ───────────────────────────────────────────────────
Write-Host "`nSHAFS Rules Installer" -ForegroundColor Cyan -NoNewline
Write-Host " (PowerShell)`n"
Write-Info "Source:  $RulesDir"
Write-Info "Target:  $Target"

# ── Claude Code ──────────────────────────────────────────────
Write-Hdr "Claude Code"
if ((Command-Exists "claude") -or (Command-Exists "claude-cli")) {
  $claudeDir = Join-Path $Target ".claude\commands"
  foreach ($f in $ruleFiles) { Install-File "$RulesDir\$f.md" "$claudeDir\$f.md" }
  Install-File "$RulesDir\MAIN.md" (Join-Path $Target "CLAUDE.md")
} else { Write-Warn "claude or claude-cli not found — skipping (install: npm i -g @anthropic-ai/claude-code)" }

# ── Cursor ───────────────────────────────────────────────────
Write-Hdr "Cursor"
$cursorBase = Join-Path $Target ".cursor"
if ((Test-Path $cursorBase) -or (Command-Exists "cursor")) {
  foreach ($f in (@("MAIN") + $ruleFiles)) {
    Install-File "$RulesDir\$f.md" (Join-Path $Target ".cursor\rules\$f.mdc")
  }
} else { Write-Warn "Cursor not detected — skipping" }

# ── Windsurf ─────────────────────────────────────────────────
Write-Hdr "Windsurf"
$windsurfBase = Join-Path $Target ".windsurf"
if ((Test-Path $windsurfBase) -or (Command-Exists "windsurf")) {
  foreach ($f in (@("MAIN") + $ruleFiles)) {
    Install-File "$RulesDir\$f.md" (Join-Path $Target ".windsurf\rules\$f.md")
  }
} else { Write-Warn "Windsurf not detected — skipping" }

# ── GitHub Copilot ───────────────────────────────────────────
Write-Hdr "GitHub Copilot"
$githubDir = Join-Path $Target ".github"
if ((Test-Path $githubDir) -or (Command-Exists "gh")) {
  Concat-Rules (Join-Path $Target ".github\copilot-instructions.md")
} else { Write-Warn "GitHub CLI / .github not detected — skipping" }

# ── Cline ────────────────────────────────────────────────────
Write-Hdr "Cline"
$clineDir = Join-Path $Target ".clinerules"
if ((Test-Path $clineDir) -or (Command-Exists "cline")) {
  foreach ($f in (@("MAIN") + $ruleFiles)) {
    Install-File "$RulesDir\$f.md" (Join-Path $clineDir "$f.md")
  }
} else { Write-Warn "Cline not detected — skipping" }

# ── Aider ────────────────────────────────────────────────────
Write-Hdr "Aider"
if (Command-Exists "aider") {
  Concat-Rules (Join-Path $Target "CONVENTIONS.md")
} else { Write-Warn "aider not found — skipping (install: pip install aider-chat)" }

# ── Gemini CLI ───────────────────────────────────────────────
Write-Hdr "Gemini CLI"
if ((Command-Exists "gemini") -or (Command-Exists "gemini-cli")) {
  Install-File "$RulesDir\MAIN.md" (Join-Path $Target "GEMINI.md")
} else { Write-Warn "Gemini CLI not detected — skipping" }

# ── Antigravity + Workflows ──────────────────────────────────
Write-Hdr "Antigravity + Workflows"
$antigravityDir = Join-Path $Target ".agents"
$antigravityWfDir = Join-Path $antigravityDir "workflows"
if (-not (Test-Path $antigravityWfDir)) { New-Item -ItemType Directory -Path $antigravityWfDir -Force | Out-Null }
Install-Workflow "$RulesDir\sync-contract.md" (Join-Path $antigravityWfDir "sync-contract.md") "SYNC-CONTRACT (Single Source of Truth)"
Install-Workflow "$RulesDir\backend-impl.md" (Join-Path $antigravityWfDir "backend-impl.md") "BACKEND-IMPL (qualquer linguagem/framework)"
Install-Workflow "$RulesDir\frontend-impl.md" (Join-Path $antigravityWfDir "frontend-impl.md") "FRONTEND-IMPL (qualquer framework)"
Install-Workflow "$RulesDir\config-sync.md" (Join-Path $antigravityWfDir "config-sync.md") "CONFIG-SYNC (echo perfeito)"
Install-Workflow "$RulesDir\validate-harmony.md" (Join-Path $antigravityWfDir "validate-harmony.md") "VALIDATE-HARMONY (garantia de alinhamento)"
Install-File "$RulesDir\MAIN.md" (Join-Path $antigravityDir "MAIN.md")

# ── Codex CLI ────────────────────────────────────────────────
Write-Hdr "Codex CLI"
$codexDir = Join-Path $Target ".codex"
if ((Test-Path $codexDir) -or (Command-Exists "codex") -or (Command-Exists "codex-cli")) {
  foreach ($f in (@("MAIN") + $ruleFiles)) {
    Install-File "$RulesDir\$f.md" (Join-Path $codexDir "$f.md")
  }
} else { Write-Warn "Codex CLI not detected — skipping" }

# ── Continue ─────────────────────────────────────────────────
Write-Hdr "Continue"
$continueDir = Join-Path $Target ".continue"
if (Test-Path $continueDir) {
  Concat-Rules (Join-Path $continueDir "shafs-rules.md")
} else { Write-Warn "Continue not detected — skipping" }

# ── Summary ──────────────────────────────────────────────────
Write-Host ""
if ($Installed -gt 0) {
  Write-Host "✔ Done! $Installed file(s) installed." -ForegroundColor Green
  Write-Host ""
  Write-Host "  Open your project in any supported editor and try:" -ForegroundColor White
  Write-Host '  "Implement a user authentication feature"' -ForegroundColor Cyan
  Write-Host ""
  Write-Host "  The agent will automatically follow the full SHAFS cycle." -ForegroundColor White
} else {
  Write-Host "Nothing was installed — all files already existed or no tools were detected." -ForegroundColor Yellow
}

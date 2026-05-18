#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="${1:-all}"

install_incremental() {
  local source_dir="$1"
  local target_home="$2"
  local label="$3"
  local target_dir="$target_home/skills"
  local backup_dir="$target_home/skills.backup.$(date +%Y%m%d-%H%M%S)"

  if [[ ! -d "$source_dir" ]]; then
    echo "Skipping $label: source directory not found: $source_dir"
    return
  fi

  mkdir -p "$target_home" "$target_dir"

  if [[ -n "$(find "$target_dir" -mindepth 1 -maxdepth 1 2>/dev/null)" ]]; then
    cp -a "$target_dir" "$backup_dir"
    echo "Backed up existing $label skills to: $backup_dir"
  fi

  if command -v rsync >/dev/null 2>&1; then
    rsync -a "$source_dir"/ "$target_dir"/
  else
    cp -a "$source_dir"/. "$target_dir"/
  fi

  echo "Incrementally installed $label skills to: $target_dir"
}

case "$MODE" in
  all)
    install_incremental "$REPO_ROOT/codex-skills" "${CODEX_HOME:-$HOME/.codex}" "Codex"
    install_incremental "$REPO_ROOT/claude-skills" "${CLAUDE_HOME:-$HOME/.claude}" "Claude"
    ;;
  codex)
    install_incremental "$REPO_ROOT/codex-skills" "${CODEX_HOME:-$HOME/.codex}" "Codex"
    ;;
  claude)
    install_incremental "$REPO_ROOT/claude-skills" "${CLAUDE_HOME:-$HOME/.claude}" "Claude"
    ;;
  *)
    echo "Usage: ./install.sh [all|codex|claude]" >&2
    exit 1
    ;;
esac

echo "Done. Restart Codex or Claude Code so the skills list reloads."

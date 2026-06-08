#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILL_NAME="go-backend-resume-coach"
FORCE_INSTALL=0

for arg in "$@"; do
  case "$arg" in
    --force) FORCE_INSTALL=1 ;;
    *) echo "Unknown argument: $arg" >&2; exit 2 ;;
  esac
done

install_symlink() {
  local target_dir="$1"
  local target="$target_dir/$SKILL_NAME"

  mkdir -p "$target_dir"

  if [[ -L "$target" ]]; then
    ln -sfn "$SKILL_DIR" "$target"
    echo "Updated symlink: $target -> $SKILL_DIR"
    return
  fi

  if [[ -e "$target" ]]; then
    echo "Refusing to overwrite existing non-symlink path: $target" >&2
    echo "Remove it manually or back it up, then rerun this script." >&2
    return 1
  fi

  ln -s "$SKILL_DIR" "$target"
  echo "Installed symlink: $target -> $SKILL_DIR"
}

install_claude_command() {
  local command_dir="$HOME/.claude/commands"
  local command_file="$command_dir/$SKILL_NAME.md"

  mkdir -p "$command_dir"

  if [[ -e "$command_file" && ! -f "$command_file" ]]; then
    echo "Refusing to overwrite non-file command path: $command_file" >&2
    return 1
  fi

  local tmp_file
  tmp_file="$(mktemp)"

  cat > "$tmp_file" <<'EOF'
Use the installed go-backend-resume-coach skill for the user request below. This may include Go backend autumn recruiting resume optimization, project packaging, JD tailoring, code-evidence review for resume claims, internship/work bullets, tech-stack extraction, or resume-wide interviewer follow-up questions.

Follow the skill's current mode selection, evidence safety, appropriate-packaging, and Resume Interview rules. If the skill does not load automatically, use `~/.claude/skills/go-backend-resume-coach/SKILL.md` as the fallback path.

Default to concise Chinese output unless the user requests English or bilingual output.

User request:
$ARGUMENTS
EOF

  if [[ -f "$command_file" ]]; then
    if cmp -s "$tmp_file" "$command_file"; then
      rm -f "$tmp_file"
      echo "Claude Code slash command already current: $command_file"
      return
    fi

    if [[ "$FORCE_INSTALL" != "1" ]]; then
      rm -f "$tmp_file"
      echo "Refusing to overwrite existing Claude Code slash command: $command_file" >&2
      echo "Rerun with --force to replace it." >&2
      return 1
    fi
  fi

  mv "$tmp_file" "$command_file"
  echo "Installed Claude Code slash command: $command_file"
}

install_symlink "$HOME/.agents/skills"
install_symlink "$HOME/.codex/skills"
install_symlink "$HOME/.claude/skills"
install_claude_command

echo
echo "Usage:"
echo "  Codex:       Use \$go-backend-resume-coach to package this Go backend/cloud-native/AI project and predict resume interview follow-ups."
echo "  Claude Code: /go-backend-resume-coach package this repo and internship notes for a Go backend JD, then list likely interviewer questions: ..."

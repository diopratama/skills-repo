#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$SCRIPT_DIR/skills"

TARGET_DIR=".agents/skills"
MODE="copy"
SELECTED_SKILLS=()

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Install agent skills from this repository into a project or global skills directory.

Options:
  -t, --target <dir>    Target skills directory (default: .agents/skills)
                        Common targets:
                          .agents/skills                   (Project-level universal)
                          ~/.agents/skills                 (Global universal)
                          ~/.gemini/antigravity/skills     (Global Antigravity)
                          ~/.claude/skills                 (Global Claude Code)
  -s, --skill <name>    Install only a specific skill (repeatable). Installs all if omitted.
  -l, --symlink         Create symlinks instead of copying files
  -L, --list            List all available skills and exit
  -h, --help            Show this help message

Examples:
  ./install.sh
  ./install.sh --target ~/.gemini/antigravity/skills --symlink
  ./install.sh --target ~/.claude/skills --skill architect --skill backend-dev
EOF
}

list_skills() {
  echo "Available skills in $SKILLS_DIR:"
  for dir in "$SKILLS_DIR"/*/; do
    [ -d "$dir" ] || continue
    echo "  - $(basename "$dir")"
  done
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -t|--target)
      TARGET_DIR="${2:-}"
      shift 2
      ;;
    -s|--skill)
      SELECTED_SKILLS+=("${2:-}")
      shift 2
      ;;
    -l|--symlink)
      MODE="symlink"
      shift
      ;;
    -L|--list)
      list_skills
      exit 0
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

# Expand leading tilde if passed quoted
TARGET_DIR="${TARGET_DIR/#\~/$HOME}"

if [ ! -d "$SKILLS_DIR" ]; then
  echo "Error: skills directory not found at $SKILLS_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"

if [ ${#SELECTED_SKILLS[@]} -eq 0 ]; then
  for dir in "$SKILLS_DIR"/*/; do
    [ -d "$dir" ] || continue
    SELECTED_SKILLS+=("$(basename "$dir")")
  done
fi

installed=0
for skill in "${SELECTED_SKILLS[@]}"; do
  src="$SKILLS_DIR/$skill"
  dst="$TARGET_DIR/$skill"

  if [ ! -d "$src" ]; then
    echo "Warning: skill '$skill' not found, skipping." >&2
    continue
  fi

  rm -rf "$dst"
  if [ "$MODE" = "symlink" ]; then
    ln -s "$src" "$dst"
    echo "[symlink] $skill -> $dst"
  else
    cp -R "$src" "$dst"
    echo "[copied]  $skill -> $dst"
  fi
  installed=$((installed + 1))
done

echo "Done! Installed $installed skill(s) into $TARGET_DIR."

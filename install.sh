#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
TARGET_DIR="${HOME}/.gemini/config/skills"
SELECTED_SKILL=""

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Options:
  --project <path>   Install into <path>/.agents/skills instead of global config
  --skill <name>     Install only a single skill by folder name
  --list             List available skills and exit
  -h, --help         Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --project)
      if [[ $# -lt 2 || -z "$2" || "$2" == "/" ]]; then
        echo "Error: --project requires a valid directory path." >&2
        exit 1
      fi
      TARGET_DIR="$2/.agents/skills"
      shift 2
      ;;
    --skill)
      if [[ $# -lt 2 ]]; then
        echo "Error: --skill requires a skill name." >&2
        exit 1
      fi
      SELECTED_SKILL="$2"
      shift 2
      ;;
    --list)
      ls -1 "$SKILLS_SRC"
      exit 0
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'." >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "$TARGET_DIR" || "$TARGET_DIR" == "/" ]]; then
  echo "Error: Invalid target directory '$TARGET_DIR'." >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"

if [[ -n "$SELECTED_SKILL" ]]; then
  if [[ "$SELECTED_SKILL" == "." || "$SELECTED_SKILL" == ".." || "$SELECTED_SKILL" == */* || "$SELECTED_SKILL" == *\\* || ! "$SELECTED_SKILL" =~ ^[A-Za-z0-9._-]+$ ]]; then
    echo "Error: Invalid skill name '$SELECTED_SKILL'. Must be a single skill folder name." >&2
    exit 1
  fi
  if [[ ! -d "$SKILLS_SRC/$SELECTED_SKILL" ]]; then
    echo "Error: Skill '$SELECTED_SKILL' not found in $SKILLS_SRC." >&2
    echo "Available skills:" >&2
    ls -1 "$SKILLS_SRC" >&2
    exit 1
  fi
  rm -rf "$TARGET_DIR/$SELECTED_SKILL"
  cp -r "$SKILLS_SRC/$SELECTED_SKILL" "$TARGET_DIR/$SELECTED_SKILL"
  echo "Installed '$SELECTED_SKILL' to $TARGET_DIR/$SELECTED_SKILL"
  exit 0
fi

count=0
for skill_dir in "$SKILLS_SRC"/*; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  rm -rf "$TARGET_DIR/$skill_name"
  cp -r "$skill_dir" "$TARGET_DIR/$skill_name"
  count=$((count + 1))
done

echo "Installed $count skills to $TARGET_DIR"

#!/usr/bin/env bash
set -euo pipefail

# Sync all skills in ./skills/<skill-name> into Antigravity and Kimi Code
# Usage:
#   ./sync.sh            # Symlink all skills into Antigravity & Kimi Code
#   ./sync.sh --pull     # Run `git pull --ff-only` first, then symlink
#   ./sync.sh --dry-run  # Preview links without making any changes

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"

TARGETS=(
  "$HOME/.gemini/config/skills"  # Antigravity / Gemini (global)
  "$HOME/.kimi/skills"           # Kimi Code (global)
)

DO_PULL=false
DRY_RUN=false

for arg in "$@"; do
  case "$arg" in
    --pull) DO_PULL=true ;;
    --dry-run) DRY_RUN=true ;;
    -h|--help)
      echo "Usage: ./sync.sh [--pull] [--dry-run]"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

if [ "$DO_PULL" = true ]; then
  if [ -d "$REPO_DIR/.git" ]; then
    echo "Pulling latest changes in $REPO_DIR..."
    if [ "$DRY_RUN" = true ]; then
      echo "  [dry-run] git -C \"$REPO_DIR\" pull --ff-only"
    else
      git -C "$REPO_DIR" pull --ff-only
    fi
  else
    echo "Skipping --pull: $REPO_DIR is not a git clone."
  fi
fi

if [ ! -d "$SKILLS_SRC" ]; then
  echo "No skills directory found at $SKILLS_SRC" >&2
  exit 1
fi

for target_dir in "${TARGETS[@]}"; do
  echo ""
  echo "Syncing to: $target_dir"
  if [ "$DRY_RUN" = false ]; then
    mkdir -p "$target_dir"
  fi

  found_any=false
  while IFS= read -r skill_file; do
    [ -f "$skill_file" ] || continue
    skill_path="$(dirname "$skill_file")"

    found_any=true
    skill_name="$(basename "$skill_path")"
    dest="$target_dir/$skill_name"

    if [ -L "$dest" ]; then
      if [ "$DRY_RUN" = true ]; then
        echo "  [dry-run] update symlink: $dest -> $skill_path"
      else
        ln -sfn "$skill_path" "$dest"
        echo "  updated: $skill_name -> $skill_path"
      fi
    elif [ -e "$dest" ]; then
      echo "  WARNING: $dest already exists and is not a symlink — skipped to avoid overwriting."
    else
      if [ "$DRY_RUN" = true ]; then
        echo "  [dry-run] create symlink: $dest -> $skill_path"
      else
        ln -s "$skill_path" "$dest"
        echo "  linked:  $skill_name -> $skill_path"
      fi
    fi
  done < <(find "$SKILLS_SRC" -mindepth 2 -maxdepth 3 -name "SKILL.md" | sort)

  # Remove broken symlinks that previously pointed into this repo (e.g. after renaming a skill)
  if [ -d "$target_dir" ]; then
    for existing in "$target_dir"/*; do
      [ -L "$existing" ] || continue
      if [ ! -e "$existing" ]; then
        link_target="$(readlink "$existing")"
        case "$link_target" in
          "$SKILLS_SRC"/*)
            if [ "$DRY_RUN" = true ]; then
              echo "  [dry-run] remove stale symlink: $existing -> $link_target"
            else
              rm "$existing"
              echo "  removed stale: $(basename "$existing")"
            fi
            ;;
        esac
      fi
    done
  fi

  if [ "$found_any" = false ]; then
    echo "  (no skills with SKILL.md found in $SKILLS_SRC)"
  fi
done

echo ""
echo "Done! Restart or start a new session in Antigravity / Kimi Code to pick up newly added skills."

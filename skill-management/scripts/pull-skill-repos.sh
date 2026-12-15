#!/usr/bin/env bash
# Session-start hook of the skill skill-management: refresh each local clone of a skills repository.
# Usage: pull-skill-repos.sh [folder that holds the clones]   (default: ~/.claude/skill-repos)
# A clone on its default branch with no local change is pulled. Any other clone is left alone,
# and one line says why. The hook repairs nothing.
dir="${1:-$HOME/.claude/skill-repos}"
for d in "$dir"/*/; do
  [ -d "$d/.git" ] || continue
  n=$(basename "$d")
  b=$(git -C "$d" branch --show-current 2>/dev/null)
  def=$(git -C "$d" symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null)
  def=${def#origin/}
  def=${def:-main}
  if [ "$b" != "$def" ]; then
    echo "skill-management: the clone $n is on the branch '$b', not $def. Not pulled. Follow the text at the skill's home."
  elif [ -n "$(git -C "$d" status --porcelain 2>/dev/null)" ]; then
    echo "skill-management: the clone $n has an uncommitted change. Not pulled. Follow the text at the skill's home."
  elif ! GIT_TERMINAL_PROMPT=0 git -C "$d" pull --ff-only -q >/dev/null 2>&1; then
    echo "skill-management: the clone $n could not be pulled. Follow the text at the skill's home."
  fi
done
exit 0

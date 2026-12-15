#!/usr/bin/env bash
# measure.sh - the counts that the skill skill-writing asks for.
#
# Usage:   bash measure.sh <skill folder or SKILL.md> [more folders or files ...]
# Example: bash measure.sh ../california-grammar ../ooda-loop
#
# For each skill it prints the lines, the characters, an estimate of the tokens, the list items,
# the length of the description and its first 250 characters, and each heading that starts past
# the first 5,000 tokens, the part of a skill that the app keeps when it compresses a chat.
# With more than one skill it prints the totals, for the skills that load together.
#
# The token figures are estimates. Anthropic's glossary (read 13 December 2026) gives about 3.5
# characters a token on earlier Claude models, and about 30 percent more tokens for the same text
# on Claude 4.7 and later, which is about 2.7 characters a token.

if [ "$#" -eq 0 ]; then
  echo "usage: bash measure.sh <skill folder or SKILL.md> [more ...]" >&2
  exit 2
fi

files=()
for arg in "$@"; do
  if [ -d "$arg" ]; then arg="${arg%/}/SKILL.md"; fi
  if [ ! -f "$arg" ]; then echo "no SKILL.md at: $arg" >&2; exit 1; fi
  files+=("$arg")
done

LC_ALL=C.UTF-8 awk -v keeptok=5000 -v cpt_old=3.5 -v cpt_new=2.7 '
function reset() { lines = 0; chars = 0; items = 0; fm = 0; indesc = 0; desc = ""; nlate = 0; split("", late) }
function report(   i, d, keep) {
  keep = int(keeptok * cpt_new)
  d = desc
  sub(/^[>|][-+]?[ \t]*/, "", d)
  if (d ~ /^".*"$/ || d ~ /^\047.*\047$/) d = substr(d, 2, length(d) - 2)
  printf "%s\n", name
  printf "  lines %d, characters %d, tokens about %d to %d\n", lines, chars, chars / cpt_old, chars / cpt_new
  printf "  list items %d\n", items
  printf "  description %d characters%s\n", length(d), (length(d) > 250 ? " (past 250: a shortened listing shows only the start)" : "")
  printf "  its first 250 characters: %s\n", substr(d, 1, 250)
  if (nlate == 0) printf "  no heading starts past the first %d tokens (about character %d)\n", keeptok, keep
  else {
    printf "  headings that start past the first %d tokens (about character %d):\n", keeptok, keep
    for (i = 1; i <= nlate; i++) print late[i]
  }
  nskills++; titems += items; tchars += chars
}
FNR == 1 { if (NR > 1) report(); reset(); name = FILENAME }
{
  sub(/\r$/, "")
  lines++
  n = length($0) + 1
  if (FNR == 1 && $0 ~ /^---[ \t]*$/) { fm = 1; chars += n; next }
  if (fm == 1) {
    if ($0 ~ /^---[ \t]*$/) { fm = 2 }
    else if ($0 ~ /^description:/) { indesc = 1; desc = $0; sub(/^description:[ \t]*/, "", desc) }
    else if ($0 ~ /^[A-Za-z_-]+:/) { indesc = 0 }
    else if (indesc) { t = $0; sub(/^[ \t]+/, "", t); desc = (desc == "" ? t : desc " " t) }
    chars += n; next
  }
  if ($0 ~ /^[ \t]*([-*+]|[0-9]+[.)])[ \t]/) items++
  if ($0 ~ /^#+[ \t]/ && chars > keeptok * cpt_new) late[++nlate] = sprintf("    character %d: %s", chars, $0)
  chars += n
}
END {
  report()
  if (nskills > 1) printf "total for %d skills: list items %d, characters %d, tokens about %d to %d\n", nskills, titems, tchars, tchars / cpt_old, tchars / cpt_new
}' "${files[@]}"

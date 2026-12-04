#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../.."

if [ $# -lt 2 ]; then
  echo "uso: $0 <issue> \"<título no padrão de commit>\"" >&2
  exit 2
fi

issue="${1#\#}"
titulo="$2"
corpo=".ai/pr/$issue.md"

if [ ! -s "$corpo" ]; then
  echo "Falta $corpo. Gere com: python scripts/ia/fluxo.py pr $issue "<título>" ou escreva à mão a partir do modelo." >&2
  exit 1
fi

grep -q "Closes #$issue" "$corpo" || printf '\nCloses #%s\n' "$issue" >>"$corpo"

git push -u origin HEAD -q
url=$(gh pr create --repo gitirana/buffd --title "$titulo" --body-file "$corpo")
scripts/ia/projeto.sh "$issue" Status "In review"
echo "$url"

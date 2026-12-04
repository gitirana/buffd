#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../.."

if [ $# -ne 3 ]; then
  echo "uso: $0 <issue> <tipo> <descricao-curta>   ex.: $0 65 feat auth-servidor" >&2
  exit 2
fi

issue="${1#\#}"
tipo="$2"
descricao="$3"

estado=$(gh issue view "$issue" --repo gitirana/buffd --json state --jq .state)
if [ "$estado" != "OPEN" ]; then
  echo "A issue #$issue está $estado." >&2
  exit 1
fi

branch="$tipo/$issue-$descricao"
if git rev-parse --verify -q "$branch" >/dev/null; then
  git switch "$branch" -q
  echo "retomando a branch $branch"
else
  git switch main -q
  git pull --ff-only -q
  git switch -c "$branch" -q
  echo "branch $branch"
fi

scripts/ia/projeto.sh "$issue" Status "In progress"
python scripts/ia/pacote_tarefa.py "$issue" 2>/dev/null || python3 scripts/ia/pacote_tarefa.py "$issue"

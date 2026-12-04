#!/usr/bin/env bash
set -euo pipefail

dono=gitirana
numero_projeto=2

if [ $# -ne 3 ]; then
  echo "uso: $0 <issue> <campo> <opção>   ex.: $0 65 Status \"In progress\"" >&2
  exit 2
fi

issue="${1#\#}"
campo="$2"
opcao="$3"

projeto_id=$(gh project view "$numero_projeto" --owner "$dono" --format json --jq .id)
item_id=$(gh project item-list "$numero_projeto" --owner "$dono" --format json --limit 500 \
  --jq ".items[] | select(.content.number == $issue) | .id")
campo_id=$(gh project field-list "$numero_projeto" --owner "$dono" --format json \
  --jq ".fields[] | select(.name == \"$campo\") | .id")
opcao_id=$(gh project field-list "$numero_projeto" --owner "$dono" --format json \
  --jq ".fields[] | select(.name == \"$campo\") | .options[] | select(.name == \"$opcao\") | .id")

if [ -z "$item_id" ] || [ -z "$campo_id" ] || [ -z "$opcao_id" ]; then
  echo "Não encontrei a issue #$issue no projeto, o campo \"$campo\" ou a opção \"$opcao\"." >&2
  exit 1
fi

gh project item-edit --id "$item_id" --project-id "$projeto_id" --field-id "$campo_id" --single-select-option-id "$opcao_id" >/dev/null
echo "#$issue: $campo = $opcao"

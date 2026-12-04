import json
import re
import subprocess
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
REPO = "gitirana/buffd"


def gh(*argumentos):
    resultado = subprocess.run(["gh", *argumentos], capture_output=True, text=True, encoding="utf-8")
    if resultado.returncode != 0:
        sys.exit(resultado.stderr.strip())
    return resultado.stdout.strip()


def id_da_issue(numero):
    return gh("issue", "view", str(numero), "--repo", REPO, "--json", "id", "--jq", ".id")


def marcar_tarefas(tasks, ids, numero):
    linhas = tasks.read_text(encoding="utf-8").splitlines()
    for indice, linha in enumerate(linhas):
        tarefa = re.match(r"^- \[[ xX]\] (T\d+)", linha)
        if tarefa and tarefa.group(1) in ids and not re.search(r"· #\d+$", linha):
            linhas[indice] = f"{linha} · #{numero}"
    tasks.write_text("\n".join(linhas) + "\n", encoding="utf-8")


def criar(plano_json, epico):
    plano = json.loads(Path(plano_json).read_text(encoding="utf-8"))
    tasks = RAIZ / plano["spec"] / "tasks.md"
    marco = gh("issue", "view", str(epico), "--repo", REPO, "--json", "milestone", "--jq", ".milestone.title")
    id_epico = id_da_issue(epico)
    for grupo in plano["issues"]:
        argumentos = ["issue", "create", "--repo", REPO, "--title", grupo["titulo"], "--body", grupo["corpo"],
                      "--label", ",".join(grupo["labels"]), "--project", "Buffd"]
        if marco:
            argumentos += ["--milestone", marco]
        url = gh(*argumentos)
        numero = int(url.rstrip("/").split("/")[-1])
        gh("api", "graphql", "-f",
           f'query=mutation {{ addSubIssue(input:{{issueId:"{id_epico}", subIssueId:"{id_da_issue(numero)}"}}) {{ issue {{ number }} }} }}')
        for campo in ("Priority", "Size"):
            if grupo.get(campo.lower()):
                subprocess.run(["bash", str(RAIZ / "scripts/ia/projeto.sh"), str(numero), campo, grupo[campo.lower()]], check=True)
        if plano.get("spec_campo"):
            subprocess.run(["bash", str(RAIZ / "scripts/ia/projeto.sh"), str(numero), "Spec", plano["spec_campo"]], check=True)
        marcar_tarefas(tasks, set(grupo["tarefas"]), numero)
        print(f"#{numero} {grupo['titulo']} ({', '.join(grupo['tarefas'])})")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("uso: python scripts/ia/criar_subissues.py <.ai/subissues-NNN.json> <número do épico>")
    criar(sys.argv[1], int(sys.argv[2].lstrip("#")))

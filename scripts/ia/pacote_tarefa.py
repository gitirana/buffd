import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
SAIDA = RAIZ / ".ai" / "pacotes"
LINHA_TAREFA = re.compile(r"^- \[[ xX]\] T\d+")


def ler(caminho):
    return caminho.read_text(encoding="utf-8") if caminho.exists() else ""


def nivel(linha):
    marcador = re.match(r"^(#+) ", linha)
    return len(marcador.group(1)) if marcador else 0


def secao(texto, condicao):
    linhas = texto.splitlines()
    for inicio, linha in enumerate(linhas):
        if nivel(linha) and condicao(linha):
            fim = inicio + 1
            while fim < len(linhas) and not (0 < nivel(linhas[fim]) <= nivel(linha)):
                fim += 1
            return "\n".join(linhas[inicio:fim]).strip()
    return ""


def achar_spec(numero):
    padrao = re.compile(rf"#{numero}\b")
    for tarefas in sorted((RAIZ / "specs").glob("*/tasks.md")):
        if any(LINHA_TAREFA.match(l) and padrao.search(l) for l in ler(tarefas).splitlines()):
            return tarefas.parent
    return None


def tarefas_da_issue(pasta, numero):
    padrao = re.compile(rf"#{numero}\b")
    return [l for l in ler(pasta / "tasks.md").splitlines() if LINHA_TAREFA.match(l) and padrao.search(l)]


def issue(numero):
    if not shutil.which("gh"):
        return ""
    resultado = subprocess.run(
        ["gh", "issue", "view", str(numero), "--repo", "gitirana/buffd", "--json", "title,body"],
        capture_output=True, text=True, encoding="utf-8",
    )
    if resultado.returncode != 0:
        return ""
    dados = json.loads(resultado.stdout)
    return f"## Issue #{numero}: {dados['title']}\n\n{dados['body'].strip()}"


def requisitos(spec, texto):
    ids = sorted(set(re.findall(r"\b(?:FR|SC|NFR)-\d+\b", texto)))
    linhas = [l for l in spec.splitlines() if any(f"**{i}**" in l for i in ids)]
    return "\n".join(linhas)


def historias(spec, texto):
    numeros = sorted(set(re.findall(r"\[US(\d+)\]", texto)))
    return [secao(spec, lambda l, n=n: l.startswith(f"### User Story {n} ")) for n in numeros]


def pesquisa(pasta, texto):
    ids = set()
    for linha in texto.splitlines():
        if "research.md" in linha:
            ids.update(re.findall(r"\bR(\d+)\b", linha))
    conteudo = ler(pasta / "research.md")
    return [secao(conteudo, lambda l, i=i: l.startswith(f"## R{i}.")) for i in sorted(ids, key=int)]


def modelo_de_dados(pasta, texto):
    if "data-model.md" not in texto:
        return []
    conteudo = ler(pasta / "data-model.md")
    entidades = set()
    for linha in texto.splitlines():
        if "data-model.md" in linha:
            entidades.update(re.findall(r"`([A-Z][A-Za-z]+)(?:\.[a-zA-Z]+)?`", linha))
    blocos = [secao(conteudo, lambda l, e=e: re.match(rf"^## .*\b{e}\b", l) is not None) for e in sorted(entidades)]
    if "Enums" in texto or "enums" in texto:
        blocos.append(secao(conteudo, lambda l: l.startswith("## Enums")))
    return blocos


def contratos(pasta, texto):
    blocos = []
    for linha in texto.splitlines():
        for nome in re.findall(r"contracts/([\w-]+\.md)", linha):
            conteudo = ler(pasta / "contracts" / nome)
            trecho = linha.split(f"contracts/{nome}", 1)[1]
            titulos = re.findall(r'"([^"]+)"', trecho.split(")")[0])
            if titulos:
                blocos += [f"[{nome}]\n" + secao(conteudo, lambda l, t=t: l.lstrip("# ").startswith(t)) for t in titulos]
            else:
                indice = "\n".join(l for l in conteudo.splitlines() if l.startswith("#"))
                blocos.append(f"[{nome}] seções disponíveis, leia só a necessária:\n{indice}")
    return blocos


def plano(pasta, texto):
    conteudo = ler(pasta / "plan.md")
    blocos = []
    for linha in texto.splitlines():
        for titulo in re.findall(r"plan\.md, ([^)]+)\)", linha):
            blocos.append(secao(conteudo, lambda l, t=titulo.strip(): l.lstrip("# ").startswith(t)))
    return blocos


def design(spec, texto):
    if not re.search(r"seção Design|frame|Tela/\d{3}", texto):
        return []
    bloco = secao(spec, lambda l: l.startswith("## Design"))
    telas = secao(bloco, lambda l: l.startswith("### Telas"))
    minusculo = texto.lower()
    linhas = telas.splitlines()
    cabecalho = [l for l in linhas if not l.startswith("|")] + [l for l in linhas if l.startswith("|")][:2]
    linhas_tabela = [l for l in linhas if l.startswith("|")][2:]
    citadas = [l for l in linhas_tabela if l.split("|")[1].strip().lower() in minusculo]
    tabela = "\n".join(cabecalho + citadas) if citadas else telas
    frames = sorted(set(re.findall(r"`(Tela/[^`]+)`", texto)))
    extras = "Frames citados nas tarefas: " + ", ".join(frames) if frames else ""
    return [
        "## Design",
        tabela,
        extras,
        secao(bloco, lambda l: l.startswith("### Componentes do design system")),
        secao(bloco, lambda l: l.startswith("### Decisões de design")),
    ]


def montar(numero):
    pasta = achar_spec(numero)
    if not pasta:
        return gravar(numero, "\n\n".join([
            f"# Pacote da issue #{numero} (sem spec)",
            "Issue avulsa: o escopo são os critérios de aceite abaixo. Mudança de regra de negócio volta para uma spec.",
            issue(numero) or "Não consegui ler a issue pelo gh; peça o escopo ao autor.",
        ]) + "\n", 0)
    linhas = tarefas_da_issue(pasta, numero)
    texto = "\n".join(linhas)
    spec = ler(pasta / "spec.md")
    partes = [
        f"# Pacote da issue #{numero} ({pasta.name})",
        "Contexto mínimo para implementar. Leia outros arquivos da spec só se algo aqui estiver faltando, e só a seção necessária.",
        issue(numero),
        "## Tarefas\n\n" + texto,
        "## Requisitos citados\n\n" + requisitos(spec, texto),
        *historias(spec, texto),
        *pesquisa(pasta, texto),
        *modelo_de_dados(pasta, texto),
        *contratos(pasta, texto),
        *plano(pasta, texto),
        *design(spec, texto),
    ]
    corpo = "\n\n".join(p for p in partes if p and not p.endswith("\n\n")) + "\n"
    gravar(numero, corpo, len(linhas))


def gravar(numero, corpo, tarefas):
    SAIDA.mkdir(parents=True, exist_ok=True)
    destino = SAIDA / f"{numero}.md"
    destino.write_text(corpo, encoding="utf-8")
    print(f"{destino.relative_to(RAIZ)} ({len(corpo)} caracteres, {tarefas} tarefas)")


if __name__ == "__main__":
    if len(sys.argv) != 2 or not sys.argv[1].lstrip("#").isdigit():
        sys.exit("uso: python scripts/ia/pacote_tarefa.py <número da issue>")
    montar(int(sys.argv[1].lstrip("#")))

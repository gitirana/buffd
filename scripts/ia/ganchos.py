import re


def preparar(valores, raiz):
    if "spec" in valores:
        valores["spec"] = valores["spec"].zfill(3)
        pastas = sorted((raiz / "specs").glob(f"{valores['spec']}-*"))
        valores["pasta_spec"] = pastas[0].relative_to(raiz).as_posix() if pastas else f"specs/{valores['spec']}"
    for chave in ("issue", "epico"):
        if chave in valores:
            valores[chave] = valores[chave].lstrip("#")
    return valores


def design_aprovado(valores, raiz):
    specs = sorted((raiz / "specs").glob(f"{valores['spec']}-*/spec.md"))
    if not specs:
        return False
    texto = specs[0].read_text(encoding="utf-8")
    return "## Design" not in texto or re.search(r"Status do design\**:\**\s*Aprovado", texto) is not None

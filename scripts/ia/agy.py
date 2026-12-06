import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

LIMITE_DA_LINHA_DE_COMANDO = 24000
PASTA_DOS_PROMPTS = Path(__file__).resolve().parents[2] / ".ai" / "prompts"


def rodar_agy(agy, opcoes, prompt):
    if len(prompt) <= LIMITE_DA_LINHA_DE_COMANDO:
        return subprocess.run([agy, *opcoes, "-p", prompt]).returncode
    PASTA_DOS_PROMPTS.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", encoding="utf-8", suffix=".md", prefix="agy-",
                                     dir=PASTA_DOS_PROMPTS, delete=False) as arquivo:
        arquivo.write(prompt)
    caminho = Path(arquivo.name)
    try:
        instrucao = f"Leia o arquivo {caminho.as_posix()} e siga as instruções dele à risca, como se fossem esta mensagem."
        return subprocess.run([agy, *opcoes, "-p", instrucao]).returncode
    finally:
        caminho.unlink(missing_ok=True)


def principal():
    sys.stdin.reconfigure(encoding="utf-8")
    prompt = sys.stdin.read().strip()
    if not prompt:
        sys.exit("agy.py: prompt vazio no stdin")
    agy = shutil.which("agy")
    if not agy:
        sys.exit("agy.py: o Antigravity CLI (agy) não está instalado")
    sys.exit(rodar_agy(agy, sys.argv[1:], prompt))


if __name__ == "__main__":
    principal()

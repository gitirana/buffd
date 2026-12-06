import shutil
import subprocess
import sys
from pathlib import Path

LIMITE_DA_LINHA_DE_COMANDO = 24000
ARQUIVO_DO_PROMPT = Path(".ai/prompts/agy.md")


def prompt_para_argumento(prompt):
    if len(prompt) <= LIMITE_DA_LINHA_DE_COMANDO:
        return prompt
    ARQUIVO_DO_PROMPT.parent.mkdir(parents=True, exist_ok=True)
    ARQUIVO_DO_PROMPT.write_text(prompt, encoding="utf-8")
    return f"Leia o arquivo {ARQUIVO_DO_PROMPT.as_posix()} e siga as instruções dele à risca, como se fossem esta mensagem."


def principal():
    sys.stdin.reconfigure(encoding="utf-8")
    prompt = sys.stdin.read().strip()
    if not prompt:
        sys.exit("agy.py: prompt vazio no stdin")
    agy = shutil.which("agy")
    if not agy:
        sys.exit("agy.py: o Antigravity CLI (agy) não está instalado")
    sys.exit(subprocess.run([agy, *sys.argv[1:], "-p", prompt_para_argumento(prompt)]).returncode)


if __name__ == "__main__":
    principal()

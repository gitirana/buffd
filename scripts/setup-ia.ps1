param(
    [string]$Repo = '',
    [string]$Patch = ''
)

$ErrorActionPreference = 'Stop'

function Passo($texto) { Write-Host "`n==> $texto" -ForegroundColor Cyan }
function Aviso($texto) { Write-Host $texto -ForegroundColor Yellow }
function Tem($comando) { [bool](Get-Command $comando -ErrorAction SilentlyContinue) }
function AtualizarPath {
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
}

Passo 'Node.js e npm'
if (-not (Tem 'npm')) {
    if ((Read-Host 'Node.js nao encontrado. Instalar o LTS com o winget? (s/n)') -eq 's') {
        winget install --id OpenJS.NodeJS.LTS -e --source winget
        AtualizarPath
    } else { throw 'Node.js e necessario para o Codex CLI.' }
}
node --version

Passo 'Python'
if (-not (Tem 'python')) {
    if ((Read-Host 'Python nao encontrado. Instalar o 3.12 com o winget? (s/n)') -eq 's') {
        winget install --id Python.Python.3.12 -e --source winget
        AtualizarPath
    } else { throw 'Python e necessario para scripts/ia.' }
}
python --version

Passo 'Antigravity CLI (substituto do Gemini CLI) e Codex CLI'
if (Tem 'gemini') { npm uninstall -g @google/gemini-cli }
if (-not (Tem 'agy')) {
    winget install --id Google.AntigravityCLI -e --source winget
    AtualizarPath
}
if (-not (Tem 'codex')) { npm install -g @openai/codex; AtualizarPath }
agy --version
codex --version

Passo 'GitHub CLI com escopo de projeto'
if (-not (Tem 'gh')) { throw 'Instale o GitHub CLI (scripts/setup-github-speckit.ps1) e rode de novo.' }
$escopos = gh auth status 2>&1 | Out-String
if ($escopos -notmatch "'project'") { gh auth refresh -h github.com -s project }

if ($Repo -eq '') {
    Passo 'Procurando o clone do buffd'
    $achado = Get-ChildItem -Path $HOME -Directory -Recurse -Depth 5 -Filter 'buffd' -ErrorAction SilentlyContinue |
        Where-Object { Test-Path (Join-Path $_.FullName '.specify') } | Select-Object -First 1
    if ($achado) { $Repo = $achado.FullName } else { $Repo = Read-Host 'Caminho do clone do buffd' }
}
Write-Host "Repositorio: $Repo"

if ($Patch -ne '') {
    Passo 'Aplicando o workflow de IA numa branch nova'
    $pendente = git -C $Repo status --porcelain
    if ($pendente) { throw 'Ha mudancas nao commitadas no buffd. Faca commit ou stash e rode de novo.' }
    git -C $Repo switch main
    git -C $Repo pull --ff-only
    git -C $Repo switch -c chore/workflow-ia
    git -C $Repo am --3way $Patch
    git -C $Repo log --oneline -3
}

Passo 'Login no Antigravity CLI'
Write-Host 'Se o navegador abrir, entre com a conta Google do AI Plus e volte para este terminal.'
Push-Location $Repo
agy -p 'Responda apenas OK.'
Pop-Location

Passo 'Login no Codex CLI'
Write-Host 'O navegador vai abrir para entrar com a conta do ChatGPT.'
codex login

Passo 'Orquestra'
$instalacao = Join-Path $HOME '.orquestra\instalacao.json'
if (-not $env:ORQUESTRA -and -not (Test-Path $instalacao)) {
    Aviso 'O .\ia usa o motor de rotas do Orquestra. Abra o app do Orquestra uma vez ou defina a variavel ORQUESTRA com a pasta dele.'
}

Passo 'Teste rapido dos executores'
Push-Location $Repo
python scripts\ia\fluxo.py rotas
Write-Host "`nAntigravity:" -NoNewline
'Responda apenas OK.' | agy -p --input-format text --add-dir . --dangerously-skip-permissions --print-timeout 5m
Write-Host "Codex:" -NoNewline
'Responda apenas OK.' | codex exec --sandbox read-only -
Write-Host "Claude Haiku:" -NoNewline
'Responda apenas OK.' | claude -p --model haiku
Pop-Location

Passo 'Pronto'
Write-Host "Use .\ia <acao> na raiz do buffd. Lista de acoes: .\ia rotas"

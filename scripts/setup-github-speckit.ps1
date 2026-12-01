$ErrorActionPreference = 'Stop'
$projeto = Split-Path -Parent $PSScriptRoot
Set-Location $projeto

function Passo($texto) { Write-Host "`n==> $texto" -ForegroundColor Cyan }

Passo 'GitHub CLI'
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    winget install --id GitHub.cli -e --source winget
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
}
gh --version

Passo 'Login no GitHub com acesso ao Projects'
gh auth status 2>$null
if ($LASTEXITCODE -ne 0) { gh auth login --hostname github.com --git-protocol https --web --scopes 'project' }
else { gh auth refresh --hostname github.com --scopes 'project' }

Passo 'Teste'
gh issue view 1 --repo gitirana/buffd --json number,title --jq '"#\(.number) \(.title)"'
gh project view 2 --owner gitirana --format json --jq '.title'
Write-Host "`nPronto. No Claude Code: /speckit-issue https://github.com/gitirana/buffd/issues/2" -ForegroundColor Green

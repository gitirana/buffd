$ErrorActionPreference = 'Stop'
$projeto = Split-Path -Parent $PSScriptRoot
$bin = Join-Path $env:USERPROFILE '.local\bin'

function Passo($texto) { Write-Host "`n==> $texto" -ForegroundColor Cyan }

Passo 'Verificando o Git for Windows'
if (Get-Command git -ErrorAction SilentlyContinue) {
    Write-Host (git --version)
} else {
    Write-Host 'Git nao encontrado. O Claude Code usa o Git Bash para rodar comandos.' -ForegroundColor Yellow
    $resp = Read-Host 'Instalar o Git for Windows com o winget agora? (s/n)'
    if ($resp -eq 's') { winget install --id Git.Git -e --source winget }
}

Passo 'Instalando o Claude Code (instalador oficial)'
if (Get-Command claude -ErrorAction SilentlyContinue) {
    Write-Host 'Claude Code ja instalado.'
} else {
    irm https://claude.ai/install.ps1 | iex
}

if (-not (($env:Path -split ';') -contains $bin)) { $env:Path = "$env:Path;$bin" }
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (-not (($userPath -split ';') -contains $bin)) {
    [Environment]::SetEnvironmentVariable('Path', "$userPath;$bin", 'User')
    Write-Host "Adicionado ao PATH do usuario: $bin"
}

Passo 'Conferindo a instalacao'
claude --version
claude doctor

Passo 'Configuracao do projeto'
Set-Location $projeto
Write-Host "Pasta: $projeto"
Write-Host 'CLAUDE.md, .claude/settings.json e .mcp.json (Figma) ja estao no projeto.'

Passo 'Abrindo o Claude Code para fazer login'
Write-Host 'Siga o login no navegador. Depois, digite /mcp para autenticar o Figma.'
claude

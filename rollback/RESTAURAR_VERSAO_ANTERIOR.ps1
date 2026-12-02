# Script para regredir o Simulador OAB Neon para a versao v12 (commit 09941ad)
$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $PSScriptRoot

Write-Host "Restaurando index.html e sw.js para a versao v12..." -ForegroundColor Cyan
Copy-Item (Join-Path $PSScriptRoot "index.v12.html") (Join-Path $RepoDir "index.html") -Force
Copy-Item (Join-Path $PSScriptRoot "sw.v12.js") (Join-Path $RepoDir "sw.js") -Force

# Bump cache version in sw.js so installed PWAs update immediately upon rollback
$swPath = Join-Path $RepoDir "sw.js"
$swContent = Get-Content $swPath -Raw -Encoding UTF8
$swContent = $swContent -replace 'oab48-neon-pwa-v12', 'oab48-neon-pwa-v12-rollback'
Set-Content -Path $swPath -Value $swContent -Encoding UTF8

Write-Host "Arquivos restaurados com sucesso!" -ForegroundColor Green
$resp = Read-Host "Deseja fazer commit e push para o GitHub Pages agora? (s/N)"
if ($resp -match "^[sS]") {
  Push-Location $RepoDir
  git add index.html sw.js
  git commit -m "Rollback para versao v12 (09941ad)"
  git push origin main
  Pop-Location
  Write-Host "Rollback publicado no GitHub Pages!" -ForegroundColor Green
}

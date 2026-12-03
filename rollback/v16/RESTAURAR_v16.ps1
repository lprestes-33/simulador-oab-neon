# Script para regredir o Simulador OAB Neon para a versao v16 (commit f7d0320)
$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)

Write-Host "Restaurando index.html e sw.js para a versao v16..." -ForegroundColor Cyan
Copy-Item (Join-Path $PSScriptRoot "index.v16.html") (Join-Path $RepoDir "index.html") -Force
Copy-Item (Join-Path $PSScriptRoot "sw.v16.js") (Join-Path $RepoDir "sw.js") -Force

$swPath = Join-Path $RepoDir "sw.js"
$swContent = Get-Content $swPath -Raw -Encoding UTF8
$swContent = $swContent -replace 'oab48-neon-pwa-v16', 'oab48-neon-pwa-v16-rollback'
Set-Content -Path $swPath -Value $swContent -Encoding UTF8

Write-Host "Versao v16 restaurada com sucesso!" -ForegroundColor Green
$resp = Read-Host "Deseja fazer commit e push para o GitHub Pages agora? (s/N)"
if ($resp -match "^[sS]") {
  Push-Location $RepoDir
  git add index.html sw.js
  git commit -m "Rollback para versao v16 (f7d0320)"
  git push origin main
  Pop-Location
  Write-Host "Rollback publicado no GitHub Pages!" -ForegroundColor Green
}

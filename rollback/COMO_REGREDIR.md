# Como Regredir a Versão do Simulador OAB Neon

Este diretório contém o backup exato da versão **v12 (`09941ad`)**, anterior à implantação dos 5 agentes especialistas.

## Opção 1 — Script Automático (Windows / PowerShell)
Execute no PowerShell dentro da pasta `simulador-oab-neon`:
```powershell
.\rollback\RESTAURAR_VERSAO_ANTERIOR.ps1
```
O script restaura `index.html` e `sw.js` a partir dos arquivos em `rollback/` e pergunta se deseja enviar (`git push`) para o GitHub Pages.

## Opção 2 — Via Git (Qualquer Sistema)
```bash
git checkout 09941ad -- index.html sw.js
git commit -m "Rollback para versao v12"
git push origin main
```

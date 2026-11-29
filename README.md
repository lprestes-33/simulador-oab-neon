# Simulador OAB 48º EOU — PWA Neon Interativo

Aplicativo Web Progressivo (PWA) de questões da OAB 48º EOU, adaptado para **Notebook e Android**, com:

- **Instalável como App (PWA)** no Android e Desktop (funciona 100% offline via Service Worker).
- **Salvamento persistente** (`localStorage`) de respostas, alternativas riscadas, marcações de revisão e histórico de múltiplos simulados.
- **Cronômetros persistentes:** tempo total da prova (com pausa/retomada) e tempo individual por questão.
- **Sincronização automática em nuvem (Notebook ↔ Android)** via **Gist privado** na sua conta GitHub.
- **Compatível com NotebookLM:** aceita tanto **texto puro estruturado** (`=== QUESTAO ===`) quanto **JSON**, com mesclagem de lotes.

## Como ativar a sincronização automática entre Notebook e Android

1. Abra o app publicado no GitHub Pages e clique em **`Sync: Local`** no topo.
2. Clique em **Gerar token rápido no GitHub** (cria um token com permissão apenas de `gist`), cole o token e clique em **Conectar & Sincronizar Agora**.
3. Clique em **Copiar Código p/ Android**, abra o mesmo link no celular Android, toque em **`Sync: Local`** → **Pareamento rápido** → cole o código e toque em **Aplicar**.
4. Pronto! A partir daí todo progresso e cronômetro sincronizam automaticamente entre os aparelhos.

## Como instalar no Android

1. Abra o link do GitHub Pages no **Chrome** do Android.
2. Toque no botão **`Instalar App`** no topo (ou menu `⋮` → **Adicionar à tela inicial / Instalar aplicativo**).

# Projeto Apps Script

Esta pasta foi preparada para importar e trabalhar localmente no projeto Apps Script abaixo.

- Planilha: https://docs.google.com/spreadsheets/d/1gw_HcTeK2UQTR__r88bAfa50C6Kuu3JBEidty_TCxUc/edit?gid=318652179#gid=318652179
- Script ID: `1TBdwS1ghdhI4X9GPKWlF2DUZh-SzrO7eUDr66K0sScTn8K_cbPxDxOqU`

## Importar o codigo

O download do projeto exige login Google com acesso ao Apps Script. Neste ambiente ainda nao existe `clasp` autenticado, entao rode:

```powershell
cd "C:\Users\Usuario\Documents\Codex\2026-05-09\quero-que-voce-importe-meu-projeto\apps-script-projeto"
.\tools\import-apps-script.ps1
```

Se o `clasp` ainda nao estiver instalado, o script vai mostrar os comandos necessarios. Depois do login, ele clona o projeto para a pasta `src`.

## Fluxo de trabalho

Depois de importado:

```powershell
clasp pull
clasp push
```

Use `clasp pull` para trazer mudancas do editor web do Apps Script, e `clasp push` para enviar alteracoes locais.

Referencias oficiais:

- https://developers.google.com/apps-script/guides/clasp
- https://developers.google.com/apps-script/api/reference/rest/v1/projects/getContent

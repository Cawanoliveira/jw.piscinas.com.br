param(
    [string]$ScriptId = "1TBdwS1ghdhI4X9GPKWlF2DUZh-SzrO7eUDr66K0sScTn8K_cbPxDxOqU"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path -Parent $PSScriptRoot
Set-Location $ProjectRoot

$ClaspCommand = Get-Command clasp -ErrorAction SilentlyContinue
$FallbackClasp = Join-Path $env:APPDATA "npm\clasp.cmd"

if ($ClaspCommand) {
    $ClaspExe = $ClaspCommand.Source
} elseif (Test-Path $FallbackClasp) {
    $ClaspExe = $FallbackClasp
} else {
    Write-Host "clasp nao esta instalado no PATH." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Instale Node.js LTS com npm e depois rode:"
    Write-Host "  npm install -g @google/clasp"
    Write-Host "  clasp login"
    Write-Host ""
    Write-Host "Depois execute novamente:"
    Write-Host "  .\tools\import-apps-script.ps1"
    exit 1
}

try {
    & $ClaspExe show-authorized-user | Out-Host
} catch {
    Write-Host "Nao foi possivel confirmar login do clasp. Abrindo fluxo de login..." -ForegroundColor Yellow
    & $ClaspExe login
}

if (Test-Path ".\.clasp.json") {
    Write-Host "Projeto ja configurado. Atualizando arquivos com clasp pull..." -ForegroundColor Cyan
    & $ClaspExe pull
    exit $LASTEXITCODE
}

New-Item -ItemType Directory -Force -Path ".\src" | Out-Null

$HelpText = (& $ClaspExe --help) -join "`n"
if ($HelpText -match "clone-script") {
    $CloneCommand = "clone-script"
} else {
    $CloneCommand = "clone"
}

Write-Host "Clonando Apps Script $ScriptId para .\src ..." -ForegroundColor Cyan
& $ClaspExe $CloneCommand $ScriptId --rootDir "src"
exit $LASTEXITCODE

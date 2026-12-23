[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Destination,
    [string]$Repo = "https://github.com/pbocompila/Agile-workflow.git",
    [switch]$Force
)

$ErrorActionPreference = "Stop"

function Show-Usage {
    Write-Host "Uso: .\scripts\install.ps1 -Destination <caminho-do-app> [-Force] [-Repo <url>]"
    Write-Host "Exemplo: .\scripts\install.ps1 -Destination C:\projetos\meu-app"
}

function Copy-DirectoryContents {
    param([string]$Source, [string]$Destination)

    if (-not (Test-Path -LiteralPath $Source)) { return }
    New-Item -ItemType Directory -Force -Path $Destination | Out-Null

    Get-ChildItem -LiteralPath $Source -Force | ForEach-Object {
        $target = Join-Path $Destination $_.Name
        if ($_.PSIsContainer) {
            Copy-DirectoryContents -Source $_.FullName -Destination $target
        }
        else {
            Copy-Item -LiteralPath $_.FullName -Destination $target -Force
        }
    }
}

if ([string]::IsNullOrWhiteSpace($Destination)) {
    Show-Usage
    exit 1
}

$Destination = [System.IO.Path]::GetFullPath($Destination)
$SourceRoot = Split-Path -Parent $PSScriptRoot
$TempClone = $null

try {
    if (-not ((Test-Path -LiteralPath (Join-Path $SourceRoot "AGENTS.md")) -and
              (Test-Path -LiteralPath (Join-Path $SourceRoot "skills")))) {
        $TempClone = Join-Path ([System.IO.Path]::GetTempPath()) ("catavento-" + [guid]::NewGuid().ToString("N"))
        Write-Host "Clonando Catavento de $Repo ..."
        & git clone --depth 1 $Repo $TempClone | Out-Host
        if ($LASTEXITCODE -ne 0) {
            throw "Falha ao clonar o repositorio Catavento: $Repo"
        }
        $SourceRoot = $TempClone
    }

    if (-not (Test-Path -LiteralPath (Join-Path $SourceRoot "AGENTS.md"))) {
        throw "Fonte do Catavento invalida: AGENTS.md nao encontrado em $SourceRoot"
    }

    if (-not (Test-Path -LiteralPath $Destination)) {
        New-Item -ItemType Directory -Force -Path $Destination | Out-Null
    }

    $destAgents = Join-Path $Destination "AGENTS.md"
    if ((Test-Path -LiteralPath $destAgents) -and -not $Force) {
        throw "AGENTS.md ja existe em $Destination. Faca backup e use -Force para sobrescrever."
    }

    # Arquivos e pastas principais
    Copy-Item -LiteralPath (Join-Path $SourceRoot "AGENTS.md") -Destination $destAgents -Force
    Copy-DirectoryContents -Source (Join-Path $SourceRoot "skills") -Destination (Join-Path $Destination "skills")
    Copy-DirectoryContents -Source (Join-Path $SourceRoot "scripts") -Destination (Join-Path $Destination "scripts")

    # OpenHands: config e hooks; memoria fica para o projeto destino
    New-Item -ItemType Directory -Force -Path (Join-Path $Destination ".openhands") | Out-Null
    Copy-Item -LiteralPath (Join-Path $SourceRoot ".openhands\config.yaml") -Destination (Join-Path $Destination ".openhands\config.yaml") -Force
    Copy-DirectoryContents -Source (Join-Path $SourceRoot ".openhands\hooks") -Destination (Join-Path $Destination ".openhands\hooks")

    # Comandos Kilo
    Copy-DirectoryContents -Source (Join-Path $SourceRoot ".kilo\commands") -Destination (Join-Path $Destination ".kilo\commands")

    # Documentacao essencial
    $destDocs = Join-Path $Destination "docs"
    New-Item -ItemType Directory -Force -Path $destDocs | Out-Null
    foreach ($doc in @("database-decisions.md", "bmad-integration.md")) {
        $docPath = Join-Path $SourceRoot "docs\$doc"
        if (Test-Path -LiteralPath $docPath) {
            Copy-Item -LiteralPath $docPath -Destination (Join-Path $destDocs $doc) -Force
        }
    }

    # Testes de roteamento e testes das skills do framework
    $destTests = Join-Path $Destination "tests"
    New-Item -ItemType Directory -Force -Path $destTests | Out-Null
    $routingCases = Join-Path $SourceRoot "tests\routing-cases.md"
    if (Test-Path -LiteralPath $routingCases) {
        Copy-Item -LiteralPath $routingCases -Destination (Join-Path $destTests "routing-cases.md") -Force
    }
    $skillTests = Join-Path $SourceRoot "tests\skills"
    if (Test-Path -LiteralPath $skillTests) {
        Copy-DirectoryContents -Source $skillTests -Destination (Join-Path $destTests "skills")
    }

    Write-Host ""
    Write-Host "Catavento instalado em: $Destination"
    Write-Host "Proximos passos:"
    Write-Host "  1. Abra a IA no projeto destino (o AGENTS.md sera carregado)."
    Write-Host "  2. Use o prompt de onboarding do README do Catavento ou chame /spec, /build, /commit."
    Write-Host "  3. Rode python scripts/validate_routing.py para validar o roteamento."
}
finally {
    if ($TempClone -and (Test-Path -LiteralPath $TempClone)) {
        Remove-Item -LiteralPath $TempClone -Recurse -Force -ErrorAction SilentlyContinue
    }
}

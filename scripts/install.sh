#!/usr/bin/env bash
# Instala o Catavento (Catavento Framework) dentro de uma aplicacao existente.
# Uso:
#   bash scripts/install.sh /caminho/do/app [--force] [--repo <url>]
#   curl -fsSL https://raw.githubusercontent.com/pbocompila/Agile-workflow/main/scripts/install.sh | bash -s -- /caminho/do/app

set -euo pipefail

REPO="${CATAVENTO_REPO:-https://github.com/pbocompila/Agile-workflow.git}"
FORCE=0
DESTINATION=""

show_usage() {
    echo "Uso: bash scripts/install.sh <caminho-do-app> [--force] [--repo <url>]"
    echo "Exemplo: bash scripts/install.sh ~/projetos/meu-app"
}

while [ $# -gt 0 ]; do
    case "$1" in
        -f|--force)
            FORCE=1
            shift
            ;;
        --repo)
            if [ $# -lt 2 ]; then
                echo "Erro: --repo exige uma URL" >&2
                exit 1
            fi
            REPO="$2"
            shift 2
            ;;
        -h|--help)
            show_usage
            exit 0
            ;;
        -*)
            echo "Erro: opcao desconhecida: $1" >&2
            show_usage
            exit 1
            ;;
        *)
            if [ -z "$DESTINATION" ]; then
                DESTINATION="$1"
            else
                echo "Erro: argumento inesperado: $1" >&2
                show_usage
                exit 1
            fi
            shift
            ;;
    esac
done

if [ -z "$DESTINATION" ]; then
    show_usage
    exit 1
fi

TEMP_CLONE=""
cleanup() {
    if [ -n "$TEMP_CLONE" ] && [ -d "$TEMP_CLONE" ]; then
        rm -rf "$TEMP_CLONE"
    fi
}
trap cleanup EXIT

# Detecta se o script esta dentro de um checkout do Catavento.
SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi
SOURCE_ROOT=""
if [ -n "$SCRIPT_DIR" ]; then
    CANDIDATE="$(cd "$SCRIPT_DIR/.." && pwd)"
    if [ -f "$CANDIDATE/AGENTS.md" ] && [ -d "$CANDIDATE/skills" ]; then
        SOURCE_ROOT="$CANDIDATE"
    fi
fi

# Se foi executado via curl | bash ou fora do repo, clona temporariamente.
if [ -z "$SOURCE_ROOT" ]; then
    TEMP_CLONE="$(mktemp -d)"
    echo "Clonando Catavento de $REPO ..."
    git clone --depth 1 "$REPO" "$TEMP_CLONE" >/dev/null
    SOURCE_ROOT="$TEMP_CLONE"
fi

if [ ! -f "$SOURCE_ROOT/AGENTS.md" ]; then
    echo "Erro: fonte do Catavento invalida: AGENTS.md nao encontrado em $SOURCE_ROOT" >&2
    exit 1
fi

if [ ! -d "$DESTINATION" ]; then
    mkdir -p "$DESTINATION"
fi

if [ -f "$DESTINATION/AGENTS.md" ] && [ "$FORCE" -ne 1 ]; then
    echo "Erro: AGENTS.md ja existe em $DESTINATION. Faca backup e use --force para sobrescrever." >&2
    exit 1
fi

copy_dir_contents() {
    local src="$1"
    local dst="$2"
    if [ ! -d "$src" ]; then
        return 0
    fi
    mkdir -p "$dst"
    cp -R "$src/." "$dst/"
}

# Arquivos e pastas principais
cp "$SOURCE_ROOT/AGENTS.md" "$DESTINATION/AGENTS.md"
copy_dir_contents "$SOURCE_ROOT/skills" "$DESTINATION/skills"
copy_dir_contents "$SOURCE_ROOT/scripts" "$DESTINATION/scripts"

# OpenHands: config e hooks; memoria fica para o projeto destino
mkdir -p "$DESTINATION/.openhands"
cp "$SOURCE_ROOT/.openhands/config.yaml" "$DESTINATION/.openhands/config.yaml"
copy_dir_contents "$SOURCE_ROOT/.openhands/hooks" "$DESTINATION/.openhands/hooks"

# Comandos Kilo
copy_dir_contents "$SOURCE_ROOT/.kilo/commands" "$DESTINATION/.kilo/commands"

# Documentacao essencial
mkdir -p "$DESTINATION/docs"
for doc in database-decisions.md bmad-integration.md; do
    if [ -f "$SOURCE_ROOT/docs/$doc" ]; then
        cp "$SOURCE_ROOT/docs/$doc" "$DESTINATION/docs/$doc"
    fi
done

# Testes de roteamento e testes das skills do framework
mkdir -p "$DESTINATION/tests"
if [ -f "$SOURCE_ROOT/tests/routing-cases.md" ]; then
    cp "$SOURCE_ROOT/tests/routing-cases.md" "$DESTINATION/tests/routing-cases.md"
fi
if [ -d "$SOURCE_ROOT/tests/skills" ]; then
    copy_dir_contents "$SOURCE_ROOT/tests/skills" "$DESTINATION/tests/skills"
fi

echo ""
echo "Catavento instalado em: $DESTINATION"
echo "Proximos passos:"
echo "  1. Abra a IA no projeto destino (o AGENTS.md sera carregado)."
echo "  2. Use o prompt de onboarding do README do Catavento ou chame /spec, /build, /commit."
echo "  3. Rode python scripts/validate_routing.py para validar o roteamento."

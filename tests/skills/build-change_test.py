"""Testes estruturais da skill build-change (Catavento)."""

from pathlib import Path

SKILL = Path("skills/build-change.md")


def test_skill_exists():
    assert SKILL.exists(), "skills/build-change.md deve existir"


def test_frontmatter_has_name_and_description():
    content = SKILL.read_text(encoding="utf-8")
    assert content.startswith("---")
    assert "name: build-change" in content
    assert "description:" in content


def test_required_sections():
    content = SKILL.read_text(encoding="utf-8")
    for section in [
        "## Quando usar",
        "## Quando NÃO usar",
        "## Pré-condições",
        "## Instruções",
        "## Formato de saída",
        "## Entrega para",
        "## Exemplos",
    ]:
        assert section in content, f"Seção obrigatória ausente: {section}"


def test_preserves_catavento_quality_and_db_rules():
    content = SKILL.read_text(encoding="utf-8")
    for term in ["Quality Protocol", "TDD", "database-decisions.md", "Fast Lane", "Full Depth"]:
        assert term in content, f"Conceito obrigatório ausente: {term}"

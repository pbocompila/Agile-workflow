"""Testes estruturais da skill project-context (Catavento)."""

from pathlib import Path

SKILL = Path("skills/project-context.md")


def test_skill_exists():
    assert SKILL.exists(), "skills/project-context.md deve existir"


def test_frontmatter_has_name_and_description():
    content = SKILL.read_text(encoding="utf-8")
    assert content.startswith("---")
    assert "name: project-context" in content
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


def test_mentions_bmad_attribution_and_no_commit_rule():
    content = SKILL.read_text(encoding="utf-8")
    assert "BMAD-METHOD (MIT)" in content
    assert "Não commitar" in content or "não commitar" in content.lower()

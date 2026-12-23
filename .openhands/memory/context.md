# Contexto Persistente — Catavento (OpenHands)

> Atualizado automaticamente pelo hook `post_edit.py` e pelo Agent Manager.
> Não edite manualmente — use para continuidade entre sessões.

---

## Estado Atual do Projeto

**Última Atualização:** 2026-12-15
**Branch Ativa:** main
**Último Commit:** `c1b895a` feat(skills): adicionar 6 skills dos 5 fundamentos de segurança (@manodeyvin)
**Identidade:** Catavento (antigo AI Dev Framework / Agile-workflow)
**Integração:** BMAD-METHOD (MIT) incorporado como camada adaptativa — ver `docs/bmad-integration.md`

### Arquivos Principais
- `AGENTS.md` — Router de skills + guia raiz (identidade Catavento)
- `README.md` — Onboarding, estrutura, skills, integração BMAD
- `docs/bmad-integration.md` — Mapeamento BMAD ↔ Catavento, atribuição MIT, convivência
- `docs/update-plan.md` — Roadmap único (BMAD + todas as pendências herdadas)
- `skills/deterministic-validator.md` — Validação + auto-correção
- `scripts/quality_gate.sh` — Pipeline qualidade
- `scripts/validate_routing.py` — Validador roteamento (atualmente 19/24, 5 falhas)
- `scripts/modification_report.py` — Relatórios modificação
- `.openhands/hooks/post_edit.py` — Hook auto-correção
- `.openhands/hooks/pre_commit.py` — Hook pré-commit
- `.openhands/hooks/post_skill_load.py` — Hook validação skill
- `.openhands/config.yaml` — Config OpenHands

### Skills Ativas
| Skill | Status | Testes |
|-------|--------|--------|
| spec-generator | ✅ Disponível (BMAD: Fast Lane/Full Depth, ticket tree opcional) | ❌ Falta `tests/skills/spec-generator_test.py` |
| build-change | ✅ NOVA (BMAD build/code-review) | ✅ `tests/skills/build-change_test.py` |
| commit-architect | ✅ Disponível | ❌ Falta `tests/skills/commit-architect_test.py` |
| agile-orchestrator | ✅ Disponível (BMAD: Clarify→Plan→Build→Learn) | ❌ Falta `tests/skills/agile-orchestrator_test.py` |
| project-context | ✅ NOVA (BMAD project-context) | ✅ `tests/skills/project-context_test.py` |
| deterministic-validator | ✅ Disponível (hooks) | ❌ Falta `tests/skills/deterministic-validator_test.py` |
| race-condition-auditor | ✅ Disponível | ❌ Falta teste |
| idempotency-auditor | ✅ Disponível | ❌ Falta teste |
| client-trust-auditor | ✅ Disponível | ❌ Falta teste |
| separation-of-concerns-refactorer | ✅ Disponível | ❌ Falta teste |
| integration-test-generator | ✅ Disponível | ❌ Falta teste |
| auditoria-combinada | ✅ Disponível | ❌ Falta teste |

---

## Decisões Recentes

1. **Adotado OpenHands como Harness principal** — sandbox, hooks, memória, Agent Manager
2. **Identidade renomeada para Catavento** — arquivos ativos atualizados; renomear remoto GitHub é ação manual pendente
3. **BMAD-METHOD incorporado conceitualmente** — Fast Lane/Full Depth, Clarify→Plan→Build & Verify→Learn & Adjust, revisão com triagem, project-context, built vs done; sem copiar runtime/repositório upstream
4. **Skills novas**: `build-change` e `project-context` com testes estruturais
5. **Criado `docs/bmad-integration.md`** com mapeamento, licença MIT e regras de convivência

---

## Próximos Passos (Backlog)

- [ ] Corrigir 5 falhas de roteamento em `scripts/validate_routing.py` (CC-03, CC-05, TC-18, CC-07 e TC-07 desatualizado)
- [ ] Criar testes para skills existentes em `tests/skills/`
- [ ] Instalar dependências: `ruff`, `markdownlint-cli`, `shellcheck`, `mypy`, `pytest`, `pytest-cov`
- [ ] Executar `quality_gate.sh` e deixar pipeline verde
- [ ] Criar `.kilo/reports/.gitkeep` e `.gitignore` global (`.env`, `*.key`, `*.pem`, `secrets/`)
- [ ] Criar templates de ticket tree em `docs/tickets/` e casos de roteamento das novas skills
- [ ] Configurar Agent Manager com worktrees + Docker + secrets
- [ ] Atualizar `docs/update-plan.md` conforme fases forem concluídas

---

## Log de Sessão (Auto-atualizado)

```
2026-10-20 13:38 — Iniciada estrutura Harness Engineering
2026-10-20 13:39 — Criado agents.md raiz
2026-10-20 13:40 — Criada skill deterministic-validator.md
2026-10-20 13:40 — Criados scripts: quality_gate.sh, validate_routing.py, modification_report.py
2026-10-20 13:41 — Criados hooks OpenHands: post_edit.py, pre_commit.py, post_skill_load.py
2026-10-20 13:41 — Criado .openhands/config.yaml
2026-10-20 13:42 — Criado context.md (este arquivo)
2026-12-15 — Identidade alterada para Catavento
2026-12-15 — Incorporado BMAD-METHOD: docs/bmad-integration.md, skills build-change e project-context, atualizações em spec-generator/agile-orchestrator
2026-12-15 — docs/update-plan.md unificado com todas as pendências + BMAD
```

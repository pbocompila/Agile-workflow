# Integração BMAD-METHOD — Catavento

> **Catavento** incorpora conceitos do [BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD) (MIT License) sem abrir mão da sua essência: roteamento determinístico por intenção em Português, protocolo de qualidade, matriz de decisão de banco A–E, skills dos 5 fundamentos de segurança e validação determinística no OpenHands.

**Upstream de referência:** `bmad-code-org/BMAD-METHOD` — commit `466d3822ba28eeff215d08a52500b2aa4df06cf3` (v7, Agent Skills).
**Licença upstream:** MIT — Copyright (c) 2025 BMad Code, LLC. Consulte `LICENSE` no repositório original para atribuição completa.

---

## 1. Essência que permanece no Catavento

| Pilar | Regra preservada |
|-------|------------------|
| **Roteamento** | `AGENTS.md` é o router; no máximo 1 skill por turno; sem match → resposta normal; empate → perguntar; `use skill X` / `no skill` mandam |
| **Idioma e artefatos** | Skills, prompts e saídas em Português; `docs/prd.md`, `docs/spec.md`, `.kilo/reports/` |
| **Quality Protocol** | TDD obrigatório, testes imutáveis, gates antes de commit, failure loop QA → Coder, override rastreável |
| **Database Decision Protocol** | Toda entidade classificada A–E antes de modelar schema (`docs/database-decisions.md`) |
| **5 Fundamentos de Segurança** | `race-condition-auditor`, `idempotency-auditor`, `client-trust-auditor`, `separation-of-concerns-refactorer`, `integration-test-generator` + `auditoria-combinada` |
| **Validação determinística** | `scripts/validate_routing.py`, `scripts/quality_gate.sh`, `scripts/modification_report.py` e hooks OpenHands |

Nada disso é substituído pelo BMAD: o BMAD entra como **camada opcional de profundidade de planejamento e execução**, não como runtime obrigatório.

---

## 2. O que foi incorporado do BMAD-METHOD

| Conceito BMAD | Como entra no Catavento | Onde está |
|---------------|-------------------------|-----------|
| **Dimensionamento adaptativo (Fast Lane / Full Depth)** | Ajustes pequenos seguem direto para build; trabalho complexo escala para PRD, Spec, arquitetura e tickets | `skills/build-change.md`, `skills/spec-generator.md`, `skills/agile-orchestrator.md` |
| **Ciclo Clarify → Plan → Build & Verify → Learn & Adjust** | Vira o eixo do orquestrador e do build, mantendo TDD e gates | `skills/agile-orchestrator.md`, `skills/build-change.md` |
| **Build loop plan → implement → review → verify** | Skill dedicada para executar uma história/mudança ponta a ponta com revisão independente e triagem de achados | `skills/build-change.md` |
| **Agentes especialistas** (analista, PM, PO, UX, arquiteto, dev) | Mapeados para os papéis existentes `@agent-architect`, `@agent-coder`, `@agent-qa-auditor` | `AGENTS.md`, `skills/agile-orchestrator.md` |
| **Ticket tree** (Initiative → Epic → Story) | Opcional para trabalho grande em `docs/tickets/`, sem obrigar quem só precisa de `docs/prd.md` + `docs/spec.md` | `skills/spec-generator.md`, `skills/agile-orchestrator.md` |
| **Project context verificado** (`AGENTS.md` enxuto, com fatos checados e pitfalls) | Nova skill `project-context` para criar/atualizar/auditar o contexto do repositório | `skills/project-context.md` |
| **`[ASSUMPTION]` explícito** | Suposições de planejamento marcadas para validação humana | `skills/spec-generator.md`, `skills/build-change.md` |
| **Parar em `built`; humano marca `done`** | Agente entrega código revisado e testado; aceite final é do usuário | `skills/build-change.md`, `skills/agile-orchestrator.md` |
| **Skills em formato aberto + customização sem fork** | Catavento mantém `skills/*.md` em formato aberto e reserva futuro `custom/` para overrides | `docs/update-plan.md` (Fase 2) |
| **Retrospectiva / learn and adjust** | Incorporada à melhoria contínua do orquestrador e ao encerramento do build | `skills/agile-orchestrator.md` |

### O que NÃO foi copiado

- Não foi feito vendor do repositório BMAD inteiro, nem trazido o renderer Python/uv ou a obrigatoriedade de Node.js.
- O Catavento continua funcionando **100% markdown + Python stdlib** (scripts de validação).
- O BMAD pode ser instalado em paralelo no repositório consumidor (`npx bmad-method`) quando o time quiser os workflows/agentes dele; o router do Catavento continua sendo a porta de entrada padrão.

---

## 3. Como Catavento e BMAD coexistem

```
Usuário
  │
  ▼
Catavento Router (AGENTS.md) ──► skills Catavento (PT-BR, determinísticas)
  │                                   │
  │ Fast Lane / Full Depth            ├─► spec-generator (PRD/Spec/tickets)
  │                                   ├─► build-change (plan → code → review → verify)
  │                                   ├─► project-context (AGENTS.md verificado)
  │                                   ├─► commit-architect (Conventional Commits)
  │                                   └─► skills dos 5 fundamentos + auditoria-combinada
  │
  └─(opcional) BMAD instalado no repositório consumidor
       bmad / bmad-build / bmad-code-review / bmad-project-context ...
```

Regras de convivência:

1. **Uma porta de entrada:** o usuário fala com o Catavento pelo `AGENTS.md`; se o BMAD estiver instalado, skills BMAD podem ser invocadas explicitamente dentro da etapa de build.
2. **Sem conflito de artefatos:** Catavento usa `docs/prd.md`, `docs/spec.md`, `docs/tickets/` e `.kilo/reports/`; BMAD usa `_bmad/` e `_bmad-output/`. Nenhum sobrescreve o outro.
3. **Fonte da verdade de qualidade:** os gates e validadores do Catavento (`quality_gate.sh`, `validate_routing.py`) continuam bloqueando commits, independentemente de qual workflow gerou o código.
4. **Sem duplicar instruções:** o `AGENTS.md` referencia o BMAD em uma única seção (`docs/bmad-integration.md`) em vez de repetir prompts do upstream.
5. **Licença preservada:** qualquer adaptação textual de conceitos BMAD mantém a atribuição MIT neste documento e no skill correspondente.

---

## 4. Fontes upstream consultadas

- `README.md` — visão geral v7, Core Tools, Method, módulos opcionais
- `docs/start/how-bmad-works.md` — quatro atividades, ticket tree, dimensionamento, built vs done
- `docs/agents/agents.md` — agentes especialistas e papéis
- `docs/plan/write-a-prd.md` — PRD adaptativo, `[ASSUMPTION]`, stakes
- `skills/method/bmad-build/SKILL.md` — build ponta a ponta
- `skills/method/bmad-code-review/SKILL.md` — revisão independente com triagem
- `skills/method/bmad-project-context/SKILL.md` — contexto verificado do repositório
- `skills/core-tools/bmad/SKILL.md` — agente coordenador (Chief of Staff)
- `AGENTS.md` — governança do repositório upstream

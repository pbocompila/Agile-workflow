---
name: agile-orchestrator
description: Meta-skill que orquestra o fluxo completo de desenvolvimento: planejamento (spec-generator) → implementação → commits (commit-architect) → deploy/QA. Use quando o usuário quer seguir o workflow estruturado ponta-a-ponta.
---

## Quando usar
- Usuário quer iniciar um projeto novo do zero com processo completo
- Precisa de checklist estruturado cobrindo: ferramentas, planejamento, implementação, deploy, qualidade
- Quer garantir que todas as etapas do workflow sejam seguidas em ordem

## Quando NÃO usar
- Apenas quer gerar PRD/Spec → use spec-generator
- Apenas quer organizar commits → use commit-architect
- Tarefa pontual (bug fix, refatoração, dúvida técnica)

## Pré-condições
- Nenhuma (é o ponto de entrada do framework)
- **Quality Protocol (AGENTS.md):** Fluxo architect → coder → qa-auditor com quality gates e failure loop
- **Database Decision Protocol (docs/database-decisions.md):** Decisão de storage por tipo de dado validada no Passo 1

## Instruções
Orquestre o fluxo conforme Quality Protocol (AGENTS.md):

### Quality Gate & Roles (mapeamento BMAD)
- **@agent-architect** (Winston/arquiteto): Define estrutura, contratos, constraints (Passo 1 via spec-generator)
- **@agent-coder** (Amelia/dev): Implementa código alinhado à spec + testes (TDD) (Passo 2)
- **@agent-qa-auditor** (revisão independente): Verifica testes, lint, coverage, edge cases; gera relatório em `.kilo/reports/`
- **Failure Loop**: QA reprova → retorna ao @agent-coder; só encerra após aprovação
- **Override**: Exceções ao protocolo exigem justificativa explícita e rastreável

### Atividades (BMAD adaptado ao Catavento)
1. **Clarify** — por que construir, o que deve ser verdade, o que está fora de escopo (stakes definem profundidade)
2. **Plan** — requisitos, PRD/Spec, decisões de banco A–E e histórias/tickets prontos
3. **Build & Verify** — Fast Lane para ajuste pequeno (`build-change`) ou Full Depth para trabalho complexo; TDD + revisão + gates
4. **Learn & Adjust** — retrospectiva ao final de cada épico; mudanças de escopo voltam para o plano
- **Built vs Done:** o agente encerra em `built`; somente o humano (ou fluxo autorizado) marca `done`
- Se o BMAD-METHOD estiver instalado no repositório consumidor, skills `bmad-*` podem apoiar planejamento/build; os gates do Catavento continuam obrigatórios

### Passo 0: Preparar Ferramentas (One-Time)
- Verificar/install: antigravity-toolkit, openclaude/opencode, plugin Figma
- Instalar skill Caveman
- Configurar: Conventional Commits, standard-version, commit-architect skill

### Passo 1: Planejamento (@agent-architect → spec-generator)
- **spec-generator**: Criar PRD (docs/prd.md) e Spec (docs/spec.md) com critérios testáveis
- **Dimensionar (BMAD):** Fast Lane (spec enxuta) vs Full Depth (PRD + Spec + arquitetura); trabalho grande pode gerar ticket tree opcional em `docs/tickets/` (iniciativa → épico → história)
- **Database Decision Gate (obrigatório)**: Validar matriz de storage por entidade (docs/database-decisions.md) — cada entidade classificada A–E, tecnologia escolhida, justificativa registrada
- Marcar suposições com `[ASSUMPTION: ...]`; usar `project-context` se o `AGENTS.md` do repo estiver desatualizado
- Gerar agent.md, vision.md, manifesto.md, esquema do BD
- Definir stack (Web vs automação local), deploy target, versionamento

### Passo 2: Implementação (@agent-coder)
- Para cada história/mudança, usar o fluxo de `build-change`: planejar → implementar → revisar/triar → verificar
- Codificar baseado nas Tech Specs (docs/spec.md)
- **TDD obrigatório**: testes criados/atualizados antes da implementação, demonstrar falha primeiro
- Manter sincronia scripts ↔ banco de dados

### Passo 3: Quality Assurance (@agent-qa-auditor)
- Executar testes, lint/static analysis, coverage
- Verificar edge cases e regressões
- Gerar Modification Report em `.kilo/reports/`
- **Se falhar**: retornar ao @agent-coder com detalhes; bloquear commit

### Passo Final: Deployment & QA (@agent-coder → commit-architect)
- **commit-architect**: Snapshots (chore(snapshot)), commits organizados (após gates passarem)
- Testes antes de Code Review
- Docs atualizadas, Changelog via standard-version
- Code Review (segurança, performance)
- Branch flow: main → feature → main

### Melhoria Contínua / Learn & Adjust (não-diário)
- Retrospectiva ao final de cada épico: o que funcionou, o que travou, o que replanejar
- Testes: cobertura total (unit/integração)
- Performance: Big-O, remover over-engineering
- Segurança: credenciais, permissões
- UX: fluidez, logs
- Estética: interface, organização código
- Registrar pitfalls recorrentes via `project-context` no `AGENTS.md`

## Formato de saída
- Checklist executável por fase
- Delega para spec-generator (Passo 1), implementação (Passo 2), qa-auditor (Passo 3), commit-architect (Passo Final)
- Relatórios de QA em `.kilo/reports/`

## Entrega para
spec-generator (Passo 1) → implementação (Passo 2) → qa-auditor (Passo 3) → commit-architect (Passo Final)

## Exemplos
**Entrada**: "Quero criar um sistema de gestão de tarefas seguindo o workflow completo"
**Saída**: Checklist Passo 0 → delega spec-generator para Passo 1 → implementação com TDD → qa-auditor valida → commit-architect para Passo Final
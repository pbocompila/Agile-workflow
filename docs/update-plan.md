# Planejamento de Update — Catavento (OpenHands + BMAD-METHOD)

> Roadmap único do Catavento: fecha os gaps herdados do AI Dev Framework/Agile-workflow, consolida a nova identidade e organiza a incorporação progressiva do BMAD-METHOD sem perder a essência do projeto.

**Legenda:** `[x]` feito · `[ ]` pendente

---

## Resumo Executivo

O Catavento já possui a base funcional (router, skills, hooks OpenHands, validação determinística, 5 fundamentos de segurança e matriz de banco A–E) e agora incorpora conceitos do BMAD-METHOD (MIT) como camada adaptativa de planejamento e execução. Ainda há lacunas críticas em **testes de skills**, **segurança de pipeline**, **CI/CD**, **secrets**, **auditoria de agente**, **rollback** e **governança** (roteamento determinístico agora em 24/24). Este plano unifica tudo em 9 fases.

### Essência preservada

- Português como idioma de skills e artefatos
- Router determinístico em `AGENTS.md` (1 skill por turno; `use skill X` / `no skill`)
- Quality Protocol (TDD, testes imutáveis, gates, failure loop QA→Coder, override rastreável)
- Database Decision Protocol (matriz A–E em `docs/database-decisions.md`)
- 5 fundamentos de segurança + `auditoria-combinada`
- Validação determinística em Python stdlib + hooks OpenHands (sem runtime obrigatório)

---

## Fase 0 — Base Existente (5 Fundamentos de Segurança)

**Status:** skills criadas (commit `c1b895a`); execução das auditorias e correções pendente.

### 0.1 race-condition-auditor
- [x] Criar `skills/race-condition-auditor.md`
- [ ] Executar auditoria de race conditions nos endpoints de escrita
- [ ] Aplicar correções por ordem: unique index > operação atômica > SELECT FOR UPDATE
- [ ] Criar testes de concorrência (2 requisições simultâneas → 1 efeito)
- **Regra:** Não propor Redis, fila ou lock em memória se o banco resolve

### 0.2 idempotency-auditor
- [x] Criar `skills/idempotency-auditor.md`
- [ ] Mapear todos os webhooks recebidos e endpoints de pagamento
- [ ] Criar tabela de eventos processados com ID único
- [ ] Implementar verificação de assinatura com corpo bruto
- [ ] Implementar idempotency key (UUID v4) para chamadas ao gateway
- [ ] Aceitar header Idempotency-Key em endpoints de entrada
- **Regra:** Não usar dado pessoal (e-mail, CPF) como chave de idempotência

### 0.3 client-trust-auditor
- [x] Criar `skills/client-trust-auditor.md`
- [ ] Mover regras de negócio do front para o servidor (preço, desconto, permissão, plano)
- [ ] Remover segredos do front (service_role, chaves de terceiros)
- [ ] Auditar RLS e policies do Supabase/banco exposto
- [ ] Gerar relatório de segurança primeiro (sem alterar nada)
- **Regra:** Aplicar correções uma por vez, com OK do usuário em cada uma

### 0.4 separation-of-concerns-refactorer
- [x] Criar `skills/separation-of-concerns-refactorer.md`
- [ ] Identificar arquivos grandes para refatorar
- [ ] Escrever testes de caracterização antes do primeiro passo
- [ ] Dividir em 3 camadas: UI, regra de negócio, acesso a dados
- **Regra:** Não corrigir bugs nem mudar regra de negócio durante a refatoração

### 0.5 integration-test-generator
- [x] Criar `skills/integration-test-generator.md`
- [ ] Listar fluxos críticos (cadastro, login, checkout, webhooks)
- [ ] Escrever frases describe/it em português (aguardar confirmação do usuário)
- [ ] Configurar banco de teste separado (nunca produção)
- [ ] Mock apenas de serviços externos
- **Regra:** Não apagar, pular ou afrouxar teste para fazê-lo passar

### 0.6 auditoria-combinada
- [x] Criar `skills/auditoria-combinada.md`
- [ ] Executar auditoria completa dos 5 fundamentos
- [ ] Gerar `AUDITORIA.md` na raiz com 5 achados de maior risco
- [ ] Tabela por etapa (achado, risco, arquivo:linha, correção)
- **Regra:** Não alterar nenhum arquivo (exceto criar AUDITORIA.md)

---

## Fase 1 — Identidade Catavento + Contexto Verificado (BMAD)

**Objetivo:** consolidar a nova identidade e o contexto que agentes leem.

- [x] Renomear identidade ativa para **Catavento** em README, AGENTS.md, config OpenHands, memória e scripts
- [x] Criar `docs/bmad-integration.md` com mapeamento, atribuição MIT e regras de convivência
- [x] Criar skill `project-context` (adaptada de `bmad-project-context`)
- [x] Atualizar `AGENTS.md` com tabela de skills, encadeamento e seção BMAD
- [ ] Renomear repositório remoto no GitHub para `Catavento` (ação manual do dono; URLs atuais ainda apontam para `Agile-workflow`)
- [ ] Criar `.catavento/` ou `custom/` para overrides sem fork (conceito de customização BMAD)
- [ ] Rodar `project-context` em modo `audit` para refinar o próprio `AGENTS.md` (meta: reduzir para < 100 linhas sem perder regras)

---

## Fase 2 — Incorporação BMAD-METHOD (progressiva)

**Objetivo:** absorver o que o BMAD tem de maduro mantendo o Catavento como porta de entrada e fonte da verdade de qualidade.

### 2.1 Já incorporado
- [x] Dimensionamento adaptativo **Fast Lane / Full Depth** em `skills/build-change.md`
- [x] Ciclo **Clarify → Plan → Build & Verify → Learn & Adjust** em `skills/agile-orchestrator.md`
- [x] Build loop **plan → implement → review → verify** com triagem de achados (`build-change`)
- [x] **Project context verificado** com pitfalls (`project-context`)
- [x] `[ASSUMPTION]` explícito no planejamento (`spec-generator`)
- [x] Regra **built vs done** (humano marca done)
- [x] Mapeamento de agentes especialistas BMAD → `@agent-architect`, `@agent-coder`, `@agent-qa-auditor`
- [x] Ticket tree opcional documentado em `spec-generator`/`agile-orchestrator`

### 2.2 Pendente de adoção
- [ ] Criar template de ticket tree em `docs/tickets/` (initiative/epic/story com status e critérios)
- [ ] Adicionar casos de roteamento para `build-change` e `project-context` em `tests/routing-cases.md`
- [ ] Atualizar `scripts/validate_routing.py` para reconhecer as novas skills no roteador determinístico
- [x] Criar instaladores `scripts/install.ps1` e `scripts/install.sh` para instalar o Catavento em outro app (com proteção de `AGENTS.md` existente e `-Force`/`--force`)
- [ ] Documentar no README/onboarding como instalar o BMAD opcional em paralelo (`npx bmad-method`) e quando usar cada um
- [ ] Avaliar importação opcional dos skills BMAD sem copiar o repositório inteiro (referência/README + comando de instalação)
- [ ] Definir se módulos opcionais (Toolsmith/TEA/Creative/Founder) entram no escopo do Catavento

---

## Fase 3 — Fundações Críticas (antes era Fase 1)

**Objetivo:** desbloquear o uso seguro das skills e fazer o quality gate passar de verdade.

### 3.1 Testes de skills (obrigatório para `post_skill_load`)
- [ ] Criar `tests/skills/spec-generator_test.py`
- [ ] Criar `tests/skills/commit-architect_test.py`
- [ ] Criar `tests/skills/agile-orchestrator_test.py`
- [ ] Criar `tests/skills/deterministic-validator_test.py`
- [x] Criar `tests/skills/project-context_test.py` e `tests/skills/build-change_test.py`
- [ ] Criar testes das 6 skills dos 5 fundamentos
- **Critério de aceite:** `python .openhands/hooks/post_skill_load.py <skill>` retorna PASS para cada skill

### 3.2 Roteamento determinístico (corrigido)
Estado: `python scripts/validate_routing.py` → **24/24 passam, 0 falsos positivos**.
- [x] Corrigir lógica de pontuação em `scripts/validate_routing.py` para `CC-03`, `CC-05`, `TC-18`, `CC-07`
- [x] Resolver `TC-07` (teste antigo esperava `(no skill)` para pedido de commit, mas `commit-architect` existe): expectativa atualizada para `commit-architect` com override rastreável em `.kilo/reports/override_20261223_130127.md`
- [x] Zero falsos positivos e 100% de acurácia após correções

### 3.3 Segurança básica
- [ ] Instalar e configurar `bandit` (Python security linter)
- [ ] Instalar e configurar `safety` ou `pip-audit` (vulnerabilidades de dependência)
- [ ] Adicionar `bandit` ao `quality_gate.sh`
- [ ] Criar `.gitignore` global para excluir `.env`, `*.key`, `*.pem`, `secrets/`

### 3.4 Diretório de reports e dependências
- [ ] Criar `.kilo/reports/` com `.gitkeep` (ou ignorar explicitamente e documentar)
- [ ] Verificar que `modification_report.py` gera relatórios corretamente
- [ ] Instalar/confirmar: `ruff`, `markdownlint-cli`, `shellcheck`, `mypy`, `pytest`, `pytest-cov`
- [ ] Rodar `./scripts/quality_gate.sh` com todas as ferramentas e corrigir falhas

---

## Fase 4 — CI/CD e Qualidade Automatizada

**Objetivo:** executar quality gate em cada PR e bloquear merges que falharem.

### 4.1 Pipeline CI (GitHub Actions)
- [ ] Criar `.github/workflows/quality-gate.yml`
  - Rodar `ruff check .`
  - Rodar `markdownlint **/*.md`
  - Rodar `mypy --strict scripts/`
  - Rodar `pytest tests/ --cov=. --cov-fail-under=80`
  - Rodar `python scripts/validate_routing.py`
  - Rodar `bandit -r .`
  - Bloquear PR se qualquer etapa falhar

### 4.2 Husky + lint-staged (pre-commit local)
- [ ] Instalar `husky` e `lint-staged`
- [ ] Configurar `.husky/pre-commit` executando `quality_gate.sh`
- [ ] Configurar `lint-staged` para rodar `ruff check --fix` e `markdownlint` em arquivos staged

### 4.3 Coverage reporting
- [ ] Configurar upload de coverage para Codecov ou similar
- [ ] Adicionar badge de coverage ao README

---

## Fase 5 — Agent Manager e Ambiente

**Objetivo:** habilitar sessões paralelas isoladas e ambiente reprodutível.

### 5.1 Agent Manager worktrees
- [ ] Configurar `.kilo/agent-manager.json` com seções de trabalho
- [ ] Criar worktree para desenvolvimento principal
- [ ] Criar worktree para homologação/QA
- [ ] Testar prompt e move de sessões entre seções

### 5.2 Docker para sandbox OpenHands
- [ ] Criar `Dockerfile` para ambiente OpenHands (Python + ruff + mypy + pytest + shellcheck + markdownlint)
- [ ] Criar `docker-compose.yml` para orquestração local
- [ ] Documentar variáveis de ambiente necessárias

### 5.3 Gerenciamento de secrets
- [ ] Criar template `.env.example`
- [ ] Adicionar `.env` ao `.gitignore`
- [ ] Documentar uso de variáveis de ambiente para credenciais

---

## Fase 6 — Auditoria, Rollback e Observabilidade

**Objetivo:** rastrear decisões do agente, permitir reversão e monitorar performance.

### 6.1 Auditoria de agente
- [ ] Estender `session_log.md` com registro automático de:
  - Arquivos editados/criados/removidos
  - Skills carregadas
  - Resultados de validação (pass/fail)
  - Tempo de execução por tarefa
- [ ] Criar script `scripts/audit_log.py` para consolidar logs

### 6.2 Rollback de mudanças
- [ ] Criar `scripts/rollback.sh` que lista últimos commits, reverte commit específico com `git revert` e gera modification report do rollback
- [ ] Documentar procedimento de rollback em `docs/rollback.md`

### 6.3 Performance e custo de IA
- [ ] Adicionar métricas de tempo de execução por hook
- [ ] Rastrear uso de tokens (se disponível via OpenHands)
- [ ] Criar dashboard simples em `.kilo/reports/metrics.md`

---

## Fase 7 — Testes Avançados e Contratos

**Objetivo:** garantir integridade de interfaces e comportamento entre módulos.

### 7.1 Testes de integração
- [ ] Criar `tests/integration/` com testes de fluxo ponta-a-ponta
- [ ] Teste: spec-generator → docs/prd.md + docs/spec.md
- [ ] Teste: commit-architect → conventional commits válidos
- [ ] Teste: quality gate bloqueia commit com falha

### 7.2 Contract testing / Schema validation
- [ ] Criar schema JSON para skills (`skills/schema.json`)
- [ ] Validar que cada skill segue o formato esperado (frontmatter + seções + atribuição quando adaptada)
- [ ] Adicionar validação ao `post_skill_load.py`

### 7.3 Skill lifecycle (versionamento e depreciação)
- [ ] Adicionar campo `version` ao frontmatter de cada skill
- [ ] Adicionar campo `deprecated` para skills obsoletas
- [ ] Criar `scripts/skill_lifecycle.py` para gerenciar versões

---

## Fase 8 — Maturidade e Governança

**Objetivo:** processos formais de governança, changelog e melhoria contínua.

### 8.1 Changelog automático
- [ ] Configurar `standard-version` ou `semantic-release`
- [ ] Gerar `CHANGELOG.md` automaticamente a partir de commits Conventional

### 8.2 PR review automation
- [ ] Configurar `github_request_copilot_review` em PRs
- [ ] Criar template de PR em `.github/PULL_REQUEST_TEMPLATE.md`
- [ ] Adicionar CODEOWNERS para revisão obrigatória

### 8.3 Documentação de governança
- [ ] Criar `docs/governance.md` com processo de override, critérios para criar skills, fluxo de aprovação de mudanças arquiteturais e política de atribuição de código adaptado de terceiros (ex.: BMAD-METHOD MIT)
- [ ] Atualizar `AGENTS.md` com referências aos novos processos
- [ ] Atualizar `.openhands/memory/context.md` e `session_log.md` (estão desatualizados desde 2026-10-20)

---

## Matriz de Prioridade e Esforço

| Item | Fase | Prioridade | Esforço | Dependências |
|------|------|------------|---------|--------------|
| Corrigir roteamento (5 falhas) | 3 | Crítica | 0.5 dia | Nenhuma |
| Testes de skills | 3 | Crítica | 1 dia | pytest |
| `.kilo/reports/` + dependências | 3 | Média | 0.5 dia | Nenhuma |
| Bandit + safety | 3 | Alta | 0.5 dia | Nenhuma |
| Templates de ticket tree | 2 | Média | 0.5 dia | Nenhuma |
| Casos de roteamento novas skills | 2 | Média | 0.5 dia | Roteamento corrigido |
| CI/CD pipeline | 4 | Crítica | 2 dias | Testes de skills |
| Husky pre-commit | 4 | Alta | 1 dia | Nenhuma |
| Agent Manager worktrees | 5 | Média | 1 dia | Nenhuma |
| Docker sandbox | 5 | Média | 1 dia | Nenhuma |
| Secrets management | 5 | Alta | 0.5 dia | Nenhuma |
| Auditoria de agente | 6 | Média | 1.5 dias | Session log existente |
| Rollback script | 6 | Média | 1 dia | Git |
| Testes de integração | 7 | Alta | 2 dias | Testes de skills |
| Contract testing | 7 | Média | 1.5 dias | Schema skills |
| Skill lifecycle | 7 | Baixa | 1 dia | Nenhuma |
| Changelog automático | 8 | Média | 1 dia | Conventional commits |
| PR review automation | 8 | Média | 1 dia | GitHub |
| Governance docs + memória | 8 | Baixa | 1 dia | Nenhuma |
| Renomear remoto GitHub | 1 | Média | 5 min | Acesso dono |

---

## Critérios de Sucesso por Fase

### Fase 1 — Concluída quando:
- [ ] Identidade Catavento presente em todos os arquivos ativos (sem referências antigas em README/AGENTS/config)
- [ ] Remoto GitHub renomeado e URLs atualizadas
- [ ] `project-context` auditado e aprovado pelo usuário

### Fase 2 — Concluída quando:
- [ ] Ticket tree template disponível e referenciado
- [ ] Novas skills cobertas por casos de roteamento e validador
- [ ] Documentado o uso opcional do BMAD em paralelo

### Fase 3 — Concluída quando:
- [ ] `post_skill_load.py` retorna PASS para todas as skills
- [ ] `validate_routing.py` retorna 100% de acurácia e zero falsos positivos
- [ ] `bandit` executa sem vulnerabilidades críticas
- [ ] `quality_gate.sh` roda completo sem ferramentas faltando
- [ ] `.kilo/reports/` existe e recebe relatórios

### Fase 4 — Concluída quando:
- [ ] PR com falha de qualidade é bloqueado no CI
- [ ] Commit local falha se quality gate não passar
- [ ] Coverage report publicado externamente

### Fase 5 — Concluída quando:
- [ ] Duas worktrees Agent Manager funcionam simultaneamente
- [ ] Ambiente OpenHands sobe via Docker
- [ ] Nenhuma credencial commiteada

### Fase 6 — Concluída quando:
- [ ] Log de agente captura todas as edições
- [ ] Rollback reverte commit com sucesso
- [ ] Métricas de execução registradas

### Fase 7 — Concluída quando:
- [ ] Testes de integração passam em CI
- [ ] Schema de skills validado automaticamente
- [ ] Versão de skills rastreável

### Fase 8 — Concluída quando:
- [ ] Changelog gerado automaticamente
- [ ] PRs passam por review automatizado
- [ ] Documentação de governança publicada e memória do OpenHands atualizada

---

## Riscos e Mitigações

| Risco | Probabilidade | Impacto | Mitigação |
|-------|---------------|---------|-----------|
| Duplicação de instruções Catavento vs BMAD | Média | Médio | `docs/bmad-integration.md` como único ponto de referência; sem cópia do upstream |
| Falha de skill em produção | Média | Alto | Testes de skills obrigatórios antes de carregar |
| Commit sem qualidade passa | Baixa | Alto | Husky + CI bloqueiam |
| Credencial exposta | Baixa | Crítico | `.gitignore` + secrets scan no CI |
| Ambiente não reproduzível | Média | Médio | Docker para sandbox |
| Perda de auditoria | Baixa | Médio | Logs versionados em `.kilo/reports/` |
| Conflito de licença/atribuição BMAD | Baixa | Médio | Manter aviso MIT e atribuição em `docs/bmad-integration.md` e nas skills adaptadas |

---

## Próximos Passos Imediatos

1. **Agora:** criar `.kilo/reports/.gitkeep` + `.gitignore` global e concluir Fase 3 (testes de skills + segurança básica + dependências + quality gate verde)
2. **Esta semana:** Fase 3 (testes de skills + segurança básica + dependências + quality gate verde)
3. **Próxima semana:** Fase 4 (CI/CD + husky)
4. **Depois:** Fase 2.2 (ticket tree templates + cobertura de roteamento das novas skills) e Fase 5 (Agent Manager + Docker + secrets)
5. **Manual:** renomear o repositório no GitHub para `Catavento` quando a nova identidade estiver validada

---

*Plano unificado em 2026-12-15: substitui o plano de 2026-10-28, mantendo todas as pendências originais e adicionando a identidade Catavento + incorporação BMAD-METHOD.*

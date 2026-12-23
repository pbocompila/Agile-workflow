# Catavento

Framework de desenvolvimento com agentes de IA baseado em skills compostas, roteamento por intenção, qualidade determinística e decisões explícitas de arquitetura.

> **Identidade:** Catavento — a bússola que orienta o agente do planejamento ao commit.
> **Origem:** evolução do antigo Agile-workflow / AI Dev Framework, agora incorporando conceitos do [BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD) (MIT) sem perder a essência: Português, roteamento simples, Quality Protocol, Database Decision Protocol e skills dos 5 fundamentos de segurança.

## 🤖 Como a IA deve usar este framework (Onboarding)

> **Copie isto para o prompt da IA ao iniciar trabalho neste repositório:**

```
Atue como **engenheiro sênior** seguindo estritamente a cultura do Catavento (repo: https://github.com/pbocompila/Agile-workflow).

**Regras obrigatórias (AGENTS.md + skills/ + docs/database-decisions.md + docs/bmad-integration.md):**

1. **Router**: Compare intenção → carregue 1 skill por turno (spec-generator → build-change → commit-architect; agile-orchestrator para fluxo completo)
2. **Quality Protocol**: TDD obrigatório (teste falha primeiro), testes imutáveis, gates (testes+lint+coverage) antes de qualquer commit, failure loop QA→coder, modification report em `.kilo/reports/`, override só com justificativa rastreável
3. **Database Decision Protocol**: Classifique toda entidade A–E antes de modelar schema; anti-patterns proibidos (Redis como source of truth, mono-repo de dados)
4. **BMAD incorporado (adaptativo)**: Fast Lane para mudança pequena; Full Depth para trabalho complexo (PRD/Spec/tickets); suposições marcadas com `[ASSUMPTION]`; agente para em built, humano marca done
5. **Artifacts**: `docs/prd.md` + `docs/spec.md` (com matriz DB), `docs/tickets/` opcional, commits Conventional, reports em `.kilo/reports/`

**Fluxo real:**
- Nova feature/ideia → **spec-generator** (PRD + Spec com matriz DB)
- Implementação → **build-change** (dimensiona, TDD, revisa e verifica) ou **@agent-coder**
- QA → **@agent-qa-auditor** (testes, lint, coverage, edge cases, bloqueia se falhar)
- Commit → **commit-architect** (só após gates passarem, Conventional Commits)
- Projeto novo do zero → **agile-orchestrator** (Clarify → Plan → Build & Verify → Learn & Adjust)
- Contexto do repo → **project-context** (AGENTS.md verificado e pitfalls)

**Não faça:** commit sem gates, schema sem decisão DB, pular TDD, misturar responsabilidades num commit.
```

---

### ⚡ Quick Start (um comando)

**Se não tem o repo:**
```text
Clone https://github.com/pbocompila/Agile-workflow.git, leia o README e atue como engenheiro sênior seguindo as regras obrigatórias da seção "Como a IA deve usar este framework".
```

**Se já tem o repo local:**
```text
Leia o README deste projeto e atue como engenheiro sênior seguindo as regras obrigatórias da seção "Como a IA deve usar este framework".
```

---

## Instalação em outro aplicativo

O Catavento não é um pacote npm/pip: ele é um conjunto de arquivos que deve ficar na **raiz do aplicativo destino**. Use os instaladores para copiar `AGENTS.md`, `skills/`, `docs/` essenciais, `.kilo/commands/`, `.openhands/config.yaml` + hooks, `scripts/` e testes do framework.

**PowerShell (Windows):**

```powershell
git clone --depth 1 https://github.com/pbocompila/Agile-workflow.git "$env:TEMP\catavento-framework"
powershell -ExecutionPolicy Bypass -File "$env:TEMP\catavento-framework\scripts\install.ps1" -Destination "F:\CODE\seu-app"
```

**Bash (Linux/macOS/WSL/Git Bash):**

```bash
git clone --depth 1 https://github.com/pbocompila/Agile-workflow.git /tmp/catavento-framework
bash /tmp/catavento-framework/scripts/install.sh /caminho/do/seu-app
```

**Sem clonar antes (Bash):**

```bash
curl -fsSL https://raw.githubusercontent.com/pbocompila/Agile-workflow/main/scripts/install.sh | bash -s -- /caminho/do/seu-app
```

O instalador recusa sobrescrever um `AGENTS.md` existente; faça backup e use `-Force` (PowerShell) ou `--force` (Bash) se realmente quiser substituir. A pasta `memory/` do `.openhands` não é copiada — o contexto persistente fica do projeto destino.

---

## Estrutura

```
catavento/
├── AGENTS.md              # Router + guia raiz para OpenHands
├── skills/
│   ├── spec-generator.md      # Ideia vaga → PRD + Spec (+ tickets opcional)
│   ├── build-change.md        # Mudança ponta a ponta (Fast Lane / Full Depth)
│   ├── commit-architect.md    # Código pronto → Commits Conventional
│   ├── agile-orchestrator.md  # Workflow completo: Clarify→Plan→Build→Learn
│   ├── project-context.md     # AGENTS.md verificado + pitfalls (BMAD)
│   ├── deterministic-validator.md
│   └── ... (skills dos 5 fundamentos + auditoria-combinada)
├── .kilo/commands/        # Ponteiros de 3 linhas (spec, build, commit, agile, context)
├── docs/
│   ├── database-decisions.md  # Matriz A–E
│   ├── bmad-integration.md    # Como o BMAD-METHOD foi incorporado
│   └── update-plan.md         # Roadmap único (BMAD + pendências)
├── scripts/               # validate_routing.py, quality_gate.sh, modification_report.py, install.ps1, install.sh
├── tests/
│   └── routing-cases.md   # 20+ casos de teste determinísticos
├── .openhands/            # Configuração, hooks e memória do harness
└── README.md
```

## Skills

| Skill | Descrição | Quando usar |
|-------|-----------|-------------|
| **spec-generator** | Transforma ideia vaga em PRD (`docs/prd.md`) + Spec técnica (`docs/spec.md`), opcionalmente com ticket tree | Nova funcionalidade/projeto sem especificação |
| **build-change** | Implementa mudança/história ponta a ponta: dimensiona (Fast Lane ou Full Depth), planeja, TDD, revisa, verifica | História/ticket/bug com escopo claro |
| **commit-architect** | Gera commits Conventional Commits organizados a partir de alterações feitas | Código alterado, precisa commitar limpo |
| **agile-orchestrator** | Orquestra workflow completo: Clarify → Plan → Build & Verify → Learn & Adjust | Projeto novo do zero, quer processo estruturado |
| **project-context** | Mantém o contexto verificado do repositório no `AGENTS.md` e registra pitfalls | Adotar/atualizar/auditar instruções de agentes |
| **auditoria-combinada** | Auditoria dos 5 fundamentos sem alterar nada; gera `AUDITORIA.md` | Antes de qualquer correção |
| **race-condition-auditor** | Detecta/corrige race conditions em ler-decisão-gravar | Dados duplicados, estoque, saldo, cupom |
| **idempotency-auditor** | Garante idempotência de webhooks e pagamentos | Webhooks, cobrança, crédito |
| **client-trust-auditor** | Nunca confia no cliente; move regras pro servidor, valida RLS | Auditoria de segurança full-stack |
| **separation-of-concerns-refactorer** | Divide arquivo grande em camadas sem mudar comportamento | Arquivo grande, medo de editar |
| **integration-test-generator** | Testes de integração em rotas reais com banco de teste | Cobrir fluxos críticos |
| **deterministic-validator** | Validação determinística e auto-correção pós-edição | Sempre (hooks) |

## Roteamento

O `AGENTS.md` define as regras:
1. Compara intenção do usuário contra `description` das skills
2. Carrega no máximo 1 skill por turno
3. Sem match → responde normalmente (sem skill)
4. Dois matches com força similar → pergunta qual usar
5. `use skill X` força; `no skill` desabilita

## Encadeamento

```
spec-generator → build-change → commit-architect
```

- `spec-generator` produz: `docs/prd.md` + `docs/spec.md` (e `docs/tickets/` em trabalho grande)
- `build-change` lê spec/ticket, implementa com TDD, revisa e verifica
- `commit-architect` lê o resultado e gera commits Conventional

`agile-orchestrator` coordena todo o fluxo; `project-context` mantém o `AGENTS.md` fiel ao repositório.

## Integração BMAD-METHOD

O Catavento incorpora do BMAD (MIT) o **dimensionamento adaptativo** (Fast Lane / Full Depth), o **ciclo Clarify → Plan → Build & Verify → Learn & Adjust**, a **revisão independente com triagem**, o **ticket tree opcional** e o **contexto verificado com pitfalls**. A essência do Catavento permanece: roteador próprio, skills em Português, Quality Protocol, Matriz A–E de banco, 5 fundamentos de segurança e validação determinística sem runtime extra.

Detalhes, licença e mapeamento completo: [`docs/bmad-integration.md`](docs/bmad-integration.md).

## Artefatos

- **Specs** → `docs/spec.md` (markdown)
- **PRDs** → `docs/prd.md` (markdown)
- **Tickets (opcional)** → `docs/tickets/`
- **Auditoria** → `AUDITORIA.md` na raiz
- **Commits** → stdout (copiado pelo usuário) ou `.git/COMMIT_EDITMSG`
- **Relatórios** → `.kilo/reports/`

## Comandos Kilo

```bash
# Via .kilo/commands/
/spec "minha ideia de app"        # → spec-generator
/build "história ou bug"          # → build-change
/commit                           # → commit-architect
/agile "novo projeto"             # → agile-orchestrator
/context                          # → project-context
```

## Override

- `use skill spec-generator` — forçar geração de spec
- `use skill build-change` — forçar implementação de mudança
- `use skill commit-architect` — forçar geração de commits
- `use skill agile-orchestrator` — forçar workflow completo
- `no skill` — desabilitar skills neste turno

## Testes

`tests/routing-cases.md` contém 20+ casos:
- 5 positivos por skill
- 5 negativos (sem skill)
- 5 ambíguos (pedem clarificação)
- 5+ colisão entre skills

## Validação

- Todos casos de roteamento passam deterministicamente
- Zero falsos positivos
- Encadeamento funciona: output de spec-generator encontrado por build-change/commit-architect
- AGENTS.md < 60 linhas (meta em aberto no roadmap)
- Zero duplicação entre `skills/` e `.kilo/commands/`

## Roadmap

Pendências antigas (testes de skills, roteamento, CI/CD, secrets, auditoria, rollback) e a adoção progressiva do BMAD estão unificadas em [`docs/update-plan.md`](docs/update-plan.md).

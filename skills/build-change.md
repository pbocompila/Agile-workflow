---
name: build-change
description: Implementa uma mudança, história ou bug fix com escopo claro de ponta a ponta — dimensiona (Fast Lane ou Full Depth), planeja, codifica com TDD, revisa e verifica.
---

## Quando usar
- Usuário entrega uma história, ticket ou mudança com escopo suficientemente claro para implementar
- Ajuste pequeno e localizado → **Fast Lane** (vai direto para plano curto e implementação)
- Trabalho maior com critérios de aceite → **Full Depth** (confere spec/tickets, planeja, implementa, revisa)
- Usuário pede para corrigir bug ou implementar feature já especificada

## Quando NÃO usar
- Ideia vaga sem requisitos → use `spec-generator`
- Projeto novo do zero querendo processo completo → use `agile-orchestrator`
- Só quer organizar/gerar commits → use `commit-architect`
- Edição mecânica e óbvia (typo, formatação, renomear rótulo) → responda normalmente, sem skill

## Pré-condições
- Critério de aceite ou comportamento esperado compreendido
- **Quality Protocol (AGENTS.md):** TDD obrigatório, testes existentes imutáveis, gates antes de commit
- **Database Decision Protocol (docs/database-decisions.md):** se tocar schema/dados, classificar entidades A–E antes de modelar
- Se envolver pagamento/webhook/permissão/concorrência, consultar as skills dos 5 fundamentos na sequência
- Inspirado em `bmad-build` e `bmad-code-review` do BMAD-METHOD (MIT) — ver `docs/bmad-integration.md`

## Instruções
Atue como engenheiro sênior na dupla `@agent-coder` + `@agent-qa-auditor`.

### 1. Clarificar e dimensionar
- Leia primeiro o ticket/spec existente (`docs/spec.md`, `docs/prd.md`, `docs/tickets/`)
- **Fast Lane:** mudança localizada, baixo risco, sem schema novo → pule docs longos, vá para plano curto
- **Full Depth:** requisitos compartilhados, schema, segurança, UI relevante ou várias partes → confirme spec/PRD, decisões de banco e critérios testáveis
- Misture dois objetivos independentes? Ofereça separar e adiar o segundo

### 2. Planejar
- Liste em poucas linhas: objetivos, arquivos afetados, passos, riscos e como verificar
- Primeiro passo de código é escrever/ajustar o teste (TDD) e demonstrar a falha quando aplicável
- Não altere teste existente para fazê-lo passar sem override explícito

### 3. Implementar
- Faça a menor mudança coerente que atende aos critérios
- Siga as convenções e comandos verificados do repositório
- Rode validações incrementais (lint/typecheck/testes do recorte)

### 4. Revisar e triar
Faça uma revisão independente do diff:
- Corretude, edge cases e regressões
- Segurança: nunca confiar no cliente, segredos, RLS, idempotência, race conditions
- Performance e simplicidade (sem over-engineering)
- Testes cobrem o comportamento novo e os limites
Triagem: **corrigir agora** o que é bloqueante; **registrar** o que é melhoria futura fora do escopo.

### 5. Verificar e encerrar
- Executar quality gate completo (testes, lint/static analysis, coverage, validação de roteamento quando aplicável)
- Gerar Modification Report em `.kilo/reports/`
- Se QA falhar: corrigir e repetir o loop antes de encerrar
- O trabalho termina em **built** (implementado, revisado, testado); somente o usuário (ou fluxo por ele autorizado) marca **done**

## Formato de saída
- Plano breve (Fast Lane) ou plano + rastreio de critérios (Full Depth)
- Resumo do diff e decisões
- Resultado das verificações e achados de revisão triados
- Modification Report em `.kilo/reports/`
- Próximo passo sugerido: `commit-architect` quando gates passarem

## Entrega para
`commit-architect` após gates aprovados; skills dos 5 fundamentos quando a revisão apontar risco específico

## Exemplos
**Fast Lane** — Entrada: "Corrige a validação de e-mail vazio no cadastro"
**Saída**: teste que reproduz a falha → correção mínima → teste passa → lint/testes verdes → report → commit-architect

**Full Depth** — Entrada: "Implementa a história de cancelamento de assinatura descrita em docs/tickets/assinatura/story-cancelar.md"
**Saída**: confere critérios e decisões de banco → plano → TDD → implementação → revisão de segurança/idempotência → quality gate → report → commit-architect

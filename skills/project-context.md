---
name: project-context
description: Mantém, adota ou audita o contexto verificado do repositório no AGENTS.md, registrando convenções reais, comandos comprovados e armadilhas observadas dos agentes.
---

## Quando usar
- Iniciar o Catavento em um repositório existente e precisa registrar o contexto real do projeto
- `AGENTS.md` ficou desatualizado depois de mudança grande de estrutura, stack ou comandos
- Um agente errou algo que deveria estar documentado como armadilha (pitfall)
- Revisar instruções antigas antes de confiar nelas

## Quando NÃO usar
- Planejar feature ou escrever PRD/Spec → use `spec-generator`
- Implementar história ou correção → use `build-change`
- Gerar commits → use `commit-architect`
- Documentar uma API ou escrever documentação de produto → tarefa normal (sem skill)

## Pré-condições
- Repositório acessível para leitura
- **Não commitar** — o usuário aprova cada escrita no `AGENTS.md`
- Fatos sobre o repositório devem ser verificados em arquivos/scripts reais; nunca inventar comando, caminho ou convenção
- Inspirado em `bmad-project-context` do BMAD-METHOD (MIT) — ver `docs/bmad-integration.md`

## Instruções
Atue como engenheiro sênior responsável por deixar o repositório legível para agentes.

### 1. Diagnosticar o estado atual
Leia `AGENTS.md`, README, configs de build/CI, manifesto de pacotes e docs existentes. Identifique se é:
- **setup** — não existe contexto significativo
- **adopt** — existe conteúdo, mas sem bloco gerenciado
- **refresh** — já existe contexto do Catavento para atualizar
- **record** — registrar erro concreto cometido por um agente
- **audit** — revisar e podar instruções sem evidência

Monte um **ledger** com cada instrução existente: manter, reescrever, mover, automatizar ou remover, com motivo e risco.

### 2. Verificar antes de escrever
- Cheque caminhos e comandos citados (leia o script/arquivo real)
- Prefira validador/lint/CI a uma regra em prosa quando houver ferramenta melhor
- Não repita o que o repositório já declara em configs; registre apenas o que muda o comportamento do agente
- Onde houver dúvida, marque `[ASSUMPTION: ...]` ou pergunte

### 3. Entrevistar só as lacunas
Pergunte apenas o que nenhum arquivo responde: regras de governança/segurança, áreas proibidas, termos de domínio, erros recorrentes dos agentes. No máximo 8 perguntas por vez.

### 4. Mostrar antes de gravar
Apresente o bloco proposto do `AGENTS.md` e o ledger resumido. Só escreva após aprovação. Preserve instruções existentes que continuam válidas.

### 5. Fechar
Informe o que entrou, o que saiu, onde cada regra antiga ficou e como manter o contexto atualizado (rodar de novo após mudanças relevantes; registrar pitfalls quando ocorrerem).

## Formato de saída
- Diff/bloco proposto para `AGENTS.md`
- Ledger: instrução, decisão, motivo
- Lista de pitfalls registrados e suposições em aberto

## Entrega para
`spec-generator` ou `build-change` quando o contexto já estiver aprovado e o usuário quiser planejar/implementar

## Exemplos
**Entrada**: "Atualiza o AGENTS.md desse projeto porque o comando de teste certo é `uv run pytest` e não `pytest`"
**Saída**: bloco de contexto verificado com o comando comprovado, ledger da instrução antiga removida e aviso de que nenhum commit foi feito

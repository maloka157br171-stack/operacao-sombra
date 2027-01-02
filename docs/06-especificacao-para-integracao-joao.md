# OPERAÇÃO SOMBRA — 06 · Especificação para integração (João)

> Pacote: treinamento, tutoriais e progressão.
> Arquivos relacionados: [05 — Progressão e dificuldade](05-progressao-e-dificuldade.md) · [07 — Checklist de playtest e qualidade](07-checklist-playtest-e-qualidade.md)

## Como ler este documento

**Base definida (recebida do projeto):** OPERAÇÃO SOMBRA é um **FPS tático original, de universo próprio** — inspirado apenas em traços do gênero (referências citadas pelo projeto: Rainbow Six Siege e Intruder), **sem copiar conteúdo, operadores, mapas, nomes ou identidade** de nenhum jogo. Engine: **Godot**, exportando para **Android e PC** (versão exata da engine: [CONFIRMAR COM JOÃO] P-01). Sistemas definidos: operadores por função, gadgets, destruição modular, balística/armas, movimentação FPS, IA aliada e inimiga, mapas táticos (incl. favela, tratada sem estereótipo), modos variados, multiplayer online, áudio 3D espacial com indicadores visuais equivalentes.

Este documento segue três camadas:

1. **NÚCLEO DEFINITIVO** — esquemas, regras, eventos e critérios para Godot/Android+PC. É isto que o João implementa.
2. **[HIPÓTESE — confirmar com João]** — apenas o que ainda não foi fechado: controles exatos PC/Android, lista final de operadores/gadgets, modos confirmados, lista de mapas, progressão/monetização, requisitos mínimos, tamanho de equipes/partidas e arquitetura do multiplayer. Exemplos sob hipótese ilustram formato, não são decisão.
3. **[CONFIRMAR COM JOÃO]** — pendências com pergunta exata, por que importa e valor provisório (seção 9).

**Prioridade do projeto:** João está integrando tudo num **jogo funcional e jogável primeiro**. Por isso a seção 1.1 separa com clareza **"primeiro jogável"** (mínimo de treinamento/tutorial/progressão para testar) de **"pode esperar"**, com ordem de implementação.

**Sobre números de progressão:** outro documento do pacote, [05 — Progressão e dificuldade](05-progressao-e-dificuldade.md), define os valores finais de XP, níveis e recompensas. Aqui definimos apenas **esquemas** e exemplos pequenos rotulados como **"exemplo de formato — valores finais em 05"**. Nenhuma tabela de XP deste arquivo é definitiva.

**Terminologia do pacote:** treinamento, tutorial, guia, progressão, desafio, verbete. **IDs:** `TR-01…` (treinamentos), `TU-01…` (tutoriais), `GU-01…` (verbetes do guia), `DE-01…` (desbloqueios), `RE-01…` (recompensas).

**Princípios inegociáveis (núcleo):**

- Conteúdo 100% original; nada copiado de jogos existentes.
- Sem dark patterns: sem pay-to-win, sem loot box, sem FOMO, sem pressão de gasto, sem recompensa por retorno forçado, sem punição por ausência.
- Tutorial sempre pulável e revisível; pular nunca bloqueia progresso nem recompensa essencial.
- Todo texto visível ao jogador vem de chave de localização (seção 3.8); nenhum texto solto no código/dado.
- Métricas de playtest só com consentimento, minimização e anonimização (seção 6; LGPD em termos gerais, sem aconselhamento jurídico).
- Acessibilidade é requisito de aceitação, não enfeite (seção 7).

---

## 1. Visão geral da integração

O sistema de treinamento/tutorial/progressão é um **módulo de dados + eventos**, não código espalhado pelo jogo:

```
┌─────────────────────┐   lê (somente leitura)   ┌──────────────────────┐
│  Dados de conteúdo  │ ───────────────────────▶ │  Módulo de           │
│  TR / TU / GU / DE  │                          │  treinamento e       │
│  RE / níveis (JSON) │                          │  progressão          │
└─────────────────────┘                          └──────┬───────────────┘
                                                        │ emite eventos
┌─────────────────────┐   emite eventos de jogabilidade │ (seção 4)
│  Jogo (João)        │ ───────────────────────▶        ▼
│  gameplay, UI, save │ ◀─────────────────────── ┌──────────────────────┐
└─────────────────────┘   comandos: mostrar      │  Save do jogador     │
                          tutorial, liberar        │  (seção 5) + métricas│
                          desbloqueio, conceder    │  consentidas (sec. 6)│
                          recompensa               └──────────────────────┘
```

Regras de fronteira (núcleo):

- Em Godot: o módulo é um conjunto de **cenas/nós** (ex.: nó autoload `Progressao` [nome provisório] + cena de UI de tutorial/guia em `CanvasLayer`) que recebe eventos abstratos do jogo via **sinais** (ex.: "objetivo concluído", "jogador falhou no trecho X") e emite sinais/comandos ("exibir TU-03", "liberar DE-02"). Quem desenha HUD/mundo e lê input físico é o jogo; o módulo só conhece **ações nomeadas do InputMap** (PC: teclado/mouse e controle se houver; Android: toque — botões virtuais/joystick mapeados para as mesmas ações nomeadas). Assim, o mesmo tutorial funciona nos dois dispositivos trocando só o rótulo do comando exibido.
- Conteúdo (textos, ordem, pré-requisitos, valores) vive em **dados versionados**: recursos Godot `.tres` (com `class_name` e `@export`) **ou** JSON em `res://dados/` — escolha [CONFIRMAR COM JOÃO] P-03. Recomendação provisória: **JSON** para conteúdo editável em massa e validável fora da engine (seção 3.9) + `.tres` só onde o editor visual ajudar (ex.: referências a cenas de treinamento). O esquema da seção 3 é o mesmo nos dois casos.
- **Multiplayer:** o módulo de progressão roda no cliente para exibição, mas concessão de XP/desbloqueio/recompensa em partida online **não pode confiar só no cliente** — onde a verdade mora (servidor autoritativo, host, serviço) é [CONFIRMAR COM JOÃO] P-04, sem presunção aqui. Treinamento/tutorial contra IA deve funcionar sem partida online (primeiro jogável, 1.1).
- Toda concessão de recompensa/desbloqueio é **idempotente**: repetir o mesmo evento não duplica recompensa (chave: ID do item + ID da fonte).
- Falha do módulo (dado inválido, save corrompido) **nunca impede jogar**: degrada para "sem tutorial/sem bônus" e registra erro local.

### 1.1 Ordem de implementação — "primeiro jogável" × "pode esperar"

**Primeiro jogável (MVP)** = o mínimo para um jogador novo entrar, aprender o básico, jogar uma primeira partida contra IA e ver progresso — em PC **e** Android. Nada além disso bloqueia o primeiro teste.

| Ordem | Entrega (primeiro jogável) | Critério de saída |
|---|---|---|
| **J-1** | Carregador de dados JSON/`.tres` + validação de esquema (3.9) em build de desenvolvimento Godot | Dado inválido gera erro claro nomeando o ID, antes de jogar |
| **J-2** | Save local versionado (seção 5) em `user://` + eventos `tutorial_iniciado/concluido/pulado` | Fechar/reabrir (PC e Android) mantém tutoriais vistos/pulados |
| **J-3** | Um formato de tutorial em cena Godot (`CanvasLayer`): texto por chave de localização, ação nomeada do InputMap, botão **pular** tocável/clicável, destaque simples | Jogador novo conclui ou pula sem travar, nos dois dispositivos (CA-01…CA-05) |
| **J-4** | Tutorial mínimo do FPS: movimentação, olhar/mirar, interagir, objetivo da partida — contra IA, antes de multiplayer | Primeira partida contra IA jogável de ponta a ponta |
| **J-5** | XP/nível/desbloqueio básicos por esquema (valores de [05](05-progressao-e-dificuldade.md)), concessão idempotente, anúncio simples | Subir de nível e liberar DE/RE sem duplicar (CA-10…CA-13) |
| **J-6** | Guia mínimo: lista de verbetes GU liberados, sem spoiler vazando | Verbete liberado aparece; não liberado não vaza (CA-08) |

**Pode esperar** (depois do primeiro jogável testado — não atrasar o J-1…J-6 por isto):

| Ordem | Entrega (pode esperar) | Observação |
|---|---|---|
| **E-1** | Treinamentos TR jogáveis completos (operadores, gadgets, destruição modular, balística) com avaliação | Um TR por sistema, após o sistema existir no jogo |
| **E-2** | Desafios de maestria e recompensas cosméticas/de reconhecimento | Valores e lista: [05](05-progressao-e-dificuldade.md) + P-06 |
| **E-3** | Acessibilidade completa (7.3): remapeamento, fonte, legendas, indicadores visuais de áudio 3D, redução de flashes/movimento | O básico (fonte legível, pular, contraste) já entra no J-3 |
| **E-4** | Progressão em multiplayer online (onde a verdade mora: P-04), sincronização/conta se houver | Nunca presumir arquitetura; tutorial/treino contra IA não depende disto |
| **E-5** | Métricas de playtest consentidas (seção 6) + relatório | Playtest presencial com planilha ([07](07-checklist-playtest-e-qualidade.md)) vem antes de telemetria |
| **E-6** | Migração de save entre versões + testes automatizados de esquema/eventos | Antes de qualquer lançamento com jogadores reais |
| **E-7** | Localização além de PT-BR | Chaves prontas desde o J-3 (3.8) |

> Não inverter: sem validação de dados (J-1) e save versionado (J-2), todo o resto vira retrabalho quando o conteúdo mudar após o playtest ([07](07-checklist-playtest-e-qualidade.md)).

---

## 2. Convenções de dados (núcleo)

| Convenção | Regra |
|---|---|
| IDs | Prefixo + número com dois dígitos no mínimo (`TR-01`, `TU-12`, `GU-03`, `DE-07`, `RE-05`). ID nunca é reutilizado, mesmo se o item for removido (vira "aposentado"). |
| Referências | Sempre por ID, nunca por posição na lista nem por título. |
| Textos | Sempre chave de localização (`"titulo_chave": "tu01.titulo"`), nunca texto final no dado de conteúdo. |
| Números | Inteiros para XP/pontos; tempos em segundos (número, pode ser decimal); probabilidades — se existirem — entre 0 e 1. Sem recompensa aleatória de valor variável sem transparência (ver ética, seção 8). |
| Listas vazias | `[]` significa "nenhum"; campo ausente só onde a tabela disser "opcional". Não usar `null` para lista. |
| Booleanos | `true/false`, sem 0/1 nem "sim/não". |
| Versão dos dados | Todo arquivo de conteúdo carrega `versao_dados` (inteiro crescente). Save guarda a versão com que foi criado (seção 5). |
| Ordem de exibição | Campo `ordem` inteiro explícito; empate resolvido por ID. Nunca depender da ordem física no arquivo. |

---

## 3. Tabelas de dados

Legenda: **Obrig.** = obrigatório (S/N). "Validação" = regra que o carregador (J-1) deve checar e falhar com mensagem nomeando o ID culpado.

### 3.1 Treinamentos — `TR`

Treinamento = atividade jogável de prática, com objetivo e avaliação. Diferente de tutorial (que explica) e de desafio (que testa sob condição).

| Campo | Tipo | Obrig. | Descrição / validação |
|---|---|---|---|
| `id` | string `TR-\d+` | S | Único na tabela |
| `titulo_chave` | string (chave loc.) | S | Existe no arquivo de localização PT-BR |
| `descricao_chave` | string (chave loc.) | S | Idem |
| `ordem` | inteiro ≥ 1 | S | — |
| `pre_requisitos` | lista de IDs (TR/TU/DE) | S (pode ser `[]`) | Todos existem; grafo sem ciclo (3.9) |
| `objetivo_chave` | string (chave loc.) | S | O que o jogador deve fazer, em uma frase |
| `criterio_conclusao` | objeto `{tipo, alvo}` | S | `tipo` ∈ vocabulário fechado definido com João (P-07); `alvo` numérico ou ID conforme o tipo |
| `tempo_sugerido_s` | número > 0 | N | Referência suave; nunca punição automática por exceder |
| `recompensas` | lista de IDs RE | S (pode ser `[]`) | Todos existem em RE |
| `verbetes_relacionados` | lista de IDs GU | S (pode ser `[]`) | Todos existem em GU |
| `repetivel` | booleano | S | Se `false`, recompensa só na primeira conclusão |
| `ativo` | booleano | S | `false` = aposentado/oculto, sem quebrar saves antigos |

### 3.2 Tutoriais — `TU`

Tutorial = sequência curta de passos que ensina uma coisa só. Um tutorial, um conceito.

| Campo | Tipo | Obrig. | Descrição / validação |
|---|---|---|---|
| `id` | string `TU-\d+` | S | Único |
| `titulo_chave` | string (chave loc.) | S | Existe na localização |
| `ordem` | inteiro ≥ 1 | S | — |
| `gatilho` | objeto `{evento, condicao}` | S | `evento` ∈ catálogo da seção 4; `condicao` opcional (ex.: primeira vez) |
| `pre_requisitos` | lista de IDs (TU/TR/DE) | S (pode ser `[]`) | Existem; sem ciclo |
| `passos` | lista de objetos (3.2.1) | S | ≥ 1 passo |
| `pulavel` | booleano | S | Padrão do núcleo: `true`. `false` exige justificativa registrada (ex.: aviso de segurança/fotossensibilidade) |
| `revisivel_no_guia` | booleano | S | Se `true`, pode ser revisto depois pelo guia |
| `verbete_associado` | ID GU ou `null` | S | Se não nulo, existe em GU |
| `duracao_estimada_s` | número > 0 | N | Para planejamento de playtest; não exibido como contagem regressiva |

#### 3.2.1 Passo de tutorial

| Campo | Tipo | Obrig. | Descrição / validação |
|---|---|---|---|
| `texto_chave` | string (chave loc.) | S | Uma instrução por passo; frases curtas |
| `acao_esperada` | string (vocabulário fechado) | N | Nome de ação do **InputMap do Godot** (ex.: `mover_frente`, `mirar`, `interagir`, `usar_gadget` — nomes finais [CONFIRMAR COM JOÃO] P-02) — nunca tecla/botão/toque físico; a UI traduz a ação para o comando do dispositivo atual (tecla no PC, botão virtual no Android) |
| `destaque` | string ou `null` | N | Identificador abstrato do elemento a destacar na UI; o jogo resolve para o elemento real |
| `avanco` | enum: `acao` \| `confirmacao` \| `tempo` | S | Como o passo termina. `tempo` exige `tempo_s` e nunca é o único caminho (acessibilidade: leitura lenta) |
| `tempo_s` | número > 0 | Condicional | Obrigatório se `avanco = tempo`; proibido nos demais |

### 3.3 Verbetes do guia — `GU`

Verbete = entrada consultável do guia (manual interno do jogo).

| Campo | Tipo | Obrig. | Descrição / validação |
|---|---|---|---|
| `id` | string `GU-\d+` | S | Único |
| `titulo_chave` | string (chave loc.) | S | Existe na localização |
| `corpo_chave` | string (chave loc.) | S | Texto do verbete; parágrafos separados por `\n\n` na localização |
| `categoria` | enum fechado | S | Categorias finais [CONFIRMAR COM JOÃO] P-08; provisório: `basico`, `operador`, `gadget`, `mapa`, `modo`, `acessibilidade` (finais: P-08) |
| `ordem` | inteiro ≥ 1 | S | Dentro da categoria |
| `desbloqueio` | objeto `{tipo, referencia}` | S | `tipo` ∈ `inicial` \| `tutorial` \| `treinamento` \| `nivel` \| `desbloqueio`; `referencia` = ID/nível correspondente ou `null` se `inicial` |
| `spoiler` | booleano | S | Se `true`, antes de liberar mostrar só "???" (chave loc.), nunca título/corpo |
| `termos_busca_chaves` | lista de chaves loc. | N | Sinônimos para busca no guia, também localizados |

### 3.4 Desbloqueios — `DE`

Desbloqueio = algo que passa a estar disponível (conteúdo, opção, área, recurso — o quê depende do jogo, P-06).

| Campo | Tipo | Obrig. | Descrição / validação |
|---|---|---|---|
| `id` | string `DE-\d+` | S | Único |
| `nome_chave` | string (chave loc.) | S | Existe na localização |
| `descricao_chave` | string (chave loc.) | S | Idem |
| `condicao` | objeto `{tipo, referencia, quantidade}` | S | `tipo` ∈ `nivel` \| `treinamento` \| `tutorial` \| `desafio` \| `xp_total`; referência existe quando aplicável; `quantidade` ≥ 1 quando aplicável |
| `anunciar` | booleano | S | Se `true`, avisar o jogador ao liberar (sem interromper ação crítica — fila de avisos, seção 4.2) |
| `reversivel` | booleano | S | Padrão do núcleo: `false`. Desbloqueio não se perde por falhar depois |

### 3.5 Recompensas — `RE`

| Campo | Tipo | Obrig. | Descrição / validação |
|---|---|---|---|
| `id` | string `RE-\d+` | S | Único |
| `nome_chave` | string (chave loc.) | S | Existe na localização |
| `tipo` | enum fechado | S | Provisório: `xp` \| `item` \| `cosmetico` \| `conteudo` \| `reconhecimento` (P-06). Sem tipo "moeda premium" neste pacote |
| `quantidade` | inteiro ≥ 1 | Condicional | Obrigatório para `xp`/`item`; proibido para `reconhecimento` |
| `referencia` | string ou `null` | Condicional | ID do item/conteúdo no sistema do João quando aplicável |
| `unica` | booleano | S | Se `true`, concedida no máximo uma vez por save (idempotência) |
| `fonte_descricao_chave` | string (chave loc.) | N | "Como se ganha", exibível no guia — transparência anti-dark-pattern |

> Valores de `quantidade` de XP: **exemplo de formato — valores finais em [05](05-progressao-e-dificuldade.md)**.

### 3.6 Níveis e XP (esquema)

| Campo | Tipo | Obrig. | Descrição / validação |
|---|---|---|---|
| `nivel` | inteiro ≥ 1 | S | Sequencial, sem buraco, começando em 1 |
| `xp_para_alcancar` | inteiro ≥ 0 | S | XP acumulado total para atingir o nível; estritamente crescente; nível 1 = 0 |
| `titulo_chave` | string (chave loc.) | N | Título/patente exibível, se o jogo tiver (P-06) |
| `desbloqueios` | lista de IDs DE | S (pode ser `[]`) | Existem em DE; coerentes com `DE.condicao` (validação cruzada 3.9) |
| `recompensas` | lista de IDs RE | S (pode ser `[]`) | Existem em RE |

Regras do núcleo: XP nunca diminui; nível nunca regride; passar do último nível acumula XP sem erro (teto de exibição é decisão de [05](05-progressao-e-dificuldade.md)/P-05). Curva, teto e valores: **[05](05-progressao-e-dificuldade.md)** — aqui só o formato.

### 3.7 Desafios (referência)

Desafios usam IDs `DE`? **Não** — atenção à colisão: neste pacote `DE` = desbloqueio. Desafio é conceito de conteúdo (condição opcional de maestria) referenciado por `criterio_conclusao`/`condicao` com `tipo = desafio` e um identificador próprio definido no documento de conteúdo correspondente. Se o João preferir tabela própria de desafios, ela segue o mesmo padrão (ID único, pré-requisitos sem ciclo, recompensas RE, textos por chave) — [CONFIRMAR COM JOÃO] P-07.

### 3.8 Localização

- Arquivo(s) de localização por idioma: mapa `chave → texto`. PT-BR é o idioma-fonte deste pacote.
- Chave ausente em PT-BR = erro de validação (J-1). Chave ausente em outro idioma = cair para PT-BR e registrar aviso (nunca mostrar a chave crua ao jogador em build final).
- Textos com variáveis usam marcadores nomeados (`{quantidade}`, `{nome}`), nunca concatenação de fragmentos — ordem das palavras muda entre idiomas.
- Plural/gênero: se a plataforma de localização suportar, usar suas regras; senão, escrever frases que evitem concordância com número (ex.: "XP ganho: {quantidade}").
- Nenhum texto embutido em imagem; ícones com significado têm texto alternativo localizado.

### 3.9 Regras de validação (carregador, J-1)

O carregador deve recusar (em desenvolvimento) ou degradar com log (em produção) quando:

1. ID duplicado dentro da tabela, ou fora do padrão do prefixo.
2. Referência a ID inexistente (pré-requisito, recompensa, verbete, desbloqueio).
3. **Ciclo** no grafo de pré-requisitos (TR/TU/DE) — detectar por busca em profundidade; mensagem lista o ciclo encontrado.
4. Chave de localização ausente no PT-BR.
5. `xp_para_alcancar` não crescente, nível com buraco ou nível 1 ≠ 0.
6. Incoerência cruzada: DE com `condicao.tipo = nivel` não listado no nível correspondente (ou listado em nível diferente).
7. Passo de tutorial com `avanco = tempo` sem `tempo_s`, ou `tempo_s` presente sem `avanco = tempo`.
8. Campo obrigatório ausente, tipo errado, enum fora do vocabulário fechado.
9. Tutorial com `pulavel = false` sem justificativa registrada em campo de comentário interno (`nota_interna`, nunca exibido).
10. Recompensa `unica = true` referenciada por fonte repetível sem trava de idempotência declarada.

Validação roda: na importação dos dados, em teste automatizado e (versão leve) na inicialização em build de desenvolvimento. Nunca travar o jogador final por dado inválido: item inválido é ignorado, erro vai para log local.

### 3.10 Exemplo JSON (arquivo-conceito único)

> **Exemplo de formato — valores finais em [05](05-progressao-e-dificuldade.md).** Conteúdo ilustrativo do FPS tático definido; nomes/critérios específicos sob **[HIPÓTESE — confirmar com João]** até fechar operadores/gadgets/modos/mapas (P-06/P-07). JSON conferido com parser antes da entrega deste documento.

```json
{
  "versao_dados": 1,
  "treinamentos": [
    {
      "id": "TR-01",
      "titulo_chave": "tr01.titulo",
      "descricao_chave": "tr01.descricao",
      "ordem": 1,
      "pre_requisitos": ["TU-01"],
      "objetivo_chave": "tr01.objetivo",
      "criterio_conclusao": { "tipo": "alcancar_ponto", "alvo": "ponto_a" },
      "tempo_sugerido_s": 120,
      "recompensas": ["RE-01"],
      "verbetes_relacionados": ["GU-01"],
      "repetivel": true,
      "ativo": true
    }
  ],
  "tutoriais": [
    {
      "id": "TU-01",
      "titulo_chave": "tu01.titulo",
      "ordem": 1,
      "gatilho": { "evento": "primeira_sessao_iniciada", "condicao": "primeira_vez" },
      "pre_requisitos": [],
      "passos": [
        {
          "texto_chave": "tu01.passo1",
          "acao_esperada": "mover",
          "destaque": null,
          "avanco": "acao"
        },
        {
          "texto_chave": "tu01.passo2",
          "acao_esperada": null,
          "destaque": "indicador_objetivo",
          "avanco": "confirmacao"
        }
      ],
      "pulavel": true,
      "revisivel_no_guia": true,
      "verbete_associado": "GU-01",
      "duracao_estimada_s": 60
    }
  ],
  "verbetes": [
    {
      "id": "GU-01",
      "titulo_chave": "gu01.titulo",
      "corpo_chave": "gu01.corpo",
      "categoria": "basico",
      "ordem": 1,
      "desbloqueio": { "tipo": "tutorial", "referencia": "TU-01" },
      "spoiler": false,
      "termos_busca_chaves": ["gu01.busca1"]
    }
  ],
  "desbloqueios": [
    {
      "id": "DE-01",
      "nome_chave": "de01.nome",
      "descricao_chave": "de01.descricao",
      "condicao": { "tipo": "nivel", "referencia": null, "quantidade": 2 },
      "anunciar": true,
      "reversivel": false
    }
  ],
  "recompensas": [
    {
      "id": "RE-01",
      "nome_chave": "re01.nome",
      "tipo": "xp",
      "quantidade": 50,
      "referencia": null,
      "unica": true,
      "fonte_descricao_chave": "re01.fonte"
    }
  ],
  "niveis": [
    { "nivel": 1, "xp_para_alcancar": 0, "titulo_chave": "nivel1.titulo", "desbloqueios": [], "recompensas": [] },
    { "nivel": 2, "xp_para_alcancar": 100, "titulo_chave": "nivel2.titulo", "desbloqueios": ["DE-01"], "recompensas": [] }
  ]
}
```

E o arquivo de localização PT-BR correspondente (trecho, mesmo espírito — exemplo de formato):

```json
{
  "idioma": "pt-BR",
  "textos": {
    "tu01.titulo": "Primeiros passos",
    "tu01.passo1": "Use o controle de movimento para avançar.",
    "tu01.passo2": "O marcador indica o seu objetivo.",
    "tr01.titulo": "Treinamento inicial",
    "gu01.titulo": "Movimento e objetivo",
    "re01.nome": "XP de treinamento",
    "nivel1.titulo": "Recruta",
    "nivel2.titulo": "Operador"
  }
}
```

---

## 4. Eventos e gatilhos

### 4.1 Catálogo de eventos (núcleo)

Convenção: nome em `snake_case`, passado para fatos consumados. Payload mínimo = só o listado; campos extras são permitidos, mas consumidores não podem depender deles. Todo evento carrega, além do payload: `quando` (relógio do jogo/sessão, não horário real do jogador) e `sessao_id` (identificador aleatório por sessão, sem vínculo com identidade — seção 6).

| Evento | Emitido por | Payload mínimo | Quem consome |
|---|---|---|---|
| `primeira_sessao_iniciada` | Jogo | — | Módulo (gatilho de TU iniciais) |
| `sessao_iniciada` | Jogo | `versao_jogo`, `versao_save` | Módulo, métricas |
| `tutorial_iniciado` | Módulo | `tutorial_id`, `origem` (`gatilho`\|`guia`\|`treinamento`) | Save, métricas |
| `tutorial_passo_concluido` | Módulo/UI | `tutorial_id`, `passo_indice` | Métricas (onde trava) |
| `tutorial_concluido` | Módulo | `tutorial_id`, `duracao_s`, `passos_pulados` | Save, desbloqueio de GU, métricas |
| `tutorial_pulado` | Módulo/UI | `tutorial_id`, `passo_indice` | Save, métricas |
| `treinamento_iniciado` | Jogo/módulo | `treinamento_id`, `tentativa_numero` | Save, métricas |
| `treinamento_concluido` | Jogo | `treinamento_id`, `duracao_s`, `criterio_atingido` (bool) | Módulo (RE/DE), save, métricas |
| `treinamento_falhou` | Jogo | `treinamento_id`, `trecho_id`, `motivo_codigo` | Métricas (onde trava) |
| `desafio_concluido` | Jogo | `desafio_id`, `duracao_s` | Módulo (RE/DE), save, métricas |
| `objetivo_concluido` | Jogo | `objetivo_id`, `trecho_id` | Módulo (gatilhos), métricas (tempo até 1º objetivo) |
| `jogador_falhou` | Jogo | `trecho_id`, `motivo_codigo` | Métricas (falhas por trecho); nunca punição automática |
| `xp_ganho` | Módulo | `quantidade`, `fonte_id` (TR/RE/desafio) | UI, save, métricas |
| `nivel_subiu` | Módulo | `nivel_anterior`, `nivel_novo` | UI, DE/RE do nível, save |
| `desbloqueio_liberado` | Módulo | `desbloqueio_id` | UI (anúncio), save, métricas |
| `recompensa_concedida` | Módulo | `recompensa_id`, `fonte_id`, `quantidade` | UI, save, métricas |
| `verbete_liberado` | Módulo | `verbete_id` | UI (indicador discreto), save |
| `verbete_lido` | UI do guia | `verbete_id` | Save, métricas |
| `configuracao_acessibilidade_alterada` | UI | `configuracao`, `valor` | Save (persistir na hora) |
| `save_carregado` / `save_salvo` / `save_migrado` | Jogo | `versao_save`, `resultado` (`ok`\|`erro`\|`migrado`) | Log local, métricas agregadas |

Regras:

- **Idempotência:** `recompensa_concedida` e `desbloqueio_liberado` com mesmo ID+fonte, repetidos (ex.: recarregar save no meio), resultam em uma concessão só.
- **Ordem:** ao concluir algo que dá XP e sobe de nível e libera desbloqueio, emitir na ordem `xp_ganho → nivel_subiu → desbloqueio_liberado → recompensa_concedida`, para a UI anunciar em sequência legível.
- **Sem evento, sem efeito:** progresso só muda via evento do catálogo — nada de código de gameplay alterando nível/desbloqueio diretamente.

### 4.2 Fila de anúncios (UI)

Avisos de nível/desbloqueio/recompensa entram numa fila: um de cada vez, nunca sobrepostos, nunca interrompendo tutorial em andamento nem ação crítica do jogador; se o jogador estiver em tela de pausa/menu, mostrar ao voltar ou resumir no menu. Anúncio sempre dispensável com a ação de confirmar e também some sozinho após tempo generoso (provisório: 6 s — [CONFIRMAR COM JOÃO] P-09), sem exigir leitura rápida.

### 4.3 Exemplo de fluxo (FPS tático definido; detalhes sob hipótese)

Jogador novo entra (PC ou Android) → `primeira_sessao_iniciada` dispara TU-01 (mover/olhar/mirar com as ações do InputMap do dispositivo) → ao concluir, `tutorial_concluido` libera GU-01 e sugere TR-01 [HIPÓTESE — confirmar com João: ex. atravessar um trecho de mapa tático e alcançar o objetivo contra IA] → primeira partida contra IA antes de multiplayer → `treinamento_concluido`/`objetivo_concluido` concede RE-01 (XP, exemplo de formato) → `xp_ganho` pode gerar `nivel_subiu` → DE-01 liberado e anunciado pela fila. Gadgets, destruição modular e balística entram como TU/TR próprios quando cada sistema estiver no primeiro jogável ou na fase E-1 — um conceito por tutorial.

---

## 5. Estados salvos

### 5.1 O que persistir

| Bloco | Conteúdo | Observações |
|---|---|---|
| `meta` | `versao_save`, `versao_dados`, `criado_em` (data do save, para suporte), `tempo_jogado_s` | Sem identificadores pessoais |
| `progresso` | `xp_total`, `nivel_atual` (derivado, mas salvo para conferência), `desbloqueios_liberados[]`, `recompensas_concedidas[]` (ID+fonte), `treinamentos` (por ID: tentativas, concluído, melhor resultado) | Nível recalculado do XP na carga; divergência = log + usar o calculado |
| `tutoriais` | Por ID: estado `nao_visto`\|`em_andamento` (passo atual)\|`concluido`\|`pulado`, contador de revisões pelo guia | Pular e concluir têm o mesmo efeito de "não mostrar de novo automaticamente" |
| `guia` | `verbetes_liberados[]`, `verbetes_lidos[]` | Indicador de "novo" some ao ler |
| `acessibilidade` | Todas as configurações da seção 7.3 | Persistir imediatamente ao alterar, fora do ciclo de save do progresso |
| `preferencias` | Idioma, volume, remapeamento de controles (se houver) | Remapeamento é do jogo; módulo só exige que persista |
| `consentimento_metricas` | `concedido` (bool), `versao_texto_consentimento`, `data_decisao` | Sem consentimento = nenhuma métrica sai do aparelho (seção 6) |

### 5.2 Versionamento e migração

- `versao_save` inteiro crescente; cada versão nova traz função de migração da anterior (nunca pular versões: migrar em cadeia).
- Migração é **aditiva por padrão**: campo novo entra com padrão seguro (ex.: tutorial novo = `nao_visto`, mas só dispara se fizer sentido para quem já joga — regra em P-10); campo removido é ignorado, não apaga o resto.
- ID aposentado (`ativo = false`) continua válido no save; apenas some das listas exibidas.
- Antes de migrar, guardar cópia de segurança do save anterior; se a migração falhar, restaurar a cópia e avisar o jogador com texto localizado, sem apagar progresso.
- Save corrompido/ilegível: não travar o jogo; oferecer "começar novo" mantendo o arquivo corrompido renomeado para suporte, nunca sobrescrever em silêncio.

### 5.3 Comportamento offline e multiplayer

- **Treinamento, tutorial, guia e progressão contra IA funcionam offline** (save local em `user://` no Godot, PC e Android), sem depender de conta ou relógio real — é o que permite o primeiro jogável e o playtest sem servidor.
- **Multiplayer online é definido no projeto**, mas sua arquitetura (servidor dedicado, host, autoritativo ou não, conta) é [CONFIRMAR COM JOÃO] P-04 — este documento não presume. Regra do núcleo: em partida online, concessão de XP/desbloqueio/recompensa precisa de fonte confiável definida por essa arquitetura; o cliente sozinho não é prova. Enquanto P-04 não fecha, implementar concessão local idempotente (J-5) de forma isolada, para trocar a fonte depois sem reescrever UI/save.
- Nenhuma recompensa depende de data/hora real, sequência de dias ou retorno em prazo — anti-FOMO por construção.
- Métricas (se consentidas) ficam em fila local e só são enviadas quando houver conexão e consentimento vigente; sem conexão, acumulam até um teto (provisório: 30 dias de sessões) e depois são descartadas, nunca bloqueiam o jogo.
- Se houver sincronização em nuvem/conta (P-04), conflito resolve a favor do **maior progresso** (mais XP/desbloqueios), nunca regredindo o jogador; acessibilidade resolve pela alteração mais recente.

---

## 6. Métricas de playtest

Objetivo único: melhorar tutorial e progressão. Não é telemetria de produto nem vigilância do jogador.

### 6.1 O que coletar (e só isto)

| Métrica | Fonte (evento) | Pergunta que responde |
|---|---|---|
| Conclusão/pulo de tutorial, por TU e passo | `tutorial_concluido/pulado/passo_concluido` | Qual tutorial/passo trava ou entedia? |
| Tempo até o primeiro objetivo concluído | `sessao_iniciada` → 1º `objetivo_concluido` | Quanto demora até o jogador "entrar" no jogo? |
| Tempo até autonomia (concluir 1º TR sem tutorial ativo) | `treinamento_concluido` | O ensino funcionou? |
| Onde trava: falhas por trecho | `jogador_falhou`, `treinamento_falhou` (`trecho_id`, `motivo_codigo`) | Qual trecho precisa de ensino/ajuste? |
| Tentativas por treinamento/desafio | `treinamento_iniciado` | Dificuldade percebida vs. pretendida |
| Distribuição de XP/nível ao fim da sessão | `xp_ganho`, `nivel_subiu` | A curva de [05](05-progressao-e-dificuldade.md) está no ritmo? |
| Verbetes liberados vs. lidos | `verbete_liberado/lido` | O guia é descoberto e útil? |
| Configurações de acessibilidade usadas (agregado) | `configuracao_acessibilidade_alterada` | O que priorizar manter/melhorar? |

**Não coletar:** nome, e-mail, localização, identificadores de aparelho/conta, texto digitado, áudio/vídeo, lista de outros jogos/apps, horário real detalhado (no máximo data da sessão de playtest, se necessário ao relatório).

### 6.2 Consentimento, anonimização, retenção (LGPD em termos gerais)

> Termos gerais, sem aconselhamento jurídico; validar com profissional antes de coleta real fora de playtest interno.

- **Consentimento prévio, específico e revogável:** texto curto e claro antes da primeira coleta ("coletamos X para melhorar o tutorial; você pode desligar em Configurações"), com opção real de recusar sem perder nada do jogo. Recusar é tão fácil quanto aceitar (mesmo número de toques).
- **Anonimização:** `sessao_id` aleatório por sessão, sem vínculo com conta/aparelho; relatórios só agregados (medianas, percentuais), nunca "o jogador fulano fez…". Em playtest presencial, código de participante (P1, P2…) na planilha de [07](07-checklist-playtest-e-qualidade.md), sem nome.
- **Minimização:** só os eventos da tabela 6.1; payload mínimo da seção 4; nada "por via das dúvidas".
- **Retenção mínima:** dados brutos de playtest apagados após o relatório da rodada (provisório: até 90 dias — P-11); relatórios agregados podem ficar. Revogar consentimento apaga a fila local não enviada e interrompe coleta futura.
- **Transparência:** tela no jogo listando o que é coletado, em linguagem simples, localizada.

---

## 7. Critérios de aceitação (testáveis)

Formato dado/quando/então. Cada critério deve virar teste automatizado quando a plataforma permitir, ou item de verificação manual em [07](07-checklist-playtest-e-qualidade.md).

### 7.1 Tutorial e treinamento

- **CA-01** — Dado um jogador novo, quando a primeira sessão começa, então o primeiro tutorial (menor `ordem` com gatilho atendido) é oferecido/exibido sem exigir navegação em menus.
- **CA-02** — Dado um tutorial `pulavel = true` em exibição, quando o jogador aciona "pular", então o tutorial encerra em ≤ 1 ação, emite `tutorial_pulado`, e nenhum progresso/recompensa essencial é perdido.
- **CA-03** — Dado um tutorial concluído ou pulado, quando o jogador reinicia o jogo, então ele não é exibido automaticamente de novo.
- **CA-04** — Dado um tutorial `revisivel_no_guia = true`, quando o jogador o abre pelo guia, então ele roda sem conceder recompensa de novo nem alterar o estado salvo para "não visto".
- **CA-05** — Dado um passo com `avanco = acao`, quando o jogador executa a ação esperada (em qualquer dispositivo de input suportado), então o passo avança; quando executa outra ação, nada quebra e a instrução permanece legível.
- **CA-06** — Dado um treinamento repetível já concluído com recompensa `unica = true`, quando concluído de novo, então nenhuma recompensa duplicada é concedida e o jogador vê reconhecimento de conclusão mesmo assim.
- **CA-07** — Dado um pré-requisito não cumprido, quando o jogador tenta acessar TR/TU/DE bloqueado, então o jogo explica o que falta em texto localizado, sem mostrar conteúdo spoiler.

### 7.2 Guia, progressão e recompensas

- **CA-08** — Dado um verbete `spoiler = true` não liberado, quando o guia é aberto, então título e corpo não aparecem (só marcador "???"); após liberar, aparecem e o indicador de novo some ao ler.
- **CA-09** — Dado um verbete liberado, quando o jogador busca por termo de `termos_busca_chaves`, então o verbete é encontrado.
- **CA-10** — Dado XP suficiente para o próximo nível (valores de [05](05-progressao-e-dificuldade.md)), quando `xp_ganho` é emitido, então `nivel_subiu` é emitido uma única vez, na ordem da seção 4.1, e os DE/RE do nível são liberados.
- **CA-11** — Dado o mesmo evento de conclusão repetido (ex.: recarregar save), quando processado, então XP/desbloqueio/recompensa não duplicam.
- **CA-12** — Dado um desbloqueio liberado, quando o jogador falha/reinicia depois, então o desbloqueio permanece (`reversivel = false`).
- **CA-13** — Dado XP além do último nível, quando mais XP é ganho, então nada quebra e o nível exibido permanece o máximo (exibição conforme [05](05-progressao-e-dificuldade.md)).
- **CA-14** — Dado qualquer DE/RE, quando o jogador consulta o guia, então consegue ver como ele é obtido (`fonte_descricao_chave`/condição em linguagem simples) — sem caixa-preta.

### 7.3 Acessibilidade

- **CA-15** — Dado texto de tutorial/verbete/anúncio, quando exibido, então respeita o tamanho de fonte configurado (provisório: 100%–200% sem cortar texto nem sobrepor UI) e contraste mínimo provisório de 4.5:1 para texto comum sobre o fundo.
- **CA-16** — Dado save de versão anterior, quando o jogo atualiza, então o save migra sem perda de progresso/tutoriais/acessibilidade (testar com saves-fixture de cada versão).
- **CA-17** — Dadas legendas ligadas, quando há fala/som relevante ao tutorial, então legenda localizada é exibida; com redução de movimento/flashes ligada, então animações de destaque e flashes de anúncio são substituídos por alternativa estática.
- **CA-18** — Dado remapeamento de controles no PC e ajuste de controles de toque no Android (P-02), quando o jogador remapeia a ação, então os textos de tutorial passam a indicar o novo comando (nunca o padrão antigo) — por isso `acao_esperada` é abstrata.
- **CA-19** — Dado que o jogador usa apenas um dispositivo de input suportado, quando navega guia/tutorial/menus, então tudo é alcançável sem exigir segundo dispositivo nem gesto simultâneo complexo.
- **CA-20** — Dada informação transmitida por cor (ex.: destaque, sucesso/falha), quando exibida, então também é transmitida por forma/texto/ícone — nunca só por cor.
- **CA-20b** — Dado um som relevante do áudio 3D espacial (ex.: passos, gadget, destruição — lista final P-07), quando ele ocorre, então existe indicador visual equivalente (direção/tipo) que pode ser ligado/desligado, e o tutorial ensina os dois canais; jogar sem som não torna a informação inacessível.

### 7.4 Desempenho e robustez (metas provisórias)

> Plataformas definidas: **PC e Android** (Godot). Metas abaixo são **provisórias** até [CONFIRMAR COM JOÃO] P-12 (requisitos mínimos e FPS-alvo por plataforma). Servem como ponto de partida mensurável, não como promessa. Testar em **Android real** de faixa baixa/média, não só em emulador/editor.

- **CA-21** — Dado um tutorial em exibição, quando o jogo roda no PC e no Android-alvo, então a taxa de quadros não cai mais que 10% em relação à mesma cena sem tutorial, e nenhum quadro isolado de carregamento do tutorial passa de 100 ms (provisório).
- **CA-22** — Dado um passo de tutorial aguardando ação, quando o jogador age, então a resposta visual ao input ocorre sem atraso perceptível adicionado pelo módulo (provisório: ≤ 1 quadro além do atraso normal do jogo) — tutorial nunca "come" input.
- **CA-23** — Dado um arquivo de dados com um item inválido, quando o jogo inicia (build final), então o jogo abre, o item é ignorado e o erro é registrado em log local; em build de desenvolvimento, o erro é exibido nomeando o ID.
- **CA-24** — Dado o jogo sem conexão, quando o jogador faz tutorial/treinamento/partida contra IA, então tudo funciona integralmente e nada pede conexão; multiplayer, sem conexão, falha com mensagem localizada e sem perder progresso local.
- **CA-25** — Dado consentimento de métricas recusado/revogado, quando o jogador joga, então nenhum dado de métrica sai do aparelho e a fila local é apagada ao revogar.

### 7.5 Ética

- **CA-26** — Dado o jogo completo, quando revisado contra a lista de dark patterns de [07](07-checklist-playtest-e-qualidade.md), então não há pay-to-win, loot box, FOMO, contagem regressiva de oferta, nem recompensa por sequência de dias.
- **CA-27** — Dado um jogador que fica ausente por qualquer período, quando retorna, então nenhum progresso/recompensa foi perdido por ausência e nenhum aviso o pressiona por ter faltado.

---

## 8. Riscos

| Risco | Impacto | Mitigação neste pacote |
|---|---|---|
| Lista final de operadores/gadgets/modos/mapas ainda aberta | TU/TR/GU produzidos para conteúdo que muda ou sai | Esquemas prontos; conteúdo em massa só após fechar listas (P-06/P-07); primeiro jogável usa o mínimo (J-4) |
| Diferença PC × Android (input, tela, desempenho) | Tutorial que funciona no PC trava/ilegível no toque | Ações nomeadas do InputMap; teste nos dois dispositivos desde o J-3 ([07](07-checklist-playtest-e-qualidade.md)); ergonomia de toque no checklist |
| Arquitetura multiplayer indefinida | Progressão online insegura ou retrabalho | Concessão local isolada e idempotente (J-5); P-04 antes de E-4; nada presumido |
| Conteúdo produzido antes de fechar esquema | Retrabalho em massa | Ordem J-1→J-3 antes de conteúdo final; validação automática |
| Valores de progressão divergentes entre documentos | Curva incoerente | Valores só em [05](05-progressao-e-dificuldade.md); aqui, exemplos rotulados |
| Tutorial longo demais / texto demais | Jogador pula tudo e não aprende | Um conceito por TU; metas de playtest em [07](07-checklist-playtest-e-qualidade.md); pular sem punição |
| Save quebrado em atualização | Perda de progresso = perda de confiança | Versionamento, migração em cadeia, cópia de segurança (5.2) |
| Métricas virarem coleta excessiva | Risco legal/ético (LGPD) | Lista fechada 6.1, consentimento, anonimização, retenção mínima |
| Acessibilidade deixada para o fim | Retrabalho de UI/textos | CA-15…CA-20 desde o J-3; `acao_esperada` abstrata |
| Spoiler vazando pelo guia/desbloqueios | Estraga descoberta/história | `spoiler = true`, CA-07/CA-08 |
| Desempenho em Android de faixa baixa | Tutorial derruba FPS/trava input | CA-21/CA-22 provisórios até P-12; testar em aparelho real; módulo sem lógica por quadro além do necessário |

---

## 9. Pendências — [CONFIRMAR COM JOÃO]

Cada pendência: pergunta exata, por que importa, valor provisório adotado neste documento.

| ID | Pergunta exata | Por que importa | Valor provisório |
|---|---|---|---|
| P-01 | "Qual a versão exata do Godot e a linguagem (GDScript/C#)?" | APIs de cena/recurso/InputMap e exportação Android/PC variam por versão | Godot sem versão presumida; evitar API de versão específica sem confirmar |
| P-02 | "Quais são os controles exatos no PC (teclado/mouse, controle?) e no Android (layout de toque), e os nomes finais das ações no InputMap? Haverá remapeamento?" | Textos de tutorial, `acao_esperada`, ergonomia de toque, CA-05/CA-18/CA-19 | Ações nomeadas provisórias (`mover_frente`, `mirar`, `interagir`, `usar_gadget`); remapeamento desejável |
| P-03 | "Dados de conteúdo em JSON, recursos `.tres`, ou misto?" | Edição em massa, validação (J-1), versionamento | JSON para conteúdo + `.tres` só p/ referência a cena (seção 1) |
| P-04 | "Qual a arquitetura do multiplayer (servidor dedicado/host, autoritativo?, conta/login, onde mora a progressão online)?" | Confiança da concessão de XP/DE/RE, save, LGPD, E-4 | Não presumir; concessão local isolada/idempotente até fechar |
| P-05 | "A progressão tem título/patente por nível?" (O teto já está proposto em [05](05-progressao-e-dificuldade.md): níveis 1–30, XP total 77.820.) | Esquema 3.6 e exibição (CA-13) | Título opcional; valores em 05 |
| P-06 | "Qual a lista final de operadores (por função) e gadgets, e o que desbloqueios/recompensas concedem? Há monetização — e, se houver, de que tipo?" | Enums DE/RE (3.4/3.5), conteúdo TU/TR/GU, ética (sem pay-to-win/loot box/FOMO neste pacote) | Enum provisório sem moeda premium; nenhum dark pattern |
| P-07 | "Quais modos e mapas estão confirmados (incl. o mapa de favela), quais critérios de conclusão/motivos de falha e sons relevantes do áudio 3D? Desafio terá tabela própria?" | Vocabulários fechados, CA-20b, conteúdo | Exemplos rotulados; fechar antes do conteúdo em massa; favela sem estereótipo |
| P-08 | "Quais categorias o guia terá?" | Enum de GU (3.3) e navegação | `basico`, `operador`, `gadget`, `mapa`, `modo`, `acessibilidade` |
| P-09 | "Quanto tempo anúncios de nível/desbloqueio ficam na tela e podem ser desligados?" | Fila de anúncios (4.2), acessibilidade | 6 s, dispensável, fila um a um |
| P-10 | "Tutorial novo em atualização aparece para quem já joga? Em que condição?" | Migração de save (5.2) | Entra como `nao_visto`, disparo só se fizer sentido; nunca repetir os já vistos |
| P-11 | "Qual o prazo de retenção dos dados brutos de playtest e quem acessa os relatórios?" | LGPD/minimização (6.2) | Apagar após relatório da rodada, teto provisório de 90 dias |
| P-12 | "Quais os requisitos mínimos e o FPS-alvo no PC e no Android?" | CA-21/CA-22 deixam de ser provisórios | Queda ≤ 10% com tutorial; quadro ≤ 100 ms; testar Android real |
| P-13 | "Tamanho das equipes/partidas e duração típica? Haverá falas que exijam legendas e efeitos com flash?" | Ritmo de tutorial/progressão, CA-17, fotossensibilidade | Não presumir; legendas e redução de flashes previstos |
| P-14 | "Idiomas além de PT-BR estão previstos? Quais e quando?" | Localização (3.8), tamanho de texto na UI | PT-BR fonte; chaves e marcadores prontos para expansão |
---

*Fim do documento 06. Validação de qualidade e playtest: [07 — Checklist de playtest e qualidade](07-checklist-playtest-e-qualidade.md). Valores finais de progressão: [05 — Progressão e dificuldade](05-progressao-e-dificuldade.md).*

# OPERAÇÃO SOMBRA — 04 · Guias de referência

> Pacote: treinamento, tutoriais e progressão · Projeto do Mateus · Jogo/integração: João
> Status: rascunho de design original, não publicado.
> Arquivos do pacote: [00 — Índice](00-indice.md) · [01 — Pressupostos e pendências](01-pressupostos-e-pendencias-joao.md) · [02 — Treinamento](02-modo-treinamento.md) · [03 — Tutoriais](03-tutoriais-passo-a-passo.md) · **04 — Guias de referência** · [05 — Progressão](05-progressao-e-dificuldade.md) · [06 — Integração](06-especificacao-para-integracao-joao.md) · [07 — Playtest](07-checklist-playtest-e-qualidade.md)

---

## Base definida e como ler este documento

**DEFINIDO** (recebido do projeto, substitui qualquer hipótese anterior de gênero): OPERAÇÃO SOMBRA é um **FPS tático original, de universo próprio**, inspirado apenas em traços gerais do gênero — sem copiar conteúdo, operadores, mapas, nomes ou identidade de nenhum jogo existente. **Engine Godot, Android e PC** (teclado/mouse e toque; placeholders `[BOTÃO_X]`, `[TECLA_X]`, `[ANALÓGICO_X]`). Inclui: operadores originais por função, gadgets táticos, destruição ambiental modular, balística e sistema de armas avançado, movimentação FPS completa, IA de aliados e inimigos, combate tático com interações contextuais, mapas táticos detalhados (incluindo um mapa de favela, tratado com respeito e sem estereótipo), modos variados, multiplayer online, interface FPS moderna, menu principal profissional e áudio 3D espacial.

**AINDA NÃO FECHADO** — tratado aqui como hipótese rotulada + pergunta exata ao João (§9): controles exatos, lista final de operadores/gadgets, modos confirmados, lista de mapas, modelo de progressão/monetização, requisitos mínimos, tamanho das equipes/partidas.

Camadas do documento:

1. **NÚCLEO DEFINITIVO** — regras do guia válidas para o jogo definido acima.
2. **[EXEMPLO PROVISÓRIO — confirmar com João]** — operadores, gadgets, nomes e números inventados neste documento só para validar formato e tom. Não são a lista final do João e não copiam nenhum jogo existente.
3. **[CONFIRMAR COM JOÃO]** — pendências com pergunta exata, por que importa e valor provisório (§9).

Terminologia: **treinamento** (TR-xx), **tutorial** (TU-xx), **guia** (conjunto consultável), **verbete** (GU-xx), **desafio**, **progressão**, **desbloqueio** (DE-xx), **recompensa** (RE-xx). Placeholders de entrada sempre leem o remapeamento atual do jogador, nunca um valor fixo no texto.

---

## 1. NÚCLEO DEFINITIVO — O que é o guia

O guia é a **memória consultável do jogo**: tudo que um tutorial ensinou uma vez, o guia guarda para sempre, em texto curto e buscável. Serve a três momentos: **esqueci como faz** (voltou depois de dias), **travei** (quer a regra por trás), **quero melhorar** (procura o uso avançado — recuo, penetração, leitura de mapa).

Princípios inegociáveis:

1. **Consultar nunca custa nada.** Sem moeda, sem limite, sem recompensa reduzida, sem selo de "usou ajuda". Guia é acessibilidade cognitiva, não trapaça.
2. **O guia não ensina pela primeira vez.** Quem ensina é o tutorial (TU-xx), quem treina é o treinamento (TR-xx). O guia resume e aprofunda. Se um verbete precisa ensinar do zero, falta um tutorial.
3. **Nenhuma informação essencial vive só no guia.** Se o jogador precisa ler para não travar, o jogo falhou em comunicar.
4. **Sem spoiler por padrão.** Verbete de operador, gadget, mapa ou modo ainda não apresentado não aparece (§2.4).
5. **Texto original e verificável.** Cada afirmação deve poder ser testada em treino em menos de um minuto. Nada copiado de jogos existentes — nem nomes, nem descrições, nem valores.

## 2. NÚCLEO DEFINITIVO — Acesso sem travar o fluxo

### 2.1 Pausa segura vs. tempo real (decisivo num FPS multiplayer)

| Situação | Comportamento | Por quê |
|---|---|---|
| Multiplayer online (partida ao vivo) | Guia abre **sem pausar** o mundo, com aviso discreto e permanente "a partida continua", fechamento em um toque (`[BOTÃO_X]` / `[TECLA_X]`) e, se possível, abertura já no verbete contextual | Pausar afetaria outros jogadores; ler sem saber disso é armadilha |
| Treinamento (TR-xx) e modos solo contra IA | **Pausa segura**: abrir o guia pausa tudo | Ambiente de aprendizado; leitura sem punição |
| Menu principal / preparação de partida | Guia completo, sem pressa; é o lugar de estudar operadores, gadgets e mapas | Decisão informada antes da rodada |
| Entre rodadas / tela de resultado | Guia acessível sem sair da sala; volta exatamente à tela anterior | Corrigir a estratégia enquanto ela está fresca |
| Espectador / eliminado aguardando a rodada | Guia liberado, com sugestão contextual do que acabou de acontecer ("Ver no guia") | Tempo morto vira aprendizado, sem vantagem indevida |

Regras complementares:

- Em partida ao vivo, o guia **nunca** cobre a tela inteira sem o aviso de tempo real, e um toque fora / `[BOTÃO_X]` fecha na hora. Nada de confirmação para fechar.
- Ao fechar o guia em modo pausável, retomada com breve janela de graça (provisório: 0,5 s) — nunca retomar já punindo.
- O guia **não** mostra informação que o jogador não poderia saber na partida (posição de oponentes, gadget inimigo não revelado). Verbete é conhecimento de sistema, não inteligência de partida.

### 2.2 Caminhos de acesso

1. **Menu principal → Guia** — acesso completo, fora de partida. Lugar de estudar com calma.
2. **Pausa / menu da partida → Guia** — sempre disponível; em multiplayer, com o aviso de §2.1.
3. **Atalho direto** — `[BOTÃO_X]` / `[TECLA_X]` dedicado se houver entrada livre; no toque, ícone discreto fora da área dos polegares de ação. [CONFIRMAR COM JOÃO] P-01.
4. **Acesso contextual "Ver no guia"** — de qualquer tutorial (TU-xx), treinamento (TR-xx), tela de desbloqueio (DE-xx), tela de operador/gadget, tela de mapa e dica de carregamento. Abre direto no verbete certo; ao fechar, volta **exatamente** à tela de origem.
5. **Acesso contextual na partida** — ao interagir com um sistema pela primeira vez após o tutorial (uma parede destrutível, um gadget aliado), prompt discreto e dispensável: "`[BOTÃO_X]` Guia: [verbete]". Some após ser dispensado duas vezes; nunca pisca, nunca bloqueia a ação principal, nunca aparece em combate ativo.

### 2.3 Busca, favoritos e recentes

- **Busca por texto** sobre título, sinônimos e palavras-chave (campo do modelo, §3): ignora acentos/maiúsculas e aceita o vocabulário do jogador ("recuo", "parede", "ouvir passos", "ping") além do termo oficial. Resultado vazio sugere verbetes próximos, nunca tela morta.
- **Favoritos** — marcados com `[BOTÃO_X]`; aparecem no topo da tela inicial do guia (provisório: até 20).
- **Recentes** — últimos 5 verbetes abertos, automáticos.
- **Navegação por categoria** (§4) para quem não sabe o nome do que procura.
- **Selo "Novo"** discreto em verbetes desbloqueados desde a última abertura, até serem abertos. Sem contagem regressiva, sem pressão.

### 2.4 Desbloqueio progressivo de verbetes

Um verbete desbloqueia **no mesmo momento** em que o sistema é apresentado — ao concluir o TU-xx correspondente, receber o DE-xx associado, ou ver o operador/gadget/mapa pela primeira vez na tela de seleção. Nunca antes (spoiler e sobrecarga), nunca muito depois.

- Antes de desbloquear, o verbete **não aparece** em lista, busca nem relacionados. Sem "???", sem silhueta de conteúdo futuro. Categoria ainda vazia também não aparece — a lista cresce com o jogador.
- Verbete desbloqueado é **permanente**, inclusive em novo perfil local de treino; "rever tutoriais" é opção separada.
- Pular um tutorial desbloqueia o verbete mesmo assim — pular ensino não vira punição informacional.
- Links para verbetes ainda bloqueados são ocultados, não exibidos mortos.
- Verbete de mapa desbloqueia ao entrar no mapa pela primeira vez (ou ao vê-lo na seleção); o **estudo prévio** de mapas já conhecidos é livre no menu — conhecer o mapa é habilidade legítima, não spoiler.

### 2.5 Leitura confortável (Android e PC)

- Fonte do guia respeita o tamanho de texto das configurações; nunca menor que o restante da interface. Alvos de toque com tamanho mínimo confortável e espaçamento para polegares.
- Contraste mínimo AA; nenhuma informação só por cor (ícones + rótulos acompanham cores de categoria, equipe e alerta).
- Leitor de tela / narração, se a plataforma suportar: título → "em uma frase" → passos → restante.
- Clipe/animação dentro do verbete é opcional e complementar; o texto sozinho basta. Se houver clipe: pausa, legenda, sem som automático, e versão leve para Android. [CONFIRMAR COM JOÃO] P-07.
- Guia funciona **offline** para todo o conteúdo já desbloqueado (é texto local; não depende de servidor).

## 3. NÚCLEO DEFINITIVO — Formato-padrão de verbete (modelo copiável)

```markdown
### GU-xx · [Título no infinitivo ou substantivo claro]
- **Categoria:** [categoria da taxonomia, §4]
- **Origem:** núcleo definido | [EXEMPLO PROVISÓRIO — confirmar com João]
- **Desbloqueia quando:** [TU-xx / DE-xx / primeira vez no mapa / desde o início]
- **Palavras-chave:** [sinônimos para busca]

**Em uma frase:** [a mecânica inteira em até 20 palavras]

**Como usar:**
1. [passo com placeholder: [BOTÃO_X] / [TECLA_X] / [ANALÓGICO_X]]
2. [...]
3. [...]

**Quando usar:** [situações em que é a ferramenta certa]
**Quando NÃO usar:** [situações em que atrapalha, com o porquê em meia frase]

**Erros comuns:** *(opcional)*
- [erro frequente] → [o que acontece e como corrigir]

**Dica avançada:** *(opcional)*
[uso de quem já domina o básico, em até 2 frases]

**Relacionado:** [TR-xx](02-modo-treinamento.md) · [TU-xx](03-tutoriais-passo-a-passo.md) · [GU-xx](#âncora)

**Acessibilidade:** [alternativas de entrada, segurar/alternar, indicadores visuais, ajustes ligados]
```

Regras do modelo: título como o jogador falaria ("Controlar o recuo", não "Compensação balística I"); "em uma frase" obrigatória e exibida nos resultados de busca; um verbo por passo; **"quando NÃO usar" obrigatória** (é o campo que mais evita frustração); no máximo 4 relacionados, todos desbloqueáveis no mesmo ponto ou antes; acessibilidade nunca é "não se aplica" — no mínimo remapeamento e, quando houver, segurar/alternar e ajuste ligado à mecânica.

## 4. NÚCLEO DEFINITIVO — Taxonomia de categorias (FPS tático)

| Categoria | O que reúne | Observação |
|---|---|---|
| Controles | Entradas PC/toque, câmera, sensibilidade, remapeamento | Sempre existe |
| Movimentação | Andar, correr, agachar, inclinar, escalar, ruído de passos | FPS completo definido |
| Armas e balística | Mira, recuo, cadência, penetração, dano por distância, recarga | Sistema avançado definido |
| Gadgets | Equipamentos táticos por função, uso e contramedidas | Lista final pendente (P-03) |
| Destruição ambiental | Superfícies destrutíveis, aberturas, reforço/defesa de vãos | Destruição modular definida |
| Operadores por função | Papéis, forças, limites, sinergias de equipe | Lista final pendente (P-02) |
| Leitura de mapa e objetivos | Plantas, rotas, pontos de objetivo, chamadas de posição | Mapas pendentes (P-04) |
| Comunicação em equipe | Marcações (ping), voz, mensagens rápidas, chamadas | Essencial no multiplayer |
| Áudio 3D | Som posicional, distância, superfícies, indicadores visuais equivalentes | Áudio espacial definido |
| Multiplayer e etiqueta | Rodadas, fogo amigo, abandono, denúncia, fair play | Online definido |
| Progressão | Desbloqueios, desafios, recompensas | Modelo pendente (P-05) |
| Acessibilidade e configurações | Texto, contraste, assistência, desempenho | Sempre existe |
| Solução de problemas | Conexão, desempenho, controles, progresso | Sempre existe |

Regra de fronteira: um verbete, uma categoria primária — a da **intenção** do jogador ("quero abrir passagem na parede" → Destruição ambiental, mesmo usando um gadget). Categorias secundárias viram palavras-chave de busca.

## 5. Índice de verbetes previstos

Origem **N** = núcleo definido. Origem **E** = conteúdo de [EXEMPLO PROVISÓRIO — confirmar com João] (nome/valor inventado aqui; a categoria e o formato são definitivos, o conteúdo aguarda a lista do João).

| ID | Título | Categoria | Origem | Desbloqueia quando |
|---|---|---|---|---|
| GU-01 | Controles básicos: PC e toque | Controles | N | Desde o início |
| GU-02 | Sensibilidade, mira e remapeamento | Controles | N | Desde o início |
| GU-03 | Mover-se: andar, correr e fazer (ou não) ruído | Movimentação | N | TU de movimentação |
| GU-04 | Agachar, inclinar e espiar esquinas | Movimentação | N | TU de postura |
| GU-05 | Escalar, pular e atravessar vãos | Movimentação | N | TU de travessia |
| GU-06 | Mirar e controlar o recuo | Armas e balística | N | TU de armas |
| GU-07 | Balística: distância, penetração e superfícies | Armas e balística | N | TU de balística |
| GU-08 | Recarregar, trocar de arma e munição | Armas e balística | N | TU de armas |
| GU-09 | Gadgets: equipar, usar e economizar | Gadgets | N | Primeiro gadget |
| GU-10 | Gadget de reconhecimento — exemplo provisório | Gadgets | E | TU de gadgets |
| GU-11 | Gadget de abertura — exemplo provisório | Gadgets | E | DE-xx correspondente |
| GU-12 | Contramedidas: lidar com gadgets adversários | Gadgets | N | Primeiro gadget adversário visto |
| GU-13 | Destruição modular: o que quebra e o que não quebra | Destruição ambiental | N | TU de destruição |
| GU-14 | Abrir rotas e linhas de visão novas | Destruição ambiental | N | TU de destruição |
| GU-15 | Defender vãos: reforçar e bloquear passagem | Destruição ambiental | N | TU de defesa de vão |
| GU-16 | Operadores por função: escolher pelo papel | Operadores por função | N | Tela de seleção |
| GU-17 | Operador de reconhecimento — exemplo provisório | Operadores por função | E | Seleção do operador |
| GU-18 | Operador de abertura — exemplo provisório | Operadores por função | E | Seleção do operador |
| GU-19 | Sinergia de equipe: combinar funções | Operadores por função | N | Primeira partida em equipe |
| GU-20 | Ler o mapa: planta, rotas e objetivo | Leitura de mapa e objetivos | N | Primeiro mapa |
| GU-21 | Chamadas de posição e nomes de lugares | Leitura de mapa e objetivos | N | Primeiro mapa |
| GU-22 | Objetivo da rodada: vencer, perder, empatar | Leitura de mapa e objetivos | N | Primeira rodada |
| GU-23 | Marcar (ping) e mensagens rápidas | Comunicação em equipe | N | TU de comunicação |
| GU-24 | Voz em equipe: falar pouco e claro | Comunicação em equipe | N | Primeira partida com voz |
| GU-25 | Áudio 3D: de onde vem o som | Áudio 3D | N | TU de áudio |
| GU-26 | Indicadores visuais de som (acessibilidade) | Áudio 3D | N | Desde o início |
| GU-27 | Multiplayer: rodadas, equipes e reentrada | Multiplayer e etiqueta | N | Primeira partida online |
| GU-28 | Fogo amigo e etiqueta em equipe | Multiplayer e etiqueta | N | Primeira partida online |
| GU-29 | Denunciar, silenciar e sair com segurança | Multiplayer e etiqueta | N | Desde o início |
| GU-30 | Desbloqueios: o que abre e quando | Progressão | N | Primeiro DE-xx |
| GU-31 | Desafios e recompensas | Progressão | N | Primeiro desafio |
| GU-32 | Acessibilidade: texto, contraste e assistência | Acessibilidade e configurações | N | Desde o início |
| GU-33 | Desempenho no Android e no PC | Acessibilidade e configurações | N | Desde o início |
| GU-34 | Conexão caiu no meio da partida | Solução de problemas | N | Desde o início |
| GU-35 | Controles não respondem / toque falhando | Solução de problemas | N | Desde o início |
| GU-36 | Treinar contra IA antes do online | Multiplayer e etiqueta | N | Menu principal |

Total: **36 verbetes, todos escritos** (seção 6) (32 de núcleo definido, 4 com conteúdo de exemplo provisório). O índice é teto de planejamento: verbete sem sistema correspondente é removido, não preenchido com texto genérico. Cada operador/gadget/mapa final do João gera seu verbete a partir do modelo do §3, ocupando novos IDs sem reciclar os aposentados.

## 6. Verbetes preenchidos (36 de 36)

> Textos originais, curtos e úteis. Operadores e gadgets citados são **[EXEMPLO PROVISÓRIO — confirmar com João]**: inventados neste documento para validar formato, sem copiar nenhum jogo existente, e serão substituídos pela lista final do João. Violência é tratada com sobriedade, sem descrição gráfica nem glorificação. Números são provisórios e só entram no jogo após balanceamento.

### GU-04 · Agachar, inclinar e espiar esquinas
- **Categoria:** Movimentação
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de postura concluído
- **Palavras-chave:** agachar, inclinar, espiar, esquina, postura, lean

**Em uma frase:** Inclinar expõe só parte do corpo para olhar e mirar além da esquina, com menos risco.

**Como usar:**
1. Encoste na esquina e incline com `[BOTÃO_X]` / `[TECLA_X]` para o lado de fora.
2. Mire com `[ANALÓGICO_X]` / mouse antes de se expor por completo.
3. Agache com `[BOTÃO_X]` / `[TECLA_X]` para reduzir altura e ruído ao avançar.

**Quando usar:** Ao verificar corredores, portas e vãos antes de atravessar.
**Quando NÃO usar:** Inclinado e parado por muito tempo no mesmo lugar — você vira um alvo previsível; mude de ângulo ou recue.

**Erros comuns:**
- Inclinar com o corpo inteiro fora da cobertura → incline é para expor o mínimo; se o ombro inteiro aparece, você avançou demais.

**Dica avançada:** Alterne altura (em pé / agachado) ao repetir a mesma esquina: quem espera do outro lado mira na altura anterior.

**Relacionado:** [GU-03](#gu-03--mover-se-andar-correr-e-fazer-ou-não-ruído) · [GU-06](#gu-06--mirar-e-controlar-o-recuo) · [TR de movimentação](02-modo-treinamento.md)

**Acessibilidade:** Agachar e inclinar podem ser segurar ou alternar (Configurações → Controles). No toque, os botões de inclinação podem ser reposicionados.

### GU-03 · Mover-se: andar, correr e fazer (ou não) ruído
- **Categoria:** Movimentação
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de movimentação concluído
- **Palavras-chave:** correr, andar devagar, passos, ruído, silêncio, velocidade

**Em uma frase:** Velocidade faz barulho: correr entrega sua posição, andar devagar quase não se ouve.

**Como usar:**
1. Mova `[ANALÓGICO_X]` até a metade (ou segure `[TECLA_X]` no PC) para andar devagar e em silêncio.
2. Corra com `[BOTÃO_X]` / `[TECLA_X]` quando a distância importar mais que o sigilo.
3. Observe o indicador de ruído próprio, se ativo, para calibrar o passo.

**Quando usar:** Devagar perto de objetivo e de esquinas; correndo em rota conhecida e segura, ou para reposicionar entre rodadas de troca.
**Quando NÃO usar:** Correr ao se aproximar de um vão vigiado — o som chega antes de você (ver GU-25).

**Erros comuns:**
- Achar que agachado correndo é silencioso → agachar reduz, correr aumenta; os efeitos se somam.

**Dica avançada:** Superfícies diferentes soam diferente: metal e entulho denunciam mais que carpete ou terra. Escolha o piso, não só o caminho.

**Relacionado:** [GU-04](#gu-04--agachar-inclinar-e-espiar-esquinas) · [GU-25](#gu-25--áudio-3d-de-onde-vem-o-som)

**Acessibilidade:** Correr pode ser alternar em vez de segurar. O indicador visual de ruído próprio substitui ouvir os próprios passos.

### GU-06 · Mirar e controlar o recuo
- **Categoria:** Armas e balística
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de armas concluído
- **Palavras-chave:** mira, recuo, spray, rajada, precisão, atirar

**Em uma frase:** Cada arma sobe e desvia ao atirar em sequência; rajadas curtas e correção suave mantêm o tiro no alvo.

**Como usar:**
1. Mire com `[BOTÃO_X]` / `[TECLA_X]` (mirar pela luneta/alça) para precisão; tiro sem mirar é para emergência próxima.
2. Atire em rajadas curtas, soltando o gatilho entre elas para a mira assentar.
3. Puxe `[ANALÓGICO_X]` / o mouse levemente para baixo durante a rajada, compensando a subida.

**Quando usar:** Rajada curta a média e longa distância; tiro contínuo só de perto e por necessidade.
**Quando NÃO usar:** Não insista numa rajada longa quando a mira já saiu do alvo — solte, recentre, recomece.

**Erros comuns:**
- Corrigir o recuo com força demais e mirar no chão → a correção é um puxão leve e constante, não um tranco.

**Dica avançada:** Cada arma tem um padrão de recuo próprio e aprendível no treinamento (TR de armas); decorar o padrão da sua arma principal vale mais que trocar de arma toda rodada.

**Relacionado:** [GU-07](#gu-07--balística-distância-penetração-e-superfícies) · [GU-02](#gu-02--sensibilidade-mira-e-remapeamento) · [TR de armas](02-modo-treinamento.md)

**Acessibilidade:** Assistência de mira ajustável (força e alcance) em Configurações → Acessibilidade, sem redução de recompensas. Sensibilidade separada para mirar e para olhar.

### GU-07 · Balística: distância, penetração e superfícies
- **Categoria:** Armas e balística
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de balística concluído
- **Palavras-chave:** penetração, parede fina, distância, dano, atravessar, superfície

**Em uma frase:** O tiro perde força com a distância e atravessa superfícies finas, mas não paredes estruturais.

**Como usar:**
1. Observe o material: madeira fina, divisórias e vidro deixam o tiro passar com perda de força.
2. Concreto, metal espesso e paredes mestras param o tiro — não gaste munição neles.
3. A longa distância, prefira rajadas curtas (GU-06): dispersão e perda de força punem o tiro contínuo.

**Quando usar:** Para pressionar uma posição conhecida atrás de divisória fina, ou forçar o oponente a sair de uma cobertura fraca.
**Quando NÃO usar:** Atirar através de superfície sem saber o que há atrás, em especial com aliados na área — fogo amigo conta (GU-28).

**Erros comuns:**
- Confundir cobertura visual com proteção real → esconder-se atrás de móvel fino esconde, mas não protege.

**Dica avançada:** Buracos de tiro numa divisória também são janelas de informação: por eles dá para ver movimento do outro lado — nos dois sentidos.

**Relacionado:** [GU-13](#gu-13--destruição-modular-o-que-quebra-e-o-que-não-quebra) · [GU-06](#gu-06--mirar-e-controlar-o-recuo)

**Acessibilidade:** O material das superfícies é legível por textura e som de impacto, não só por cor.

### GU-13 · Destruição modular: o que quebra e o que não quebra
- **Categoria:** Destruição ambiental
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de destruição concluído
- **Palavras-chave:** quebrar parede, destruição, abrir passagem, superfície, reforço

**Em uma frase:** Algumas paredes e pisos são modulares e quebram; a estrutura do mapa, não — aprender a diferença é ler o mapa.

**Como usar:**
1. Aproxime-se e observe o prompt contextual: superfície destrutível mostra a ação disponível (`[BOTÃO_X]` / `[TECLA_X]`).
2. Quebre com a ferramenta ou gadget adequado (GU-11); a abertura fica permanente na rodada.
3. Lembre: abertura nova é caminho nos dois sentidos — para você e para o oponente.

**Quando usar:** Para criar rota inesperada, linha de visão nova (GU-14) ou acesso ao objetivo por ângulo não vigiado.
**Quando NÃO usar:** Não abra vãos sem plano: cada buraco é também uma porta para o outro lado e faz barulho ao ser feito.

**Erros comuns:**
- Tentar quebrar parede estrutural e perder tempo e gadget → sem prompt contextual, não quebra; siga em frente.

**Dica avançada:** Uma abertura pequena para observar pode valer mais que uma porta inteira: informação sem exposição.

**Relacionado:** [GU-14](#gu-14--abrir-rotas-e-linhas-de-visão-novas) · [GU-15](#gu-15--defender-vãos-reforçar-e-bloquear-passagem) · [GU-20](#gu-20--ler-o-mapa-planta-rotas-e-objetivo)

**Acessibilidade:** Superfícies destrutíveis são identificáveis por textura/padrão e pelo prompt, não só por cor. A ação de quebrar pode ser toque ou segurar.

### GU-10 · Gadget de reconhecimento — exemplo provisório
- **Categoria:** Gadgets
- **Origem:** [EXEMPLO PROVISÓRIO — confirmar com João] — gadget inventado aqui: "Sonda Muda", sensor acústico descartável. Não é item confirmado do jogo.
- **Desbloqueia quando:** TU de gadgets concluído
- **Palavras-chave:** sensor, ouvir, reconhecimento, gadget, informação

**Em uma frase:** Um sensor descartável que avisa, por sinal discreto, quando há movimento perto dele.

**Como usar:**
1. Equipe com `[BOTÃO_X]` / `[TECLA_X]` e posicione em parede ou piso de passagem provável.
2. O aviso chega como ícone direcional discreto para a equipe — sem revelar posição exata de ninguém.
3. Recolha ou abandone: sensores são limitados por rodada (valor provisório).

**Quando usar:** Para vigiar uma rota que ninguém pode olhar, enquanto a equipe foca no objetivo.
**Quando NÃO usar:** No meio do caminho óbvio, onde será visto e destruído antes de avisar qualquer coisa.

**Erros comuns:**
- Tratar o aviso como certeza de posição → ele indica movimento na área, não onde exatamente; avance com cautela.

**Dica avançada:** Sensor bem colocado vale mais pelo caminho que ele libera a equipe de vigiar do que pelo aviso em si.

**Relacionado:** [GU-09](#gu-09--gadgets-equipar-usar-e-economizar) · [GU-12](#gu-12--contramedidas-lidar-com-gadgets-adversários) · [GU-17](#gu-17--operador-de-reconhecimento--exemplo-provisório)

**Acessibilidade:** O aviso é visual e opcionalmente vibratório; nunca depende de ouvir um bipe.

### GU-17 · Operador de reconhecimento — exemplo provisório
- **Categoria:** Operadores por função
- **Origem:** [EXEMPLO PROVISÓRIO — confirmar com João] — operadora inventada aqui: codinome "Farol", função reconhecimento. Não é personagem confirmado do jogo.
- **Desbloqueia quando:** primeira vez na tela de seleção
- **Palavras-chave:** operador, reconhecimento, função, papel, escolha

**Em uma frase:** Função de reconhecimento: coleta informação para a equipe e evita confronto direto.

**Como usar:**
1. Na seleção, confira função, gadget principal (GU-10) e limites antes de confirmar.
2. Em partida, priorize marcar posições e rotas (GU-23) em vez de buscar confronto.
3. Comunique o que viu com chamadas curtas (GU-21, GU-24).

**Quando usar:** Quando a equipe já tem abertura e defesa cobertas e falta informação.
**Quando NÃO usar:** Como única função ofensiva da equipe — reconhecimento sem quem aproveite a informação desperdiça o papel.

**Erros comuns:**
- Jogar de reconhecimento como se fosse assalto → sua força é a equipe saber; sua fraqueza é o confronto direto.

**Dica avançada:** Informação envelhece rápido: marque e avise na hora, ou a marca vira armadilha para o aliado.

**Relacionado:** [GU-16](#gu-16--operadores-por-função-escolher-pelo-papel) · [GU-19](#gu-19--sinergia-de-equipe-combinar-funções) · [GU-23](#gu-23--marcar-ping-e-mensagens-rápidas)

**Acessibilidade:** A tela de seleção descreve função e limites em texto, sem depender de ícone ou cor.

### GU-20 · Ler o mapa: planta, rotas e objetivo
- **Categoria:** Leitura de mapa e objetivos
- **Origem:** núcleo definido
- **Desbloqueia quando:** primeiro mapa
- **Palavras-chave:** mapa, planta, rota, objetivo, andar, posição

**Em uma frase:** A planta mostra objetivo, andares e rotas; quem lê o mapa chega pelo ângulo que ninguém vigia.

**Como usar:**
1. Abra a planta com `[BOTÃO_X]` / `[TECLA_X]` (em partida online, o jogo continua — §2.1).
2. Localize o objetivo, seu andar e pelo menos duas rotas até ele.
3. Combine a rota com a equipe por marcação (GU-23) antes de avançar.

**Quando usar:** Na preparação, entre rodadas e no estudo livre pelo menu principal.
**Quando NÃO usar:** Não estude a planta no meio de um corredor exposto em partida ao vivo; ache cobertura primeiro.

**Erros comuns:**
- Seguir sempre a rota mais curta → é a mais vigiada; a rota longa e silenciosa costuma chegar viva.

**Dica avançada:** Mapas têm verticalidade: piso e teto destrutíveis (GU-13) mudam o ângulo do objetivo sem entrar pela porta.

**Relacionado:** [GU-21](#gu-21--chamadas-de-posição-e-nomes-de-lugares) · [GU-22](#gu-22--objetivo-da-rodada-vencer-perder-empatar)

**Acessibilidade:** A planta tem zoom, alto contraste e rótulos de texto; andares são indicados por nome, não só por cor.

**Nota de respeito (mapa de favela):** o mapa inspirado em favela é um lugar de moradia representado com dignidade: arquitetura, comércio local, vida cotidiana e nomes de lugares respeitosos. Verbete de mapa descreve rotas e estruturas — nunca associa moradores, cultura ou o território a criminalidade, e nunca usa estereótipo como "cor local". [CONFIRMAR COM JOÃO] P-04 inclui a revisão de nomes e elementos desse mapa.

### GU-23 · Marcar (ping) e mensagens rápidas
- **Categoria:** Comunicação em equipe
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de comunicação concluído
- **Palavras-chave:** ping, marcar, aviso, comunicação, mensagem rápida, equipe

**Em uma frase:** Marcar um ponto ou perigo avisa a equipe inteira na hora, sem precisar falar.

**Como usar:**
1. Mire no ponto e pressione `[BOTÃO_X]` / `[TECLA_X]` para marcar posição.
2. Segure `[BOTÃO_X]` / `[TECLA_X]` para abrir mensagens rápidas (perigo, avançar, recuar, preciso de ajuda).
3. A marca aparece para a equipe com distância e direção.

**Quando usar:** Sempre que vir algo relevante — rota, gadget adversário, perigo — mesmo sem microfone.
**Quando NÃO usar:** Não marque repetidamente o mesmo ponto: excesso de marcas vira ruído e a equipe para de olhar.

**Erros comuns:**
- Marcar onde o oponente estava há muito tempo sem avisar que é antigo → marca velha engana; remarque ou apague.

**Dica avançada:** Marcação + chamada curta de lugar (GU-21) é a comunicação mais rápida do jogo: "marcado, escada dos fundos".

**Relacionado:** [GU-24](#gu-24--voz-em-equipe-falar-pouco-e-claro) · [GU-21](#gu-21--chamadas-de-posição-e-nomes-de-lugares)

**Acessibilidade:** Marcação é o canal principal para quem não usa voz — completa, não inferior. Marcas têm forma e texto além de cor.

### GU-25 · Áudio 3D: de onde vem o som
- **Categoria:** Áudio 3D
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de áudio concluído
- **Palavras-chave:** som, ouvir, passos, direção, áudio espacial, fone

**Em uma frase:** O som tem direção e distância: passos, tiros e gadgets denunciam posição antes de aparecer.

**Como usar:**
1. Use fones, se puder: esquerda/direita e frente/trás ficam muito mais claros.
2. Volume e abafamento indicam distância e paredes no meio — som abafado costuma estar em outro cômodo ou andar.
3. Pare de se mover por um instante para ouvir: seu próprio ruído mascara o dos outros (GU-03).

**Quando usar:** Ao se aproximar do objetivo, defender um vão e decidir se uma rota está ocupada.
**Quando NÃO usar:** Não confie só no ouvido em área com muitos sons simultâneos; combine com marcações da equipe (GU-23).

**Erros comuns:**
- Confundir andar: som acima/abaixo soa parecido com som ao lado → confira escadas e vãos no mapa (GU-20).

**Dica avançada:** Cada superfície tem um som de passo próprio; com prática, dá para saber por onde alguém vem só pelo piso.

**Relacionado:** [GU-26](#gu-26--indicadores-visuais-de-som-acessibilidade) · [GU-03](#gu-03--mover-se-andar-correr-e-fazer-ou-não-ruído)

**Acessibilidade:** Quem não ouve ou joga sem som usa os indicadores visuais equivalentes (GU-26) — mesma informação, outro canal.

### GU-26 · Indicadores visuais de som (acessibilidade)
- **Categoria:** Áudio 3D
- **Origem:** núcleo definido
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** indicador visual, surdez, sem som, legenda de som, direção

**Em uma frase:** Sons importantes viram sinais visuais de direção e tipo, para jogar sem depender do ouvido.

**Como usar:**
1. Ative em Configurações → Acessibilidade → Indicadores visuais de som.
2. O sinal mostra direção aproximada e tipo (passos, tiro, gadget, explosão) com ícone e texto.
3. Ajuste tamanho, opacidade e quais sons geram sinal.

**Quando usar:** Sempre que jogar sem som, com audição reduzida, ou em ambiente barulhento.
**Quando NÃO usar:** Não há desvantagem em usar: o indicador entrega a mesma informação do áudio, sem precisão extra de posição.

**Erros comuns:**
- Ativar todos os sons e poluir a tela → comece por passos e tiros; adicione o resto se fizer falta.

**Dica avançada:** Combine indicador visual com vibração direcional, se o aparelho suportar, para separar frente de trás sem olhar.

**Relacionado:** [GU-25](#gu-25--áudio-3d-de-onde-vem-o-som) · [GU-32](#gu-32--acessibilidade-texto-contraste-e-assistência)

**Acessibilidade:** Este é o verbete central de equivalência sonora; nenhum som essencial do jogo pode existir sem equivalente visual.

### GU-28 · Fogo amigo e etiqueta em equipe
- **Categoria:** Multiplayer e etiqueta
- **Origem:** núcleo definido
- **Desbloqueia quando:** primeira partida online
- **Palavras-chave:** fogo amigo, equipe, etiqueta, respeito, fair play, aliado

**Em uma frase:** Tiro em aliado conta: confira o alvo, comunique e trate a equipe como equipe.

**Como usar:**
1. Antes de atirar através de divisória ou vão (GU-07, GU-14), confira marcas e posições aliadas.
2. Errou? Avise na hora por mensagem rápida (GU-23) e siga jogando — acidente comunicado não vira conflito.
3. Use voz e texto com respeito; discordância de estratégia se resolve com marcação e chamada curta.

**Quando usar:** Em toda partida em equipe, do primeiro ao último minuto.
**Quando NÃO usar:** Nunca use gadget, destruição ou bloqueio de passagem para prejudicar a própria equipe — é infração, não brincadeira.

**Erros comuns:**
- Atirar no susto em vulto sem identificação → um instante de confirmação evita a rodada perdida para os dois.

**Dica avançada:** Equipes que comunicam pouco e claro (GU-24) cometem menos fogo amigo que equipes silenciosas ou ruidosas.

**Relacionado:** [GU-29](#gu-29--denunciar-silenciar-e-sair-com-segurança) · [GU-23](#gu-23--marcar-ping-e-mensagens-rápidas)

**Acessibilidade:** Aliados são identificados por contorno, ícone e nome — nunca só por cor de uniforme.

### GU-22 · Objetivo da rodada: vencer, perder, empatar
- **Categoria:** Leitura de mapa e objetivos
- **Origem:** núcleo definido (modos finais pendentes, P-06)
- **Desbloqueia quando:** primeira rodada
- **Palavras-chave:** objetivo, rodada, vencer, tempo, empate, missão

**Em uma frase:** Cada rodada tem um objetivo e um relógio; cumprir o objetivo vale tanto quanto vencer o confronto.

**Como usar:**
1. Leia o objetivo e o tempo no topo da tela ao começar a rodada.
2. Avance com plano de rota (GU-20) e comunicação (GU-23), não só com pressa.
3. Se o tempo apertar, o objetivo manda: posição e relógio decidem, não o placar pessoal.

**Quando usar:** Para decidir entre avançar, esperar ou recuar em cada fase da rodada.
**Quando NÃO usar:** Não persiga confronto longe do objetivo quando o relógio está contra a sua equipe.

**Erros comuns:**
- Jogar pela estatística pessoal e perder a rodada → o jogo recompensa objetivo e equipe (GU-31), não só eliminações.

**Dica avançada:** Rodada perdida com informação (rotas, gadgets vistos) prepara a rodada seguinte; use o intervalo para consultar o guia do mapa.

**Relacionado:** [GU-20](#gu-20--ler-o-mapa-planta-rotas-e-objetivo) · [GU-27](#gu-27--multiplayer-rodadas-equipes-e-reentrada)

**Acessibilidade:** Objetivo e tempo são texto legível e narrável; avisos de tempo têm sinal visual além do sonoro.

### GU-09 · Gadgets: equipar, usar e economizar
- **Categoria:** Gadgets
- **Origem:** núcleo definido
- **Desbloqueia quando:** primeiro gadget
- **Palavras-chave:** gadget, equipar, usar, inventário rápido, economizar

**Em uma frase:** Gadget é ferramenta de rodada: poucos usos, momento certo — guardar para sempre é desperdiçar.

**Como usar:**
1. Equipe o gadget com `[BOTÃO_X]` / `[TECLA_X]`; o ícone mostra usos restantes.
2. Use no ponto planejado (rota, vão, objetivo), não no primeiro susto.
3. Avise a equipe por marcação (GU-23) quando o gadget criar informação ou abertura.

**Quando usar:** Para abrir rota (GU-11), vigiar passagem (GU-10) ou negar área ao oponente.
**Quando NÃO usar:** Não gaste todos os usos no início da rodada sem informação — gadget sem alvo é só barulho.

**Erros comuns:**
- Terminar a rodada com todos os gadgets guardados "para depois" → depois é a próxima rodada, com usos renovados.

**Dica avançada:** Um gadget usado para forçar o oponente a se mover pode valer mais que um usado para atingi-lo.

**Relacionado:** [GU-10](#gu-10--gadget-de-reconhecimento--exemplo-provisório) · [GU-12](#gu-12--contramedidas-lidar-com-gadgets-adversários)

**Acessibilidade:** Troca de gadget por toque ou segurar; usos restantes em número e ícone, não só cor.

### GU-32 · Acessibilidade: texto, contraste e assistência
- **Categoria:** Acessibilidade e configurações
- **Origem:** núcleo definido
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** acessibilidade, fonte, contraste, assistência, legenda, ajuda

**Em uma frase:** Texto, contraste, assistência de mira e indicadores podem ser ajustados a qualquer momento, sem punição.

**Como usar:**
1. Abra Configurações → Acessibilidade (menu principal ou pausa).
2. Ajuste tamanho de texto, contraste, legendas e indicadores visuais de som (GU-26).
3. Calibre assistência de mira e sensibilidades separadas (GU-02) no treinamento.

**Quando usar:** Sempre que algo estiver difícil de ler, ouvir, alcançar ou reagir a tempo — no Android e no PC.
**Quando NÃO usar:** Não há "não usar": assistência não reduz recompensas nem marca o perfil.

**Erros comuns:**
- Achar que assistência é "modo fácil" com recompensa menor → não é; é o jogo cabendo em você.

**Dica avançada:** Cada ajuste tem prévia imediata; mude um de cada vez e teste no treinamento (TR-xx) antes do online.

**Relacionado:** [GU-26](#gu-26--indicadores-visuais-de-som-acessibilidade) · [GU-02](#gu-02--sensibilidade-mira-e-remapeamento) · [GU-33](#gu-33--desempenho-no-android-e-no-pc)

**Acessibilidade:** Página-mestra: todos os verbetes apontam para cá ao citar um ajuste.

### GU-01 · Controles básicos: PC e toque
- **Categoria:** Controles
- **Origem:** núcleo definido
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** controles, botões, teclado, mouse, toque, joystick, como jogar

**Em uma frase:** Mover, olhar, mirar e agir têm entradas próprias no PC e no toque, todas remapeáveis.

**Como usar:**
1. Mova-se com `[ANALÓGICO_X]` no toque ou `[TECLA_X]` no PC; olhe arrastando a tela ou com o mouse.
2. Mire e atire com `[BOTÃO_X]` / `[TECLA_X]`; recarregue e troque de arma com `[BOTÃO_X]` / `[TECLA_X]`.
3. Postura, gadget, marcação e interação têm entradas próprias, mostradas na tela de controles.

**Quando usar:** Para conferir uma entrada esquecida ou montar seu esquema antes da partida.
**Quando NÃO usar:** Não mude tudo de uma vez no meio da partida: ajuste no treinamento (GU-36) e teste.

**Erros comuns:**
- Procurar botão fixo no texto do guia → as entradas leem seu remapeamento atual; o que vale é o que a tela mostra.

**Relacionado:** [GU-02](#gu-02--sensibilidade-mira-e-remapeamento) · [GU-35](#gu-35--controles-não-respondem--toque-falhando)

**Acessibilidade:** Botões do toque podem ser movidos e ampliados; no PC, toda ação pode trocar de tecla.

### GU-02 · Sensibilidade, mira e remapeamento
- **Categoria:** Controles
- **Origem:** núcleo definido
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** sensibilidade, mira lenta, mira rápida, remapear, botões grandes, mover botões

**Em uma frase:** Sensibilidade e posição dos botões se ajustam ao seu aparelho e à sua mão, sem punição.

**Como usar:**
1. Em Configurações → Controles, ajuste a sensibilidade de olhar e a de mirar separadamente.
2. No toque, use mover botões para arrastar cada botão e botões grandes para ampliar a área de toque.
3. Teste no treinamento: vire 180 graus e pare a mira num alvo; passou do alvo, baixe; não chegou, suba.

**Quando usar:** Ao trocar de aparelho, sentir a mira pesada ou leve demais, ou alcançar mal um botão.
**Quando NÃO usar:** Não copie o número de outro jogador: tela, aparelho e mão mudam o ajuste certo.

**Erros comuns:**
- Sensibilidade alta demais para "ser rápido" → você gira rápido e acerta nada; precisão primeiro.

**Dica avançada:** Mira mais lenta que o olhar ajuda a acompanhar alvo em movimento sem perder o giro rápido.

**Relacionado:** [GU-01](#gu-01--controles-básicos-pc-e-toque) · [GU-06](#gu-06--mirar-e-controlar-o-recuo) · [GU-32](#gu-32--acessibilidade-texto-contraste-e-assistência)

**Acessibilidade:** Ajustes salvam automaticamente e valem para treino e partida, sem reduzir recompensas.

### GU-05 · Escalar, pular e atravessar vãos
- **Categoria:** Movimentação
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de travessia concluído
- **Palavras-chave:** pular, escalar, subir, janela, vão, atravessar, obstáculo

**Em uma frase:** Obstáculos baixos se atravessam com um toque no prompt; pular é para vão curto, não para fugir de tiro.

**Como usar:**
1. Aproxime-se do obstáculo e use `[BOTÃO_X]` / `[TECLA_X]` quando o prompt de travessia aparecer.
2. Pule com `[BOTÃO_X]` / `[TECLA_X]` para vencer desnível curto ou sair de uma abertura baixa.
3. Ao pousar, já saiba para onde vai: pouso parado em área aberta é exposição.

**Quando usar:** Para entrar por janela, subir em cobertura baixa ou encurtar rota conhecida.
**Quando NÃO usar:** Não pule em combate para "desviar": no ar você não muda de direção e a mira piora.

**Erros comuns:**
- Atravessar vão sem olhar o outro lado → pause, ouça (GU-25) e espie a esquina (GU-04) antes.

**Dica avançada:** Travessia faz ruído e prende você por um instante; em rota vigiada, a porta silenciosa pode ser melhor.

**Relacionado:** [GU-03](#gu-03--mover-se-andar-correr-e-fazer-ou-não-ruído) · [GU-04](#gu-04--agachar-inclinar-e-espiar-esquinas)

**Acessibilidade:** Travessia pode ser toque ou segurar; o prompt é texto e ícone, não só cor.

### GU-08 · Recarregar, trocar de arma e munição
- **Categoria:** Armas e balística
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de armas concluído
- **Palavras-chave:** recarregar, munição, trocar de arma, pente, reserva, sem bala

**Em uma frase:** Recarregar leva tempo e faz barulho: faça atrás de cobertura, ou troque de arma se não der tempo.

**Como usar:**
1. Recarregue com `[BOTÃO_X]` / `[TECLA_X]` atrás de cobertura, antes de entrar num cômodo novo.
2. Troque de arma com `[BOTÃO_X]` / `[TECLA_X]` quando a recarga não couber no momento.
3. Confira munição no pente e reserva no canto da tela antes de avançar.

**Quando usar:** Depois de cada troca de tiros, ao ouvir o clique de pente vazio, antes de uma entrada.
**Quando NÃO usar:** Não recarregue no meio do vão ou da porta: é o momento mais vulnerável da rodada.

**Erros comuns:**
- Entrar no cômodo com pouca munição e recarregar na frente do oponente → recarga é parte da preparação da entrada.

**Dica avançada:** Ouvir a recarga do outro lado é informação: avance ou mude de ângulo enquanto ela dura.

**Relacionado:** [GU-06](#gu-06--mirar-e-controlar-o-recuo) · [GU-21](#gu-21--chamadas-de-posição-e-nomes-de-lugares)

**Acessibilidade:** Munição é número grande e legível; aviso de pente vazio tem sinal visual além do som.

### GU-11 · Gadget de abertura — exemplo provisório
- **Categoria:** Gadgets
- **Origem:** [EXEMPLO PROVISÓRIO — confirmar com João] — gadget inventado aqui: carga de abertura controlada, para parede modular. Não é item confirmado do jogo.
- **Desbloqueia quando:** primeiro uso em treino ou partida
- **Palavras-chave:** abrir parede, carga, brecha, destruição, gadget de abertura

**Em uma frase:** Uma carga controlada abre passagem em parede modular — barulhenta, permanente e nos dois sentidos.

**Como usar:**
1. Confirme que a superfície é modular (GU-13) e avise a equipe por marcação (GU-23).
2. Posicione com `[BOTÃO_X]` / `[TECLA_X]`, afaste-se e acione de cobertura.
3. Entre já mirando no ângulo combinado, com um aliado cobrindo o vão novo.

**Quando usar:** Para criar rota que ninguém vigia ou surpreender uma defesa montada na porta.
**Quando NÃO usar:** Não abra brecha sem plano de entrada: o barulho avisa todo mundo e o vão vira porta do oponente.

**Erros comuns:**
- Ficar na frente da própria abertura esperando a poeira baixar → quem defende já está mirando nela.

**Dica avançada:** Às vezes a brecha serve para olhar, não para passar: abertura pequena é informação sem exposição.

**Relacionado:** [GU-13](#gu-13--destruição-modular-o-que-quebra-e-o-que-não-quebra) · [GU-14](#gu-14--abrir-rotas-e-linhas-de-visão-novas) · [GU-18](#gu-18--operador-de-abertura--exemplo-provisório)

**Acessibilidade:** Aviso de acionamento é visual e vibratório, nunca só sonoro.

### GU-12 · Contramedidas: lidar com gadgets adversários
- **Categoria:** Gadgets
- **Origem:** núcleo definido
- **Desbloqueia quando:** primeiro gadget adversário visto
- **Palavras-chave:** contramedida, destruir gadget, sensor inimigo, câmera, armadilha

**Em uma frase:** Gadget adversário se destrói, se evita ou se engana — o pior é passar por ele sem perceber.

**Como usar:**
1. Ao ver ou ouvir um gadget, marque para a equipe (GU-23) antes de agir.
2. Destrua de cobertura se a rota for obrigatória; desvie se houver caminho silencioso.
3. Depois de lidar com ele, assuma que sua presença foi notada e mude o plano.

**Quando usar:** Sensor em rota de avanço, câmera vigiando vão, armadilha em porta.
**Quando NÃO usar:** Não destrua gadget fazendo barulho desnecessário se passar ao lado resolve em silêncio.

**Erros comuns:**
- Ignorar o sensor e seguir pela rota vigiada → a defesa já sabe que você vem e por onde.

**Dica avançada:** Gadget destruído também comunica: o dono sabe onde e quando. Use isso para fingir uma rota e ir por outra.

**Relacionado:** [GU-09](#gu-09--gadgets-equipar-usar-e-economizar) · [GU-10](#gu-10--gadget-de-reconhecimento--exemplo-provisório)

**Acessibilidade:** Gadgets adversários têm sinal visual e sonoro próprio; nenhum depende só de cor.

### GU-14 · Abrir rotas e linhas de visão novas
- **Categoria:** Destruição ambiental
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de destruição concluído
- **Palavras-chave:** rota nova, linha de visão, buraco, ângulo, flanco, abertura

**Em uma frase:** Cada abertura nova muda o mapa da rodada: cria caminho e ângulo para os dois lados.

**Como usar:**
1. Escolha a abertura pelo que ela revela ou alcança, não pelo barulho que faz.
2. Avise a equipe e combine quem olha o vão novo e quem atravessa.
3. Depois de aberta, trate o vão como porta: alguém precisa vigiá-lo ou ele será usado contra você.

**Quando usar:** Para flanquear defesa fixa, olhar o objetivo por ângulo novo ou sair de área cercada.
**Quando NÃO usar:** Não abra todas as paredes: mapa furado sem vigilância vira campo aberto para o oponente.

**Erros comuns:**
- Abrir a rota e esquecer dela → rota esquecida é o caminho que o oponente usa nas suas costas.

**Dica avançada:** Linha de visão pequena e alta costuma valer mais que porta inteira: você vê sem ser o alvo óbvio.

**Relacionado:** [GU-13](#gu-13--destruição-modular-o-que-quebra-e-o-que-não-quebra) · [GU-15](#gu-15--defender-vãos-reforçar-e-bloquear-passagem) · [GU-20](#gu-20--ler-o-mapa-planta-rotas-e-objetivo)

**Acessibilidade:** Aberturas novas aparecem na planta para a equipe, com ícone e texto.

### GU-15 · Defender vãos: reforçar e bloquear passagem
- **Categoria:** Destruição ambiental
- **Origem:** núcleo definido
- **Desbloqueia quando:** TU de defesa de vão concluído
- **Palavras-chave:** reforçar, barricada, bloquear porta, defender vão, fechar passagem

**Em uma frase:** Reforçar um vão atrasa o avanço e força o oponente a fazer barulho para passar.

**Como usar:**
1. Escolha o vão que a equipe não consegue vigiar o tempo todo.
2. Reforce ou bloqueie com `[BOTÃO_X]` / `[TECLA_X]` e avise a equipe do que foi fechado.
3. Escute: quem tentar abrir vai anunciar a própria posição (GU-25).

**Quando usar:** Na defesa do objetivo, para canalizar o avanço para rotas vigiadas.
**Quando NÃO usar:** Não feche a própria rota de fuga ou de reforço da equipe sem combinar antes.

**Erros comuns:**
- Reforçar tudo e ficar sem saída → defesa sem mobilidade perde quando o plano muda.

**Dica avançada:** Vão reforçado não é parede eterna: é tempo comprado. Use o tempo para reposicionar, não para relaxar.

**Relacionado:** [GU-14](#gu-14--abrir-rotas-e-linhas-de-visão-novas) · [GU-13](#gu-13--destruição-modular-o-que-quebra-e-o-que-não-quebra)

**Acessibilidade:** Estado do vão (aberto, reforçado, quebrado) é legível por forma, ícone e som.

### GU-16 · Operadores por função: escolher pelo papel
- **Categoria:** Operadores por função
- **Origem:** núcleo definido
- **Desbloqueia quando:** tela de seleção
- **Palavras-chave:** operador, função, papel, escolher, equipe, composição

**Em uma frase:** Todos os operadores estão liberados desde o início: escolha pela função que falta na equipe, não por desbloqueio.

**Como usar:**
1. Veja as funções já escolhidas pela equipe na tela de seleção.
2. Leia função, habilidade, gadget e limites do operador antes de confirmar.
3. Se duas pessoas querem a mesma função, uma troca: equipe completa vale mais que preferência.

**Quando usar:** Em toda seleção, principalmente com equipe que você não conhece.
**Quando NÃO usar:** Não escolha só pelo visual: skin não muda função, e função repetida deixa buraco na equipe.

**Erros comuns:**
- Achar que operador "novo" é mais forte → funções são laterais: mudam o jeito de jogar, não o poder.

**Dica avançada:** Aprenda uma função de cada tipo; quem cobre o buraco da equipe ganha mais rodada que especialista isolado.

**Relacionado:** [GU-19](#gu-19--sinergia-de-equipe-combinar-funções) · [GU-17](#gu-17--operador-de-reconhecimento--exemplo-provisório) · [GU-18](#gu-18--operador-de-abertura--exemplo-provisório)

**Acessibilidade:** Função e limites em texto claro na seleção, sem depender de ícone ou cor.

### GU-18 · Operador de abertura — exemplo provisório
- **Categoria:** Operadores por função
- **Origem:** [EXEMPLO PROVISÓRIO — confirmar com João] — operador inventado aqui: codinome "Brecha" como função de abertura. Não é personagem confirmado do jogo.
- **Desbloqueia quando:** primeira vez na tela de seleção
- **Palavras-chave:** operador, abertura, brecha, função, entrada, parede

**Em uma frase:** Função de abertura: cria a passagem e entra com cobertura — não entra sozinho.

**Como usar:**
1. Combine com a equipe qual parede ou porta será aberta e quem cobre o vão (GU-14).
2. Abra com o gadget da função (GU-11) e entre já mirando no ângulo combinado.
3. Depois da entrada, comunique o estado do cômodo (GU-21) antes de avançar.

**Quando usar:** Contra defesa montada nas portas óbvias, com equipe pronta para aproveitar a abertura.
**Quando NÃO usar:** Sozinho e sem cobertura: quem abre é o alvo mais previsível da rodada.

**Erros comuns:**
- Abrir a brecha e parar nela → vão é lugar de passagem, não de permanência.

**Dica avançada:** Às vezes abrir e não entrar vale mais: a defesa gasta atenção num vão que ninguém usa.

**Relacionado:** [GU-16](#gu-16--operadores-por-função-escolher-pelo-papel) · [GU-11](#gu-11--gadget-de-abertura--exemplo-provisório) · [GU-19](#gu-19--sinergia-de-equipe-combinar-funções)

**Acessibilidade:** Habilidade e limites descritos em texto na seleção; acionamento com aviso visual.

### GU-19 · Sinergia de equipe: combinar funções
- **Categoria:** Operadores por função
- **Origem:** núcleo definido
- **Desbloqueia quando:** primeira partida em equipe
- **Palavras-chave:** sinergia, equipe, combinar, funções, cobertura, plano

**Em uma frase:** Funções se completam: quem informa, quem abre, quem cobre e quem sustenta ganham juntos.

**Como usar:**
1. Antes da rodada, confirme quem faz cada papel: informação, abertura, cobertura, suporte.
2. Combine a ordem: informação primeiro, abertura depois, entrada com cobertura.
3. Se um papel cair, outro assume a função essencial e o plano encolhe — não insiste no plano inteiro.

**Quando usar:** Na seleção e na preparação de cada rodada.
**Quando NÃO usar:** Não monte equipe de uma função só achando que força resolve: sem informação, força entra cega.

**Erros comuns:**
- Cada um jogando seu plano → cinco planos medianos perdem para um plano simples executado junto.

**Dica avançada:** O plano mais curto que todos entenderam vale mais que o plano perfeito que só um conhece.

**Relacionado:** [GU-16](#gu-16--operadores-por-função-escolher-pelo-papel) · [GU-24](#gu-24--voz-em-equipe-falar-pouco-e-claro)

**Acessibilidade:** Papéis da equipe aparecem em texto na preparação; ninguém precisa decorar ícones.

### GU-21 · Chamadas de posição e nomes de lugares
- **Categoria:** Leitura de mapa e objetivos
- **Origem:** núcleo definido
- **Desbloqueia quando:** primeiro mapa
- **Palavras-chave:** chamada, posição, nome de lugar, cômodo limpo, corredor, escada, comunicação CQB

**Em uma frase:** Chamada boa é lugar + estado: "corredor, um marcado", "cômodo limpo", "porta fechada à direita".

**Como usar:**
1. Use o nome do lugar da planta (GU-20), não "aqui" ou "ali": quem ouve não vê sua tela.
2. Diga o estado do cômodo ao entrar e ao sair: limpo, um contato, não verificado.
3. Combine com marcação (GU-23): marca mostra onde, chamada diz o que.

**Quando usar:** Ao entrar em cômodo, ver contato, ouvir movimento ou mudar de rota.
**Quando NÃO usar:** Não narre tudo o que faz: chamada demais vira ruído e a importante se perde.

**Erros comuns:**
- "Ele tá aqui!" sem lugar → a equipe não sabe onde olhar; nome do lugar primeiro, sempre.

**Dica avançada:** Antes da entrada, uma frase basta: "entrando, cubro a esquerda" — o aliado sabe o que sobra para ele.

**Relacionado:** [GU-24](#gu-24--voz-em-equipe-falar-pouco-e-claro) · [GU-23](#gu-23--marcar-ping-e-mensagens-rápidas) · [GU-20](#gu-20--ler-o-mapa-planta-rotas-e-objetivo)

**Acessibilidade:** Mensagens rápidas incluem estado do cômodo para quem não usa voz; chamadas de voz têm legenda opcional.

### GU-24 · Voz em equipe: falar pouco e claro
- **Categoria:** Comunicação em equipe
- **Origem:** núcleo definido
- **Desbloqueia quando:** primeira partida com voz
- **Palavras-chave:** voz, microfone, falar, comunicação, chamada curta, equipe

**Em uma frase:** Voz boa é curta: lugar, o que viu, o que vai fazer — e silêncio enquanto o outro entra.

**Como usar:**
1. Fale em frases de até três segundos: "escada, um subindo".
2. Avise antes de agir quando a ação afeta a equipe: "abrindo a parede agora".
3. Durante a entrada de um aliado, só fale se for perigo imediato.

**Quando usar:** Contato, mudança de plano, pedido de cobertura, estado do cômodo (GU-21).
**Quando NÃO usar:** Não discuta estratégia no meio da troca de tiros nem culpe aliado por voz: corrija na preparação.

**Erros comuns:**
- Falar por cima de quem está ouvindo passos → sua voz apaga o som que ele precisava ouvir (GU-25).

**Dica avançada:** Quem morreu e assiste pode ajudar com chamadas calmas do que a tela mostra — sem gritar.

**Relacionado:** [GU-21](#gu-21--chamadas-de-posição-e-nomes-de-lugares) · [GU-23](#gu-23--marcar-ping-e-mensagens-rápidas) · [GU-29](#gu-29--denunciar-silenciar-e-sair-com-segurança)

**Acessibilidade:** Voz nunca é obrigatória: marcação e mensagens rápidas (GU-23) cobrem o essencial, e legenda de voz é opcional.

### GU-27 · Multiplayer: rodadas, equipes e reentrada
- **Categoria:** Multiplayer e etiqueta
- **Origem:** núcleo definido (modos finais pendentes)
- **Desbloqueia quando:** primeira partida online
- **Palavras-chave:** multiplayer, rodada, equipe, reentrar, partida online, fila

**Em uma frase:** A partida é feita de rodadas com preparação e objetivo; cair e voltar não apaga seu progresso.

**Como usar:**
1. Na preparação, escolha operador e plano com a equipe (GU-16, GU-19).
2. Jogue a rodada pelo objetivo e pelo relógio (GU-22).
3. Se a conexão cair, reentre pela tela inicial: a vaga fica guardada por um tempo (GU-34).

**Quando usar:** Para entender o fluxo antes da primeira partida online e ao voltar de uma queda.
**Quando NÃO usar:** Não abandone no meio sem necessidade: a equipe fica desfalcada e há consequência de conduta (GU-29).

**Erros comuns:**
- Sair na primeira rodada perdida → partidas viram; informação da rodada perdida prepara a próxima.

**Dica avançada:** Entre rodadas é o melhor momento de consultar o guia do mapa sem custo (GU-20).

**Relacionado:** [GU-22](#gu-22--objetivo-da-rodada-vencer-perder-empatar) · [GU-34](#gu-34--conexão-caiu-no-meio-da-partida) · [GU-36](#gu-36--treinar-contra-ia-antes-do-online)

**Acessibilidade:** Estado da partida, objetivo e tempo em texto legível; avisos com sinal visual.

### GU-29 · Denunciar, silenciar e sair com segurança
- **Categoria:** Multiplayer e etiqueta
- **Origem:** núcleo definido
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** denunciar, silenciar, bloquear, toxicidade, sair, segurança, reportar

**Em uma frase:** Silenciar, bloquear e denunciar estão a poucos toques, funcionam na hora e não punem quem usa.

**Como usar:**
1. Abra a lista de jogadores com `[BOTÃO_X]` / `[TECLA_X]` e escolha a pessoa.
2. Silencie voz e texto na hora; bloqueie para não cair com ela de novo.
3. Denuncie com o motivo mais próximo; a denúncia leva o registro da partida para análise.

**Quando usar:** Ofensa, assédio, sabotagem da própria equipe, trapaça suspeita.
**Quando NÃO usar:** Não use denúncia como vingança por derrota ou discordância de estratégia.

**Erros comuns:**
- Aguentar ofensa a partida inteira para "não perder" → silenciar leva segundos e você continua jogando.

**Dica avançada:** Configure voz de desconhecidos desligada por padrão se preferir: marcação e mensagens rápidas bastam (GU-23).

**Relacionado:** [GU-28](#gu-28--fogo-amigo-e-etiqueta-em-equipe) · [GU-24](#gu-24--voz-em-equipe-falar-pouco-e-claro)

**Acessibilidade:** Silenciar e denunciar são alcançáveis sem voz e sem digitar; confirmação em texto claro.

### GU-30 · Desbloqueios: o que abre e quando
- **Categoria:** Progressão
- **Origem:** núcleo definido (regra do Mateus, 2027-01-01)
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** desbloqueio, skin, arma liberada, acessório, progressão, nível

**Em uma frase:** Armas, acessórios, operadores e gadgets já vêm liberados; progressão desbloqueia só skins.

**Como usar:**
1. Monte seu equipamento completo desde a primeira partida: nada funcional espera nível.
2. Ganhe skins por três vias: tempo de jogo (nível), conquistas e rank (GU-31).
3. Veja requisito exato e progresso de cada skin na tela de skins, antes de correr atrás.

**Quando usar:** Para planejar qual skin quer e por qual via ela vem.
**Quando NÃO usar:** Não espere "abrir a arma boa": ela já está aberta. O que muda com o tempo é o visual.

**Erros comuns:**
- Achar que skin rara joga melhor → skin é só visual, sem vantagem de dano ou de visibilidade.

**Dica avançada:** Skin de conquista costuma ser mais rápida que a de tempo se você focar no feito certo.

**Relacionado:** [GU-31](#gu-31--desafios-e-recompensas) · [GU-16](#gu-16--operadores-por-função-escolher-pelo-papel)

**Acessibilidade:** Requisitos e progresso em texto; nenhuma skin depende só de cor para ser distinguida na tela.

### GU-31 · Desafios e recompensas
- **Categoria:** Progressão
- **Origem:** núcleo definido (regra do Mateus, 2027-01-01)
- **Desbloqueia quando:** primeiro desafio
- **Palavras-chave:** desafio, conquista, recompensa, skin, rank, objetivo pessoal

**Em uma frase:** Desafios e conquistas pagam em skins e reconhecimento — nunca em poder dentro da partida.

**Como usar:**
1. Veja desafios ativos e conquistas na tela de progressão, com número exato e progresso.
2. Conquista tem via solo contra IA ou em treinamento, com o mesmo valor da via online.
3. Skin de rank vem da maior divisão alcançada e fica sua mesmo se o rank cair depois.

**Quando usar:** Para ter um objetivo pessoal além de vencer a rodada.
**Quando NÃO usar:** Não jogue contra a equipe para fechar desafio: desafio que pede isso não existe aqui.

**Erros comuns:**
- Correr atrás de desafio com prazo imaginário → nada expira; continue de onde parou quando voltar.

**Dica avançada:** Desafios acumulam entre sessões; jogar pouco e sempre avança igual a jogar muito de uma vez.

**Relacionado:** [GU-30](#gu-30--desbloqueios-o-que-abre-e-quando) · [GU-36](#gu-36--treinar-contra-ia-antes-do-online)

**Acessibilidade:** Progresso em número e texto; nenhum desafio exige voz ou leitura rápida sob pressão.

### GU-33 · Desempenho no Android e no PC
- **Categoria:** Acessibilidade e configurações
- **Origem:** núcleo definido (requisitos mínimos pendentes)
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** desempenho, fps, travando, gráfico, qualidade, bateria, aquecimento

**Em uma frase:** Se o jogo travar ou esquentar, baixe qualidade gráfica antes de qualquer outra coisa: fluidez ganha de beleza.

**Como usar:**
1. Em Configurações → Gráficos, reduza qualidade e resolução até o jogo ficar fluido.
2. Feche outros aplicativos e, no celular, jogue com bateria acima do nível de economia.
3. Teste a mudança no treinamento antes de entrar no online.

**Quando usar:** Travamentos, queda de quadros, aquecimento ou bateria acabando rápido.
**Quando NÃO usar:** Não suba tudo no máximo num aparelho modesto esperando "aguentar": quadro estável é mira estável.

**Erros comuns:**
- Confundir travamento de rede com de gráfico → rede atrasa o mundo; gráfico trava a imagem. O conserto é outro (GU-34).

**Dica avançada:** Qualidade menor com quadros estáveis deixa passos e silhuetas mais legíveis que qualidade alta travando.

**Relacionado:** [GU-34](#gu-34--conexão-caiu-no-meio-da-partida) · [GU-32](#gu-32--acessibilidade-texto-contraste-e-assistência)

**Acessibilidade:** Opções de desempenho ficam junto das de acessibilidade e nunca atrás de desbloqueio.

### GU-34 · Conexão caiu no meio da partida
- **Categoria:** Solução de problemas
- **Origem:** núcleo definido
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** conexão, caiu, desconectou, internet, reentrar, lag, ping alto

**Em uma frase:** Se cair, reentre pela tela inicial o quanto antes: vaga, progresso e skins ficam guardados.

**Como usar:**
1. Confira a conexão do aparelho e volte ao jogo; o botão de reentrada aparece na tela inicial.
2. Reentre na mesma partida enquanto a vaga estiver guardada.
3. Se não der para voltar, seu progresso de nível, conquistas e skins permanece salvo.

**Quando usar:** Queda de internet, aplicativo fechado, bateria que acabou.
**Quando NÃO usar:** Não force fechamento para fugir de partida perdida: abandono repetido tem consequência (GU-29).

**Erros comuns:**
- Achar que perdeu tudo ao cair → XP, conquistas e skins são salvos durante a partida, não só no fim.

**Dica avançada:** Atraso constante costuma ser rede distante ou Wi-Fi fraco; cabo ou ficar perto do roteador ajuda mais que gráfico (GU-33).

**Relacionado:** [GU-27](#gu-27--multiplayer-rodadas-equipes-e-reentrada) · [GU-33](#gu-33--desempenho-no-android-e-no-pc)

**Acessibilidade:** Avisos de conexão em texto claro, com o que fazer em seguida, sem código de erro solto.

### GU-35 · Controles não respondem / toque falhando
- **Categoria:** Solução de problemas
- **Origem:** núcleo definido
- **Desbloqueia quando:** desde o início
- **Palavras-chave:** botão não responde, toque falhando, controle travado, remapear, restaurar

**Em uma frase:** Botão que não responde costuma ser posição, tamanho ou remapeamento — quase tudo se resolve nas configurações.

**Como usar:**
1. Em Configurações → Controles, confira se a ação continua atribuída a um botão ou tecla.
2. No toque, amplie os botões e afaste-os das bordas com mover botões (GU-02).
3. Se nada resolver, restaure o esquema padrão e remapeie de novo, um botão por vez.

**Quando usar:** Ação que parou de funcionar depois de remapear, trocar de aparelho ou atualizar o jogo.
**Quando NÃO usar:** Não desinstale por causa de botão: seu esquema e progresso ficam salvos e o conserto é local.

**Erros comuns:**
- Dois botões sobrepostos no toque → o de cima rouba o toque do de baixo; separe-os.

**Dica avançada:** Teste cada botão no treinamento logo depois de remapear; descobrir falha no online custa a rodada.

**Relacionado:** [GU-01](#gu-01--controles-básicos-pc-e-toque) · [GU-02](#gu-02--sensibilidade-mira-e-remapeamento)

**Acessibilidade:** Restaurar padrão é sempre reversível e não apaga progresso, skins nem acessibilidade.

### GU-36 · Treinar contra IA antes do online
- **Categoria:** Multiplayer e etiqueta
- **Origem:** núcleo definido
- **Desbloqueia quando:** menu principal
- **Palavras-chave:** treinar, ia, solo, antes do online, prática, iniciante

**Em uma frase:** Treino e partidas contra IA ensinam mapa, entrada e comunicação sem pressão — e pagam o mesmo progresso.

**Como usar:**
1. Faça os treinamentos (TR-xx) da função que quer jogar.
2. Jogue contra IA subindo a dificuldade aos poucos, praticando entrada de cômodo e chamadas (GU-21).
3. Entre no online quando o básico estiver automático; voltar à IA depois continua livre e válido.

**Quando usar:** Começo de jogo, função nova, mapa novo, retorno depois de tempo sem jogar.
**Quando NÃO usar:** Não trate IA como vergonha nem como teto: ela ensina o gesto, gente de verdade ensina o imprevisto.

**Erros comuns:**
- Pular direto para o online sem saber recarregar, marcar ou ler o mapa → a rampa existe para isso não doer.

**Dica avançada:** Conquistas e skins de tempo avançam contra IA igual ao online (GU-31); só rank pede partida ranqueada.

**Relacionado:** [GU-27](#gu-27--multiplayer-rodadas-equipes-e-reentrada) · [GU-31](#gu-31--desafios-e-recompensas)

**Acessibilidade:** Dificuldade e assistência ajustáveis a qualquer momento, sem redução de progresso.


## 7. Nota de adaptação

O núcleo (§§1–4) já está adaptado ao FPS tático definido. Adaptações restantes são de **conteúdo**, não de estrutura:

- **Lista final de operadores/gadgets (P-02/P-03):** cada item confirmado gera verbete pelo modelo do §3; os exemplos provisórios GU-10, GU-11, GU-17, GU-18 são substituídos ou aposentados (ID aposentado nunca é reciclado).
- **Modos finais (P-06):** cada modo ganha verbete de objetivo próprio a partir de GU-22; modos solo/cooperativos contra IA usam pausa segura (§2.1), competitivos usam tempo real.
- **Mapas finais (P-04):** cada mapa ganha verbete de leitura (rotas, chamadas, superfícies destrutíveis) a partir de GU-20/GU-21, com revisão de respeito e sem estereótipo em qualquer mapa inspirado em lugar real.
- **Se algum sistema definido cair** (ex.: sem fogo amigo, sem destruição em certo modo), o verbete correspondente é ajustado por modo, nunca deixado mentindo: verbete desatualizado é bug (§8).

## 8. Regras editoriais (NÚCLEO DEFINITIVO)

- **Tamanho máximo:** "em uma frase" ≤ 20 palavras; verbete completo ≤ 180 palavras de corpo. Passou disso, divida em dois verbetes ligados ou mova o ensino para TU/TR.
- **Linguagem:** PT-BR claro, frases curtas, voz ativa, "você" sem intimidade forçada. Sem jargão de desenvolvimento no texto do jogador; termos que jogadores usam ("ping", "lean", "spray") entram nas palavras-chave de busca.
- **Consistência:** um nome por mecânica/operador/gadget/mapa, idêntico em tutorial, treinamento, guia, seleção e chamadas de posição. Termo novo entra no glossário do pacote antes de entrar num verbete.
- **Originalidade:** nenhum nome, descrição, valor ou identidade copiado de jogos existentes. Inspiração de gênero é estrutura (rodadas, funções, gadgets); conteúdo é sempre próprio.
- **Números:** só os estáveis e úteis; valor que muda com balanceamento, modo ou assistência deve dizer isso. Número provisório é rotulado provisório.
- **Localização:** PT-BR é a língua-fonte. Chaves estáveis por campo: `GU_04_TITULO`, `GU_04_FRASE`, `GU_04_PASSO_1`, `GU_04_QUANDO_USAR`, `GU_04_QUANDO_NAO_USAR`, `GU_04_ERROS`, `GU_04_DICA`, `GU_04_ACESSIBILIDADE`, `GU_04_PALAVRAS_CHAVE`. Entradas são variáveis (`{botao_inclinar}`), nunca texto traduzido — e diferem entre PC e toque. Palavras-chave localizadas por língua. Reservar +35% de espaço para línguas mais longas.
- **Manutenção:** quem muda mecânica, operador, gadget ou mapa atualiza TU, TR e GU afetados no mesmo pacote de alteração. Checklist: passos verdadeiros? placeholders PC/toque corretos? "quando NÃO usar" ainda vale? relacionados existem e desbloqueiam antes? palavras-chave cobrem o termo novo? Registrar data e mudança fora do texto do jogador.
- **Revisão:** teste de leitura com quem não escreveu — a pessoa executa a ação no treinamento só com o verbete. Se travar, corrige-se o verbete.
- **Sem dark patterns:** nada de verbete pago, "guia premium", dica bloqueada por moeda, contagem regressiva para ler, ou recompensa por consultar/não consultar. O guia é parte do jogo, inteiro, para todos.

## 9. [CONFIRMAR COM JOÃO] Pendências

| ID | Pergunta exata | Por que importa | Valor provisório neste documento |
|---|---|---|---|
| P-01 | Quais são os controles exatos no PC (teclado/mouse) e no Android (toque)? Há entrada livre para atalho direto do guia nas duas plataformas? | Fecha todos os placeholders e o caminho de acesso principal (§2.2) | Placeholders genéricos; acesso por menu/pausa |
| P-02 | Qual é a lista final de operadores originais (codinomes, funções, limites)? | Substitui os exemplos provisórios GU-17/GU-18 e gera um verbete por operador | "Farol" (reconhecimento) como exemplo rotulado |
| P-03 | Qual é a lista final de gadgets (nome, função, usos por rodada, contramedidas)? | Substitui GU-10/GU-11 e fecha GU-09/GU-12 | "Sonda Muda" como exemplo rotulado; usos limitados por rodada |
| P-04 | Qual é a lista final de mapas? No mapa de favela, quais nomes de lugares e elementos foram revisados para respeito e ausência de estereótipo? | Gera verbetes de mapa (GU-20/GU-21 por mapa) e valida a nota de respeito | Um mapa de favela definido; demais mapas em aberto |
| P-05 | Qual é o modelo de progressão e monetização? Há desbloqueios por desempenho, moeda, passe? Algo afeta operadores/gadgets jogáveis? | GU-30/GU-31 precisam prometer só o que o jogo cumpre; sem pay-to-win nem pressão de gasto | Progressão por desbloqueio DE-xx; nenhuma vantagem paga |
| P-06 | Quais modos estão confirmados (competitivo, cooperativo, solo contra IA, treino livre)? Qual o tamanho das equipes e a duração típica de partida/rodada? | Define pausa segura vs. tempo real por modo e os verbetes de objetivo | Multiplayer em rodadas + treino/solo contra IA |
| P-07 | O guia terá clipes/ animações dentro dos verbetes ou só texto e ícones? Qual o peso aceitável no Android? | Custo de produção, download e acessibilidade (legenda, pausa) | Só texto; clipe opcional e complementar |
| P-08 | Quais os requisitos mínimos (Android e PC) e as opções de desempenho/gráficos expostas ao jogador? | GU-33 precisa de valores reais para orientar sem frustrar | Verbete previsto, valores em aberto |
| P-09 | Fogo amigo está ativo em quais modos? Quais são as regras e punições de abandono, denúncia e silenciamento? | GU-28/GU-29 descrevem regras que o jogo precisa aplicar de verdade | Fogo amigo ativo; denúncia e silenciar desde o início |
| P-10 | Quais gatilhos exatos desbloqueiam cada verbete? (A numeração já está fechada na harmonização: TR-01–24, TU-01–16, GU-01–36, DE-01–18, RE-01–22.) | Fecha a coluna "desbloqueia quando" | Gatilhos descritos por função, a amarrar aos eventos do arquivo 06 |

---

*Fim do arquivo 04 (revisado para o FPS tático definido). Próximos passos: João responde P-01 a P-06; com isso, exemplos provisórios viram conteúdo final, gatilhos TU/DE são amarrados aos arquivos 02, 03 e 05 e cada operador/gadget/mapa confirmado ganha seu verbete pelo modelo do §3.*

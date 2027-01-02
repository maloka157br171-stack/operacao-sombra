# OPERAÇÃO SOMBRA — Rampa de entrada e tutorial

> **Rodada:** experiência do jogador · **Prioridade da rodada:** tutorial e rampa de entrada primeiro · **Status:** proposta original, não publicada, para revisão do Mateus. Nada aqui copia conteúdo, nome, mapa, operador ou identidade de outro jogo; capacidades genéricas do gênero são descritas com palavras próprias.
>
> **Base:** FPS tático original em Godot, para Android e PC, com operadores por função, gadgets, destruição modular, IA aliada e inimiga, áudio 3D e multiplayer. Controles exatos, lista final de operadores/gadgets, modos, mapas e tamanho das equipes continuam em aberto — onde a rampa depende deles, uso `[BOTÃO_X]`/`[TECLA_X]`, hipótese rotulada e pergunta exata (seção 8).
>
> **Este arquivo não renumera nem duplica o pacote.** Ele costura o que já existe: tutoriais TU-01–16 e onboarding de 20 minutos em [03-tutoriais-passo-a-passo.md](../03-tutoriais-passo-a-passo.md); treinamentos TR-01–24 e caminho pré-multiplayer de 61 minutos em [02-modo-treinamento.md](../02-modo-treinamento.md); níveis 1–30, escada contra IA e partidas protegidas em [05-progressao-e-dificuldade.md](../05-progressao-e-dificuldade.md); lacunas do gesto CQB e ajustes propostos em [08-referencia-de-qualidade-cqb.md](../08-referencia-de-qualidade-cqb.md); playtest em [07-checklist-playtest-e-qualidade.md](../07-checklist-playtest-e-qualidade.md). Arquivos irmãos desta rodada: [00-indice-da-rodada.md](00-indice-da-rodada.md), [02-aplicacao-das-20-licoes.md](02-aplicacao-das-20-licoes.md), [03-experiencia-do-jogador.md](03-experiencia-do-jogador.md) e [04-divisao-de-trabalho-e-pendencias.md](04-divisao-de-trabalho-e-pendencias.md).

## 0. Por que a rampa vem primeiro

O briefing **“Comunidade FPS Táticos” (coleta de 29–31/12/2026)** registra como reclamação nº 1 em FPS táticos parecidos a falta de tutorial e a curva de aprendizado sem rampa. A tese do briefing é que o núcleo tático é amado; o que mata esses jogos é o entorno — IA injusta ou burra, trapaça, toxicidade, curva sem rampa, silêncio dos desenvolvedores e base que morre. As lições que este arquivo aplica são: rampa de entrada, tensão justa, informação antes do tiro, som como mecânica e comunicação constante; e evitar curva vertical sem escada e IA que trapaceia. O pedido do Mateus para a rodada — tutorial e rampa primeiro, dificuldade justa, comunicação com o jogador, sem pay-to-win — é, portanto, a ordem de construção, não um enfeite posterior.

Consequência prática: **a primeira hora é um produto em si**. Se o jogador novo não entender que o jogo ensina antes de cobrar, nenhuma profundidade posterior o alcança — ele já saiu. A rampa é testável degrau a degrau no playtest (seção 7).

Princípios inegociáveis: sem dark patterns, sem pay-to-win, sem FOMO abusivo, sem streak punitivo, acessibilidade nunca atrás de desbloqueio, favela com respeito e sem estereótipo, moradores nunca são alvos. Pular e voltar são direitos; errar no ensino não custa nada.

## 1. O princípio da escada

Uma escada não é uma lista de conteúdo em ordem. É uma sequência em que **cada degrau ensina uma coisa só, cobra só o que já ensinou e mostra ao jogador — pelo comportamento dele, não pelo relógio — que ele está pronto para o próximo**. Quatro regras operacionais:

1. **Uma novidade por degrau.** Se um degrau apresenta dois sistemas novos ao mesmo tempo, ele está mal cortado e deve ser dividido. É a mesma regra de “uma mecânica nova por vez” do arquivo [03](../03-tutoriais-passo-a-passo.md) §1, aplicada à jornada inteira, não só ao texto de tela.
2. **Pronto se observa, não se cronometra.** Tempo jogado não prova nada: um jogador pode passar 20 minutos perdido e outro dominar em 6. Cada degrau tem um **critério de prontidão observável** — algo que o jogador *faz* sem ser mandado na hora (para antes do vão, recarrega atrás da cobertura, marca antes de abrir parede). O jogo usa esse critério para *sugerir* o próximo degrau; nunca para trancar o jogador no atual.
3. **A cobrança nunca passa do ensino.** Nenhum degrau pune o jogador por uma habilidade que a rampa ainda não apresentou. Se ele cai por algo não ensinado, o defeito é da rampa — é a regra de ouro do arquivo [05](../05-progressao-e-dificuldade.md) §6 (“perdeu porque decidiu mal, ou porque o jogo não o ensinou?”) virada critério de desenho.
4. **A escada tem corrimão dos dois lados.** Subir é convite, descer é grátis: qualquer degrau pode ser pulado, repetido ou revisitado sem perda de progresso, sem marca pública e sem texto de culpa. Quem já joga FPS tático atravessa a rampa em minutos; quem nunca jogou fica quanto precisar. Os dois estão jogando certo.

Corolário: **prontidão não é exame**. O critério serve ao jogo e ao playtest — nunca aparece ao jogador como nota ou “você ainda não está pronto”. Para ele, é convite informado (seção 5): “você já sabe X; o próximo passo ensina Y; pode ir agora, depois ou nunca”.

## 2. A jornada: do primeiro minuto ao multiplayer aberto

São seis degraus nomeados. Os tempos são **durações-alvo para o jogador novo sem pressa**, coerentes com os números já fechados no pacote — onboarding de 20 minutos com 9 min 30 s guiados (TU-01–10) e caminho pré-multiplayer de 61 minutos (Fundamentos + Intermediário, TR-01–12). A contabilidade importa e é declarada para não somar duas vezes a mesma aprendizagem:

- **Degraus 1–3 = os 20 minutos de onboarding** do arquivo [03](../03-tutoriais-passo-a-passo.md) §2.1. Dentro deles, só 9 min 30 s são instrução guiada; o resto é prática dentro da situação.
- **Degrau 4 completa o caminho de 61 minutos sem duplicar:** quem fez o onboarding já praticou os fundamentos no fluxo (TU-01–08), então a rampa recomenda, como núcleo, os sistemas táticos TR-07–12 (37 min) — 20 + 37 = 57, mais TU-14/TU-15 (2 min 30 s) ≈ 60 minutos até estar pronto para partidas protegidas. TR-01–06 (24 min) continuam existindo como aprofundamento e remédio dirigido (“quer praticar só a recarga? TR-05”), não como pedágio somado por cima. Quem pulou o onboarding recebe a recomendação inversa: TR-01–12 inteiros (os 61 minutos originais). É a mesma escada, entrada por portas diferentes.
- **Degraus 5–6 não têm duração-alvo de conclusão**, porque não são curso: são jogo de verdade com proteção decrescente. A referência do arquivo [05](../05-progressao-e-dificuldade.md) §7.1 é partidas protegidas até o nível 8 ou 10 partidas online, o que vier depois — proposta ainda a confirmar (seção 8).

| Degrau | Duração-alvo | O jogador aprende | “Pronto” observável |
|---|---|---|---|
| **1. Primeiro contato** | 0–1 min | Que o jogo começa jogando, sem conta nem venda; onde ficam acessibilidade e “pular” | Entra numa atividade por escolha própria, sem ajuda |
| **2. Fundamentos guiados** | 1–10 min | Mover com noção de ruído, olhar/mirar, interagir, atirar com recuo, recarregar em cobertura, objetivo/planta, primeiro gadget, destruição básica | Executa cada ação uma vez na situação; recarrega atrás da cobertura sem lembrete na última vez |
| **3. Minioperação** | 10–20 min | Som como informação, marcação/comunicação, ritmo de equipe com IA aliada, cumprir objetivo simples | Localiza uma ameaça pelo som ou indicador e marca um ponto para a equipe sem ser mandado duas vezes |
| **4. Escada contra IA** | ~40 min fracionáveis (sessões de 5–15 min) | Sistemas táticos (mapa, balística, gadgets, destruição, áudio, comunicação) e operações completas contra IA Fácil → Normal | Conclui uma operação contra IA Normal cumprindo o objetivo e usando ao menos uma marcação e um gadget por iniciativa |
| **5. Partidas protegidas** | Primeiras partidas online (ref.: até nível 8 ou 10 partidas) | Etiqueta, autoproteção (silenciar/bloquear/denunciar), ritmo humano, derrota sem humilhação | Termina partidas sabendo se proteger de toxicidade e comunicar sem voz; escolhe ficar ou voltar à IA sem medo |
| **6. Multiplayer aberto** | Contínuo, sem “formatura” | Profundidade: funções, rotas, leitura de intenção; sistemas novos via TU-11–13/16 | Não há critério de saída — há escolha informada de modo, inclusive nunca sair da IA |

### Degrau 1 — Primeiro contato (0–1 min)

**Aprende:** que OPERAÇÃO SOMBRA respeita o tempo dele. Tela inicial limpa com “Jogar”, “Treinamento” e “Configurações”; plataforma/entrada detectada; atalho visível para acessibilidade (legendas, tamanho de texto, layout de botões no Android) e para pular tutoriais — exatamente a abertura do arquivo [03](../03-tutoriais-passo-a-passo.md) §2.1. Nenhuma conta exigida para começar contra IA; nenhuma oferta, nenhum cronômetro, nenhum “complete seu perfil”.

**O jogo comunica:** uma frase de boas-vindas sóbria e a promessa da rampa, em linguagem simples: “Você aprende jogando, um passo de cada vez. Pode pular qualquer passo.” Quem se declara experiente (“Já jogo FPS tático”) encurta o caminho ali mesmo, de forma reversível.

**Pular/voltar:** este degrau é a própria escolha; não há o que pular. Acessibilidade ajustada aqui vale para a rampa inteira e pode ser reajustada de dentro de qualquer degrau.

### Degrau 2 — Fundamentos guiados (1–10 min)

**Aprende:** TU-01–08, um sistema por vez, em ambiente de instrução sem inimigos: mover e agachar com noção de ruído (TU-01), olhar/mirar e ajustar sensibilidade com teste imediato (TU-02), interagir abrindo porta devagar (TU-03), atirar em rajadas curtas sentindo o recuo (TU-04), recarregar só em cobertura (TU-05), ler objetivo e planta (TU-06), usar o primeiro gadget (TU-07) e reconhecer o que quebra e o que não quebra (TU-08). Texto mínimo, verbo primeiro, um comando por vez; o texto some quando a ação é feita.

**O jogo comunica:** nomeia o ganho de cada ação (“sem ruído”, “recarga segura”), não só o comando. Erro gera explicação calma e repetição imediata, nunca dano nem tela de fracasso. Ao fim do degrau, uma frase de mapa: “Você já sabe se mover, mirar e usar um gadget. A seguir, uma operação curta com a sua equipe.”

**Pronto observável:** cada ação executada uma vez; e, como sinal de internalização, a última recarga feita atrás da cobertura sem o lembrete. Se o jogador precisou da ajuda escalonada até o nível 3–4 (arquivo [03](../03-tutoriais-passo-a-passo.md) §5) em algum fundamento, a rampa não o reprova — ela anota, para si, qual TR recomendar no degrau 4.

**Pular/voltar:** “Pular” visível desde o primeiro segundo, passo a passo ou tudo de uma vez, sem texto de culpa. Quem pulou recupera por verbete GU-xx, pelo TR correspondente ou por lembrete contextual único quando o sistema aparecer sem nunca ter sido usado.

### Degrau 3 — Minioperação (10–20 min)

**Aprende:** a primeira operação completa, contra IA em dificuldade baixa com aliados de IA competentes. TU-09 (áudio 3D e indicador visual equivalente) surge no primeiro som relevante; TU-10 (marcação e comunicação sem voz) na primeira decisão de equipe. É aqui que “informação antes do tiro” e “som como mecânica” — lições do briefing de 29–31/12/2026 — viram experiência, não slogan: o jogador ouve antes de ver, marca antes de entrar.

**O jogo comunica:** antes, expectativa calibrada (“operação curta, equipe de IA com você; cair não é fracasso, um aliado socorre”); durante, só o essencial; depois, revisão curta no molde de TU-16 e convite sem obrigação: outra operação contra IA, treinamento ou menu. Cair gera socorro da IA e retorno ao ponto de aprendizagem.

**Pronto observável:** objetivo concluído (com socorro, se cair — conclusão continua valendo) e dois gestos por iniciativa: reagir a um som/indicador virando para a origem, e marcar um ponto que a IA aliada aproveita. Não é exigência para avançar; é o sinal que autoriza o jogo a sugerir o degrau 4 com confiança.

**Pular/voltar:** quem pulou os fundamentos entra direto aqui; repetir a minioperação é grátis, sem recompensa que exija repetição.

### Degrau 4 — Escada contra IA (~40 min fracionáveis)

**Aprende:** os sistemas que diferenciam o gênero, na ordem TR-07 (mapa e rotas), TR-08 (balística e materiais), TR-09 (gadgets por categoria), TR-10 (destruição modular), TR-11 (áudio 3D, 6 de 8 direções, com indicador visual valendo igual) e TR-12 (comunicação só por marcações), intercalados com operações contra IA Fácil e depois Normal (arquivo [05](../05-progressao-e-dificuldade.md) §5.2). TU-11 (primeira escolha de função) e TU-12 (destruição que muda rota) entram quando os sistemas abrem de verdade, nunca em despejo antecipado. Sessões curtas e fracionáveis: cada TR dura 5–7 minutos, tem critério visível antes de começar e pode ser interrompido sem perder conclusões — essencial no Android.

**O jogo comunica:** o mapa da escada inteiro, sempre: quais sistemas já foram praticados, quais faltam, quanto dura cada um e o que cada um destrava em verbete (GU-xx) — transparência sobre o que falta aprender, sem transformar a lista em dívida. Dificuldade da IA é escolha declarada por partida, com a diferença entre degraus explicada antes (“na Normal, eles usam gadgets e defendem o objetivo”), nunca ajuste escondido.

**Pronto observável:** concluir uma operação contra IA Normal cumprindo o objetivo, com ao menos uma marcação aproveitada e um gadget usado por iniciativa — ou o equivalente jogando (a abertura de trilhas por “4 de 6 ou equivalente contra IA” do arquivo [02](../02-modo-treinamento.md) §2.1 vale aqui: quem aprende jogando não prova de novo no treino).

**Pular/voltar:** todo o degrau é recomendação forte, não tranca. O jogador pode ir ao multiplayer antes, ficar contra IA para sempre progredindo igual (níveis 1–30 valem inteiros contra IA/offline) ou descer à IA Fácil para testar função nova — uso legítimo, XP normal, nenhuma marca de vergonha.

### Degrau 5 — Partidas protegidas (primeiras partidas online)

**Aprende:** o que só gente ensina — ritmo humano, imprevisibilidade, etiqueta — com a rede de proteção do arquivo [05](../05-progressao-e-dificuldade.md) §7.1: pareamento só com outros em entrada, equipes completáveis com IA, sem ranqueada, sem exposição pública de estatísticas individuais, saída casual sem punição de progressão. Antes da primeira fila, TU-14 (três combinados; localizar silenciar/bloquear/denunciar numa tela de exemplo) e TU-15 (o que esperar da fila de estreia) `[HIPÓTESE — confirmar com João]`.

**O jogo comunica:** antes, expectativa honesta (“suas primeiras partidas são com outros iniciantes; voz é opcional, marcações bastam”); depois de cada partida, resumo pessoal de feitos de equipe e aprendizado, não ranking de abates. Se houver toxicidade, a ferramenta de autoproteção já foi ensinada antes de ser necessária — nunca descoberta no meio do dano.

**Pronto observável:** não é desempenho; é autonomia social — sabe silenciar/bloquear/denunciar sem ajuda, comunica por marcação, e escolhe continuar online ou voltar à IA por preferência, não por medo. A proteção termina por marco declarado (nível 8 ou 10 partidas, proposta) ou por escolha do jogador de sair dela antes; nunca por “desempenho bom demais” calculado em silêncio.

**Pular/voltar:** voltar à IA entre partidas protegidas não consome nem cancela a proteção. Quem nunca quiser multiplayer não perde conteúdo funcional, desbloqueio nem recompensa.

### Degrau 6 — Multiplayer aberto (contínuo)

**Aprende:** profundidade sem teto artificial — funções (TR-13–16), tática combinada (TR-17), operação integradora (TR-18, TR-24), maestria opcional (TR-19–23, medalhas cosméticas RE-19–22). Sistema novo segue o molde de TU-13: teste de 1 minuto, sem gastar o item, contra IA ou em instrução. Desbloqueios DE-01–18 são laterais (opção diferente, nunca poder maior), com todo o conteúdo funcional acessível até o nível 15.

**O jogo comunica:** multiplayer como um modo a mais, não formatura — sem tela de “você se formou, agora aguente”. **Pular/voltar:** permanente e sem custo, nos dois sentidos, inclusive veterano testando operador novo na IA Fácil.

## 3. Como a rampa usa TU/TR — e onde entram os ajustes CQB do arquivo 08

A rampa não cria conteúdo novo de ensino; ela **ordena e conecta** o existente. O mapa tutorial → treinamento → verbete já fechado no arquivo [03](../03-tutoriais-passo-a-passo.md) §8 é a fiação: cada TU termina indicando o TR que aprofunda e o GU que resume; cada TR abre o verbete correspondente; progresso equivalente jogando abre trilhas sem prova repetida. O que esta rodada acrescenta é a leitura de jornada: TU-01–10 são os degraus 2–3, TR-07–12 são o núcleo do degrau 4, TU-14/TU-15 são a porta do degrau 5, e TU-11–13/TU-16 são o molde permanente de “sistema novo se ensina quando abre”.

O arquivo [08](../08-referencia-de-qualidade-cqb.md) diagnosticou a lacuna central: o pacote cobre bem os *sistemas*, mas o *gesto* do combate em ambiente fechado — parar → ouvir → fatiar ângulo → checar cantos → entrar com cobertura → comunicar estado — só aparece inteiro, uma vez, em TR-14, já na trilha Avançada. Para a rampa, isso é um defeito de ordem: o gesto que mais mata iniciante é o último a ser ensinado. Os **10 ajustes propostos no arquivo 08 §3.1–3.3 aguardam aprovação do Mateus e ainda não foram aplicados** aos arquivos 02–04. A rampa é desenhada para funcionar nos dois cenários:

| Ajuste proposto (arquivo 08) | Onde entra na rampa, se aprovado | Como a rampa funciona sem ele |
|---|---|---|
| 1. Variação repetível “Cômodo em fatias” derivada de TR-14 (3–5 min) | Degrau 4, logo após TR-12: repetição curta do gesto antes do multiplayer; vira o critério observável de “checa cantos em ordem” | TR-14 continua sendo a única prática inteira do gesto, mais tarde; a rampa compensa recomendando TR-14 antes das partidas protegidas para quem quer, e o playtest mede a lacuna (seção 7) |
| 2. Mira pré-posicionada dentro de TR-04 (sem mudar os 4 min) | Degrau 2 (TU-04 aponta) e aprofundamento TR-04 no degrau 4: feedback de onde a mira estava *antes* do alvo | TU-04/TR-04 ensinam rajada e recuo; pré-posicionar é ensinado só por verbete GU-02/GU-06 — risco de virar teste de reflexo, registrado como achado esperado |
| 3. Estação de contenção em TR-09/TR-17 (não atirar em aliado/neutro) | Degrau 4: disciplina de gatilho como contenção sob susto, ligada a GU-28 | Contenção fica só no texto de GU-28 e na etiqueta de TU-14; moradores e neutros continuam nunca sendo alvos por regra, mas sem exercício que treine o reflexo de segurar |
| 4. Variação “entrada abandonada” em TR-17/TR-23 | Degrau 6 (e leitura no degrau 4): recuar e rotacionar como sucesso explícito | TR-07 ensina rotas no mapa; a desistência tática de um cômodo não é nomeada — a rampa a nomeia na comunicação (seção 5), sem exercício dedicado |
| 5. Minioperação com entrada em equipe visível (IA executa, jogador cobre o vão) | Degrau 3: o jogador *vê* a sequência parar → fatiar → entrar antes de precisar executá-la | A minioperação atual ensina som e marcação com IA competente, mas a entrada coordenada só é vista em TR-14 |
| 6. Passo contextual de pausa no vão acoplado a TU-03/minioperação (15–30 s) | Degrau 2/3: “Pare antes da porta. Ouça.” — a pausa de decisão como passo próprio, reaproveitando TU-09 | TU-03 ensina abrir devagar e nomeia o ruído; parar-e-decidir fica implícito. A rampa mantém o texto de comunicação, sem o passo guiado |
| 7. Chamadas de estado (“limpo”/“contato”) nas mensagens rápidas, ensinadas em TU-10 | Degraus 3–5: comunicar estado do cômodo sem voz `[HIPÓTESE — confirmar com João]` (depende do conjunto final de mensagens rápidas) | TU-10/TR-12 ensinam marcação de ponto; estado do cômodo vai por marcação genérica, menos preciso |
| 8. Preencher GU-21 (chamadas de posição) e GU-24 (voz em equipe) | Degraus 4–5: vocabulário curto de equipe no guia, molde de chamada sem inventar nomes de lugares | Os dois verbetes seguem previstos e não preenchidos; a comunicação ensinada é marcação + comandos rápidos existentes |
| 9. Entrada em cômodo: ampliar GU-04 (recomendado no 08) ou criar GU-37 | Degrau 4: referência consultável do gesto, ligada de TR-14 e da variação do ajuste 1 | GU-04 cobre espiar esquinas; a sequência de entrada não tem verbete próprio |
| 10. Nomear pressa × velocidade em GU-03 | Degrau 2 em diante: o conceito que impede ler “CQB letal” como “preciso correr” | O conceito é comunicado pela rampa (seção 5) sem âncora no guia |

Se o Mateus aprovar, a aplicação é edição localizada nos arquivos 02–04 (tempos recalculados onde o arquivo 08 indica) e esta rampa troca a coluna “sem ele” por fato. Se não aprovar, nenhum degrau quebra. Em nenhum cenário se renumera TU/TR/GU/DE/RE.

## 4. Dificuldade justa na rampa

Tensão justa — outra lição do briefing de 29–31/12/2026 — significa: o jogador pode cair em um instante, mas sabe por quê e o que fazer diferente. Quatro compromissos:

**IA que ensina, não que trapaceia.** Nos degraus de aprendizagem, a IA inimiga erra de forma *legível*: reage devagar, erra os primeiros disparos de um jeito que mostra a direção da ameaça, não flanqueia na IA Fácil, não sabe o que não poderia saber (sem visão através de parede, sem mira perfeita disfarçada). A IA aliada é competente desde o início, para o jogador aprender o ritmo de equipe em vez de carregar robôs. A subida Fácil → Normal → Difícil muda reação, coordenação e variedade — declarada antes de cada partida — e nunca vira vida/dano que transforme o mesmo erro em morte sem aviso. IA burra também é injusta: aliado que trava na porta ou inimigo que ignora o óbvio ensina que o mundo não é confiável, e o jogador para de ler o ambiente. O critério é o do arquivo [08](../08-referencia-de-qualidade-cqb.md) §4: se o jogador morre sem entender por ilegibilidade (silhueta some no fundo, áudio mente, travamento no vão), o conserto é de acabamento, não de “ensinar a adivinhar”.

**Morte que explica.** Cair em qualquer degrau gera, na revisão (TU-16 e revisão pós-tentativa do arquivo [02](../02-modo-treinamento.md) §5), a resposta a três perguntas: de onde veio, o que eu expus, qual era a alternativa (fatiar mais, gadget antes, outra rota, recuar). Sem câmera de glorificação, sem placar de humilhação, sem estatística pública de estreante. No tutorial e na minioperação, cair nem é morte definitiva: é socorro da IA e retorno ao ponto de aprendizagem.

**Repetição sem vergonha.** Tentar de novo é barato e imediato: cômodo e treinamento reiniciam na hora, variação é anunciada, critério é visível antes, conclusão uma vez obtida nunca regride. Nenhuma ajuda aparece para outros jogadores; nenhuma assistência reduz XP, bloqueia desbloqueio ou marca o perfil (arquivo [05](../05-progressao-e-dificuldade.md) §5.3). Repetir a IA Fácil sendo veterano, ou repetir TR-05 sendo iniciante, são usos igualmente legítimos e o jogo os trata assim.

**Ajuda escalonada, que recua sozinha.** Vale a escala do arquivo [03](../03-tutoriais-passo-a-passo.md) §5: texto curto → dica visual → explicação + demonstração fantasma → o mundo facilita (IA desacelera, aliado assume a parte difícil e deixa ao jogador a ação ensinada) → oferta sem insistência de assistência, ajuste de entrada, TR correspondente ou pular o passo. A ajuda some quando o jogador acerta, sem virar muleta permanente nem desaparecer no meio da ação. Sugestão de dificuldade (subir ou descer o degrau de IA) é opt-in, no máximo uma vez por sessão, com “não perguntar de novo” respeitado para sempre; ajuste escondido de dificuldade é proibido neste desenho.

## 5. Comunicação com o jogador durante a rampa

O briefing de 29–31/12/2026 lista o silêncio dos desenvolvedores entre as causas de morte desses jogos e a comunicação constante entre as lições. Dentro do jogo, isso vira uma disciplina de comunicação com três momentos e um tom.

**Antes de cada degrau — expectativa.** Uma ou duas frases: o que vai ser aprendido, quanto dura, o que acontece se errar. Exemplos de redação provisória: degrau 3, “Operação curta com a sua equipe de IA. Se cair, um aliado socorre.”; degrau 5, “Suas primeiras partidas são com outros iniciantes. Voz é opcional.” Nada de promessa que a ferramenta real não cumpra: TU-14 só promete silenciar/bloquear/denunciar porque ensina onde ficam.

**Durante — só o essencial.** Um comando por vez, verbo primeiro, nome do comando igual ao remapeamento do jogador. Informação antes do tiro também é regra de interface: som relevante tem legenda com direção (“[passos à esquerda]”) e indicador visual equivalente, ensinados juntos em TU-09 como ferramentas igualmente legítimas. HUD não cobre cantos e vãos — o canto da tela é onde a ameaça aparece.

**Depois — mapa e convite.** Ao fechar um degrau, o jogo diz o que o jogador já sabe, o que falta aprender e quanto custa cada próximo passo, sempre como convite com saída visível: “Você já sabe se mover, atirar e marcar. Faltam os sistemas táticos (5–7 min cada, quando quiser) — ou jogue outra operação agora.” Transparência sobre o que falta é o oposto de tranca: a lista completa da escada é visível desde o degrau 1, para ninguém descobrir exigência por punição.

**Tom:** calmo, direto, sem infantilizar. O jogo nomeia acertos de decisão, não só de mira (“você ouviu antes de entrar”, “boa marcação — a equipe usou”). Erro é informação, não falha de caráter. Pressa × velocidade é nomeado: rápido é decidir cedo; correr no vão é pressa.

**Nunca pressão de gasto.** Nenhum degrau vende, anuncia ou insinua compra; nenhum desbloqueio da rampa é acelerável por pagamento; cosmético de conclusão (RE-01, RE-02) é escolha exibida, não sorteio. Se um dia houver monetização, ela é cosmética e opcional e não aparece dentro do ensino — qualquer exceção exigiria decisão explícita do Mateus, registrada. Também não há contagem regressiva de evento, streak que quebra ou recompensa que expira empurrando o jogador escada acima: objetivos rotativos são sem relógio por padrão (arquivo [05](../05-progressao-e-dificuldade.md) §9).

## 6. PC e Android: duas entradas, a mesma escada

Os critérios de prontidão são idênticos nas duas plataformas; o que muda é o comando exibido e a ergonomia. No PC, mira com mouse e comandos `[TECLA_X]`/`[BOTÃO_X]` do mouse; no Android, arrasto na tela para olhar, `[ANALÓGICO_X]` virtual e botões virtuais `[BOTÃO_X]` de tamanho, posição e opacidade editáveis, com predefinições para destros e canhotos. Todos os placeholders dependem da pendência **B-01** `[HIPÓTESE — confirmar com João]`: controles exatos, nomes finais das ações e remapeamento total. Enquanto B-01 não fecha, nenhum texto de tela desta rampa finge um controle real — e quando fechar, o tutorial mostra a tecla/botão *do jogador*, inclusive se ele remapeou.

Diferenças que a rampa trata como desenho, não como adaptação posterior:

- **Sensibilidade e assistência de mira** são ajustadas com teste imediato já em TU-02, nas duas plataformas; assistência, se existir `[HIPÓTESE — confirmar com João]`, é mais forte no toque do que no mouse, configurável e transparente nas regras do multiplayer. A regra competitiva dela e dos indicadores visuais de áudio continua em aberto (seção 8) — no ensino e contra IA, são sempre liberados.
- **Alvos de toque** essenciais têm valor provisório mínimo de 48 dp, com espaçamento que evita toque acidental entre ações opostas; o botão “Pular” é confortável e longe dos botões de ação — nem escondido, nem armadilha. Se o padrão de erro sugerir problema de entrada (toques falhando), o jogo sugere revisar tamanho/posição dos botões uma vez, com atalho direto.
- **Sessões e interrupções:** degraus fracionáveis, pausa segura a qualquer momento fora do multiplayer ao vivo, interrupção no Android (ligação, notificação) pausa sem perda. Treinamento e modos contra IA funcionam offline e sem conta, por recomendação do pacote — a rampa inteira até o degrau 4 não depende de rede.
- **Acessibilidade desde o primeiro minuto, nunca atrás de desbloqueio:** legendas de falas e sons táticos com direção, indicadores visuais equivalentes ao áudio 3D, fonte ajustável em pelo menos três tamanhos com contraste alto, informação nunca só por cor (ícone + texto + posição), contraste de silhuetas, redução de tremor de câmera, modo daltônico, vibração ajustável no Android, remapeamento completo. Tudo alcançável de dentro do tutorial, sem abandonar a situação; tudo disponível no nível 1, sem custo e sem redução de XP por usar. Leitura por voz de textos e demonstrações curtas são hipótese a confirmar (seção 8); até lá, texto curto e fonte grande são a garantia mínima.
- **Jogo cruzado** Android × PC, se existir `[HIPÓTESE — confirmar com João]`, é escolha do jogador (fila só da própria plataforma, fila cruzada ou IA), sem diferença de XP — decisão que afeta o degrau 5 e precisa estar comunicada antes da primeira fila, não descoberta nela.

## 7. Sinais de que a rampa falhou — e como detectar no playtest

A rampa falha de jeitos observáveis antes de falhar em número de retenção. Cada sinal abaixo liga a um degrau, a um critério que o condutor vê sem perguntar opinião e ao conserto correspondente — para uso junto ao roteiro, à planilha de observação e aos critérios de aprovação do arquivo [07](../07-checklist-playtest-e-qualidade.md) (§1.5 tarefas, §1.6 observação, §3.1 “tutorial aprovado”, §3.2 “progressão aprovada”), nos dois dispositivos separadamente, e ao checklist de gesto do arquivo [08](../08-referencia-de-qualidade-cqb.md) §6.

| Sinal de falha | Critério observável no playtest | Degrau | Primeira correção |
|---|---|---|---|
| Jogador não sabe por onde começar | Hesita na tela inicial, procura “onde joga”, pede ajuda antes do primeiro minuto | 1 | Simplificar abertura; acessibilidade/pular mais visíveis — não acrescentar texto |
| Comando não vira gesto | Repete o mesmo erro após a dica de nível 2, ou executa só enquanto o texto está na tela | 2 | Revisar texto/posição do comando e ergonomia (Android: tamanho/posição do `[BOTÃO_X]`); checar se são duas novidades juntas |
| Recarrega exposto, corre no vão | Na minioperação, recarrega fora de cobertura ou atravessa vão correndo sem parar | 2–3 | Ensino de TU-05/pausa no vão fraco; se o ajuste 6 do arquivo 08 não estiver aprovado, registrar como evidência para a decisão |
| Não usa som nem indicador | É surpreendido por ameaça audível e relata “não ouvi / não vi” como causa dominante | 3 | Legibilidade de áudio/indicador (acabamento, arquivo 08 §4), não “prestar mais atenção” |
| Não marca, joga sozinho com IA | Conclui a minioperação sem nenhuma marcação por iniciativa | 3 | TU-10 chegou tarde ou a IA não responde de forma visível à marcação |
| Trava num sistema tático e abandona | Sai no meio de um TR e não volta na sessão; ou pula todos os TR e cai repetidamente contra IA Normal sem entender | 4 | Critério do TR opaco, sessão longa demais ou recomendação mal calibrada — fracionar e declarar critério antes |
| “Morri e não sei por quê” | Após cair, não sabe dizer de onde veio nem o que faria diferente, e não encontra na revisão sem ajuda | 3–5 | Morte não está explicando: revisão TU-16 e feedback de direção são o conserto, não baixar a letalidade |
| Medo do multiplayer | Recusa a fila de estreia, ou entra uma vez, sofre toxicidade/derrota e não volta nem à IA | 5 | TU-14/TU-15 e proteção falharam: checar pareamento de entrada, exposição de estatísticas e se silenciar foi aprendido antes |
| Pressão percebida de gasto ou prazo | Relata sentir que “precisa” pagar, voltar amanhã ou não pode ficar sem jogar | Qualquer | Dark pattern vazou para a rampa: remover a fonte, é defeito prioritário |
| Diferença brutal Android × PC | Mesmo perfil conclui degraus no PC e trava no Android (ou o inverso) | 2–4 | Ergonomia/assistência da plataforma, não habilidade: revisar layout, sensibilidade e assistência de mira |

Três regras de leitura: **(a)** morte por decisão é esperada e bem-vinda — o que reprova a rampa é morte por ilegibilidade ou por habilidade não ensinada; **(b)** pular tutorial não é falha — falha é quem pulou não conseguir recuperar o conteúdo por guia/TR/contexto quando precisar; **(c)** cada achado entra na planilha do arquivo [07](../07-checklist-playtest-e-qualidade.md) §1.6 com o degrau e o ID (TU/TR/GU) ao lado, para a correção voltar ao arquivo certo: gesto não aprendido → 02/03/04; acabamento ilegível → João; letalidade frustrante → calibragem da escada de IA no arquivo [05](../05-progressao-e-dificuldade.md), sem tocar em XP nem em níveis.

## 8. Decisões pendentes

### Para o Mateus

1. **Ajustes CQB do arquivo 08:** “Você aprova os 10 ajustes propostos em [08](../08-referencia-de-qualidade-cqb.md) §3.1–3.3 para aplicação nos arquivos 02–04 — em especial a variação repetível ‘Cômodo em fatias’ (ajuste 1), a pausa no vão (ajuste 6) e preencher GU-21/GU-24 (ajuste 8)?” Sem aprovação, a rampa funciona pela coluna “sem ele” da seção 3.
2. **Contabilidade da rampa:** “Você aprova o núcleo do degrau 4 ser TR-07–12 (37 min) para quem fez o onboarding de 20 minutos — total ≈ 60 minutos até partidas protegidas — com TR-01–06 como aprofundamento/remédio, em vez de somar os 61 minutos inteiros por cima do onboarding?”
3. **Verbete de entrada em cômodo:** “Ampliar GU-04 com a sequência de entrada (recomendado no arquivo 08) ou criar GU-37 quebrando a contagem fechada de 36 verbetes?”
4. **Proteção inicial:** “As partidas protegidas duram até o nível 8 ou 10 partidas online, o que vier depois (proposta do arquivo 05 §7.1), com saída antecipada por escolha do jogador?”
5. **Monetização na rampa:** “Fica proibido qualquer anúncio ou oferta dentro dos degraus 1–5, mesmo cosmético, como este arquivo propõe?”

### Para o João

1. **B-01 — controles:** “Quais são os controles exatos no PC (teclas, botões do mouse, controle?) e no Android (botões virtuais e posições iniciais)? O remapeamento é total nas duas plataformas?” `[HIPÓTESE — confirmar com João]` — até fechar, valem `[TECLA_X]`/`[BOTÃO_X]`/`[ANALÓGICO_X]`, um comando por instrução e layout Android editável.
2. **Exigência ou recomendação:** “Existe exigência mínima antes do multiplayer (tutoriais, treinamento ou partidas contra IA) ou é só recomendação forte, como a rampa assume? Haverá fila de estreia/partida de colocação suave (TU-15)? É opcional? Quantas partidas dura?” `[HIPÓTESE — confirmar com João]`
3. **Operadores e gadget de estreia:** “Qual é a lista final de operadores, funções e gadgets — e qual gadget/operador estreia em TU-07/TU-11? As funções provisórias Reconhecimento, Entrada, Contenção e Suporte servem de molde para TR-13–16?” `[HIPÓTESE — confirmar com João]`
4. **Mensagens rápidas e voz:** “O conjunto de mensagens rápidas inclui chamadas de estado do cômodo (‘limpo’/‘contato’)? Como funcionam voz, texto, moderação, denúncia e bloqueio no multiplayer?” `[HIPÓTESE — confirmar com João]` — TU-10 (ajuste 7) e TU-14 dependem disso.
5. **Assistências no competitivo:** “Assistência de mira e indicadores visuais de áudio valem no multiplayer competitivo, só em modos casuais/contra IA, ou com limites declarados? Haverá jogo cruzado Android × PC com escolha de fila?” `[HIPÓTESE — confirmar com João]`
6. **Mapa de instrução e favela:** “Qual mapa/ambiente recebe onboarding, minioperação e treinamento? Se o mapa de favela for usado em algum degrau, quais nomes e elementos foram revisados para respeito e ausência de estereótipo, com moradores nunca como alvos nem ameaça?” `[HIPÓTESE — confirmar com João]`
7. **Fogo amigo e detecção:** “Há fogo amigo (e dano a aliados por destruição/gadget)? Existe sistema de detecção/furtividade e de socorro a aliado caído?” `[HIPÓTESE — confirmar com João]` — se houver fogo amigo, ele ganha tutorial contextual próprio antes do degrau 5, no molde da seção 7 do arquivo [03](../03-tutoriais-passo-a-passo.md).
8. **Requisitos e acessibilidade de escopo:** “Quais os requisitos mínimos de Android/PC e o tamanho mínimo de alvo de toque do layout padrão? Leitura por voz de tutoriais/verbetes e demonstrações curtas entram no escopo?” `[HIPÓTESE — confirmar com João]`

Cada pergunta tem valor provisório; a escada absorve as respostas sem renumerar IDs.

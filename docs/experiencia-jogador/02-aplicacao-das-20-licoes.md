# OPERAÇÃO SOMBRA — Experiência do jogador · 02 · Aplicação das 20 lições à jornada do jogador

> Projeto do Mateus · Jogo e integração: João · Status: **rascunho para revisão do Mateus — nada publicado.** Tudo original; nenhum conteúdo, nome, mapa, operador ou identidade de outro jogo é copiado. Capacidades citadas são traços genéricos do gênero, descritos com palavras próprias.
> Arquivos desta rodada: [00 — Índice da rodada](00-indice-da-rodada.md) · [01 — Rampa de entrada e tutorial](01-rampa-de-entrada-e-tutorial.md) · [03 — Experiência do jogador](03-experiencia-do-jogador.md) · [04 — Divisão de trabalho e pendências](04-divisao-de-trabalho-e-pendencias.md)
> Pacote anterior: [00 — Índice](../00-indice.md) · [01 — Pressupostos e pendências do João](../01-pressupostos-e-pendencias-joao.md) · [02 — Modo treinamento](../02-modo-treinamento.md) · [03 — Tutoriais](../03-tutoriais-passo-a-passo.md) · [04 — Guias](../04-guias-de-referencia.md) · [05 — Progressão e dificuldade](../05-progressao-e-dificuldade.md) · [07 — Checklist de playtest](../07-checklist-playtest-e-qualidade.md) · [08 — Referência de qualidade CQB](../08-referencia-de-qualidade-cqb.md)

## 1. Tese central: o núcleo é amado; o entorno é que mata

A pesquisa de comunidade resumida abaixo aponta uma tese simples e desconfortável: **jogadores de FPS tático amam o núcleo** — ler o espaço, coletar informação, planejar, executar em equipe sob tensão, vencer porque decidiu melhor. O que corrói esses jogos ao longo do tempo raramente é esse núcleo. É o entorno: inteligência artificial que parece injusta ou burra, trapaça sem resposta percebida, toxicidade sem ferramentas, curva de aprendizado sem rampa, silêncio dos desenvolvedores diante de problemas conhecidos e uma base de jogadores que encolhe até a partida não se formar mais.

Para o OPERAÇÃO SOMBRA, a consequência prática é uma inversão de prioridade na experiência do jogador. Não basta o combate tático funcionar; é preciso desenhar, com o mesmo cuidado, **tudo o que cerca o combate**: como o jogador entra, como aprende sem ser humilhado, como joga sozinho quando não há ninguém online, como é protegido de outros jogadores, como entende o que desbloqueou, como volta depois de semanas sem jogar e como sabe — fora da partida — o que a equipe está fazendo e o que ela não vai prometer. Este arquivo traduz as 20 lições da pesquisa (10 para incorporar, 10 para evitar) em decisões concretas de jornada, ligando cada uma ao que o pacote já cobre (IDs `TR`/`TU`/`GU`/`DE`/`RE` e pendências `B`/`A` de [../01-pressupostos-e-pendencias-joao.md](../01-pressupostos-e-pendencias-joao.md), sem renumerar nada), ao que ainda exige desenho novo e à pergunta exata que só o Mateus ou o João podem responder.

Nada aqui decide pelo Mateus ou pelo João, promete data, preço ou número de jogadores, nem promete recurso que depende de arquitetura ainda não confirmada. Onde a lição toca monetização, multiplayer ou desempenho, ela é tratada como **requisito de experiência e decisão pendente**, ligada à pendência correspondente.

## 2. Fonte, recorte e limite de honestidade

**Fonte:** página "Comunidade FPS Táticos", coleta de **29 a 31/12/2026**. Os números abaixo são os da coleta, citados como registrados nela; este arquivo não acrescenta dados novos de pesquisa.

**Comparativo de 10 FPS táticos (notas Steam registradas na coleta):** R6 Siege 82% histórico / 74% recentes; Intruder 89–90%, com cerca de 35 online; OPERATOR 86–87%; Ready or Not 77–79%, com queda após a censura de 2025; BattleBit 81% histórico contra cerca de 34–37% recentes; Ground Branch cerca de 84%, oscilando; Zero Hour 77%, com cerca de 42 online; Insurgency: Sandstorm 85–86%; Escape from Tarkov 64% (Mixed); Due Process 81%, mas com cerca de 2–10 online.

**Como ler esses números:** eles não são uma tabela de qualidade nem uma previsão. Servem a três leituras de jornada, e só a elas. Primeira: nota alta não garante base viva (há títulos bem avaliados com pouquíssimos jogadores simultâneos na coleta) — logo, o jogo precisa ser completo mesmo com pouca gente. Segunda: a distância entre nota histórica e recente em alguns casos sugere desgaste do entorno ao longo do tempo, não rejeição súbita do núcleo. Terceira: quedas associadas a decisões percebidas como quebra de confiança mostram que comunicação e coerência fazem parte da experiência, não são marketing posterior.

**Limite registrado:** TikTok e Reddit direto **não foram verificados** nesta coleta; os números vêm de agregadores na data da coleta e podem ter mudado desde então. Nenhuma lição abaixo depende de um número isolado: cada uma é sustentada pelo padrão repetido entre títulos, e a verificação proposta é sempre observável em playtest ou no lançamento, não na pesquisa.

## 3. Como ler cada lição

Cada lição tem uma subseção curta com quatro itens fixos:

- **Onde entra na jornada:** primeiro contato, onboarding/rampa, primeiras partidas, progressão, social, retorno após pausa ou comunicação fora da partida.
- **O que muda no desenho:** o que já tem cobertura no pacote (com IDs) e o que é **novo** e ainda precisa ser desenhado.
- **Decisão do Mateus ou do João:** pergunta exata, ligada à pendência `B`/`A` existente quando houver. Sem resposta, vale o valor provisório já declarado no pacote.
- **Como verificar:** sinal observável em playtest (ligado a [../07-checklist-playtest-e-qualidade.md](../07-checklist-playtest-e-qualidade.md)) ou no lançamento. Sinal não é promessa de resultado; é o que olhar para saber se a lição entrou de verdade.

A jornada de referência é a que o pacote já desenha: primeiros 20 minutos guiados fazendo ([../03-tutoriais-passo-a-passo.md](../03-tutoriais-passo-a-passo.md)), treinamento em quatro trilhas `TR-01`–`TR-24`, escada contra IA antes do multiplayer, partidas iniciais protegidas, progressão lateral `DE-01`–`DE-18`/`RE-01`–`RE-22` e guia `GU-01`–`GU-36` sempre à mão. As lições não substituem essa jornada; elas a auditam e a estendem onde ela ainda não chega — sobretudo fora da partida e nos momentos em que o jogador está sozinho, frustrado ou voltando de uma pausa.

---

## 4. Dez lições para incorporar

### I-01 · Informação antes do tiro

- **Onde entra:** onboarding/rampa e primeiras partidas; depois, progressão (domínio).
- **O que muda:** já coberto em grande parte. A ordem de ensino do pacote coloca leitura antes de confronto: planta e objetivo (`TU-06`, `TR-07`, `GU-20`), gadget de observação (`TU-07`, `TR-09`, `GU-09`/`GU-10`), destruição como leitura de material (`TU-08`, `TR-10`, `GU-13`), áudio como informação (`TU-09`, `TR-11`, `GU-25`) e marcação para a equipe (`TU-10`, `TR-12`, `GU-23`) vêm antes da operação completa (`TR-18`, `TR-24`). O XP reforça: objetivo, cooperação e exploração pagam; abate isolado vale 0 ([../05-progressao-e-dificuldade.md](../05-progressao-e-dificuldade.md), §4). **Novo:** uma regra explícita de desenho para cada encontro das primeiras partidas — o jogador deve poder obter ao menos uma informação útil (som, marcação de aliado, planta, observação) antes do primeiro contato visual com a ameaça; e a revisão pós-operação (`TU-16`) deve nomear a informação que existia e foi ou não usada, para transformar derrota em leitura, não em culpa. Isso é critério de desenho de cenário, não conteúdo novo de tutorial.
- **Decisão pendente:** João — "Na lista final de gadgets e operadores (B-02), quais ferramentas de informação cada função tem desde o nível 1, e alguma função estreia sem nenhuma?" Mateus — aprovar a regra "informação disponível antes do primeiro contato" como critério das primeiras partidas.
- **Verificação:** em playtest, na primeira partida contra IA, registrar se o participante usa planta, marcação ou escuta antes do primeiro confronto sem ser mandado; no pós-teste, ele consegue dizer o que sabia antes de entrar no cômodo. Sinal contrário: mortes repetidas sem o participante saber de onde veio a ameaça nem o que poderia ter feito antes.

### I-02 · Tensão justa

- **Onde entra:** primeiras partidas e progressão; retorno após pausa.
- **O que muda:** já coberto como princípio. A dificuldade cresce por complexidade de decisão, não por números inflados; assistência e dificuldade menor não reduzem XP nem marcam o perfil; dificuldade dinâmica só como sugestão opt-in e declarada ([../05-progressao-e-dificuldade.md](../05-progressao-e-dificuldade.md), §5–§6). A régua de CQB letal de [../08-referencia-de-qualidade-cqb.md](../08-referencia-de-qualidade-cqb.md) só é justa se o jogador aprendeu antes o que o cômodo exige. **Novo:** formalizar um "contrato de justiça" visível ao jogador em linguagem simples — o que a IA pode e não pode fazer em cada degrau (reagir, flanquear, usar gadget), sem revelar números internos; e uma tela de derrota que responda "o que aconteceu e o que tentar de outro jeito", apontando verbete ou treinamento (`GU`/`TR`), nunca apenas placar. Tensão justa é tensão explicável depois.
- **Decisão pendente:** Mateus — "O contrato de justiça por degrau de IA aparece no guia (novo uso de `GU-36`) ou só na tela de escolha de dificuldade?" João — confirmar os degraus reais de IA e o que muda entre eles (liga-se a B-03, modos confirmados).
- **Verificação:** após uma derrota contra IA, perguntar "por que você acha que perdeu?"; sinal bom é resposta sobre decisão/posição/informação. Sinal de injustiça percebida: "o jogo sabia onde eu estava" repetido por participantes diferentes — tratar como achado importante, mesmo que tecnicamente a IA não trapaceie, porque percepção de injustiça é o fato de experiência.

### I-03 · Co-op como coração

- **Onde entra:** primeiras partidas, progressão e social.
- **O que muda:** parcialmente coberto. O pacote assume cooperativo contra IA, premia cooperação e comunicação útil, completa equipes com IA nas partidas de entrada e dá equivalente contra IA a feitos sociais ([../05-progressao-e-dificuldade.md](../05-progressao-e-dificuldade.md), §4, §7). **Novo:** tratar o cooperativo como modo pleno de apresentação do jogo, não como ante-sala do competitivo — tela inicial, recomendação de caminho e resumo pós-partida devem apresentar "jogar com a equipe contra a IA" como uma forma completa de jogar, com os mesmos marcos (`DE`/`RE`) e sem linguagem de formatura ("agora você está pronto para o jogo de verdade" é proibido). Também é novo desenhar a entrada de um amigo no meio da jornada: convidar, entrar na sessão do outro e nivelar a experiência sem punir quem chegou depois — hoje isso só aparece como hipótese de sessão privada (A-07).
- **Decisão pendente:** João — "O cooperativo contra IA está confirmado no primeiro jogável, com quantos jogadores humanos e IA completando vagas? (B-03)" e "Sessão privada com amigos entra no escopo inicial? (A-07)". Mateus — aprovar o co-op como modo de apresentação equivalente ao competitivo em toda a comunicação.
- **Verificação:** em playtest com dupla, observar se os dois entendem objetivo e papéis sem um virar espectador do outro; no lançamento, sinal é o jogador solo e o jogador em grupo progredirem em ritmo comparável (o pacote já propõe diferença de XP/hora pequena entre ambientes como meta provisória de playtest, §12.4 do arquivo 05).

### I-04 · Solo com IA competente

- **Onde entra:** primeiro contato, primeiras partidas, progressão e retorno após pausa — é a lição que sustenta todas as outras quando não há ninguém online.
- **O que muda:** já coberto como recomendação forte: escada contra IA, aliados competentes e comunicativos na minioperação, progressão completa contra IA/offline e XP equivalente ([../01-pressupostos-e-pendencias-joao.md](../01-pressupostos-e-pendencias-joao.md), princípios 4 e 7; arquivo 05, §5.2 e §7.2). **Novo:** especificar a competência mínima percebida do aliado de IA do ponto de vista do jogador — ele responde a marcação (`TU-10` já exige isso), cobre quando o jogador executa tarefa lenta, não bloqueia rota nem rouba o objetivo final sem avisar, e comunica intenção antes de agir (marcação ou frase curta). E o espelho: o inimigo de IA precisa ser legível — patrulha, reação e busca com sinais que o jogador aprende a ler (`TR-13`, `TR-17`). Sem essa especificação de experiência, "IA competente" vira adjetivo sem critério de aceitação.
- **Decisão pendente:** João — "Offline e sem conta, com progressão local completa, estão confirmados? (B-06)" e "Quais comportamentos de aliado/inimigo de IA entram no primeiro jogável e quais ficam para depois? (liga-se a B-03)". Sem B-06, a promessa solo fica como requisito, não como fato comunicado.
- **Verificação:** playtest solo do início ao fim de uma operação contra IA sem ajuda do condutor (tarefas T3–T6 do arquivo 07), registrando cada vez que o participante culpa o aliado de IA por uma derrota ou desiste de marcar porque "a IA não responde". No lançamento, sinal é sessão solo completa ser um caminho normal de progressão, não um modo de espera.

### I-05 · Customização sem grind

- **Onde entra:** progressão e primeiro contato (o que a loja/perfil promete antes de jogar).
- **O que muda:** já coberto quase por inteiro. Desbloqueio lateral com ficha ganha/perde, dois caminhos (nível ou domínio), prévia jogável no treinamento, conjunto inicial completo por função (`DE-01`), todo o funcional até o nível 15 e cosmético por escolha, nunca por sorteio ([../05-progressao-e-dificuldade.md](../05-progressao-e-dificuldade.md), §8). **Novo:** estender a mesma regra à customização de aparência e de controles como experiência: aparência não pode esconder informação tática (silhueta legível, função reconhecível), e nenhuma conveniência básica de organização (configuração salva essencial, layout de toque, remapeamento) pode virar item tardio ou pago — o pacote já coloca a primeira configuração salva cedo (`DE-05`); falta declarar o princípio para qualquer customização futura. Sem pay-to-win em nenhuma hipótese.
- **Decisão pendente:** Mateus/João — "Haverá monetização? Se sim, o que exatamente é vendido? (B-05)". Enquanto B-05 não fecha, nenhuma tela pode sugerir compra de vantagem, atalho exclusivo ou moeda opaca.
- **Verificação:** no pós-teste, o participante explica como obter o próximo operador/gadget e não interpreta progressão como obrigação de pagar (critério já presente no arquivo 07, §3.2). Em revisão de conteúdo, toda ficha de desbloqueio mostra ganha/perde e caminho sem pagamento.

### I-06 · Som como mecânica

- **Onde entra:** onboarding/rampa, primeiras partidas e acessibilidade em toda a jornada.
- **O que muda:** já coberto. Áudio 3D espacial é base definida, com indicadores visuais equivalentes; há tutorial (`TU-09`), treinamento dedicado (`TR-11`), verbetes (`GU-25`, `GU-26`) e critério de playtest com e sem som ([../07-checklist-playtest-e-qualidade.md](../07-checklist-playtest-e-qualidade.md), §3.1). Ruído de movimentação e de destruição já é ensinado como custo tático (`TR-01`, `TR-10`, `TU-03`, `TU-08`). **Novo:** uma tabela de experiência dos sons que importam — passo, porta, recarga, gadget, destruição, voz de aliado — com o que cada um comunica (direção, distância aproximada, urgência), o equivalente visual de cada um e o que nunca pode ser comunicado só por som. Também é novo o cuidado com o jogador de Android sem fone, em ambiente ruidoso: o indicador visual não é "modo acessibilidade" escondido, é canal equivalente desde o primeiro minuto.
- **Decisão pendente:** João — "Quais sons táticos existem no primeiro jogável e todos têm equivalente visual? (liga-se a B-01/B-08: controles e requisitos mínimos)". Mateus — aprovar que nenhum aviso crítico seja só sonoro.
- **Verificação:** rodada sem som e rodada com fone separadas (arquivo 07, §1.4–§1.6): o participante localiza o evento relevante pelos dois canais, sem contradição entre eles. Sinal contrário: jogador sem fone morre repetidamente para ameaça que o jogo "avisou" só no áudio.

### I-07 · Momentos emergentes

- **Onde entra:** primeiras partidas em diante; social (o que o jogador conta para outro) e retorno após pausa.
- **O que muda:** parcialmente coberto. Destruição modular que abre rotas (`TR-10`, `TR-17`, `TU-12`, `GU-13`/`GU-14`), rotas alternativas premiadas, modificadores opt-in (`DE-10`), improvisação com eventos controlados (`TR-23`) e revisão pós-operação (`TU-16`) já criam matéria para histórias não roteirizadas. **Novo:** desenhar a *memória* do momento — a revisão pós-partida destacar um evento marcante daquela partida (rota aberta que funcionou, cobertura que salvou, plano que quebrou e foi refeito) em linguagem do que o jogador fez, com atalho para o verbete/treinamento relacionado. Emergência sem memória vira sorte; com memória, vira aprendizado e vontade de jogar de novo. Compartilhar essa revisão, se existir, é opt-in (A-07), nunca automático.
- **Decisão pendente:** Mateus — "A revisão pós-partida pode destacar um momento da partida, e o jogador pode guardar/compartilhar por escolha própria? (A-07)". João — confirmar quais sistemas geram eventos registráveis no primeiro jogável (destruição, gadget, objetivo) sem custo de desempenho no aparelho modesto.
- **Verificação:** no pós-teste, pedir "me conta um momento da partida"; sinal bom é história com causa e decisão ("abri a parede, fez ruído, mas a gente entrou pelo outro lado"). Sinal fraco: só placar, ou momento atribuído a bug/sorte.

### I-08 · Preço e desempenho honestos

- **Onde entra:** primeiro contato (antes de instalar), onboarding (primeira sessão no aparelho real) e comunicação fora da partida.
- **O que muda:** parcialmente coberto. O pacote exige desempenho como requisito de experiência — tutorial e guia não podem derrubar o desempenho, carregamento tem indicador, Android real de faixa baixa/média entra no playtest ([../07-checklist-playtest-e-qualidade.md](../07-checklist-playtest-e-qualidade.md), §1.2 e §4.4) — e proíbe pay-to-win. **Novo:** a honestidade prévia como desenho: a página/apresentação do jogo e a primeira tela devem dizer, em linguagem simples, o que o jogo é, em quais aparelhos ele foi pensado para rodar bem, o que funciona sem conexão e o que é vendido (se algo for) — sem inventar especificação de hardware aqui, porque requisitos mínimos são pendência B-08. Desempenho em aparelho modesto é requisito de experiência: se o aparelho do jogador é o limite, o jogo reduz enfeite antes de reduzir leitura tática (indicador, legenda, marcação nunca são o corte). Preço, se houver, não é decidido neste arquivo nem prometido em texto algum.
- **Decisão pendente:** João — "Quais os requisitos mínimos de Android e PC e o desempenho-alvo? (B-08)". Mateus/João — "Haverá monetização e o que exatamente é vendido? (B-05)". Sem essas respostas, comunicação externa só pode descrever o que já está definido.
- **Verificação:** playtest em Android real modesto e PC modesto, sessão completa, registrando travamento, aquecimento percebido e toque que não responde (arquivo 07, §4.4). No lançamento, sinal é o jogador saber antes de baixar se o aparelho dele serve — reclamação de "não roda" de quem foi avisado é diferente de reclamação de quem foi surpreendido.

### I-09 · Rampa de entrada

- **Onde entra:** primeiro contato, onboarding/rampa e primeiras partidas; retorno após pausa como rampa de volta.
- **O que muda:** já coberto em profundidade — é a espinha do pacote. Onboarding fazendo, uma mecânica por vez, erro sem punição, pular e recuperar, ajuda escalonada (`TU-01`–`TU-16`), caminho pré-multiplayer de treinamento, escada contra IA e partidas iniciais protegidas até nível 8 ou 10 partidas online como valor provisório (H-05). O detalhamento desta rodada está em [01 — Rampa de entrada e tutorial](01-rampa-de-entrada-e-tutorial.md). **Novo:** olhar a rampa pelas bordas que o pacote ainda trata pouco: o jogador experiente de FPS que quer pular sem ser punido nem perder o que é específico deste jogo; o jogador de toque que nunca jogou FPS e precisa de ergonomia antes de tática; e o retorno após pausa, que já tem tela "onde você parou" e recapitulação jogável (arquivo 05, §10.2; `RE-17` sem recompensa material de propósito), mas precisa ser testado como rampa, não como tela informativa.
- **Decisão pendente:** João — controles exatos e remapeamento (B-01); exigência mínima antes do multiplayer ou só recomendação, e duração da fila de estreia (A-02). Mateus — aprovar que pular tutorial nunca fecha conteúdo nem marca o jogador.
- **Verificação:** critérios de "tutorial aprovado" do arquivo 07 (§3.1) nos dois dispositivos separadamente, incluindo pular e rever pelo guia sem perder progresso. Sinal contrário: participante novo trava no mesmo passo de `TU` que outro já travou, sem correção e reteste.

### I-10 · Comunicação constante

- **Onde entra:** comunicação fora da partida; retorno após pausa; primeiro contato de quem chega depois.
- **O que muda:** é a lição com **menos cobertura** no pacote, que foi escrito para dentro do jogo. Dentro, já há base: resumo pós-partida linha a linha, ficha ganha/perde, "onde você parou" com o que mudou desde a última sessão e tutorial novo como "não visto" sem repetir os vistos (A-10). **Novo:** desenhar a comunicação externa como parte da experiência — notas de atualização em linguagem de jogador (o que mudou, o que não mudou, o que está sendo investigado), um lugar único e encontrável para estado do jogo e problemas conhecidos, e a regra de nunca anunciar recurso, data ou número que a equipe não possa sustentar. Constância aqui não é frequência prometida; é previsibilidade: o jogador sabe onde olhar e recebe resposta mesmo quando a resposta é "ainda não sabemos". O desenho completo fica para [03 — Experiência do jogador](03-experiencia-do-jogador.md); aqui fica o requisito.
- **Decisão pendente:** Mateus — "Quem fala pelo jogo fora da partida, onde, e com que compromisso de resposta a problema relatado?" João — "O que a arquitetura permite comunicar dentro do jogo (avisos, estado de servidor) sem depender de conta? (B-06)".
- **Verificação:** em playtest de retorno, o participante que volta após uma mudança simulada encontra sozinho o que mudou. No lançamento, sinal observável é problema conhecido ter registro público atualizado antes de virar boato — e nenhuma promessa pública sem dono e sem prazo interno de revisão.

---

## 5. Dez lições para evitar

### E-01 · IA que trapaceia

- **Onde entra:** primeiras partidas, progressão e confiança de longo prazo.
- **O que muda:** já coberto como princípio: o degrau mais alto de IA "sabe mais e decide melhor, não atira impossível"; nada de ajuste escondido de força conforme o desempenho do jogador (arquivo 05, §5.2 e §5.4). **Novo:** transformar o princípio em lista de proibições verificáveis de experiência — inimigo não reage a informação que não poderia ter (posição através de parede sem som nem marcação), não acerta de forma incompatível com o degrau escolhido, não ignora destruição/gadget que deveria afetá-lo; aliado não resolve sozinho o objetivo que é do jogador. Cada proibição precisa de um cenário de treinamento ou de teste onde ela possa ser observada (`TR-13`, `TR-17`, `TR-23` são os lugares naturais).
- **Decisão pendente:** João — "Quais sentidos e limites a IA inimiga tem em cada degrau (visão, audição, memória de posição), e isso pode ser descrito ao jogador em linguagem simples? (liga-se a B-03)".
- **Verificação:** no playtest, registrar toda fala de injustiça com o trecho exato; reproduzir o trecho e classificar: trapaça real, sinal mal comunicado ou decisão do jogador mal explicada. Os três são defeitos, mas de correções diferentes — IA, comunicação ou ensino.

### E-02 · Anti-cheat fraco

- **Onde entra:** social, primeiras partidas online e comunicação fora da partida.
- **O que muda:** **desenho novo e decisão pendente — nada aqui é promessa.** O pacote cobre a camada de experiência que não depende de arquitetura: partidas de entrada protegidas, denúncia/silêncio ensinados antes da primeira partida (`TU-14`, `GU-29`), progressão que não premia abate isolado e modo contra IA completo, que reduz o custo de sair de uma partida estragada. O que o pacote **não** pode afirmar é qualquer mecanismo de detecção ou punição de trapaça, porque isso depende da arquitetura do multiplayer ainda não confirmada. O requisito de experiência é: o jogador que encontra trapaça percebida tem o que fazer na hora (sair sem punição no casual, denunciar com poucos toques), recebe confirmação de que a denúncia foi registrada e não é obrigado a continuar na partida para não perder progresso.
- **Decisão pendente:** João — "Qual a arquitetura do multiplayer (servidor dedicado/host, autoritativo, conta/login)? (B-06)". Só depois dela o Mateus pode decidir o que comunicar sobre trapaça — e comunicar apenas o que existir.
- **Verificação:** em playtest do fluxo (não da detecção), o participante encontra denunciar/sair sem ajuda e entende o que acontece depois. No lançamento, sinal é denúncia ter retorno visível ao jogador; ausência de retorno é o que a pesquisa associa à sensação de abandono, mesmo quando há trabalho invisível acontecendo.

### E-03 · Toxicidade sem ferramentas

- **Onde entra:** social e primeiras partidas online; antes delas, no onboarding do multiplayer.
- **O que muda:** já coberto na camada de ensino e recompensa: etiqueta e autoproteção antes da primeira partida (`TU-14`), fila de estreia (`TU-15`, H-05), verbetes `GU-27`–`GU-29`, voz opcional com marcações bastando (`TU-10`, `TR-12`, `GU-23`/`GU-24`), elogio de fair play com salvaguardas e placar que destaca equipe antes de eliminação (arquivo 05, §7.3). **Novo:** fechar o ciclo da ferramenta — silenciar/bloquear precisa valer de imediato, persistir entre sessões e não custar nada a quem usa; denúncia precisa de categorias em linguagem simples e de retorno; e quem prefere nunca ouvir voz de estranhos precisa conseguir jogar completo só com marcações, inclusive no cooperativo com desconhecidos. Ferramenta que existe mas ninguém encontra sob pressão é igual a não existir.
- **Decisão pendente:** João — "Como funcionam voz e texto, moderação, idade/consentimento? (A-04)" e "Regras de abandono, denúncia, silenciar/bloquear? (A-03)". Mateus — aprovar voz desligável por padrão para desconhecidos, se essa for a escolha.
- **Verificação:** tarefa dirigida em playtest: "um jogador está te incomodando; resolva sem sair da partida" — tempo e sucesso sem ajuda, nos dois dispositivos. Sinal contrário: participante aguenta até o fim ou abandona a partida por não achar a ferramenta.

### E-04 · Depender de base grande

- **Onde entra:** primeiro contato, primeiras partidas e retorno após pausa — a jornada inteira precisa funcionar com pouca gente.
- **O que muda:** parcialmente coberto. Progressão completa contra IA, equipes completadas com IA na entrada e cooperativo como modo pleno já reduzem a dependência. A coleta mostra títulos bem avaliados com pouquíssimos jogadores simultâneos; a lição não é prever número nenhum, é não desenhar nada que só funcione com multidão. **Novo:** auditar cada momento da jornada com a pergunta "e se só houver esta pessoa jogando agora?" — menu, fila, objetivo rotativo, evento, recompensa. Fila que não forma precisa oferecer alternativa imediata e digna (contra IA, cooperativo, treinamento com propósito), nunca tela de espera vazia como única resposta; nenhum conteúdo funcional pode exigir população mínima.
- **Decisão pendente:** João — "Equipes podem ser completadas com IA fora das partidas de entrada? (A-02)" e arquitetura/filas/crossplay (B-06). Mateus — aprovar que nenhum modo essencial dependa de base grande para existir.
- **Verificação:** playtest simulando espera: o participante encontra sozinho a alternativa quando a partida online não forma, sem interpretar como castigo. No lançamento, sinal é sessão completa e progressão normal em horário vazio, observável sem precisar de número público de jogadores.

### E-05 · Prometer e não entregar

- **Onde entra:** comunicação fora da partida e primeiro contato; o estrago aparece no retorno após pausa, quando o jogador compara o prometido com o entregue.
- **O que muda:** **desenho novo.** Dentro do pacote, a disciplina já existe: hipótese rotulada, valor provisório declarado, pendência com pergunta exata. Falta a mesma disciplina voltada ao jogador: toda afirmação pública sobre o jogo precisa nascer classificada — existe e pode ser mostrado; está em desenvolvimento e pode mudar; é ideia e não é compromisso. **Novo:** um registro interno simples de promessas públicas (o que foi dito, onde, quem é dono, quando revisar) e a regra de que texto de loja, página e rede social só usa a primeira categoria sem ressalva. Isso inclui não prometer data, preço, número de jogadores, modo ou recurso que dependa de pendência `B` aberta.
- **Decisão pendente:** Mateus — "Quem aprova texto público sobre o jogo e onde fica o registro de promessas?" João — confirmar, item a item, o que já existe no jogável antes de qualquer anúncio (liga-se a B-02/B-03/B-04: operadores, modos e mapas finais).
- **Verificação:** revisão cruzada antes de publicar qualquer texto: cada afirmação aponta para algo jogável ou vem rotulada como em desenvolvimento. Sinal contrário no lançamento: jogador citando promessa que a equipe não reconhece como feita.

### E-06 · Diluir a identidade por outra plataforma

- **Onde entra:** primeiro contato e onboarding/rampa nas duas plataformas; progressão quando o jogador troca de aparelho.
- **O que muda:** parcialmente coberto. A base é Android e PC desde o início, com toque editável, alvo mínimo provisório de 48 dp (H-06), assistência de mira graduável e escolha de fila se houver jogo cruzado (arquivo 05, §7.1). **Novo:** declarar a identidade que não se dilui — leitura de informação, ritmo tático, comunicação por marcação e tensão justa são o jogo nas duas plataformas; o que muda é entrada e apresentação, nunca a regra que decide a partida. Na prática: nenhuma plataforma recebe versão "menor" do núcleo nem vantagem estrutural silenciosa; se assistência ou fila cruzada criarem diferença percebida, ela é declarada no guia (`GU-02`, `GU-27`, `GU-33`) e o jogador escolhe onde jogar.
- **Decisão pendente:** João — controles exatos e remapeamento total nas duas plataformas (B-01); assistência de mira e indicadores no competitivo, giroscópio no Android (A-05); crossplay com escolha de fila (B-06).
- **Verificação:** mesmo roteiro de playtest nos dois dispositivos, comparado tarefa a tarefa (arquivo 07, §1.2): o participante de Android e o de PC descrevem o mesmo jogo com palavras diferentes de controle. Sinal contrário: um dos lados relata que "o jogo de verdade" é o do outro aparelho.

### E-07 · DLC que divide e arte de IA sem transparência

- **Onde entra:** progressão, social e comunicação fora da partida.
- **O que muda:** parcialmente coberto na metade que divide: mapa/modo novo entra para todos, funcional nunca é vendido nem fica atrás de sorteio, evento tem via equivalente ou retorno garantido (arquivo 05, §8.0 e §11). **Novo:** estender para qualquer conteúdo futuro a regra de não dividir a base que já é pequena por natureza — quem não comprou nada continua jogando junto, nos mesmos mapas e modos, com o mesmo elenco funcional; e tratar transparência de produção como experiência: se algum material visual for gerado ou assistido por IA, isso é declarado onde o jogador vê o material, sem letra miúda, conforme decisão do Mateus. Nenhuma das duas metades pode ser resolvida por texto de marketing depois do fato.
- **Decisão pendente:** Mateus/João — "Haverá monetização, temporadas ou eventos? O que exatamente é vendido? (B-05)". Mateus — "Qual a política de transparência sobre arte/material assistido por IA, e onde ela aparece para o jogador?"
- **Verificação:** revisão de qualquer proposta de conteúdo novo com duas perguntas: quem não pagar continua jogando junto e completo? O jogador sabe como o material foi feito antes de decidir? Sinal contrário: modo ou mapa que separa quem pagou de quem não pagou.

### E-08 · Curva vertical sem escada

- **Onde entra:** onboarding/rampa, primeiras partidas e progressão.
- **O que muda:** já coberto — é o avesso de I-09 e o pacote foi desenhado contra isso: escada contra IA recomendada sem tranca, fases de dificuldade por complexidade de decisão, desbloqueio funcional cedo e lateral, ajuda escalonada no tutorial e sugestão de dificuldade recusável (arquivo 05, §5; arquivo 03, §5). **Novo:** vigiar os degraus escondidos que a escada oficial não mostra — primeira partida online contra veteranos disfarçados de iniciantes, primeiro mapa grande sem planta aprendida, primeira função nova sem prévia jogável, retorno após atualização que mudou balanceamento. Cada degrau escondido precisa de um corrimão: prévia no treinamento (`TU-13`), ficha ganha/perde atualizada, partida protegida ou recapitulação.
- **Decisão pendente:** João/Mateus — fila de estreia e colocação: existe, é opcional, quantas partidas? (A-02, H-05). João — lista final de mapas e mapa de instrução (B-04), para nenhum mapa estrear sem caminho de aprendizado.
- **Verificação:** curva de abandono por ponto da jornada em playtest e, depois, no lançamento com consentimento: onde o jogador novo para de voltar. Sinal de parede: concentração de desistência num único degrau (primeira partida online, primeiro mapa, primeiro desbloqueio) em vez de distribuição suave.

### E-09 · Silêncio dos desenvolvedores

- **Onde entra:** comunicação fora da partida e retorno após pausa; é o avesso operacional de I-10.
- **O que muda:** **desenho novo**, pelo mesmo motivo de I-10: o pacote fala com o jogador dentro do jogo, não fora. A lição aqui é específica: silêncio diante de problema conhecido corrói mais que o problema. **Novo:** um protocolo mínimo de presença — problema relatado recebe registro visível; problema confirmado entra em lista pública de conhecidos com estado (investigando, corrigindo, corrigido); mudança de balanceamento vem com o porquê em linguagem simples e ficha atualizada no guia; e período sem novidade também é comunicado como tal, sem encher o vazio com promessa (E-05). Nenhum canal novo é prometido aqui; o requisito é existir um lugar único, encontrável de dentro do jogo, que nunca fique abandonado sem aviso.
- **Decisão pendente:** Mateus — "Qual é o lugar único de comunicação com o jogador, quem mantém e o que acontece quando a equipe estiver sem tempo de responder?" João — o que pode ser mostrado dentro do jogo sem conta (B-06).
- **Verificação:** simulação em playtest: apresentar um problema conhecido fictício e pedir ao participante que descubra o estado dele; sucesso sem ajuda é o sinal. No lançamento, sinal é tempo entre relato recorrente e registro público — medido internamente, sem meta pública prometida.

### E-10 · Depender de um único modo

- **Onde entra:** progressão, social e retorno após pausa — a variedade que sustenta meses de jogo.
- **O que muda:** parcialmente coberto. A base define modos variados, e a progressão já distribui fontes entre treinamento, contra IA, cooperativo e multiplayer, com objetivos rotativos sem relógio e modificadores opt-in para variar o como (arquivo 05, §4, §9, §10.1). **Novo:** garantir que variedade não seja só lista de modos, mas de razões para jogar — aprender (treinamento `TR`), cooperar (contra IA), competir (online protegido e depois casual), dominar (maestria `DE-14`–`DE-17`, medalhas `RE-19`–`RE-22`) e voltar (recapitulação, objetivo rotativo intacto). Se um modo estiver vazio, quebrado ou simplesmente não for o humor do dia, os outros sustentam a sessão e a progressão inteiras, sem XP de segunda classe.
- **Decisão pendente:** João — "Quais modos estão confirmados — solo contra IA, cooperativo, competitivo, ranqueado, campanha/missões — e qual o tamanho das equipes e a duração típica? (B-03)". Mateus — aprovar que nenhum modo seja o único caminho para conteúdo funcional.
- **Verificação:** em playtest, o participante que não quer multiplayer completa sessão e progride sem sentir que jogou "a versão de espera"; idem para quem só quer online e pula o treinamento. No lançamento, sinal é distribuição de sessões entre modos sem um deles concentrar também todo o progresso possível.

---

## 6. Tabela-resumo das 20 lições

| Lição | Onde entra na jornada | Cobertura atual | Decisão pendente? |
|---|---|---|---|
| I-01 Informação antes do tiro | Onboarding, primeiras partidas, progressão | Forte (`TU-06`–`TU-10`, `TR-07`–`TR-12`, `GU-20`/`GU-25`) | Sim — B-02 |
| I-02 Tensão justa | Primeiras partidas, progressão, retorno | Forte (arquivo 05, §5–§6) | Sim — B-03 |
| I-03 Co-op como coração | Primeiras partidas, progressão, social | Parcial | Sim — B-03, A-07 |
| I-04 Solo com IA competente | Primeiro contato, primeiras partidas, progressão, retorno | Forte como princípio | Sim — B-06, B-03 |
| I-05 Customização sem grind | Progressão, primeiro contato | Forte (`DE-01`–`DE-18`, `RE-01`–`RE-22`) | Sim — B-05 |
| I-06 Som como mecânica | Onboarding, primeiras partidas, acessibilidade | Forte (`TU-09`, `TR-11`, `GU-25`/`GU-26`) | Sim — B-01, B-08 |
| I-07 Momentos emergentes | Primeiras partidas, social, retorno | Parcial (`TR-23`, `TU-16`) | Sim — A-07 |
| I-08 Preço/desempenho honestos | Primeiro contato, onboarding, fora da partida | Parcial | Sim — B-08, B-05 |
| I-09 Rampa de entrada | Primeiro contato, onboarding, primeiras partidas, retorno | Forte (`TU-01`–`TU-16`, H-05) | Sim — B-01, A-02 |
| I-10 Comunicação constante | Fora da partida, retorno, primeiro contato tardio | Fraca — desenho novo | Sim — Mateus, B-06 |
| E-01 IA que trapaceia | Primeiras partidas, progressão | Forte como princípio | Sim — B-03 |
| E-02 Anti-cheat fraco | Social, primeiras partidas online, fora da partida | Só camada de experiência | Sim — B-06 |
| E-03 Toxicidade sem ferramentas | Social, primeiras partidas online | Forte no ensino (`TU-14`, `GU-29`) | Sim — A-03, A-04 |
| E-04 Depender de base grande | Jornada inteira | Parcial | Sim — A-02, B-06 |
| E-05 Prometer e não entregar | Fora da partida, primeiro contato, retorno | Fraca — desenho novo | Sim — Mateus, B-02/B-03/B-04 |
| E-06 Diluir identidade por plataforma | Primeiro contato, onboarding, progressão | Parcial | Sim — B-01, A-05, B-06 |
| E-07 DLC que divide / arte de IA | Progressão, social, fora da partida | Parcial | Sim — B-05, Mateus |
| E-08 Curva vertical sem escada | Onboarding, primeiras partidas, progressão | Forte | Sim — A-02, B-04 |
| E-09 Silêncio dos desenvolvedores | Fora da partida, retorno | Fraca — desenho novo | Sim — Mateus, B-06 |
| E-10 Depender de um único modo | Progressão, social, retorno | Parcial | Sim — B-03 |

**Leitura da tabela:** nenhuma lição está fechada sem decisão, e isso é esperado — as pendências `B-01`–`B-08` e `A-01`–`A-12` de [../01-pressupostos-e-pendencias-joao.md](../01-pressupostos-e-pendencias-joao.md) são exatamente as perguntas que fecham a jornada. O que muda de lição para lição é quanto desenho já existe esperando a resposta: rampa, progressão lateral, som, tensão justa e anti-toxicidade já têm estrutura pronta para receber a decisão; comunicação fora da partida, promessas públicas e resposta a trapaça ainda precisam ser desenhadas — e, no caso da trapaça, só podem ser desenhadas depois de B-06. A ordem sugerida de trabalho, sem decidir pelo Mateus, está em [04 — Divisão de trabalho e pendências](04-divisao-de-trabalho-e-pendencias.md); a experiência completa do jogador, em [03 — Experiência do jogador](03-experiencia-do-jogador.md); e o índice desta rodada, em [00 — Índice da rodada](00-indice-da-rodada.md).

*Fim do documento. Fonte da pesquisa: página "Comunidade FPS Táticos", coleta de 29–31/12/2026, com os limites registrados na seção 2. Nada publicado; tudo original, para revisão do Mateus.*

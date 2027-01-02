# OPERAÇÃO SOMBRA — 03 · Experiência do jogador

> **Projeto:** Mateus · **Jogo e integração:** João · **Esta frente (Kaio):** treinamento, tutoriais, guias, progressão e, a partir desta rodada, experiência do jogador.
> **Status:** rascunho original para revisão do Mateus — **nada publicado**. Nenhum conteúdo, nome, mapa, operador ou identidade de outro jogo é copiado.
> **Rodada:** [índice da rodada](00-indice-da-rodada.md) · [rampa de entrada e tutorial](01-rampa-de-entrada-e-tutorial.md) · [aplicação das 20 lições](02-aplicacao-das-20-licoes.md) · [ajuda ao João e divisão de trabalho](04-divisao-de-trabalho-e-pendencias.md)
> **Pacote anterior:** [índice](../00-indice.md) · [pressupostos e pendências](../01-pressupostos-e-pendencias-joao.md) · [tutoriais passo a passo](../03-tutoriais-passo-a-passo.md) · [progressão e dificuldade](../05-progressao-e-dificuldade.md) · [especificação para integração](../06-especificacao-para-integracao-joao.md)

## 1. Para que este arquivo existe

O pacote anterior ensinou o jogador a jogar: treinamento TR-01–24, tutoriais TU-01–16, verbetes GU-01–36, desbloqueios DE-01–18 e recompensas RE-01–22, sobre as hipóteses H-01…H-10 e as pendências B-01…B-08 e A-01…A-12 do [arquivo 01 do pacote](../01-pressupostos-e-pendencias-joao.md). Este arquivo cuida do que acontece **em volta** desse aprendizado: o que a pessoa entende antes de abrir o jogo, como atravessa as primeiras partidas sem ser esmagada, como joga com amigos, como volta depois de semanas sem ser punida, o que o jogo lhe diz quando algo muda ou quebra, por que ela confia que a IA não trapaceia, e como se protege de outro jogador sem precisar aguentar abuso para progredir.

A razão é a pesquisa da comunidade reunida no briefing **“Comunidade FPS Táticos” (coleta de 29–31/12/2026)**: o núcleo tático — ler o cômodo, coordenar, decidir sob pressão — é amado; o que mata FPS táticos é o entorno. IA injusta ou burra, trapaça, toxicidade sem ferramentas, curva de aprendizado sem rampa, silêncio dos desenvolvedores e base de jogadores que encolhe até a fila morrer. As lições que este arquivo aplica são as que o briefing destaca para esta frente: **co-op como coração, solo com IA competente, comunicação constante, customização sem grind**; e os erros a evitar: **toxicidade sem ferramentas, depender de base grande, prometer e não entregar, silêncio dos desenvolvedores e depender de um único modo**. Nenhum dado novo é inventado aqui além desse briefing; onde o briefing não responde, o texto rotula hipótese ou pendência.

### 1.1 Princípios inegociáveis (valem para a jornada inteira)

Estes princípios já estavam no pacote e são reafirmados aqui sem exceção de etapa:

1. **Sem dark patterns:** sem pay-to-win, sem loot box, sem FOMO abusivo, sem streak punitivo, sem pressão de gasto, sem punição por ausência.
2. **Acessibilidade nunca atrás de desbloqueio:** assistência de mira, indicadores visuais equivalentes ao áudio 3D, legendas, remapeamento, layout de toque editável e fonte ajustável existem desde o primeiro minuto, nível 1, sem custo (ver A-05 e A-12).
3. **Desbloqueio lateral:** operador ou gadget novo troca um perfil por outro, com ficha ganha/perde; nunca é objetivamente mais forte e nunca só por pagamento — por nível **ou** domínio, com prévia jogável no treinamento (DE-01–18).
4. **XP premia objetivo, cooperação, comunicação e domínio;** abate isolado vale 0 XP direto. Quem joga só contra IA progride nas mesmas tabelas de quem joga online.
5. **Favela com respeito:** cenário é bairro fictício, sem estereótipo nem caricatura; **moradores nunca são alvos, ameaça ou piada**, em nenhum modo, texto ou cosmético (ver B-04).
6. **Nunca prometer o que não está pronto.** Este arquivo não promete datas, preços nem números de jogadores — e recomenda que nenhuma tela, loja ou canal oficial prometa.

Quando uma proposta abaixo depender de algo não confirmado pelo João, ela aparece como `[HIPÓTESE — confirmar com João]` com a pergunta exata. Quando depender de escolha do Mateus, aparece na lista de decisões da seção 8, **listada e não decidida**.

## 2. A jornada completa

A jornada tem cinco trechos — primeiro contato, onboarding, primeiras partidas, progressão social e retorno após pausa. Cada um responde à pergunta que o jogador faz em silêncio antes que ela vire desistência.

### 2.1 Primeiro contato: antes de instalar e de abrir

O primeiro contato acontece fora da partida: página da loja, vídeo, conversa com amigo, tela inicial. O que a pessoa precisa entender **antes** de investir tempo — e o que o jogo não pode deixar ela descobrir só depois, como pegadinha:

- **O gênero, sem rodeio:** FPS tático em Godot para Android e PC, operadores originais por função, gadgets, destruição ambiental modular, áudio 3D espacial com indicadores visuais equivalentes. Tensão e coordenação, não corrida de reflexo.
- **Que dá para jogar sozinho de verdade.** Solo contra IA e co-op são modos plenos, com progressão completa — não “treino enquanto a fila não enche”. Isso responde direto à lição do briefing sobre não depender de base grande: se um dia houver pouca gente online, o jogo continua inteiro.
- **Que aprender faz parte do jogo.** Treinamento e tutoriais curtos existem, são puláveis e ninguém é jogado contra veteranos na primeira partida. A rampa é um argumento de venda honesto, não um segredo.
- **Que ninguém precisa de microfone.** Marcações e mensagens rápidas bastam (TU-10); voz, se existir, é opcional (A-04).
- **Que dinheiro não compra poder.** Se um dia houver venda, a página diz em linguagem simples o que é vendido e o que nunca será — mas isso só pode ser afirmado depois da decisão B-05. Até lá, nenhum material promete modelo comercial.
- **Requisitos e tamanho reais**, quando B-08 fechar: nada de esconder que o aparelho mínimo precisa rodar o jogo com dignidade.

Na **primeira abertura**, a tela inicial confirma em segundos o que foi prometido: “Jogar”, “Treinamento” e “Configurações” visíveis, atalho para acessibilidade antes da primeira partida, nenhuma conta exigida para começar contra IA, nenhum anúncio de loja antes do primeiro objetivo concluído. Quem já joga FPS tático encontra o atalho de experiente; quem nunca jogou não precisa declarar isso para ser bem tratado.

> `[HIPÓTESE — confirmar com João]` O jogo funciona offline e sem conta, com progressão local completa, e a conta (se existir) serve só para online e sincronização. **Pergunta exata:** “O OPERAÇÃO SOMBRA funciona offline e sem conta, com progressão local completa, no Android e no PC? Se houver conta, ela é exigida em algum ponto além do multiplayer online?” (É a pendência B-06; o valor provisório do pacote é “sim, offline e sem conta completos”.)

**Sinais observáveis em playtest — primeiro contato:** (a) pessoas que nunca viram o jogo descrevem, após ver a página/tela inicial, o que vão fazer na primeira partida e se precisam de internet/equipe — acerto sem ajuda; (b) ninguém pergunta “preciso criar conta para testar?”; (c) jogadores de Android encontram acessibilidade e layout de toque sem procurar em submenu; (d) ninguém relata surpresa negativa do tipo “achei que era só multiplayer” ou “achei que precisava pagar para competir”.

### 2.2 Onboarding: ligar à rampa, sem duplicar

O onboarding minuto a minuto já está desenhado em dois lugares e este arquivo **não o redesenha**: a rampa de entrada detalhada está no [arquivo irmão 01 desta rodada](01-rampa-de-entrada-e-tutorial.md), e os tutoriais TU-01–TU-16 com texto de tela em PT-BR estão no [arquivo 03 do pacote](../03-tutoriais-passo-a-passo.md). O que a experiência do jogador acrescenta é o **contrato** em volta da rampa:

- **Uma mecânica nova por vez, erro nunca pune, pular é direito** — e pular não gera texto de culpa nem fecha recompensa essencial. Quem pula recupera pelo guia GU-01–36, pelo treinamento TR-01–24 ou por dica contextual única e dispensável.
- **A primeira vitória é de objetivo, não de abate.** A minioperação contra IA termina com a equipe cumprindo algo junto; o resumo pós-partida destaca feitos de cooperação antes de eliminações, coerente com a tabela de XP do [arquivo 05](../05-progressao-e-dificuldade.md).
- **Acessibilidade é configurada jogando, não num formulário.** Sensibilidade, assistência de mira e indicador visual de áudio são testados na situação (TU-02, TU-04, TU-09), com ajuste imediato e reversível.
- **Nenhuma venda, urgência ou pedido de avaliação** dentro do onboarding. A primeira sessão termina com convite — outra operação contra IA, treinamento ou menu — nunca com contagem regressiva.
- **O jogador sempre sabe onde está:** o que já aprendeu, o que vem a seguir se quiser, e que pode parar ali sem perder nada. Nível 2 chega em cerca de 6 minutos de jogo típico pela curva do arquivo 05; esse primeiro retorno rápido é parte do contrato, não acidente.

**Sinais observáveis em playtest — onboarding:** (a) jogador novo conclui a minioperação sem ajuda externa e sabe dizer qual é o próximo passo que **ele** escolheu; (b) quem pula tutoriais não fica travado depois e encontra a recuperação sozinho; (c) ninguém relata vergonha ou pressa imposta pelo jogo; (d) ajustes de acessibilidade feitos no onboarding continuam ligados na segunda sessão, sem o jogador precisar refazê-los.

### 2.3 Primeiras partidas: a escada e a proteção

Depois do onboarding, o risco muda: não é mais “não sei os comandos”, é “vou apanhar de gente melhor e ainda ser xingado”. O desenho já existente responde com a escada contra IA (treinamento → IA Fácil → Normal → Difícil → multiplayer) como **recomendação forte sem tranca**, e com partidas iniciais protegidas até o nível 8 ou 10 partidas online, o que vier depois (H-05, A-02). A experiência do jogador acrescenta três garantias de percepção:

1. **Expectativa calibrada antes da fila.** TU-15 diz, em texto curto, que as primeiras partidas são com outros iniciantes e que não há rebaixamento público. Se a fila de estreia não existir, esse texto não pode existir — a promessa precisa bater com a ferramenta real.
2. **Derrota sem exposição.** Nas partidas iniciais, estatísticas individuais detalhadas não são exibidas para os outros; o resumo pessoal mostra feitos de equipe e aprendizado. Ninguém estreia sendo o “pior da sala” em público.
3. **Sair sem punição no casual.** Abandonar partida casual ou de entrada não gera punição de progressão; penalidade, se existir, vale só para modo ranqueado opt-in e é explicada antes da primeira entrada nele (A-03).

O multiplayer é apresentado como **um modo a mais, não como formatura**. Quem fica contra IA para sempre não é tratado como jogador de segunda classe: mesmas tabelas de XP, mesmos DE-01–18, mesmos cosméticos por cooperação com IA aliada. Isso também protege o jogo da lição “depender de um único modo”: se um modo esvaziar, os outros sustentam a experiência.

> `[HIPÓTESE — confirmar com João]` Equipes das primeiras partidas podem ser completadas com IA aliada e inimiga para reduzir espera e pressão. **Pergunta exata:** “Nas partidas iniciais e no co-op, vagas de equipe podem ser completadas com IA quando não houver jogadores suficientes? O jogador é avisado de que há IA na partida?” (Relacionado a A-02 e B-03; valor provisório: sim, com aviso claro e sem diferença de XP.)

**Sinais observáveis em playtest — primeiras partidas:** (a) novatos entram na primeira partida online sabendo o que esperar e relatam isso antes de jogar; (b) após uma derrota, o jogador atribui o resultado a decisões (“entrei sem marcar”) e não a injustiça (“o jogo me jogou contra veteranos”); (c) quem prefere IA não relata sensação de estar “perdendo o jogo de verdade”; (d) tempo de espera não empurra ninguém a desistir da sessão — e, se empurrar, a alternativa contra IA é encontrada sem ajuda.

### 2.4 Progressão social: amigos, co-op como coração, solo sem depender de base grande

O briefing “Comunidade FPS Táticos” (coleta de 29–31/12/2026) coloca o co-op como coração dos FPS táticos que duram — e a base que morre como causa de morte. A tradução para o OPERAÇÃO SOMBRA é estrutural, não um modo a mais na lista:

- **Co-op contra IA é caminho principal, não ante-sala do competitivo.** Objetivos, XP, desbloqueios laterais e cosméticos de cooperação valem integralmente nele. A dificuldade escala por coordenação da IA inimiga (arquivo 05, seção 5), para que um grupo de amigos tenha anos de desafio sem precisar de adversários humanos.
- **Solo com IA competente é a garantia contra a fila vazia.** Aliados de IA marcam, cobrem, usam gadget em benefício do jogador e comunicam por marcações legíveis — o mesmo vocabulário que TU-10 ensina. Jogar sozinho às três da manhã, sem internet ou sem amigos online, é uma sessão completa, não um prêmio de consolação.
- **Jogar com amigos sem fricção nem pedágio.** Convidar, entrar na sessão do amigo e continuar de onde pararam precisa ser mais fácil do que desistir e jogar outra coisa. Nenhum amigo é obrigado a criar conta, subir de nível ou comprar algo para acompanhar o grupo; diferença de nível entre amigos não vira diferença de poder, porque desbloqueio é lateral e o conjunto inicial já é completo por função (DE-01).
- **Progressão social sem humilhação.** Elogio de fair play rende XP modesto com teto e salvaguardas anti-farm (arquivo 05, seção 7.3); não há ranking público de “pior jogador”, nem recompensa por vencer novatos com margem extrema. Títulos e insígnias de cooperação (DE-18, RE-04, RE-08) podem ser ocultados pelo dono.
- **Nenhum modo é o único caminho.** Se houver ranqueado, ele é opt-in e posterior à fase de entrada; casual, co-op e solo sustentam a progressão inteira. Depender de um único modo é, pelo briefing, um dos erros que matam o gênero — aqui ele é proibido por desenho.

> `[HIPÓTESE — confirmar com João]` Existe sessão privada com amigos (co-op fechado, sem desconhecidos) e convite direto entre plataformas. **Pergunta exata:** “Haverá sessão privada de co-op só com amigos convidados? O convite funciona entre Android e PC, e o jogador pode escolher fila só da própria plataforma quando houver crossplay?” (Relacionado a A-07, B-03 e B-06; valor provisório: sessão privada sim, escolha de fila sim, sem diferença de XP.)

**Sinais observáveis em playtest — progressão social:** (a) um grupo de amigos com níveis diferentes joga junto sem ninguém relatar ser “carregado” ou “inútil”; (b) jogador solo completa uma sessão satisfatória sem fila e sem sensação de modo menor; (c) convidar um amigo leva menos passos do que começar sozinho — contado em toques/cliques no teste; (d) elogios acontecem entre desconhecidos sem virar farm combinado.

### 2.5 Retorno após pausa: sem punição, sem FOMO, reentrada suave

Quem volta depois de semanas é o jogador mais fácil de perder para sempre: se encontrar nível decaído, objetivo expirado, cosmético perdido ou um muro de novidades sem explicação, ele fecha o jogo e não volta. O desenho do arquivo 05 (seção 10.2) já estabelece a base; a experiência do jogador a transforma em contrato visível:

- **Nada se perde por ausência.** Nível, XP, domínio, itens, objetivos rotativos e configurações exatamente como estavam. Sem energia, sem decaimento de classificação casual, sem “volte amanhã ou perca” (RE-17: voltar não é evento monetizável nem punível).
- **“Onde você parou” em uma tela curta e dispensável:** nível e XP que falta, último modo/mapa, objetivos ativos intactos, desbloqueio mais próximo e — só se houve atualização — o que mudou, em linguagem simples, com link para a ficha ganha/perde de qualquer operador ou gadget alterado.
- **Recapitulação jogável opcional de 3–5 minutos**, com XP normal de treinamento, para reaprender comandos sem plateia. Pular não custa nada e não é registrado como falha.
- **Reentrada pela escada, não pelo topo.** O jogo sugere uma partida contra IA ou co-op antes de qualquer fila competitiva, como sugestão recusável — o jogador enferrujado não estreia o retorno sendo esmagado.
- **Nenhuma contagem regressiva na tela de retorno.** Se um evento ou temporada existir um dia (B-05), o retorno não é recebido com “faltam X horas para perder tudo”; conteúdo funcional novo entra para todos e cosmético de participação tem via equivalente posterior ou retorno garantido.

**Sinais observáveis em playtest — retorno:** (a) jogador afastado por semanas retoma e conclui uma partida na primeira sessão de retorno, sem ajuda externa; (b) ele sabe dizer o que mudou no jogo e o que continua igual no progresso dele; (c) nenhum relato de culpa, pressa ou perda; (d) quem pula a recapitulação não fica travado nos comandos básicos.

## 3. Comunicação com o jogador

O briefing é direto: **silêncio dos desenvolvedores mata** — e prometer e não entregar mata também. Comunicação constante, aqui, não significa postar muito; significa que o jogador nunca fica sem resposta para três perguntas: *o que mudou, o que está quebrado e o que vem a seguir*. E que nenhuma resposta promete o que não está pronto.

### 3.1 Dentro do jogo

| Momento | O que comunicar | Como |
|---|---|---|
| Antes da partida | Modo, objetivo, se há IA na partida, regras que afetam a decisão (fogo amigo, abandono) | Texto curto na tela de preparação; verbete GU correspondente a um toque |
| Durante a partida | Objetivo, marcações da equipe, sons táticos com indicador visual, estado do gadget | HUD legível, um comando por vez; nenhum anúncio comercial ou de evento no meio da ação |
| Fim da partida | Resumo linha a linha do XP e por quê; feitos de equipe antes de eliminações; o que falta para o próximo nível/desbloqueio | Resumo do arquivo 05 (seção 4.2); fila de anúncios um por vez, dispensável (arquivo 06, seção 4.2) |
| Ao abrir o jogo | O que mudou desde a última sessão; problema conhecido que afeta o jogador; manutenção prevista, se houver | Tela curta e dispensável, nunca modal que trava o “Jogar” |
| Quando algo quebra | O que aconteceu, o que foi preservado (progresso, save), o que fazer agora | Mensagem em PT-BR simples, sem código de erro cru como única explicação; nunca culpar o jogador |

Regras de forma: todo texto visível vem de chave de localização (arquivo 06, seção 3.8), PT-BR é o idioma-fonte, frases curtas com verbo primeiro, números sempre com contexto (“faltam 610 XP para o nível 11”, não só uma barra). Anúncio de nível/desbloqueio dura o suficiente para ler, pode ser dispensado e pode ser desligado (A-10). Nada de contagem regressiva de oferta, nada de “última chance” — nem disfarçado de aviso.

### 3.2 Fora do jogo: transparência como antídoto

Fora da partida, a comunicação segue o mesmo contrato, em três compromissos:

1. **Mudanças explicadas antes e depois.** Toda atualização que altera operador, gadget, mapa ou regra ganha nota em PT-BR simples: o que mudou, por quê, e o que o jogador pode testar no treinamento livre. Balanceamento sem explicação é lido pela comunidade como trapaça ou descaso — o briefing mostra os dois matando jogos.
2. **Problemas admitidos com estado honesto.** Se algo está quebrado, dizer que está quebrado, o que está sendo feito e o que o jogador pode fazer enquanto isso. “Estamos cientes” sem conteúdo, repetido, é silêncio com palavras.
3. **Futuro sem promessa.** O que vem a seguir só é anunciado quando está pronto para ser testado; ideia em estudo é chamada de ideia em estudo. Nenhuma data, preço ou número de jogadores é prometido neste pacote — e a recomendação é que nenhum canal oficial prometa antes de poder cumprir.

O **tom em PT-BR** é o mesmo dentro e fora: direto, respeitoso, sem deboche do jogador, sem jargão desnecessário, sem glorificação gráfica da violência. No mapa de favela, a comunicação trata o cenário como bairro fictício com respeito; moradores nunca são alvo, ameaça ou piada — inclusive em nota de atualização, cosmético e material de divulgação (B-04).

> `[HIPÓTESE — confirmar com João]` Existe um canal oficial único de avisos (dentro do jogo e fora dele) com responsável nomeado pela publicação. **Pergunta exata:** “Qual será o canal oficial de avisos ao jogador dentro e fora do jogo, quem escreve e aprova cada aviso, e com que cadência mínima a equipe se compromete a falar mesmo quando não houver novidade?” (Nova pendência B-12, detalhada no [arquivo 04 desta rodada](04-divisao-de-trabalho-e-pendencias.md); valor provisório: tela de avisos no jogo + um canal externo, sem cadência prometida até o Mateus decidir.)

**Sinais observáveis em playtest — comunicação:** (a) após uma atualização simulada, jogadores explicam com as próprias palavras o que mudou e onde testar; (b) diante de um erro simulado, ninguém acha que perdeu progresso e todos sabem o próximo passo; (c) nenhum jogador interpreta um aviso como promessa de data ou de conteúdo que não existe; (d) textos são compreendidos por quem joga sem som, com fonte ampliada e no Android.

## 4. Dificuldade justa do ponto de vista da experiência

A curva de dificuldade e os degraus de IA já estão no arquivo 05 (seção 5). Aqui interessa a **percepção de justiça**: o briefing mostra que IA injusta ou burra destrói a confiança mesmo quando o núcleo tático é bom. O jogador precisa perceber três coisas para confiar: que a IA **percebe** o mundo pelas mesmas regras que ele, que **reage** em tempo humano e que **erra** de forma legível.

### 4.1 IA competente sem trapacear

- **Percepção legível.** A IA inimiga enxerga e ouve por regras declaradas: linha de visão, ruído de corrida e de destruição, gadget usado. Se ela “sabe” onde o jogador está sem ter visto nem ouvido, isso é trapaça percebida — mesmo que seja só um atalho de implementação. O tutorial TU-09 ensina áudio 3D como informação; a IA precisa obedecer à mesma física de informação.
- **Reação humana, não instantânea.** Tempo de reação, tempo para mirar e imprecisão inicial variam por degrau de dificuldade (Fácil reage devagar e erra mais; Difícil coordena e varia rotas). O teto de coordenação sobe; mira impossível e vida inflada, não. IA Especialista, se existir, “sabe” mais e decide melhor — não atira impossível.
- **Erro legível e aproveitável.** A IA erra como gente: perde o jogador que quebra a linha de visão, hesita diante de rota nova aberta por destruição, usa gadget no momento errado e pode ser enganada por ruído. O jogador precisa ver o erro acontecer para aprender a provocá-lo.
- **Aliados competentes e comunicativos.** IA aliada marca, cobre, socorre e usa gadget em benefício da equipe — e avisa o que vai fazer por marcação legível. Aliado burro que bloqueia porta e ignora objetivo ensina o jogador a odiar o co-op; aliado competente sustenta o solo e o co-op como coração do jogo.
- **Nenhum ajuste escondido.** Dificuldade dinâmica só como sugestão opt-in, uma vez por sessão, com “não perguntar de novo” respeitado (arquivo 05, seção 5.4; A-11). Nada de IA que endurece em silêncio porque o jogador está vencendo.

### 4.2 Tensão justa e morte que ensina

FPS tático é tenso por desenho: eliminação rápida, tempo de tela curto, equipe observando. Tensão justa é a que nasce de decisão legível; tensão injusta nasce de informação escondida. Regras de experiência:

- **Toda morte tem causa nomeável.** Na revisão pós-operação (TU-16), o jogador consegue ver o evento que o eliminou — de onde veio, o que ele fez antes, qual verbete ou treinamento trata daquilo. Morte sem explicação vira suspeita de trapaça, da IA ou de outro jogador.
- **O resumo ensina, não humilha.** Feitos de equipe e aprendizado primeiro; eliminação sofrida aparece como informação, não como ranking de vergonha. Nas partidas iniciais, nem isso é público.
- **Assistência é direito, não trapaça.** Assistência de mira, indicadores visuais e demais opções de acessibilidade não reduzem XP, não marcam o perfil e não separam filas por vergonha (A-05). A regra no competitivo, quando fechada, é pública e explicada em verbete — nunca descoberta por boato.
- **Trapaça de jogador é problema de confiança, não só técnico.** O que o jogador precisa perceber: que denunciar tem efeito, que partida arruinada por trapaça não pune quem jogou limpo, e que a equipe fala sobre o tema sem prometer o impossível. O desenho técnico (servidor autoritativo, onde mora a verdade) é B-06; o compromisso de experiência é não fingir que o problema não existe.

> `[HIPÓTESE — confirmar com João]` A revisão pós-partida mostra a causa da eliminação de forma legível, sem expor dados que ajudem trapaça. **Pergunta exata:** “A revisão pós-operação mostrará de onde veio a eliminação e o que aconteceu antes dela? Há algum risco de essa informação ser usada para trapacear ou perseguir outro jogador, e como isso é evitado?” (Nova pendência A-17; valor provisório: mostrar causa e contexto só para o próprio jogador, sem revelar posição atual de ninguém.)

**Sinais observáveis em playtest — dificuldade justa:** (a) ao morrer, o jogador nomeia a causa sem ajuda (“corri e fiz ruído”) na maioria das vezes; (b) ninguém descreve a IA como “sabe onde eu estou” ou “atira impossível” no degrau escolhido; (c) jogadores provocam erro da IA de propósito depois de vê-lo acontecer; (d) aliados de IA são descritos como ajuda, não como obstáculo; (e) derrota gera vontade de tentar outra abordagem, não de fechar o jogo.

## 5. Ferramentas contra toxicidade do ponto de vista do jogador

A etiqueta e a autoproteção já são ensinadas antes da primeira partida com desconhecidos: TU-14 mostra os três combinados (“marque e comunique; voz é opcional”, “respeite a equipe; erros acontecem”, “silencie, bloqueie e denuncie aqui”) e faz o jogador **localizar** silenciar/bloquear/denunciar numa tela de exemplo; TU-15 calibra a expectativa da fila de estreia. Este arquivo trata das ferramentas como experiência contínua — porque, pelo briefing, toxicidade **sem ferramentas** é o que mata; o jogador perdoa um idiota ocasional, não perdoa estar indefeso.

### 5.1 Autoproteção imediata, sem custo

- **Silenciar** um jogador (voz, texto e comunicação rápida) em no máximo duas ações, de dentro da partida, sem sair dela e sem perder XP ou progresso. Silenciar é reversível e nunca avisa o silenciado.
- **Bloquear** impede contato futuro (convite, mensagem, pareamento quando a arquitetura permitir) e persiste entre sessões. Desbloquear é igualmente simples e fica nas configurações, não escondido.
- **Denunciar** com categorias em linguagem simples (ofensa, trapaça, abandono repetido, nome inadequado), sem exigir texto livre de quem já foi ofendido. A denúncia confirma o recebimento na hora e explica, sem prometer prazo que não possa cumprir, o que acontece depois.
- **Nenhuma ferramenta exige aguentar primeiro.** Todas existem desde a primeira partida online, foram localizadas em TU-14 e funcionam também para quem joga sem voz e sem texto.

### 5.2 Comunicação segura por desenho

- **Mensagens rápidas e marcações bastam para jogar bem** (TU-10) e rendem o XP de comunicação útil do arquivo 05 quando a equipe confirma ou o objetivo avança. Ninguém precisa abrir o microfone para ser bom de equipe.
- **Voz é opcional e desligada por padrão para desconhecidos** é o valor provisório desta frente (A-04): quem quer falar, liga; quem não quer, nunca é punido em progressão nem em pareamento por isso.
- **Emotes e comunicação rápida têm silêncio por jogador e global**, sem custo, e nenhum item de comunicação é vendido como forma de provocar o adversário. Nada de recompensa por humilhar: sem XP ou título por provocação, por margem extrema contra novatos ou por expor outro jogador.
- **Nomes e cosméticos passam pelo mesmo respeito:** sem estereótipo, sem ofensa disfarçada, moradores do mapa de favela nunca viram piada, alvo ou fantasia.

### 5.3 Proteção de novatos

Além das partidas iniciais protegidas (H-05) e da não exposição de estatísticas: novato não recebe mensagem de desconhecido fora de partida por padrão, não é pareado com quem já bloqueou, e o primeiro contato com voz/texto de desconhecidos acontece com as ferramentas já localizadas em TU-14. Elogio de fair play existe para premiar o comportamento que queremos ver, com teto e salvaguardas para não virar farm nem deboche (arquivo 05, seção 7.3).

### 5.4 Limites honestos: o que depende de arquitetura e moderação

Ferramenta na tela não é moderação. O que este desenho **não** pode prometer sozinho:

- **Denúncia sem quem leia é teatro.** Alguém precisa receber, triar, decidir e aplicar consequência — com registro, possibilidade de recurso e proteção contra denúncia falsa em massa. Isso depende de arquitetura (conta, servidor, onde mora a verdade — B-06) e de gente com tempo para moderar. Sem isso, a tela de denúncia vira promessa não entregue, justamente o erro que o briefing condena.
- **Bloqueio no pareamento depende do servidor.** Se o multiplayer for hospedado por jogador, bloquear pode só silenciar, não separar. O texto da ferramenta precisa dizer exatamente o que ela faz na arquitetura real — nem mais, nem menos.
- **Trapaça exige fonte confiável.** Sem autoridade sobre a partida, a denúncia de trapaça vira palavra contra palavra. A experiência pode proteger o jogador limpo (não punir derrota, não expor estatísticas), mas não pode prometer detecção que a arquitetura não sustenta.

Por isso B-06 continua bloqueante e esta rodada abre a pendência específica de moderação (B-10, no [arquivo 04](04-divisao-de-trabalho-e-pendencias.md)). Enquanto não fechar, o valor provisório é: autoproteção completa na tela, denúncia com confirmação e categorias simples, e **nenhuma promessa pública** de prazo ou de punição.

> `[HIPÓTESE — confirmar com João]` Voz e texto de desconhecidos vêm desligados por padrão e só ligam por escolha do jogador. **Pergunta exata:** “Como funcionam voz e texto no multiplayer — quem fala com quem, o que vem ligado por padrão, há moderação e a partir de que idade/consentimento? A escolha de não usar voz afeta pareamento ou progressão de alguma forma?” (É a pendência A-04; valor provisório: voz opcional, desligada para desconhecidos, marcações bastam, sem efeito em XP ou fila.)

**Sinais observáveis em playtest — anti-toxicidade:** (a) jogador ofendido por ator de teste silencia e bloqueia sem ajuda e sem sair da partida; (b) denúncia é concluída sem texto livre e o jogador sabe o que esperar depois; (c) novatos relatam que conseguiriam jogar bem sem microfone; (d) ninguém relata medo de denunciar por retaliação; (e) após o episódio, o jogador continua a sessão em vez de fechar o jogo.

## 6. Sem pay-to-win em toda a jornada; customização sem grind

A linha é simples e vale do primeiro contato ao retorno: **nada que afeta partida é vendido, acelerado por pagamento de forma exclusiva ou obtido por sorteio.** Operador, gadget, arma e acessório com efeito vêm por nível ou domínio, com prévia jogável e ficha ganha/perde (DE-01–18). Acessibilidade, mapas e modos nunca são desbloqueio pago nem de nível. Sem loot box, sem moeda opaca, sem passe que expira perdendo o já conquistado, sem contagem regressiva de oferta.

**Customização sem grind** é a lição positiva do briefing aplicada aqui:

- O primeiro cosmético chega no nível 2, **à escolha do jogador** entre opções exibidas (DE-02) — escolha, não sorteio. Pacotes de personalização (RE-07, RE-12) seguem o mesmo desenho: lista visível, preço em tempo ou em moeda clara, sem caixa surpresa.
- Cosmético de marco é previsível: o jogador sabe o que ganha, por quê e quanto falta, igual ao XP. Prestígio é reconhecimento (DE-15–17), nunca poder disfarçado.
- Personalização de HUD, layout de toque e configurações salvas são conveniência gratuita e precoce (DE-05, DE-13), não necessidade vendida. Quem precisa de fonte maior ou botão em outro lugar não paga por isso — é acessibilidade.
- Nenhum cosmético usa estereótipo nem transforma morador do mapa de favela em piada, alvo ou fantasia. Arte temática de mapa (RE-06) passa por aprovação editorial explícita.

**O que pode ser vendido é hipótese aguardando decisão, não decisão deste arquivo.** Se um dia houver monetização (B-05), o espaço compatível com estes princípios é cosmético opcional, vendido de forma direta e transparente, sem efeito em partida, sem urgência fabricada e sem aparecer dentro de tutorial, onboarding ou tela de retorno. Qualquer coisa além disso exige mudar os princípios da seção 1.1 de forma consciente e registrada — não por exceção silenciosa numa tela de loja.

> `[HIPÓTESE — confirmar com João]` Se houver venda, ela é só cosmética e direta, sem moeda premium opaca nem item aleatório. **Pergunta exata:** “Haverá monetização? Se sim, o que exatamente é vendido, com que moeda, e há passe, temporadas ou eventos? O que está proibido de vender por decisão do projeto?” (É a pendência B-05; valor provisório: se houver, só cosmético; funcional nunca vendido.)

**Sinais observáveis em playtest — economia percebida:** (a) jogadores afirmam, sem serem induzidos, que perderam por decisão e não por falta de item pago; (b) ninguém procura “onde compra operador mais forte”; (c) cosmético escolhido é entendido como escolha, e o caminho para o próximo é nomeável; (d) nenhum jogador relata pressa ou medo de perder algo por não jogar ou não pagar.

## 7. Hipóteses desta rodada, consolidadas

Além de H-01…H-10, esta rodada adota provisoriamente: offline/sem conta completos (B-06); completar equipe com IA, com aviso (A-02/B-03); sessão privada com amigos e escolha de fila (B-09); canal oficial de avisos (B-12); causa da eliminação só para o próprio jogador (A-17); voz de desconhecidos desligada por padrão (A-04); autoproteção completa sem promessa de prazo de moderação (B-10); venda, se houver, só cosmética direta (B-05). Cada hipótese tem pergunta exata no corpo do arquivo e pendência no [arquivo 04](04-divisao-de-trabalho-e-pendencias.md); nenhuma trava J-1…J-6.

## 8. Decisões para o Mateus (listadas, não decididas)

1. **Co-op e solo como coração declarado do jogo** — aceitando que competitivo e ranqueado, se existirem, são modos a mais e não o centro da progressão nem da comunicação.
2. **Compromisso público de comunicação:** cadência mínima de falar com a comunidade mesmo sem novidade, canal oficial e responsável nomeado (B-12).
3. **Moderação como custo real do projeto:** quem lê denúncias, com que tempo dedicado e que consequências pode aplicar (B-10) — ou a decisão consciente de não prometer moderação.
4. **Monetização:** se haverá, o que pode ser vendido dentro da linha “só cosmético direto” e o que fica proibido por decisão do projeto (B-05).
5. **Voz de desconhecidos desligada por padrão** e proteção reforçada de novatos, mesmo que isso reduza a conversa espontânea entre estranhos (A-04).
6. **Nenhuma promessa pública de data, preço ou tamanho de base** até haver o que cumprir — inclusive em material de divulgação.

## 9. Resumo

Primeiro contato honesto, rampa sem vergonha, primeiras partidas protegidas, co-op como coração, solo com IA competente, retorno sem punição nem FOMO, comunicação constante sem promessa vazia, IA legível, ferramentas reais contra toxicidade e customização sem grind — sob a linha de nenhum pay-to-win. O que falta decidir está na seção 8 e no [arquivo 04](04-divisao-de-trabalho-e-pendencias.md).

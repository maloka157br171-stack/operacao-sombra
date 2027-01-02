# OPERAÇÃO SOMBRA — Tutoriais passo a passo

> **Base definida:** FPS tático original, em universo próprio, desenvolvido em Godot para **Android e PC**, com operadores originais por função, gadgets táticos, destruição ambiental modular, balística e sistema de armas avançado, movimentação FPS completa, IA de aliados e inimigos, combate tático com interações contextuais, mapas táticos detalhados, modos variados, multiplayer online, interface FPS moderna e áudio 3D espacial. Referências do gênero inspiram traços gerais; nenhum conteúdo, operador, mapa, nome ou identidade de outro jogo é copiado — tudo aqui é original e ainda não publicado.
>
> **Ainda não fechado** (hipótese rotulada + pendência): controles exatos de PC e Android, lista final de operadores/gadgets, modos confirmados, lista de mapas, modelo de progressão/monetização, requisitos mínimos, tamanho das equipes/partidas, regras como fogo amigo e o desenho da entrada no multiplayer. Nada disso é decisão do João ou do Mateus até ser confirmado.
>
> **Como ler:** (a) **núcleo definitivo**; (b) **hipóteses rotuladas** `[HIPÓTESE — confirmar com João]` só onde a especificação segue aberta; (c) **pendências** `[CONFIRMAR COM JOÃO]`, com pergunta exata, motivo e valor provisório.
>
> **Terminologia do pacote:** "tutorial" é o ensino dentro do fluxo de jogo, descrito aqui; "treinamento" é o modo dedicado de prática (ver [modo treinamento](02-modo-treinamento.md)); "guia" é a referência rápida em "verbetes" (ver [guias de referência](04-guias-de-referencia.md)); "progressão" cobre níveis, desbloqueios e recompensas (ver [progressão e dificuldade](05-progressao-e-dificuldade.md)); "desafio" é tarefa repetível e avaliável.
>
> **Identificadores estáveis:** tutoriais `TU-01`…, treinamentos `TR-01`…, verbetes `GU-01`…, desbloqueios `DE-01`…, recompensas `RE-01`….
>
> **Entradas:** `[TECLA_X]` (PC), `[BOTÃO_X]` (botão na tela do Android e/ou botão físico) e `[ANALÓGICO_X]` são marcadores para o João mapear. Cada texto de tela abaixo traz a versão PC e a versão Android; o jogo exibe só a da plataforma (e do dispositivo) em uso. No PC mira-se com o mouse; no Android, com arrasto na tela e botões virtuais de tamanho e posição editáveis.

---

## 1. Princípios dos tutoriais

### 1.1 Núcleo definitivo

FPS tático é um dos gêneros mais duros para estreante: a eliminação é rápida, o tempo de tela é curto e há uma equipe observando. O tutorial existe para que a primeira experiência seja **aprender jogando**, não ser punido por não saber. Princípios:

1. **Uma mecânica nova por vez.** Nunca dois comandos novos na mesma instrução.
2. **Ensinar fazendo.** O jogador executa a ação no mundo; texto só nomeia o comando. Sem parede de texto, sem vídeo obrigatório, sem leitura antes de jogar.
3. **Texto mínimo, um comando por vez.** Frases curtas em PT-BR, verbo primeiro, comando destacado. O texto some quando a ação é feita.
4. **Nunca punir erro no tutorial.** Sem morte definitiva, sem tela de fracasso, sem perda de recurso, sem cronômetro que reprova. Cair no tutorial resulta em socorro de aliado de IA ou retorno suave ao ponto anterior.
5. **Contexto antes de abstração.** Ensina-se a abrir a porta diante da porta, a recarregar atrás da cobertura, a ouvir o passo quando há um passo para ouvir.
6. **Pular é direito.** Todo tutorial pode ser pulado (seção 6) e recuperado depois (guia, treinamento, configurações). Quem já joga FPS não é refém do ensino; quem nunca jogou não é abandonado.
7. **IA primeiro, multiplayer depois.** A autonomia é construída contra IA aliada e inimiga em dificuldade crescente; o multiplayer tem onboarding próprio (TU-14 e TU-15), incluindo etiqueta e ferramentas contra toxicidade, antes da primeira partida com desconhecidos.
8. **Áudio é informação — e tem equivalente visual.** O tutorial ensina o áudio 3D posicional e, no mesmo passo, os indicadores visuais equivalentes, como ferramentas igualmente legítimas.
9. **Respeito e sobriedade.** Sem glorificação gráfica da violência, sem pontuação extra por eliminação em relação a cumprir o objetivo, civis nunca como alvos. No mapa de favela, o ambiente é um bairro fictício tratado com respeito, sem estereótipo — e nenhum tutorial usa moradores como ameaça ou piada.
10. **Sem dark patterns.** Tutorial não vende nada, não cria urgência, não esconde o botão de pular, não exige conta para aprender o básico. Recomenda-se que tutoriais e modos contra IA funcionem **offline e sem conta**.

### 1.2 O que "autonomia" significa aqui

Ao fim da sequência inicial (TU-01 a TU-10), o jogador sabe: mover-se com noção de ruído, mirar e ajustar a sensibilidade, interagir, atirar com controle de recuo, recarregar em segurança, ler objetivo e planta, usar um gadget, reconhecer destruição básica, interpretar áudio posicional (ou seu indicador visual) e comunicar-se por marcações. Isso basta para jogar contra IA sem ajuda constante — e é a base recomendada antes do multiplayer.

---

## 2. Onboarding minuto a minuto (primeiros 20 minutos)

### 2.1 Núcleo definitivo

**Método de estimativa:** jogador novo em FPS tático, sem pressa, primeira vez, incluindo leitura e erros; vale para PC e Android. Os tempos são janelas de ritmo, não limites: o jogo avança por ação concluída, nunca por relógio. Quem pula tutoriais atravessa essas janelas em segundos; quem precisa de mais tempo fica sem punição.

| Janela | O que acontece | O que o jogador faz | Critério para avançar |
|---|---|---|---|
| **0–1 min** | Abertura direta: tela inicial limpa com "Jogar", "Treinamento" e "Configurações"; na primeira vez, uma pergunta curta de plataforma/entrada já vem detectada, com atalho visível para acessibilidade (legendas, tamanho de texto, layout de botões no Android) e para pular tutoriais | Toca/clica em "Jogar" (ou escolhe treinamento/configurações) | Escolha feita; nenhuma conta exigida para começar contra IA |
| **1–3 min** | Entrada em ambiente de instrução tranquilo, sem inimigos: TU-01 (mover) e TU-02 (olhar/mirar e sensibilidade) | Anda até as marcas, olha para os alvos visuais, ajusta a sensibilidade com teste imediato | Chegar às marcas e apontar para os alvos; sensibilidade confirmada ou mantida a padrão |
| **3–5 min** | TU-03 (interagir: porta e objeto) e TU-04 (atirar em alvos de silhueta, recuo) | Abre a porta devagar, pega o item, atinge os alvos em rajadas curtas | Interações feitas e alvos atingidos; erro só repete o alvo |
| **5–10 min** | TU-05 (recarregar em cobertura), TU-06 (objetivo e planta), TU-07 (primeiro gadget) e TU-08 (destruição básica), um sistema por vez, ainda sem pressão real | Recarrega no momento seguro, segue o objetivo consultando a planta, usa o gadget, reconhece o que quebra e o que não quebra | Cada ação feita uma vez com sucesso; dicas progressivas se travar (seção 5) |
| **10–20 min** | Minioperação contra IA em dificuldade baixa, com aliados de IA competentes: TU-09 (áudio 3D/indicador visual) surge no primeiro som relevante e TU-10 (marcação e comunicação) na primeira decisão de equipe; ao final, revisão curta e convite — sem obrigação — ao [treinamento](02-modo-treinamento.md) e às operações contra IA | Cumpre um objetivo simples com a equipe de IA, ouve/localiza uma ameaça, marca um ponto, conclui a operação | Objetivo concluído (cair gera socorro da IA, não fracasso); jogador escolhe o próximo passo: outra operação contra IA, treinamento ou menu |

**Tempo guiado dentro dos 20 minutos:** os tutoriais TU-01 a TU-10 somam **9 min 30 s** de instrução estimada (seção 3); o restante da janela é prática livre dentro das situações, sem instrução nova. Conferência na seção 3.3.

### 2.2 Se o jogador já tem experiência

Na tela inicial, "Já jogo FPS tático" (texto provisório) encurta o caminho: pula TU-01 a TU-06, mantém TU-07 a TU-10 em versão contextual curta (sistemas próprios deste jogo) e oferece o treinamento avançado. A escolha é reversível nas configurações (seção 6.3).


---

## 3. Tabela de tutoriais

### 3.1 Tutoriais iniciais (TU-01 a TU-10)

Textos de tela exatos e curtos, um comando por vez. "PC / Android" indica as duas redações; o jogo mostra uma só. Timeout nunca reprova: ele só dispara a dica progressiva (seção 5).

| ID | Gatilho | Pré-condição | Texto de tela exato (PC / Android) | Ação esperada | Feedback de sucesso / erro | Timeout e dica progressiva | Pode pular? Como | Tempo guiado |
|---|---|---|---|---|---|---|---|---|
| TU-01 | Entrar no ambiente de instrução pela primeira vez | Nenhuma | "Mova-se com [TECLA_X]." / "Mova-se com o [ANALÓGICO_X]." Depois: "Agache com [TECLA_X] para fazer menos ruído." / "Toque em [BOTÃO_X] para agachar e fazer menos ruído." | Andar até as marcas; agachar no trecho de piso ruidoso | Sucesso: marca acende e some. Erro: nada acontece; a marca pulsa discretamente | 20 s sem progresso: seta discreta aponta a marca; 40 s: caminho tracejado no chão | Sim: "Pular" visível no canto; segurar para confirmar | 1 min |
| TU-02 | Concluir TU-01 (ou entrar direto) | TU-01 concluído ou pulado | "Olhe ao redor com o mouse." / "Arraste na tela para olhar ao redor." Depois: "Ajuste a sensibilidade. Teste e confirme." | Apontar para alvos visuais; testar e confirmar a sensibilidade | Sucesso: alvo confirma com som curto e ícone. Erro: alvo continua esperando, sem penalidade | 20 s: alvo ganha contorno de alto contraste; sensibilidade pode ficar no padrão | Sim, mesmo caminho; sensibilidade fica no padrão ajustável depois | 45 s |
| TU-03 | Aproximar-se da primeira porta/objeto interagível | TU-02 concluído ou pulado | "Abra a porta devagar: segure [TECLA_X]." / "Abra a porta devagar: segure [BOTÃO_X]." Depois: "Pegue o item com [TECLA_X]." / "Pegue o item com [BOTÃO_X]." | Abrir a porta devagar; pegar o item | Sucesso: porta abre sem ruído e o jogo nomeia o ganho ("sem ruído"). Erro (abrir rápido): som alto e aviso calmo "Isso fez ruído. Tente de novo, devagar." | 20 s: ícone da interação pulsa sobre a maçaneta/item | Sim; interações futuras mostram só o ícone | 45 s |
| TU-04 | Chegar ao estande de instrução | TU-03 concluído ou pulado | "Mire com [BOTÃO_X] do mouse." / "Mire com [BOTÃO_X]." Depois: "Atire em rajadas curtas: [BOTÃO_X]." / "Atire em rajadas curtas: [BOTÃO_X]." | Mirar pela mira do armamento e atingir alvos de silhueta | Sucesso: alvo cai/registra e o agrupamento é mostrado. Erro: o jogo mostra onde os disparos foram, sem nota | 25 s: alvo ganha contorno; 45 s: sugestão "rajadas curtas controlam o recuo" | Sim; assistência de mira pode ser ligada aqui mesmo | 1 min |
| TU-05 | Primeira recarga necessária atrás de cobertura | TU-04 concluído ou pulado | "Atrás da cobertura, recarregue com [TECLA_X]." / "Atrás da cobertura, recarregue com [BOTÃO_X]." | Recarregar só no momento seguro indicado | Sucesso: "Recarga segura." Erro (exposto): sinal de risco e "Recarregar exposto é perigoso. Volte à cobertura." — sem dano real nesta etapa | 20 s: cobertura recomendada é destacada | Sim | 1 min |
| TU-06 | Receber o primeiro objetivo com planta/mapa tático | TU-05 concluído ou pulado | "Veja o objetivo na planta: [TECLA_X]." / "Veja o objetivo na planta: [BOTÃO_X]." Depois: "Siga o marcador até o objetivo." | Abrir a planta, localizar o objetivo e seguir o marcador | Sucesso: objetivo confirmado na planta e no mundo. Erro de rota: marcador continua guiando, sem repreensão | 30 s sem abrir a planta: lembrete único; depois, silêncio | Sim; planta continua acessível e explicada no verbete GU-20 | 45 s |
| TU-07 | Receber o primeiro gadget | TU-06 concluído ou pulado | "Use o gadget com [TECLA_X]." / "Use o gadget com [BOTÃO_X]." (texto final nomeia o gadget real quando a lista fechar) | Usar o gadget na situação preparada | Sucesso: efeito visível e frase do que ele fez. Erro: gadget não é gasto nesta etapa; tentar de novo | 20 s: ponto de uso destacado; 40 s: demonstração fantasma curta do uso | Sim; gadget continua explicado no verbete GU-09 e em TR-09 | 1 min |
| TU-08 | Chegar à primeira parede/módulo destrutível | TU-07 concluído ou pulado | "Isto quebra. Aquilo, não. Observe os materiais." Depois: "Abra a passagem com [TECLA_X]." / "Abra a passagem com [BOTÃO_X]." | Reconhecer o módulo destrutível e abrir a passagem indicada | Sucesso: passagem abre e o jogo avisa do ruído gerado. Erro (tentar o módulo errado): "Este material não quebra assim." sem gastar recurso | 25 s: materiais ganham contorno diferenciado (forma + cor) | Sim; aprofundamento em TR-10 | 1 min |
| TU-09 | Primeiro som tático relevante na minioperação (passos, porta, gadget) | TU-08 concluído ou pulado; minioperação iniciada | "Ouça: passos à esquerda." (direção real do som) Depois: "O indicador mostra a direção do som." | Virar-se para a origem do som ou confirmar pelo indicador visual | Sucesso: ameaça localizada e nomeada. Erro: aliado de IA cobre e o som se repete uma vez, mais claro | 15 s: indicador visual reforçado; a IA aliada marca a direção | Sim; indicador pode ser ligado/desligado nas configurações | 1 min 30 s |
| TU-10 | Primeira decisão de equipe na minioperação | TU-09 concluído ou pulado | "Marque o ponto para a equipe: [TECLA_X]." / "Marque o ponto para a equipe: [BOTÃO_X]." Depois: "Você não precisa de voz. Marcações bastam." | Marcar um ponto; ver a IA aliada responder | Sucesso: aliado confirma e se move. Erro: marcação pode ser refeita sem custo | 25 s: ponto sugerido pulsa; a IA propõe e espera confirmação | Sim; comunicação aprofundada em TR-12 | 45 s |

### 3.2 Tutoriais tardios e de sistemas (TU-11 a TU-16)

Disparados quando o sistema abre de verdade (seção 7), nunca despejados no menu inicial.

| ID | Gatilho | Pré-condição | Texto de tela exato (PC / Android) | Ação esperada | Feedback de sucesso / erro | Timeout e dica progressiva | Pode pular? Como | Tempo guiado |
|---|---|---|---|---|---|---|---|---|
| TU-11 | Primeira escolha de operador/função | Minioperação concluída ou pulada | "Cada função ajuda a equipe de um jeito. Escolha uma para testar." Depois, por função `[HIPÓTESE — confirmar com João]`: "Reconhecimento: observe e marque." / "Entrada: abra caminho com a equipe." / "Contenção: segure rotas." / "Suporte: proteja e socorra." | Escolher uma função e ver seu gadget em ação numa situação curta | Sucesso: função testada sem compromisso; pode trocar na próxima. Erro: não há escolha errada; o jogo diz isso | Sem timeout; tela espera a escolha, com "decidir depois" | Sim: "decidir depois" mantém função padrão provisória | 1 min 30 s |
| TU-12 | Primeira destruição que muda a rota (abrir passagem entre cômodos/andares) | TU-08 concluído ou pulado; sistema liberado | "Abrir aqui cria uma rota nova — e faz ruído." Depois: "Avise a equipe com uma marcação antes de abrir." | Marcar, abrir a passagem e atravessar com cobertura da IA | Sucesso: rota nova usada pela equipe. Erro (abrir sem marcar): IA reage ao ruído e o feedback explica a ordem ideal, sem punição | 30 s: rota resultante é desenhada na planta como prévia | Sim; aprofundamento em TR-10 e TR-17 | 1 min 30 s |
| TU-13 | Primeiro gadget ou operador novo desbloqueado/conhecido | Desbloqueio ou primeiro acesso ao item | "Novo gadget: [nome]. Teste aqui, sem gastar o seu." (nome real quando a lista fechar) | Testar o gadget em situação preparada de 1 minuto | Sucesso: gadget entendido e verbete aberto. Erro: repete a situação, sem custo | 20 s: demonstração fantasma; depois, liberdade | Sim: "testar depois" guarda o convite no guia | 1 min |
| TU-14 | Primeira entrada no multiplayer (antes de buscar partida) | Jogador escolhe multiplayer pela primeira vez | "Antes da primeira partida: três combinados." Depois, um por vez: "Marque e comunique. Voz é opcional." / "Respeite a equipe. Erros acontecem." / "Silencie, bloqueie e denuncie aqui: [BOTÃO_X]." (ícones reais na interface) | Ler os três combinados e localizar silenciar/bloquear/denunciar numa tela de exemplo | Sucesso: jogador sabe se proteger de toxicidade antes de precisar. Erro: não há erro; é leitura guiada | Sem timeout; avança por confirmação do jogador | Parcial: os combinados podem ser encurtados, mas localizar silenciar/bloquear/denunciar é mostrado uma vez (pode ser revisto depois) | 1 min |
| TU-15 | Primeira fila/partida com outros jogadores `[HIPÓTESE — confirmar com João]` (fila de estreia/colocação suave) | TU-14 visto | "Suas primeiras partidas são com outros iniciantes." Depois: "Sair no meio prejudica a equipe. Se precisar sair, use [TECLA_X]/[BOTÃO_X]." | Entrar na fila de estreia sabendo o que esperar | Sucesso: expectativa calibrada, sem medo de rebaixamento público. Erro: não se aplica | Sem timeout | Sim, se a fila de estreia for opcional; a regra de abandono é mostrada uma vez | 1 min 30 s |
| TU-16 | Fim da primeira operação/partida completa (revisão) | Primeira operação contra IA ou partida concluída | "Veja o que aconteceu: toque nos eventos." Depois: "O guia explica cada sistema. O treinamento pratica." | Abrir a revisão, tocar num evento e ver o atalho para verbete/treinamento | Sucesso: jogador sabe onde aprender mais sozinho. Erro: não se aplica | Sem timeout; fecha quando quiser | Sim: fechar a revisão; ela fica acessível no histórico | 1 min |

### 3.3 Conferência de tempos

- TU-01 a TU-10: 60 + 45 + 45 + 60 + 60 + 45 + 60 + 60 + 90 + 45 = **570 s = 9 min 30 s** de instrução guiada dentro da janela de onboarding de 20 minutos.
- TU-11 a TU-16: 90 + 90 + 60 + 60 + 90 + 60 = **450 s = 7 min 30 s**, espalhados pelo uso real (não são uma sessão só).
- **Total dos 16 tutoriais: 570 + 450 = 1 020 s = 17 minutos** de instrução guiada ao longo de toda a aprendizagem inicial, pelo método da seção 2.1.


---

## 4. Tutorial contextual ou forçado: quando cada um

### 4.1 Núcleo definitivo

| Tipo | Quando usar | Exemplos | Regras |
|---|---|---|---|
| **Contextual** (padrão) | A ação nasce da situação; o jogador está no controle e pode ignorar por um tempo | TU-03 diante da porta, TU-09 no primeiro som, TU-13 ao conhecer um gadget | Não pausa o mundo contra IA em dificuldade de aprendizagem; some ao concluir; se ignorado, vira ícone discreto e pode voltar uma vez |
| **Guiado** (sequência curta) | Primeiros minutos e sistemas que exigem ordem (mirar antes de atirar; marcar antes de abrir parede) | TU-01 a TU-08, TU-12 | Ambiente seguro, sem ameaça real; cada passo destrava o próximo; pular continua visível |
| **Forçado** (exceção rara) | Só onde ignorar gera dano a outros ou quebra uma regra social/de segurança | Localizar silenciar/bloquear/denunciar em TU-14; regra de abandono em TU-15 | Dura segundos, explica o porquê, nunca é exame de habilidade e nunca se repete depois de visto |

Nada de tutorial forçado de habilidade: quem sabe, pula; quem não sabe, aprende sem plateia. No multiplayer, nenhum tutorial novo aparece no meio de uma partida com desconhecidos — sistema novo se aprende contra IA, no treinamento ou no guia, antes.

---

## 5. Se o jogador errar repetidamente: ajuda escalonada

### 5.1 Núcleo definitivo

Erro repetido é sinal de que o ensino falhou, não o jogador. Escala de ajuda, sempre sem punição, sem registro negativo e sem expor o jogador à equipe:

| Nível | Disparo provisório | O que o jogo faz |
|---|---|---|
| 0 | Primeira tentativa | Só o texto curto do comando |
| 1 | Timeout da tabela (15–30 s) ou 2 erros iguais | Dica visual: contorno, seta ou ícone pulsante no ponto certo |
| 2 | Mais 2 erros ou novo timeout | Dica explicativa curta ("rajadas curtas controlam o recuo") + demonstração fantasma quando aplicável |
| 3 | Persistência do erro | O mundo facilita: IA inimiga desacelera/para de avançar, aliado de IA assume a parte difícil e deixa a ação ensinada para o jogador, janela de reação aumenta |
| 4 | Ainda assim não sai | O jogo oferece, sem insistir: ligar assistência (mira, indicador de áudio), ajustar sensibilidade/layout, praticar no treinamento correspondente (TR-xx) ou pular este passo e seguir |

Regras: a ajuda recua sozinha quando o jogador acerta (não vira muleta permanente nem some de repente no meio da ação); nenhuma ajuda é vendida; nenhuma ajuda aparece para outros jogadores; cair na minioperação gera socorro da IA e retorno ao ponto de aprendizagem, nunca tela de fracasso. Se o padrão de erro sugerir problema de entrada (ex.: toques falhando no Android), o jogo sugere revisar tamanho/posição dos botões — uma vez, com atalho direto para o ajuste.

---

## 6. Pular, recuperar, reativar e resetar

### 6.1 Pular

- Botão "Pular" visível desde o primeiro segundo, no mesmo lugar em todos os tutoriais, sem contagem regressiva e sem texto de culpa ("tem certeza? você vai se arrepender" é proibido neste desenho).
- Pular um passo não pula os seguintes automaticamente; pular tudo é uma opção separada e clara ("Pular todos os tutoriais").
- No Android, o botão de pular é um alvo de toque confortável (valor provisório: pelo menos o equivalente a 48 dp) e fica longe dos botões de ação para não ser tocado por acidente — nem escondido, nem armadilha.

### 6.2 Recuperar depois de pular

Quem pulou recupera o conteúdo por três caminhos equivalentes:

1. **Guia:** cada TU-xx tem verbete correspondente (GU-xx) com resumo, comandos PC/Android e vídeo/demonstração curta se houver.
2. **Treinamento:** o treinamento que aprofunda a habilidade (mapa na seção 8) ensina do zero, sem pressupor o tutorial.
3. **Contexto:** se um sistema nunca foi usado de verdade (ex.: gadget nunca acionado após algumas operações), o tutorial contextual correspondente pode reaparecer **uma vez**, de forma discreta e dispensável para sempre.

### 6.3 Reativar e resetar nas configurações

Em Configurações → Tutoriais:

- **Rever um tutorial** (lista TU-01 a TU-16 com nome simples, ex.: "Mover e agachar"), que roda a situação isolada sem afetar progresso;
- **Reativar dicas contextuais** (liga/desliga os lembretes de sistemas não usados);
- **Resetar tutoriais** (volta todos ao estado "não visto", para quem quer refazer o onboarding ou emprestar o aparelho/conta);
- **Modo experiente** (o atalho da seção 2.2), ligável e desligável.

Resetar tutorial nunca apaga progresso, medalhas, desbloqueios ou configurações de acessibilidade.

---

## 7. Tutoriais de sistemas tardios

### 7.1 Núcleo definitivo

Sistema novo se ensina **quando abre e onde é usado**, nunca em despejo antecipado:

- **Gatilho é o primeiro uso real** (TU-11 a TU-16 são o molde): operador/função novo, gadget novo, destruição que muda rota, multiplayer, revisão pós-partida — e qualquer sistema futuro segue o mesmo desenho: situação curta e segura, um comando novo, teste sem gastar recurso, verbete aberto ao final.
- **Contra IA ou em ambiente de instrução**, mesmo que o sistema seja do multiplayer: ninguém estreia um gadget sob pressão de desconhecidos.
- **Sem custo de estreia:** testar não gasta o item, não consome tentativa e não entra em estatística pública.
- **Convite, não interrupção:** se o sistema abre no meio de uma operação, o tutorial espera o fim ou vira convite no menu ("Novo gadget: testar em 1 minuto?"), dispensável e guardado no guia.
- **Progressão não refém de tutorial:** desbloquear algo não exige concluir o tutorial dele; concluir o tutorial não é vendido nem acelerado por pagamento (ver [progressão e dificuldade](05-progressao-e-dificuldade.md)).

---

## 8. Mapa tutorial → treinamento → verbete

### 8.1 Núcleo definitivo

| Tutorial | Aprofunda em | Verbete |
|---|---|---|
| TU-01 Mover e agachar | TR-01 | GU-03, GU-04 |
| TU-02 Olhar, mirar, sensibilidade | TR-02 | GU-02 |
| TU-03 Interagir | TR-03 | GU-01 |
| TU-04 Atirar e recuo | TR-04 | GU-06 |
| TU-05 Recarregar em cobertura | TR-05 | GU-08 |
| TU-06 Objetivo e planta | TR-06, TR-07 | GU-20, GU-22 |
| TU-07 Primeiro gadget | TR-09 | GU-09 |
| TU-08 Destruição básica | TR-10 | GU-13 |
| TU-09 Áudio 3D e indicador | TR-11 | GU-25, GU-26 |
| TU-10 Marcação e comunicação | TR-12 | GU-23 |
| TU-11 Função de operador | TR-13 a TR-16 | GU-16 a GU-19 |
| TU-12 Destruição que muda rota | TR-10, TR-17 | GU-14, GU-19 |
| TU-13 Gadget/operador novo | TR-09 ou TR-13 a TR-16 | GU-09 ou GU-16 a GU-19 |
| TU-14 Etiqueta e anti-toxicidade | TR-12 | GU-23, GU-28, GU-29 |
| TU-15 Fila de estreia `[HIPÓTESE — confirmar com João]` | TR-18, TR-24 | GU-27, GU-36 |
| TU-16 Revisão pós-operação | TR-18, TR-24 | GU-22, GU-31 |

Balística aplicada (TR-08/GU-07) não tem tutorial inicial próprio de propósito: entra como aprofundamento quando o jogador já atira com conforto, para não sobrecarregar os primeiros minutos.

---

## 9. Acessibilidade dos textos e das instruções

### 9.1 Núcleo definitivo

- **Tamanho e contraste:** fonte dos textos de tutorial ajustável em pelo menos três tamanhos, com fundo semitransparente opcional e contraste alto; texto nunca só sobre imagem clara sem reforço.
- **Um comando por vez**, frases curtas, verbo primeiro, nome do comando sempre igual ao do remapeamento — se o jogador remapeou, o tutorial mostra a tecla/botão **dele**, não o padrão.
- **Legendas** para falas e sons táticos relevantes, com direção quando o som é informação ("[passos à esquerda]").
- **Indicadores visuais equivalentes ao áudio 3D** ensinados em TU-09 e sempre disponíveis no treinamento e contra IA; regra no competitivo em aberto (pendência 8).
- **Ícone + texto + posição:** nenhuma instrução depende só de cor; botões do Android têm ícone, rótulo opcional e tamanho/posição/opacidade editáveis, com alvo essencial provisório de pelo menos 48 dp.
- **Ritmo:** tutoriais não têm relógio que reprova; janelas de reação podem ser ampliadas; pausa disponível a qualquer momento fora do multiplayer ao vivo; interrupção no Android pausa com segurança.
- **Assistência de mira** `[HIPÓTESE — confirmar com João]`, se existir: configurável, mais forte no toque do que no mouse, oferecida (nunca imposta) na ajuda escalonada.
- **Leitura por voz** dos textos de tutorial e verbetes se a plataforma permitir `[HIPÓTESE — confirmar com João]`; enquanto isso, textos curtos e fonte grande são a garantia mínima.
- Configurações de acessibilidade são alcançáveis **de dentro** do tutorial (ícone fixo), sem abandonar a situação.

---

## 10. Pendências `[CONFIRMAR COM JOÃO]`

1. `[CONFIRMAR COM JOÃO]` **Pergunta:** Quais são os controles exatos no PC e no Android (teclas, botões do mouse, botões virtuais e posições iniciais)? **Por que importa:** todos os textos de tela usam `[TECLA_X]`/`[BOTÃO_X]`; o remapeamento precisa refletir nos textos. **Valor provisório:** marcadores, um comando por instrução, layout Android editável.
2. `[CONFIRMAR COM JOÃO]` **Pergunta:** Qual é a lista final de operadores, funções e gadgets — e qual gadget/operador estreia no tutorial (TU-07/TU-11)? **Por que importa:** fecha os textos que hoje dizem "o gadget" e os nomes das funções. **Valor provisório:** funções Reconhecimento, Entrada, Contenção e Suporte; gadget genérico por categoria.
3. `[CONFIRMAR COM JOÃO]` **Pergunta:** Quais modos estão confirmados e qual é o tamanho das equipes e a duração-alvo das partidas? A minioperação do onboarding usa qual modo contra IA? **Por que importa:** define TU-09/TU-10, a curva até o multiplayer e os tempos da janela de 10–20 min. **Valor provisório:** minioperação curta contra IA com aliados competentes.
4. `[CONFIRMAR COM JOÃO]` **Pergunta:** Haverá fila de estreia/partida de colocação para iniciantes no multiplayer? É opcional? Quantas partidas dura? **Por que importa:** TU-15 inteiro depende disso. **Valor provisório:** fila de estreia suave, sem rebaixamento público, como hipótese rotulada.
5. `[CONFIRMAR COM JOÃO]` **Pergunta:** Existe exigência mínima antes do multiplayer (tutoriais, treinamento ou partidas contra IA) ou é só recomendação? **Por que importa:** muda o que pode ser pulado e a redação de TU-14/TU-15. **Valor provisório:** recomendação forte, sem tranca; só TU-14 tem passo mostrado uma vez.
6. `[CONFIRMAR COM JOÃO]` **Pergunta:** Há fogo amigo? E dano a aliados por destruição/gadget? **Por que importa:** se houver, precisa de tutorial contextual próprio antes do multiplayer e muda TU-12. **Valor provisório:** não ensinado por não estar definido; se existir, entra como TU novo no molde da seção 7.
7. `[CONFIRMAR COM JOÃO]` **Pergunta:** Como funcionam voz e texto no multiplayer (quem pode falar com quem, moderação, denúncia, bloqueio) e a partir de que idade/consentimento? **Por que importa:** TU-14 ensina etiqueta e autoproteção; a promessa precisa bater com a ferramenta real. **Valor provisório:** voz opcional, marcações bastam, silenciar/bloquear/denunciar ensinados antes da primeira partida.
8. `[CONFIRMAR COM JOÃO]` **Pergunta:** Assistência de mira e indicadores visuais de áudio valem no multiplayer competitivo, só em modos casuais/contra IA, ou com limites? **Por que importa:** TU-04/TU-09 ensinam os dois como ferramentas legítimas; a regra competitiva precisa ser transparente. **Valor provisório:** sempre liberados em tutorial, treinamento e contra IA.
9. `[CONFIRMAR COM JOÃO]` **Pergunta:** Qual mapa/ambiente recebe o onboarding e a minioperação? Se for o mapa de favela, como garantir tratamento respeitoso e sem estereótipo também nos textos do tutorial? **Por que importa:** ambiente de aprendizagem precisa ser legível e editorialmente cuidado. **Valor provisório:** ambiente de instrução fictício e neutro; favela como bairro fictício respeitoso, moradores nunca como ameaça.
10. `[CONFIRMAR COM JOÃO]` **Pergunta:** Qual é o modelo de progressão/monetização que pode aparecer durante o onboarding (desbloqueios, ofertas)? **Por que importa:** este desenho proíbe venda e urgência dentro do tutorial; qualquer exceção precisa ser decisão explícita. **Valor provisório:** nada é vendido nem anunciado nos tutoriais; desbloqueio não exige tutorial nem pagamento para aprender.
11. `[CONFIRMAR COM JOÃO]` **Pergunta:** Quais os requisitos mínimos de Android/PC e o tamanho mínimo de alvo de toque do layout padrão? **Por que importa:** ergonomia dos botões, legibilidade dos textos e desempenho da minioperação no aparelho mínimo. **Valor provisório:** alvo essencial de pelo menos 48 dp, layout editável, tutoriais e IA offline.
12. `[CONFIRMAR COM JOÃO]` **Pergunta:** Leitura por voz de tutoriais/verbetes e demonstrações em vídeo curto entram no escopo? **Por que importa:** acessibilidade e recuperação de tutorial pulado. **Valor provisório:** texto curto + fonte ajustável garantidos; voz/vídeo como hipótese.

---

## 11. Resumo para revisão

- **16 tutoriais** (TU-01 a TU-16): 10 iniciais até a autonomia contra IA + 6 tardios/de sistemas, incluindo onboarding do multiplayer com etiqueta e anti-toxicidade (TU-14/TU-15).
- **Tempo guiado total: 17 minutos** (9 min 30 s nos iniciais, dentro da janela de onboarding de 20 minutos; 7 min 30 s nos tardios, espalhados pelo uso), pelo método da seção 2.1 — conferência na seção 3.3.
- Todos puláveis e recuperáveis (guia, [treinamento](02-modo-treinamento.md), configurações), com ajuda escalonada sem punição.
- **12 pendências** `[CONFIRMAR COM JOÃO]` na seção 10.

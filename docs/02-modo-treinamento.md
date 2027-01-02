# OPERAÇÃO SOMBRA — Modo treinamento

> **Base definida:** FPS tático original, em universo próprio, desenvolvido em Godot para **Android e PC**, com operadores originais por função, gadgets táticos, destruição ambiental modular, balística e sistema de armas avançado, movimentação FPS completa, IA de aliados e inimigos, combate tático com interações contextuais, mapas táticos detalhados, modos variados, multiplayer online, interface FPS moderna e áudio 3D espacial. Traços gerais do gênero servem de referência de design; nenhum conteúdo, operador, mapa, nome ou identidade de outro jogo é copiado — tudo aqui é original e ainda não publicado.
>
> **Ainda não fechado** (tratado como hipótese rotulada e listado na seção 11): controles exatos de PC e Android, lista final de operadores e gadgets, modos confirmados, lista de mapas, modelo de progressão/monetização, requisitos mínimos e tamanho das equipes/partidas. Nada disso é apresentado como decisão do João ou do Mateus.
>
> **Como ler:** (a) **núcleo definitivo** — o que vale com a base acima; (b) **hipóteses rotuladas** `[HIPÓTESE — confirmar com João]` apenas onde a especificação segue aberta; (c) **pendências** `[CONFIRMAR COM JOÃO]`, com pergunta exata, motivo e valor provisório adotado.
>
> **Terminologia do pacote:** "treinamento" é o modo dedicado descrito aqui; "tutorial" é o ensino dentro do fluxo de jogo (ver [tutoriais passo a passo](03-tutoriais-passo-a-passo.md)); "guia" é a referência rápida consultável, organizada em "verbetes" (ver [guias de referência](04-guias-de-referencia.md)); "progressão" cobre níveis, desbloqueios e recompensas (ver [progressão e dificuldade](05-progressao-e-dificuldade.md)); "desafio" é uma tarefa repetível e avaliável.
>
> **Identificadores estáveis:** treinamentos `TR-01`…, tutoriais `TU-01`…, verbetes `GU-01`…, desbloqueios `DE-01`…, recompensas `RE-01`…. Verbetes seguem a numeração do arquivo de guias e desbloqueios/recompensas a do arquivo de progressão; as 4 medalhas de maestria receberam IDs `RE-19` a `RE-22` na harmonização do pacote (ver seção 5 e a tabela RE do arquivo 05).
>
> **Entradas:** `[TECLA_X]` (PC), `[BOTÃO_X]` (controle na tela do Android e/ou botão físico) e `[ANALÓGICO_X]` são marcadores para o João mapear nos controles reais. No PC, mirar é com o mouse; no Android, com arrasto na tela e botões virtuais. Todo treinamento precisa ser concluível nas duas plataformas, com o mesmo critério.

---

## 1. Para que serve o treinamento

### 1.1 Núcleo definitivo

O treinamento é um **espaço seguro e opcional** onde o jogador aprende FPS tático sem custo por errar — importante porque o gênero pune iniciante com eliminação rápida, e aprender sob fogo cruzado, com desconhecidos assistindo, afasta quem está começando. Quatro funções, nesta ordem:

1. **Ensinar** cada sistema isoladamente (movimentação, armas/balística, gadgets, destruição, leitura de mapa, comunicação, áudio 3D) antes de exigir combinações.
2. **Dar prática deliberada** contra alvos e IA em dificuldade crescente, antes do multiplayer.
3. **Medir domínio** de forma transparente e opcional.
4. **Servir de laboratório**: modo livre para testar operador, gadget, sensibilidade, layout de botões e configurações de acessibilidade sem afetar partidas ou perfil.

Princípios inegociáveis:

- **Nunca é portão obrigatório para jogar contra IA ou modos solo.** Para o multiplayer, recomenda-se fortemente a curva contra IA (seção 7), mas qualquer exigência mínima é decisão em aberto (pendência 6) — a proposta aqui é recomendar, não trancar.
- **Errar não custa nada.** Sem perda de progresso, sem gasto de recurso do perfil, sem rebaixamento, sem exposição pública de desempenho no treinamento.
- **Uma habilidade nova por vez.** Cada treinamento introduz no máximo um conceito novo.
- **Critério visível antes de começar**, incluindo o critério opcional de medalha.
- **Feedback explica, não julga.** O resultado mostra o que aconteceu e uma sugestão concreta ("você foi ouvido correndo no trecho de madeira; tente agachado"), nunca só "falhou".
- **Respeito ao tempo e à plataforma.** Sessões curtas, saída a qualquer momento sem perder conclusões, duração estimada exibida antes. No Android, treinamentos longos têm pontos de pausa seguros e não exigem sessão contínua.
- **Sem dark patterns.** Nada de retenção predatória, pay-to-win, FOMO, loot box ou pressão de gasto. Medalhas e desbloqueios do treinamento são cosméticos ou de conveniência interna, jamais vantagem comprável ou vantagem de combate exclusiva de quem pagou/treinou. Recomenda-se que treinamento e modos contra IA funcionem **offline e sem conta**.
- **Violência com sobriedade.** O treinamento ensina tática, não glorifica dano: sem câmera de glorificação, sem pontuação extra por eliminação gráfica, sem recompensa maior por matar do que por cumprir o objetivo evitando confronto quando o modo permitir. Alvos de treino são silhuetas/robôs de instrução; civis nunca são alvos — em qualquer mapa, incluindo o mapa de favela, moradores não são inimigos nem cenário de caricatura: é um bairro fictício tratado com respeito, com arquitetura e vida cotidiana verossímeis, sem estereótipo.

### 1.2 O que o treinamento não é

- Não é exame de admissão nem filtro de "merecimento" para jogar.
- Não é fonte farmável de moeda que desequilibre a progressão (seção 8).
- Não substitui o tutorial: quem entra direto numa partida contra IA precisa aprender o essencial no fluxo (ver [03-tutoriais-passo-a-passo.md](03-tutoriais-passo-a-passo.md)). O treinamento aprofunda por sistema e por função de operador.

---

## 2. Estrutura geral: quatro trilhas

### 2.1 Núcleo definitivo

**24 treinamentos** (`TR-01` a `TR-24`), quatro trilhas de seis. A ordem é a recomendada; dentro de uma trilha aberta, o jogador escolhe a ordem (com aviso quando um treinamento depende diretamente do anterior).

| Trilha | Treinamentos | Objetivo | Pré-requisito recomendado | Tempo estimado |
|---|---|---|---|---|
| **Fundamentos** | TR-01 a TR-06 | Mover-se, mirar, interagir, atirar, recarregar e ler a interface — autonomia básica em FPS | Nenhum | 24 min |
| **Intermediário** | TR-07 a TR-12 | Os sistemas táticos: mapa, balística, gadgets, destruição, áudio 3D e comunicação | Fundamentos ou experiência equivalente contra IA | 37 min |
| **Avançado** | TR-13 a TR-18 | Funções de operador e tática de equipe contra IA | Intermediário ou equivalente | 49 min |
| **Maestria** | TR-19 a TR-24 | Precisão, eficiência, rotas, restrições voluntárias e operação integradora | Avançado ou equivalente | 73 min |
| **Total** | **24 treinamentos** | — | — | **183 min (3 h 03)** |

**Método de estimativa:** jogador novo em FPS tático, sem pressa, primeira conclusão de cada treinamento, incluindo leitura, tentativas com erro e tela de resultado; vale para PC e Android (no Android, some-se a adaptação inicial ao toque nos Fundamentos, já incluída na margem). Não é tempo de speedrun nem de medalha máxima. Conferência: 24 + 37 + 49 + 73 = 183 minutos. Ninguém precisa fazer tudo de uma vez: o caminho recomendado antes do multiplayer é Fundamentos + Intermediário (61 min, fracionáveis) mais a curva contra IA da seção 7.

**Regras de abertura:**

- Fundamentos nasce aberto.
- Cada trilha seguinte abre ao concluir **4 dos 6** treinamentos da anterior **ou** atingir o ponto equivalente jogando contra IA/no jogo principal — quem aprende jogando nunca fica trancado fora do treino avançado, e ninguém precisa gabaritar para avançar.
- Conclusão registrada de forma permanente, inclusive offline; sincroniza depois, se houver conta.

### 2.2 Cartão de cada treinamento

Antes de começar, a tela mostra: habilidade ensinada (uma frase), formato do desafio, critério de conclusão, critério de medalha (opcional), tempo estimado, plataforma de entrada detectada (teclado/mouse ou toque, com os comandos já traduzidos dos marcadores) e o que desbloqueia. Durante: objetivo atual em uma frase, contador relevante se houver, saída sempre visível. Sem cronômetro regressivo punitivo em Fundamentos e Intermediário.

### 2.3 Treinamento por sistema e por função

Além das trilhas, o menu do treinamento oferece dois índices que apontam para os mesmos `TR-xx` (sem duplicar conteúdo):

- **Por sistema:** movimentação (TR-01, aprofundada em TR-13 a TR-18), armas e balística (TR-04, TR-05, TR-08), leitura de mapa (TR-07), gadgets (TR-09), destruição (TR-10), áudio 3D (TR-11), comunicação em equipe (TR-12).
- **Por função de operador** `[HIPÓTESE — confirmar com João]`: as funções provisórias são Reconhecimento, Entrada, Contenção e Suporte (TR-13 a TR-16), até a lista final de operadores ser fechada (pendência 2). Cada função tem ainda um desafio repetível próprio (seção 5).


---

## 3. Currículo completo

Nomes de operadores, gadgets, armas e mapas são provisórios ou genéricos até o fechamento das listas (seção 11). Os critérios valem igual no PC e no Android; o que muda é só o comando exibido.

### 3.1 Trilha Fundamentos (TR-01 a TR-06) — 24 min

**Objetivo:** autonomia básica em FPS: mover-se, olhar/mirar, interagir, atirar, recarregar e entender a interface.
**Pré-requisitos:** nenhum.

| ID | Habilidade ensinada | Formato do desafio | Critério de conclusão | Tempo | O que desbloqueia |
|---|---|---|---|---|---|
| TR-01 | Movimentação FPS: andar, correr, agachar, parar com precisão e fazer o mínimo de ruído | Percurso em ambiente de instrução com marcas no chão e trechos de piso diferente (o ruído muda); variação opcional de movimentação avançada `[HIPÓTESE — confirmar com João]` (inclinar-se, deitar, escalar — conforme o conjunto final de movimentos) | Chegar às 5 marcas parando dentro delas; no trecho silencioso, passar agachado sem acionar o sensor de ruído | 3 min | GU-03 (mover-se e ruído) e GU-04 (agachar e espiar) |
| TR-02 | Câmera e mira: mouse no PC, arrasto no Android; ajustar a sensibilidade | Alvos visuais surgem em direções e alturas variadas; apontar para cada um; ao final, tela de ajuste de sensibilidade com teste imediato | Apontar para 6 alvos em sequência e confirmar uma sensibilidade | 3 min | GU-02 (mira e sensibilidade) |
| TR-03 | Interações contextuais: abrir/fechar porta (devagar e rápido), pegar item, ativar objeto, interagir com aliado | Sala de instrução com 4 interações de tipos diferentes, sem ameaça | Realizar as 4 interações | 4 min | GU-01 (controles básicos) |
| TR-04 | Arma principal: mirar pela mira do armamento, atirar em rajadas curtas, sentir o recuo | Estande com alvos de silhueta a distâncias crescentes; o jogo mostra o agrupamento dos disparos | Atingir 8 alvos; agrupamento exibido como informação, não como nota | 4 min | GU-06 (mirar e controlar o recuo) |
| TR-05 | Recarregar, trocar de arma/ferramenta e conferir a munição sem se expor | Sequência atrás de cobertura: atirar, recarregar, trocar, conferir; um sinal sonoro/visual marca "momento seguro" e "momento de risco" | Completar a sequência recarregando só nos momentos seguros (3 de 4) | 5 min | GU-08 (recarregar e trocar de arma) |
| TR-06 | Ler a interface: objetivo, bússola/marcadores, estado da equipe, abrir o guia | Minioperação guiada: seguir o objetivo, consultar um verbete do guia no meio e chegar ao ponto final | Concluir o percurso e abrir o guia ao menos uma vez | 5 min | Trilha Intermediário (com 4 de 6); modo livre já aberto desde o início (DE-01 na progressão) |

Subtotal: 3 + 3 + 4 + 4 + 5 + 5 = **24 min**.

### 3.2 Trilha Intermediário (TR-07 a TR-12) — 37 min

**Objetivo:** os sistemas táticos que diferenciam o gênero: mapa, balística, gadgets, destruição, áudio 3D e comunicação.
**Pré-requisitos recomendados:** Fundamentos ou equivalente.

| ID | Habilidade ensinada | Formato do desafio | Critério de conclusão | Tempo | O que desbloqueia |
|---|---|---|---|---|---|
| TR-07 | Leitura de mapa: rotas, andares, pontos de estrangulamento, rotas de rotação; usar a planta/mapa tático antes e durante | Percurso em mapa de instrução com fase de estudo da planta e fase de execução; escolher entre rotas com vantagens e riscos diferentes | Chegar ao objetivo escolhendo rota viável em pelo menos 4 de 6 trechos e consultar a planta ao menos 2 vezes | 5 min | GU-20 (ler o mapa) |
| TR-08 | Balística aplicada: queda do projétil a distância, penetração por material, diferença entre superfícies | Estande longo com alvos atrás de materiais diferentes (madeira, metal fino, alvenaria — valores provisórios) e a distâncias variadas; o jogo mostra a trajetória após cada disparo | Atingir alvos em 3 materiais e 2 distâncias, prevendo antes se o disparo atravessa | 6 min | GU-07 (balística e materiais) |
| TR-09 | Gadgets táticos por categoria: observar, distrair, bloquear, abrir caminho `[HIPÓTESE — confirmar com João]` (categorias provisórias até a lista final) | Quatro estações, uma por categoria, cada uma com um problema simples que o gadget resolve | Resolver as 4 estações usando o gadget certo | 6 min | GU-09 (gadgets) |
| TR-10 | Destruição ambiental modular: o que quebra, o que não quebra, ruído e exposição ao abrir passagem, segurança estrutural | Ambiente de instrução com paredes/pisos de módulos diferentes; abrir uma passagem útil e reconhecer uma que seria má ideia (expõe a equipe ou compromete a estrutura) | Abrir a passagem indicada e identificar corretamente a passagem perigosa sem abri-la | 6 min | GU-13 (destruição modular) e GU-14 (abrir rotas) |
| TR-11 | Áudio 3D como informação: direção e distância de passos, disparos, portas e gadgets; superfícies soam diferente | Sala escura/cega de instrução: sons surgem em direções variadas e o jogador aponta a origem; depois, o mesmo com os indicadores visuais equivalentes ligados (acessibilidade, seção 9) | Apontar a direção correta em 6 de 8 sons (vale com áudio, com indicador visual ou com os dois) | 7 min | GU-25 (áudio 3D) e GU-26 (indicadores visuais de som) |
| TR-12 | Comunicação em equipe: marcações no mapa/mundo, comandos rápidos, voz e texto, etiqueta básica | Exercício com aliados de IA: marcar um ponto, pedir cobertura, avisar uma rota e confirmar um plano usando só marcações e comandos rápidos (voz é opcional) | Completar os 4 atos de comunicação; a IA responde e executa | 7 min | Trilha Avançado (com 4 de 6); GU-23 (marcar e mensagens rápidas) |

Subtotal: 5 + 6 + 6 + 6 + 7 + 7 = **37 min**.

### 3.3 Trilha Avançado (TR-13 a TR-18) — 49 min

**Objetivo:** funções de operador e tática de equipe, sempre primeiro contra IA aliada e inimiga em dificuldade controlada.
**Pré-requisitos recomendados:** Intermediário ou equivalente.
**Funções** `[HIPÓTESE — confirmar com João]`: Reconhecimento, Entrada, Contenção e Suporte são funções provisórias de trabalho; nomes, operadores e gadgets finais dependem da lista fechada (pendência 2). Se a lista final tiver outras funções, cada uma ganha um treinamento no mesmo molde de TR-13 a TR-16.

| ID | Habilidade ensinada | Formato do desafio | Critério de conclusão | Tempo | O que desbloqueia |
|---|---|---|---|---|---|
| TR-13 | Função Reconhecimento: observar sem ser visto, marcar posições, relatar e recuar | Infiltrar uma área patrulhada por IA, marcar 3 pontos de interesse e sair sem confronto | Marcar os 3 pontos e sair; ser detectado não reprova — só muda o feedback | 7 min | GU-16 (operadores por função) e GU-17 (reconhecimento, exemplo provisório) |
| TR-14 | Função Entrada: preparar e executar a entrada coordenada num cômodo (observar, distrair/abrir, entrar com cobertura da IA) | Cômodo defendido por IA em dificuldade baixa, com aliados de IA executando o plano do jogador | Tomar o cômodo com a equipe de IA ativa (ninguém precisa "sobreviver perfeito") | 8 min | GU-16 (operadores por função) e GU-18 (abertura, exemplo provisório) |
| TR-15 | Função Contenção: defender posição, controlar rotas, saber quando rotacionar | Defesa de um ponto contra ondas curtas de IA, com um evento que força a rotação para uma segunda posição | Manter o ponto nas 3 ondas ou rotacionar e retomar | 8 min | GU-15 (defender vãos) e GU-16 (operadores por função) |
| TR-16 | Função Suporte: proteger quem executa a tarefa, reabastecer, socorrer aliado caído, cobrir a retirada | Escoltar um aliado de IA que executa uma tarefa lenta; socorrê-lo uma vez sob cobertura | Tarefa do aliado concluída e socorro realizado | 8 min | GU-19 (sinergia de equipe) |
| TR-17 | Combate tático combinado: ângulos, fogo cruzado, uso de destruição e gadget na mesma jogada, decisão com informação incompleta | Cenário com duas ameaças simultâneas e informação parcial; várias soluções válidas | Concluir o objetivo por qualquer solução | 9 min | GU-19 (sinergia de equipe) e GU-22 (objetivo da rodada); variação "informação mínima" |
| TR-18 | Operação completa contra IA: planejar na planta, executar com a equipe de IA, adaptar quando o plano quebra | Missão curta e completa em mapa de instrução, com objetivo principal e um secundário opcional | Concluir o objetivo principal | 9 min | Trilha Maestria (com 4 de 6); GU-36 (treinar contra IA antes do online) |

Subtotal: 7 + 8 + 8 + 8 + 9 + 9 = **49 min**.

### 3.4 Trilha Maestria (TR-19 a TR-24) — 73 min

**Objetivo:** domínio fino e otimização, para quem já joga bem e quer se aprofundar. Tudo opcional; nenhuma recompensa daqui dá vantagem de combate.
**Pré-requisitos recomendados:** Avançado ou equivalente.

| ID | Habilidade ensinada | Formato do desafio | Critério de conclusão | Tempo | O que desbloqueia |
|---|---|---|---|---|---|
| TR-19 | Precisão extrema: alvos pequenos, móveis e distantes, controle de recuo sustentado | Estande avançado com tentativas ilimitadas e pontuação mínima de conclusão exibida antes | Atingir a pontuação mínima | 10 min | Medalha de precisão (cosmética, `RE-19`) |
| TR-20 | Eficiência: cumprir o objetivo gastando pouco (munição, gadgets, ruído) | Repetir um cenário conhecido com metade dos recursos habituais | Concluir o objetivo | 10 min | Medalha de eficiência (cosmética, `RE-20`) |
| TR-21 | Rotas e rotação: caminho ótimo entre pontos do mapa, atalhos criados por destruição | Percurso longo em mapa completo de instrução; concluir e depois melhorar o próprio registro | Concluir o percurso (tempo é só registro pessoal) | 12 min | Registro pessoal de rota/tempo |
| TR-22 | Restrição voluntária escolhida pelo jogador (ex.: sem gadget, sem correr, só observação e marcação, objetivo sem eliminar ninguém quando o cenário permitir) | Cenário conhecido com a regra extra escolhida | Concluir com a restrição escolhida | 12 min | Medalha de restrição (cosmética, `RE-21`) |
| TR-23 | Improvisação: eventos controlados mudam o cenário (rota bloqueada, destruição inesperada, aliado de IA fora de posição) | Operação contra IA com eventos anunciados como possíveis, dentro de limites justos | Concluir o objetivo principal | 14 min | Variação de eventos liberada no modo livre |
| TR-24 | Operação final integradora: todas as habilidades, equipe de IA, várias soluções; ponte para o multiplayer | Operação completa em mapa detalhado, com planejamento, execução e revisão pós-operação guiada | Concluir por qualquer solução e ver a revisão | 15 min | Medalha de maestria (cosmética, `RE-22`) |

Subtotal: 10 + 10 + 12 + 12 + 14 + 15 = **73 min**.

**Conferência geral:** 24 + 37 + 49 + 73 = **183 minutos (3 h 03)** para os 24 treinamentos, pelo método da seção 2.1.

---

## 4. Desafios repetíveis e variação anti-repetição

### 4.1 Núcleo definitivo

Todo treinamento concluído vira um **desafio repetível**: pode ser refeito quantas vezes o jogador quiser, sem custo, sem limite diário e sem recompensa que exija repetição compulsiva. A variação anti-repetição muda o problema, não só a decoração:

| Eixo de variação | Como funciona | Exemplo |
|---|---|---|
| Disposição | Alvos, patrulhas e objetos mudam de posição dentro de limites justos e anunciados | Em TR-11, a ordem e a direção dos sons mudam a cada tentativa |
| Rota | O objetivo fica, o caminho recomendado muda (porta trancada, módulo já destruído) | Em TR-07, uma rota nasce bloqueada e exige rotação |
| Objetivo secundário opcional | Um extra que não reprova quem ignora | "Conclua sem ser ouvido" em TR-13 |
| Restrição voluntária | Regra extra escolhida pelo jogador (base de TR-22) | "Sem gadget de observação" |
| Pressão gradual | IA um pouco mais atenta/rápida, sempre em degraus anunciados, nunca salto escondido | Patrulha de TR-13 em três níveis de atenção |
| Função trocada | Refazer o cenário em outra função de operador | Defender em TR-15 o cômodo que se tomou em TR-14 |

Regras: a variação nunca torna o critério de conclusão mais duro sem avisar; o jogador pode travar a variação ("repetir exatamente igual") para praticar um ponto específico; sementes/aleatoriedade são justas (nada de evento impossível) e o resultado mostra qual variação foi jogada.

### 4.2 Desafios por função `[HIPÓTESE — confirmar com João]`

Cada função provisória (Reconhecimento, Entrada, Contenção, Suporte) tem um desafio repetível curto (3–5 min) derivado de TR-13 a TR-16, para aquecimento antes de partidas. Quando a lista final de operadores fechar, cada operador pode herdar o desafio da sua função com o gadget próprio — sem criar conteúdo obrigatório novo.


---

## 5. Avaliação sem punição e medalhas

### 5.1 Núcleo definitivo

- **Concluir é binário e permanente.** Uma vez concluído, um treinamento nunca volta a "não concluído", mesmo que o jogador refaça e vá mal.
- **Não concluir não tira nada:** sem perda de progresso, recurso, nível ou acesso. O jogador pode sair no meio, tentar de novo na hora ou voltar semanas depois.
- **Feedback construtivo e específico** ao fim de cada tentativa: o que deu certo, o ponto onde a tentativa quebrou e **uma** sugestão acionável, com atalho para o verbete do guia correspondente (ex.: "Você foi ouvido no piso de madeira. Verbete GU-03 mostra como o ruído muda por superfície.").
- **Revisão pós-tentativa** nos treinamentos avançados: linha do tempo simples dos eventos (detecção, disparo, gadget, destruição) para o jogador entender a própria jogada. Sem ranking público dessa revisão.
- **Medalhas por domínio, opcionais:** três degraus por treinamento (conclusão, domínio, maestria), com critérios exibidos antes. Medalha é registro pessoal e cosmético; não abre vantagem de combate, não expira, não é vendida e não aparece para outros jogadores sem o jogador escolher mostrar.
- **Sem comparação forçada:** nada de tabela pública de treinamento, percentil ou "você está abaixo da média". Comparação, se existir um dia, é opt-in e entre amigos (decisão fora deste arquivo).

### 5.2 Critérios de medalha (molde)

| Degrau | Significado | Exemplo em TR-13 (Reconhecimento) |
|---|---|---|
| Conclusão | Cumpriu o critério do cartão | Marcou os 3 pontos e saiu |
| Domínio | Cumpriu com folga ou técnica limpa | Sem ser detectado |
| Maestria | Cumpriu com a restrição/eficiência do cartão | Sem ser detectado e sem usar gadget |

O molde se repete: conclusão = objetivo; domínio = objetivo com qualidade (sem detecção, sem dano, com precisão); maestria = objetivo com restrição ou eficiência. Tempo só entra como critério de medalha onde faz sentido tático (rotação, TR-21), nunca como pressão genérica.

---

## 6. Modo livre / prática

### 6.1 Núcleo definitivo

Ambiente de instrução aberto, sem objetivo obrigatório, onde o jogador:

- escolhe operador/função, armas e gadgets já conhecidos (e testa os que ainda não usou, sem precisar desbloqueá-los para experimentar aqui — experimentar não é vantagem em partida);
- invoca alvos, patrulhas de IA em níveis de atenção, aliados de IA e módulos destrutíveis, e reseta tudo com um comando;
- testa sensibilidade, layout de botões do Android, indicadores de áudio e demais acessibilidades com efeito imediato;
- pratica uma jogada específica (uma entrada, uma rotação, uma abertura de parede) repetindo o mesmo arranjo;
- entra sozinho ou, se o multiplayer permitir, com amigos em sessão privada de prática `[HIPÓTESE — confirmar com João]`.

O modo livre nasce aberto e completo desde o início (DE-01 no arquivo de progressão): experimentar operador, gadget e destruição aqui nunca é prêmio de quem treinou. Os treinamentos apenas recomendam arranjos prontos dentro dele (ex.: após TR-10, um arranjo de destruição; após TR-23, a variação de eventos), sem trancar ferramenta alguma.

---

## 7. Curva contra IA antes do multiplayer

### 7.1 Núcleo definitivo

FPS tático online é hostil para estreante: morte rápida, pouco tempo de tela, equipe desconhecida. A curva proposta protege a aprendizagem sem trancar o jogador:

1. **Fundamentos + Intermediário** do treinamento (61 min fracionáveis) — ou o equivalente aprendido no tutorial e em partidas contra IA.
2. **Operações contra IA** em dificuldade crescente e anunciada (IA aliada competente desde o início, para o jogador aprender o ritmo de equipe; IA inimiga começando lenta e pouco precisa, subindo em degraus visíveis).
3. **Multiplayer com outros iniciantes** `[HIPÓTESE — confirmar com João]`: fila de estreia/partida de colocação suave, sem rebaixamento público, até o jogador se sentir pronto ou completar um número pequeno de partidas (pendência 6).
4. **Multiplayer geral**, com o treinamento e o guia sempre a um toque de distância no menu.

Em todas as etapas: sair de uma partida contra IA não pune; no multiplayer, as regras de abandono e etiqueta são ensinadas antes (ver [tutoriais](03-tutoriais-passo-a-passo.md)), não descobertas por punição. A IA nunca é apresentada como "fácil demais para valer": concluir contra IA conta como progresso legítimo.

---

## 8. Conexão com tutorial, guia e progressão

### 8.1 Núcleo definitivo

- **Tutorial → treinamento:** cada tutorial do fluxo (TU-xx) termina indicando o treinamento que aprofunda aquela habilidade ("Quer praticar? TR-11 treina exatamente isso"). Nenhum tutorial exige treinamento prévio.
- **Treinamento → guia:** concluir um treinamento abre o verbete correspondente (GU-xx) já marcado como lido na prática; o verbete traz o resumo, os comandos nas duas plataformas e o atalho de volta ao treinamento.
- **Treinamento → progressão:** concluir treinamentos e medalhas alimenta apenas recompensas cosméticas e de conveniência (medalhas cosméticas deste arquivo; DE/RE numerados no arquivo de progressão), nunca poder de combate, moeda premium ou vantagem em partida. Se a progressão geral tiver níveis, o treinamento pode contribuir com uma parcela **com teto** — o suficiente para reconhecer o esforço, insuficiente para virar obrigação farmável (ver [progressão e dificuldade](05-progressao-e-dificuldade.md) e pendência 5).
- **Jogo principal → treinamento:** progresso equivalente no jogo abre trilhas (seção 2.1). Ninguém é forçado a "provar" no treinamento o que já faz jogando.

---

## 9. Acessibilidade

### 9.1 Núcleo definitivo (PC e Android)

- **Remapeamento completo** de teclas no PC e de botões no Android; no Android, **layout de botões editável** (posição, tamanho e opacidade de cada botão virtual), com predefinições para destros/canhotos e alvos de toque grandes — valor provisório: nenhum alvo essencial menor que o equivalente a **48 dp** de lado, com espaçamento que evite toque acidental entre ações opostas (pendência 8).
- **Legendas** para falas e sons relevantes, com identificação de direção quando o som é informação tática.
- **Indicadores visuais equivalentes ao áudio 3D:** direção e intensidade aproximada de passos, disparos e eventos, para quem não ouve ou joga sem fone — ensinados em TR-11 como ferramenta legítima, não como "ajuda menor". O equilíbrio competitivo desse indicador é decisão em aberto (pendência 9); no treinamento ele é sempre liberado.
- **Contraste e alto contraste:** interface, marcadores e contornos de alvo ajustáveis; informação nunca só por cor (forma/ícone acompanham).
- **Ritmo ajustável:** velocidade da IA e janelas de reação dos treinamentos podem ser reduzidas sem invalidar a conclusão (a medalha de maestria pode registrar a configuração usada, sem apagar a conquista).
- **Assistência de mira** `[HIPÓTESE — confirmar com João]`: se existir, é mais forte no Android (toque) do que no PC (mouse), configurável e transparente nas regras do multiplayer (pendência 9). No treinamento, sempre disponível.
- **Texto:** tamanho de fonte ajustável, textos curtos, leitura por voz dos cartões e verbetes se a plataforma permitir `[HIPÓTESE — confirmar com João]`.
- **Pausa e saída** a qualquer momento no treinamento e contra IA; no Android, interrupção (ligação, notificação) pausa com segurança.
- Configurações de acessibilidade ficam **dentro** do treinamento também (testar e ajustar sem sair), não escondidas num menu distante.

---

## 10. Nota de adaptação (se algo da base mudar)

A base definida é FPS tático; esta nota cobre apenas mudanças de escopo ainda possíveis, sem reabrir o gênero:

- **Se um modo for muito diferente** (ex.: modo só de observação/planejamento, ou modo cooperativo narrativo `[HIPÓTESE — confirmar com João]`), ele ganha um treinamento curto próprio no molde TR-13 a TR-16, reaproveitando Fundamentos e Intermediário.
- **Se a lista de operadores for maior**, cada função nova entra como variação de desafio (seção 4.2) antes de virar treinamento numerado novo; IDs existentes nunca são reutilizados.
- **Se um sistema cair** (ex.: destruição reduzida), o treinamento correspondente vira leitura do que restou, mantendo o ID e o verbete, para não quebrar referências do guia e dos tutoriais.
- **Se surgir plataforma nova**, só a camada de comandos muda; critérios, tempos-alvo e medalhas permanecem.

---

## 11. Pendências `[CONFIRMAR COM JOÃO]`

1. `[CONFIRMAR COM JOÃO]` **Pergunta:** Quais são os controles exatos no PC (teclas e botões do mouse para cada ação) e no Android (quais botões virtuais existem e onde nascem)? **Por que importa:** todos os textos de tela e cartões usam `[TECLA_X]`/`[BOTÃO_X]`; sem o mapa real não dá para fechar os textos nem testar ergonomia. **Valor provisório:** marcadores genéricos, um comando por instrução, layout de botões editável.
2. `[CONFIRMAR COM JOÃO]` **Pergunta:** Qual é a lista final de operadores, suas funções e gadgets? As funções provisórias Reconhecimento, Entrada, Contenção e Suporte servem de molde? **Por que importa:** define TR-09, TR-13 a TR-16 e os desafios por função. **Valor provisório:** quatro funções genéricas e gadgets por categoria (observar, distrair, bloquear, abrir caminho).
3. `[CONFIRMAR COM JOÃO]` **Pergunta:** Qual é o conjunto final de movimentação (agachar, deitar, inclinar, escalar, correr com custo de ruído/fôlego)? **Por que importa:** TR-01 e a variação de movimentação avançada dependem disso. **Valor provisório:** andar, correr, agachar e parar; o resto como variação rotulada.
4. `[CONFIRMAR COM JOÃO]` **Pergunta:** Quais modos estão confirmados (solo contra IA, cooperativo, multiplayer competitivo, outros) e qual o tamanho das equipes e a duração-alvo das partidas? **Por que importa:** define a curva da seção 7, TR-18/TR-24 e quanto do treinamento é em equipe. **Valor provisório:** operações contra IA como ponte obrigatória recomendada; equipes e duração em aberto.
5. `[CONFIRMAR COM JOÃO]` **Pergunta:** Qual é o modelo de progressão e monetização? O treinamento pode contribuir com parcela com teto para níveis, só cosméticos? **Por que importa:** impede que treino vire obrigação farmável ou vantagem comprável. **Valor provisório:** só cosméticos/conveniência (RE/DE), contribuição com teto, nada de pay-to-win, loot box ou FOMO.
6. `[CONFIRMAR COM JOÃO]` **Pergunta:** Existe exigência mínima antes do multiplayer (treinamento/partidas contra IA) ou é só recomendação? Haverá fila de estreia/partida de colocação? **Por que importa:** muda a abertura das trilhas e o onboarding do multiplayer. **Valor provisório:** recomendação forte, sem tranca; fila de estreia suave como hipótese.
7. `[CONFIRMAR COM JOÃO]` **Pergunta:** Quais mapas entram no lançamento e qual mapa serve de mapa de instrução do treinamento? Como o mapa de favela será tratado em nome, ambientação e revisão de respeito/estereótipo? **Por que importa:** TR-07, TR-18, TR-21 e TR-24 precisam de mapa real; o mapa de favela exige cuidado editorial explícito. **Valor provisório:** mapa de instrução fictício e neutro; favela como bairro fictício respeitoso, moradores nunca como alvos.
8. `[CONFIRMAR COM JOÃO]` **Pergunta:** Quais os requisitos mínimos de Android e PC e o tamanho mínimo de alvo de toque aceito no layout padrão? **Por que importa:** define complexidade das arenas de treino, tamanho de botões e se o modo livre completo roda no aparelho mínimo. **Valor provisório:** alvo essencial mínimo de 48 dp, layout editável, treinamento e IA offline.
9. `[CONFIRMAR COM JOÃO]` **Pergunta:** Como ficam assistência de mira (Android vs. PC) e indicadores visuais de áudio no multiplayer competitivo — liberados, limitados ou só em modos casuais/contra IA? **Por que importa:** é decisão de equilíbrio e de acessibilidade ao mesmo tempo; o treinamento ensina os dois. **Valor provisório:** sempre liberados no treinamento e contra IA; no competitivo, regra transparente ainda a fechar.
10. ~~IDs das medalhas de maestria~~ **Resolvido na harmonização do pacote:** TR-19 → `RE-19`, TR-20 → `RE-20`, TR-22 → `RE-21`, TR-24 → `RE-22` (medalhas cosméticas, registradas também na tabela RE do [arquivo 05](05-progressao-e-dificuldade.md)). Não é mais pendência para o João.
11. `[CONFIRMAR COM JOÃO]` **Pergunta:** O modo livre aceita sessão privada com amigos? A revisão pós-tentativa pode ser compartilhada por escolha do jogador? **Por que importa:** afeta TR-24, seção 5 e 6. **Valor provisório:** sessão privada como hipótese; revisão só pessoal, compartilhamento opt-in.
12. `[CONFIRMAR COM JOÃO]` **Pergunta:** Leitura por voz de cartões e verbetes entra no escopo (Godot, Android e PC)? **Por que importa:** acessibilidade de texto do treinamento e do guia. **Valor provisório:** textos curtos e fonte ajustável garantidos; voz como hipótese.

---

## 12. Resumo para revisão

- **24 treinamentos** (TR-01 a TR-24) em 4 trilhas de 6: Fundamentos, Intermediário (sistemas táticos), Avançado (funções de operador + equipe contra IA), Maestria.
- **Tempo total estimado: 183 min (3 h 03)** pelo método da seção 2.1; caminho recomendado antes do multiplayer: 61 min fracionáveis + curva contra IA.
- Verbetes referenciados na numeração do arquivo de guias (GU-01 a GU-36 conforme as tabelas) e **4 medalhas** cosméticas de maestria com IDs `RE-19` a `RE-22`; modo livre aberto desde o início (DE-01 na progressão).
- **11 pendências** `[CONFIRMAR COM JOÃO]` na seção 11 (a 12ª, IDs das medalhas, foi resolvida na harmonização).

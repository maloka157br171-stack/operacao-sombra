# OPERAÇÃO SOMBRA — Conquistas detalhadas (via conquista das skins)

> **Regra vigente (arquivo 12):** todas as armas e acessórios liberados desde o primeiro minuto; skins só por tempo, conquista e rank. Este arquivo detalha a via **conquista**: 42 conquistas implementáveis, cada uma entregando uma skin puramente visual.
> Nomes de skins são provisórios e originais, para o Marcos desenhar. Nenhuma skin altera dano, recuo, som ou visibilidade de forma vantajosa.

## Regras que valem para todas

- **Nada expira, nada se compra, progresso nunca regride.** Conquista começada continua de onde parou, para sempre.
- **Via solo equivalente sempre:** cada conquista pode ser completada contra IA ou em treinamento, com o mesmo valor. A coluna "via solo" diz como.
- **Requisito e progresso visíveis antes:** a tela mostra número exato, progresso atual e a skin que entrega.
- **Nenhum requisito prejudica a equipe:** nada de pedir eliminação roubada, abandono, fogo amigo, humilhação de adversário ou jogar contra o objetivo.
- **Contagem por evento de jogo:** o João emite os eventos da coluna "evento"; o sistema de conquistas só escuta e conta. Nenhuma conquista lê estado interno de outro sistema.

## Regras de contagem e anti-farm

1. **Um feito, uma contagem:** o mesmo evento não conta duas vezes para a mesma conquista; eventos diferentes podem avançar conquistas diferentes ao mesmo tempo.
2. **Feito precisa ser útil:** marcação só conta se um aliado (humano ou IA) confirmar ou agir sobre ela; cura/socorro só conta em aliado realmente caído ou ferido; destruição só conta se abrir rota usada pela equipe ou indicada pelo cenário.
3. **Teto por partida:** no máximo 20% do requisito total de uma conquista pode avançar numa única partida ou operação, para nenhuma skin sair de uma sessão de farm. Conquistas de trilha de treinamento e de operação única são exceção declarada.
4. **Sem farm de combinado:** feitos contra o mesmo adversário humano repetido em sequência contam com retorno decrescente (2ª vez metade, 3ª em diante zero na mesma partida). Contra IA não há combinado possível, então vale a regra do teto.
5. **Dificuldade não muda o valor:** feito no fácil conta igual ao feito no difícil. Assistência e acessibilidade nunca reduzem contagem.
6. **Abandono não apaga, mas não avança:** sair no meio mantém o progresso já contado e não conta os feitos da partida abandonada depois da saída.
7. **Anti-toxicidade:** elogio só conta vindo de jogador diferente a cada vez, no máximo 1 por partida por pessoa; denúncia nunca é requisito de conquista.

## Treinamento (7)

| ID | Nome | Requisito exato | Via solo | Evento para o João emitir | Skin entregue | Texto de tela |
|---|---|---|---|---|---|---|
| CQ-01 | Primeiros passos | Concluir TR-01 a TR-06 (trilha Fundamentos) | Já é solo | `treino_concluido(tr_id)` | Camuflagem Areia de Instrução | "Conclua a trilha Fundamentos do treinamento." |
| CQ-02 | Sistemas na mão | Concluir TR-07 a TR-12 (trilha Intermediário) | Já é solo | `treino_concluido(tr_id)` | Camuflagem Grafite de Oficina | "Conclua a trilha Intermediário do treinamento." |
| CQ-03 | Função e equipe | Concluir TR-13 a TR-18 (trilha Avançado) | Já é solo | `treino_concluido(tr_id)` | Uniforme Linha de Frente | "Conclua a trilha Avançado do treinamento." |
| CQ-04 | Maestria completa | Concluir TR-19 a TR-24 (trilha Maestria) | Já é solo | `treino_concluido(tr_id)` | Acabamento Sombra Profunda | "Conclua a trilha Maestria do treinamento." |
| CQ-05 | Tutorial sem pressa | Concluir ou rever TU-01 a TU-10 | Já é solo | `tutorial_concluido(tu_id)` | Emblema Primeira Porta | "Passe pelos dez tutoriais iniciais." |
| CQ-06 | Repetição que ensina | Concluir 15 desafios repetíveis de treinamento em dias diferentes ou sessões diferentes | Já é solo | `desafio_repetivel_concluido` | Camuflagem Trilha Batida | "Complete 15 desafios repetíveis de treinamento." |
| CQ-07 | Restrição voluntária | Concluir TR-22 com 3 restrições diferentes escolhidas por você | Já é solo | `treino_concluido(tr_id, restricao)` | Acabamento Regra Própria | "Vença o treino de restrição de três jeitos diferentes." |

## Domínio de função (7)

| ID | Nome | Requisito exato | Via solo | Evento | Skin | Texto de tela |
|---|---|---|---|---|---|---|
| CQ-08 | Olhos da equipe | 40 marcações confirmadas por aliado jogando de Reconhecimento | Aliado de IA confirma em TR-13 e operações contra IA | `marcacao_confirmada(funcao)` | Camuflagem Vigia do Alto | "40 marcações suas confirmadas pela equipe." |
| CQ-09 | Entrada limpa de função | 25 entradas de cômodo concluídas com a equipe ativa jogando de Entrada | Equipe de IA em TR-14 e operações | `entrada_concluida(funcao)` | Uniforme Brecha Controlada | "25 entradas de cômodo concluídas com a equipe." |
| CQ-10 | Rota segurada | 25 defesas de rota ou ponto mantidas até o fim da onda/rodada jogando de Contenção | Ondas de IA em TR-15 e operações | `defesa_mantida(funcao)` | Camuflagem Muralha Viva | "25 rotas ou pontos defendidos até o fim." |
| CQ-11 | Mão que levanta | 30 socorros ou curas em aliado caído/ferido jogando de Suporte | Aliado de IA em TR-16 e operações | `socorro_realizado(funcao)` | Uniforme Amparo Claro | "30 aliados socorridos ou curados." |
| CQ-12 | Quatro jeitos de jogar | Concluir 5 operações ou partidas com cada uma das 4 funções (20 no total) | Operações contra IA contam igual | `operacao_concluida(funcao)` | Acabamento Quatro Ventos | "5 operações com cada função: 20 no total." |
| CQ-13 | Gadget no momento certo | 40 usos de gadget que geram efeito confirmado (informação, bloqueio, abertura ou distração aproveitada pela equipe) | Estações de TR-09 e operações contra IA | `gadget_efeito_confirmado` | Camuflagem Ferramenta Certa | "40 gadgets com efeito aproveitado pela equipe." |
| CQ-14 | Rota aberta para todos | 20 destruições que abrem rota usada por pelo menos um aliado | Aliado de IA usa a rota em TR-10/TR-17 e operações | `destruicao_rota_usada` | Acabamento Parede Nova | "20 passagens abertas e usadas pela equipe." |

## Cooperação (7)

| ID | Nome | Requisito exato | Via solo | Evento | Skin | Texto de tela |
|---|---|---|---|---|---|---|
| CQ-15 | Objetivo em equipe | 30 objetivos de rodada concluídos com a equipe | Operações contra IA com equipe de IA | `objetivo_equipe_concluido` | Uniforme Objetivo Comum | "30 objetivos concluídos em equipe." |
| CQ-16 | Cobertura que salva | 25 vezes cobrindo aliado enquanto ele executa tarefa, socorre ou recua | Aliado de IA em TR-16 e operações | `cobertura_efetiva` | Camuflagem Escudo Discreto | "25 coberturas que protegeram um aliado." |
| CQ-17 | Plano comunicado | 30 planos ou rotas marcados e confirmados pela equipe antes da execução | IA confirma em TR-12 e operações | `plano_confirmado` | Emblema Rota Combinada | "30 planos marcados e confirmados pela equipe." |
| CQ-18 | Ninguém fica para trás | 20 retiradas ou extrações concluídas com toda a equipe ativa | Equipe de IA em operações | `extracao_equipe_completa` | Uniforme Volta Juntos | "20 extrações com a equipe inteira." |
| CQ-19 | Informação que vira decisão | 30 marcações suas que geram eliminação, objetivo ou mudança de rota da equipe | IA age sobre a marcação em operações | `marcacao_gerou_acao` | Camuflagem Sinal Claro | "30 marcações suas que mudaram a jogada." |
| CQ-20 | Silêncio também comunica | Concluir 10 operações usando só marcações e comandos rápidos, sem voz | Já funciona contra IA; voz nunca é exigida | `operacao_concluida(sem_voz=true)` | Acabamento Gesto Preciso | "10 operações só com marcações e comandos rápidos." |
| CQ-21 | Equipe nova, mesmo cuidado | Concluir 15 partidas ou operações com pelo menos um jogador iniciante na equipe | Operação contra IA conta como equipe mista para este fim | `operacao_concluida(com_iniciante=true)` | Uniforme Boas-Vindas | "15 operações ao lado de quem está começando." |

## Exploração (7)

| ID | Nome | Requisito exato | Via solo | Evento | Skin | Texto de tela |
|---|---|---|---|---|---|---|
| CQ-22 | Mapa conhecido | Visitar todos os sites e rotas nomeadas de um mapa | Modo livre ou operação contra IA no mapa | `rota_visitada(mapa, rota)` | Camuflagem Planta Viva | "Conheça todos os sites e rotas de um mapa." |
| CQ-23 | Todos os mapas | Completar CQ-22 em cada mapa disponível | Idem, mapa a mapa | `mapa_explorado(mapa)` | Acabamento Território Mapeado | "Explore por completo cada mapa do jogo." |
| CQ-24 | Guia aplicado | Ler 15 verbetes GU e concluir o treinamento ligado a cada um | Já é solo | `guia_lido(gu_id)` + `treino_concluido` | Emblema Página Marcada | "Leia 15 verbetes e pratique cada um no treino." |
| CQ-25 | Rotas alternativas | Concluir o mesmo objetivo por 3 rotas diferentes | Operações contra IA e modo livre | `objetivo_concluido(rota)` | Camuflagem Três Caminhos | "Chegue ao mesmo objetivo por três rotas." |
| CQ-26 | Ouvido treinado | Acertar a direção de 50 sons táticos em TR-11 e operações (vale áudio, indicador visual ou os dois) | TR-11 já é solo | `som_direcao_correta` | Acabamento Eco Localizado | "50 sons táticos localizados pela direção." |
| CQ-27 | Materiais conhecidos | Acertar a previsão de penetração em 30 disparos de TR-08 e operações | TR-08 já é solo | `previsao_material_correta` | Camuflagem Madeira e Metal | "30 previsões certas sobre o que o disparo atravessa." |
| CQ-28 | Revisão que ensina | Abrir a revisão pós-operação e tocar em 20 eventos diferentes ao longo do tempo | Revisão de operação contra IA conta | `revisao_evento_aberto` | Emblema Linha do Tempo | "Estude 20 eventos nas revisões das suas operações." |

## CQB (7)

| ID | Nome | Requisito exato | Via solo | Evento | Skin | Texto de tela |
|---|---|---|---|---|---|---|
| CQ-29 | Pausa na porta | 30 pausas de decisão na porta antes de entrar (parar, escutar, só então entrar ou recuar) | Cômodos de TR-14 e operações contra IA | `pausa_porta_realizada` | Camuflagem Soleira Calma | "30 pausas de decisão antes de entrar num cômodo." |
| CQ-30 | Cômodo em fatias | 30 entradas fatiando o ângulo antes de cruzar a porta | TR-14 e operações contra IA | `entrada_fatiada` | Acabamento Fatia a Fatia | "30 entradas fatiando o ângulo da porta." |
| CQ-31 | Cantos conferidos | 40 cômodos com os dois cantos conferidos ao entrar | TR-14 e operações contra IA | `cantos_conferidos` | Uniforme Canto a Canto | "40 cômodos com os cantos conferidos." |
| CQ-32 | Mira já no lugar | 30 eliminações ou neutralizações com a mira pré-posicionada na altura e no ponto prováveis | Alvos e guardas de IA em treino/operações | `neutralizacao_mira_preposicionada` | Camuflagem Ponto Esperado | "30 neutralizações com a mira já posicionada." |
| CQ-33 | Dedo disciplinado | 20 situações de susto sem disparar em aliado ou neutro (segurar o fogo conta) | Estação de contenção em treino e operações contra IA | `fogo_contido_correto` | Acabamento Gatilho Frio | "20 vezes segurando o fogo na hora certa." |
| CQ-34 | Recuar também é jogada | 15 entradas abandonadas corretamente ao reconhecer desvantagem, com a equipe avisada | TR-17 e operações contra IA | `entrada_abandonada_avisada` | Uniforme Passo Atrás | "15 recuos avisados ao reconhecer a desvantagem." |
| CQ-35 | Estado do cômodo | 40 comunicações de estado do cômodo (limpo, ocupado, perigoso) confirmadas pela equipe | IA confirma em operações | `estado_comodo_comunicado` | Emblema Cômodo Falado | "40 estados de cômodo comunicados à equipe." |

## Fair play (7)

| ID | Nome | Requisito exato | Via solo | Evento | Skin | Texto de tela |
|---|---|---|---|---|---|---|
| CQ-36 | Até o fim | Concluir 30 partidas ou operações sem abandonar | Operações contra IA contam | `operacao_concluida(sem_abandono=true)` | Uniforme Até o Fim | "30 operações concluídas sem abandonar." |
| CQ-37 | Elogio merecido | Receber 20 elogios de jogadores diferentes (máx. 1 por partida por pessoa) | Elogio da equipe de IA ao fim da operação conta com teto igual | `elogio_recebido` | Emblema Boa Companhia | "20 elogios de companheiros diferentes." |
| CQ-38 | Quem elogia também joga | Enviar 20 elogios a companheiros diferentes | Elogiar aliado de IA conta, mesmo teto | `elogio_enviado` | Camuflagem Reconhecimento | "20 elogios enviados a companheiros diferentes." |
| CQ-39 | Derrota sem veneno | Concluir 15 partidas ou operações perdidas até o fim, sem abandonar | Operações contra IA perdidas contam | `operacao_concluida(resultado=derrota, sem_abandono=true)` | Acabamento Cabeça Erguida | "15 derrotas jogadas até o fim." |
| CQ-40 | Ambiente limpo | 20 partidas ou operações sem nenhuma infração de conduta registrada contra você | Operações contra IA contam | `operacao_concluida(sem_infracao=true)` | Uniforme Jogo Limpo | "20 operações sem infração de conduta." |
| CQ-41 | Volta sem punição | Voltar a jogar e concluir uma operação depois de 14 dias ou mais sem entrar | Operação contra IA conta | `retorno_apos_ausencia(dias)` | Camuflagem Porta Aberta | "Volte depois de uma pausa e conclua uma operação." |
| CQ-42 | Veterano que acolhe | Concluir 10 operações respondendo a marcações ou pedidos de ajuda de companheiros | IA pede e confirma em operações | `pedido_ajuda_atendido` | Uniforme Mão Estendida | "10 pedidos de ajuda de companheiros atendidos." |

## Implementação

- Tabela de dados por conquista: `id`, `nome`, `familia`, `requisito`, `evento`, `skin_id`, `texto_tela`, `teto_por_partida`.
- Save versionado guarda progresso por `id` e skins ganhas; fechar e abrir o jogo não perde nada.
- Ferramenta pronta registrada no arquivo 11: SimpleQuest (MIT) para fluxo de desbloqueio; EOS para conquistas online se o João decidir conta online; SaveGame do UE5 para persistência local.
- Pendências: João confirma os nomes finais dos eventos e a detecção de pausa na porta, entrada fatiada e mira pré-posicionada (CQ-29, CQ-30, CQ-32); Marcos desenha as 42 skins sem vantagem de visibilidade; Mateus confirma os números se quiser cadência mais rápida ou mais lenta.

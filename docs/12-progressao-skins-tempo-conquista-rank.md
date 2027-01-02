# OPERAÇÃO SOMBRA — Progressão refeita: tudo funcional liberado, skins por tempo, conquista e rank

> **Regra do Mateus (2027-01-01), diferente do R6:** todas as armas e todos os acessórios liberados; skins só com tempo, conquista e rank.
> Este arquivo substitui a parte de desbloqueios do `05-progressao-e-dificuldade.md` (tabelas DE/RE e qualquer leitura de conteúdo funcional trancado). A curva de XP, as fontes de XP, a dificuldade e os princípios daquele arquivo continuam valendo onde não conflitam com esta regra.

## 1. O que está liberado desde o primeiro minuto

- Todas as armas.
- Todos os acessórios (miras, canos, empunhaduras, carregadores e equivalentes).
- Por consequência direta da regra "nada funcional fica trancado": operadores, habilidades, gadgets, mapas e modos também não são desbloqueio de progressão. Se algum deles entrar depois do lançamento, entra liberado para todo mundo no mesmo dia.
- Acessibilidade, configurações e remapeamento nunca foram e nunca serão desbloqueio.

O jogador novo e o veterano têm exatamente o mesmo arsenal. O que separa os dois é leitura de mapa, comunicação e decisão — e a skin que cada um conquistou.

## 2. O que a progressão desbloqueia: só skins, por três vias

Skin aqui é qualquer item puramente visual: camuflagem de arma, uniforme, acabamento de acessório, emblema e título visual. Nenhuma skin altera dano, recuo, som, silhueta legível ou visibilidade de forma vantajosa; skin que esconde o jogador melhor que as outras é erro de balanceamento, não recompensa.

Três vias, e só essas três:

| Via | O que mede | Como ganha |
|---|---|---|
| **Tempo** | Experiência acumulada | Nível de conta (XP de qualquer fonte, treino/IA/online nas mesmas tabelas) |
| **Conquista** | Feito específico e verificável | Conquistas de domínio, cooperação, exploração e treinamento |
| **Rank** | Desempenho competitivo | Divisão de rank alcançada em partida ranqueada |

Regras das três vias:

- **Nada expira.** Skin de tempo, conquista ou rank, uma vez disponível para conquistar, fica disponível para sempre. Sem temporada que apaga, sem "só esta semana", sem medo de perder.
- **Nada se compra.** Skin não é vendida nem acelerada por pagamento. Se um dia houver monetização, ela não toca neste sistema sem nova decisão do Mateus.
- **Progresso nunca regride.** Cair de rank, ficar sem jogar ou perder partida não remove skin já ganha nem apaga progresso de conquista.
- **Conquista tem via solo.** Toda conquista tem caminho equivalente contra IA ou em treinamento, com o mesmo valor. Ninguém é obrigado a entrar no online para completar a coleção de conquistas.
- **Rank é a única via competitiva** — e é só visual. Quem nunca joga ranqueada perde apenas as skins de rank, nenhum conteúdo de jogo.
- **Tudo legível antes.** A tela de cada skin mostra a via, o requisito exato e o progresso atual. Sem caixa surpresa, sem sorteio, sem moeda opaca.

## 3. Curva de tempo (nível de conta)

Mantida a curva já calculada e conferida por script no arquivo 05: níveis 1–30, `XP(n) = múltiplo de 10 mais próximo de 100 × n^1,2`, total de 77.820 XP, cerca de 75,8 h para o jogador típico pelo método declarado lá. O que muda é o que cada nível entrega: skin, e só skin.

Cadência proposta — skin de tempo em todo nível a partir do 2, para o retorno ser frequente no começo e espaçado no fim, sem despejo:

| Nível | XP acumulado | Tempo típico | Entrega |
|---:|---:|---:|---|
| 1 | 0 | 0 h | Arsenal completo liberado; skins iniciais padrão |
| 2 | 100 | 0,1 h | Skin de tempo 01 (primeira sessão já premia) |
| 3 | 330 | 0,5 h | Skin de tempo 02 |
| 5 | 1.230 | 1,8 h | Skin de tempo 03 |
| 8 | 3.810 | 5,4 h | Skin de tempo 04 (fim do aprendizado) |
| 10 | 6.420 | 8,3 h | Skin de tempo 05 |
| 12 | 9.780 | 12,1 h | Skin de tempo 06 |
| 15 | 16.290 | 19,3 h | Skin de tempo 07 |
| 18 | 24.660 | 27,7 h | Skin de tempo 08 |
| 21 | 34.930 | 37,5 h | Skin de tempo 09 |
| 24 | 47.180 | 49,1 h | Skin de tempo 10 |
| 27 | 61.460 | 61,6 h | Skin de tempo 11 |
| 30 | 77.820 | 75,8 h | Skin de tempo 12 (teto de nível) |

- 12 skins de tempo no total. Nos níveis sem skin de tempo, o retorno é conquista em andamento, guia novo ou marco de domínio — nunca um item funcional.
- Depois do nível 30, marcos de maestria continuam entregando skins de tempo em intervalos longos, sem novos níveis de poder.
- Se a duração-alvo for outra, ajusta-se a taxa de XP das fontes, não a forma da curva (mesma alavanca do arquivo 05).
- XP continua vindo de objetivo, cooperação, exploração e treinamento. Abate isolado vale 0. Tempo logado sem jogar não gera XP: a via se chama "tempo", mas mede experiência jogada, não relógio aberto.

## 4. Via da conquista

Conquistas são feitos nomeados, verificáveis e mostrados antes, cada uma com sua skin. Famílias propostas, ligadas ao que já existe no pacote:

| Família | Exemplo de feito | Skin |
|---|---|---|
| Treinamento | Completar uma trilha TR inteira | Skin da trilha |
| Domínio de função | Feitos repetidos com a mesma função (ex.: curas, destruições úteis, informações confirmadas) | Skin da função |
| Cooperação | Objetivos concluídos em equipe, aliados levantados, marcações que geram eliminação | Skin de equipe |
| Exploração | Conhecer todos os sites e rotas de um mapa; ler e aplicar os guias GU | Skin do mapa |
| CQB | Entradas limpas repetidas: pausa na porta, fatias de ângulo, cômodo comunicado | Skin CQB |
| Fair play | Partidas completas sem abandono e com elogios recebidos | Skin de conduta |

Regras:

- Cada conquista declara número exato ("30 entradas limpas"), progresso visível e via solo equivalente.
- Nenhuma conquista pede toxicidade, humilhação de adversário, grind de ação inútil ou jogar de um jeito que prejudica a equipe.
- Conquista não tem prazo. Quem volta depois de meses continua de onde parou.

## 5. Via do rank

- Uma skin por divisão de rank alcançada, da primeira à mais alta. Alcançou uma vez, a skin é sua para sempre, mesmo se cair de divisão depois.
- A skin de rank mostra a divisão mais alta já alcançada, não a atual — reconhecimento, não pressão para defender posição.
- Sem rebaixamento de recompensa, sem skin que some no fim da temporada. Se houver temporadas, cada uma adiciona skins novas conquistáveis também depois, pelo mesmo requisito de divisão.
- Rank não destrava arma, acessório, operador, mapa nem modo. Só a skin da divisão.

## 6. O que sai do pacote anterior

- Tabelas DE-01–18 de desbloqueio funcional: **revogadas**. Nenhum item funcional espera nível, conquista ou rank.
- A precisão que no protótipo web abria com 200 XP passa a ser liberada desde o início, como todas as armas; os 200 XP viram apenas progresso de nível.
- Operadores do protótipo (Brecha, Muralha, Sombra, Amparo, Vigia) seguem todos abertos, como já estavam no código.
- Recompensas RE-01–22 continuam válidas apenas onde são visuais ou de reconhecimento; qualquer item com efeito em partida sai da tabela.

## 7. Implementação no greybox (mínimo)

1. Arsenal completo selecionável desde a primeira partida: armas, acessórios, operadores e gadgets sem cadeado.
2. XP persiste, nível 1–30 pela fórmula acima, skin de tempo entregue nos níveis da tabela.
3. Tela de skins mostrando as três vias, requisito exato e progresso de cada uma.
4. Conquistas registradas por evento de jogo (treino concluído, feito de função, objetivo em equipe), com contador visível.
5. Rank com divisão, skin por divisão alcançada e registro permanente da maior divisão.
6. Save versionado guardando nível, skins ganhas, progresso de conquistas e maior divisão — fechar e abrir o jogo não perde nada.

Ferramenta pronta para o motor disso já está registrada no arquivo 11: SimpleQuest (MIT) para fluxo de desbloqueios e conquistas, EOS para conquistas e rankings online se o João decidir conta online, SaveGame do UE5 para persistência local.

## 8. Decisões que restam

- **Mateus:** confirmar a cadência de 12 skins de tempo e se skin de rank por divisão é o desenho certo; confirmar que monetização não toca skins.
- **João:** regra de subida/descida de rank (B-03/B-06) — as divisões foram decididas pelo Mateus em 2027-01-01: 5, Bronze a Diamante, e a ranqueada se adapta a elas; conta online ou só local para rank e conquistas; lista final de armas/acessórios para a tela de arsenal completo.
- **Marcos (visual):** desenho das skins por via, com a regra de nenhuma vantagem de visibilidade.

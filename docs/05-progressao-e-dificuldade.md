# OPERAÇÃO SOMBRA — 05. Progressão e dificuldade

> **Pacote:** treinamento, tutoriais e progressão · **Responsável pelo jogo/integração:** João · **Projeto:** Mateus
> **Estado deste documento:** proposta completa e implementável, escrita sobre a base definida abaixo. Tudo o que não está na base definida é proposta deste documento — não é decisão do João nem do Mateus até ser confirmado.
> **Conteúdo:** 100% original. Nenhum operador, mapa, nome, gadget ou identidade de outro jogo é copiado ou adaptado aqui.

## Base definida (recebida)

- FPS tático original, universo próprio, inspirado apenas em traços gerais do gênero.
- Engine **Godot**; plataformas **Android e PC**.
- Operadores originais organizados por função; gadgets táticos; destruição ambiental modular; sistema de balística/armas avançado; movimentação FPS completa; IA aliada e inimiga; mapas táticos (incluindo favela, sem estereótipo); modos variados; multiplayer online; áudio 3D espacial.

## Ainda não fechado

Controles exatos, lista final de operadores/gadgets, modos confirmados, lista de mapas, modelo de progressão/monetização (se houver), requisitos mínimos e tamanho das equipes/partidas. Cada ponto aparece neste arquivo como **[CONFIRMAR COM JOÃO]** com pergunta exata, motivo e valor provisório adotado (seção 14). Onde um exemplo depende de algo não fechado, ele é rotulado **[HIPÓTESE — confirmar com João]**.

## Arquivos relacionados do pacote

- Treinamento e desafios `TR-xx`: [02-modo-treinamento.md](./02-modo-treinamento.md)
- Guias e verbetes `GU-xx`: [04-guias-de-referencia.md](./04-guias-de-referencia.md)
- Especificação para integração: [06-especificacao-para-integracao-joao.md](./06-especificacao-para-integracao-joao.md)
- Tutoriais `TU-xx`: arquivo de tutoriais deste mesmo pacote (mesma pasta; inserir o link relativo com o nome final na montagem do pacote — P-10).
- Este arquivo é a fonte dos IDs `DE-xx` (desbloqueios) e `RE-xx` (recompensas) citados pelos demais.

---

## 1. Filosofia e princípios

A progressão do OPERAÇÃO SOMBRA existe para **ensinar, reconhecer domínio e abrir opções** — nunca para reter o jogador por obrigação. Num FPS tático, o que separa um jogador novo de um veterano deve ser leitura de mapa, comunicação, uso de gadgets e decisão sob pressão; não horas acumuladas nem carteira. O sistema abaixo traduz isso em regras verificáveis:

1. **Domínio > tempo gasto.** XP vem de concluir objetivos, cooperar, explorar e executar bem — não de permanecer logado, repetir a ação mais fácil ou vencer por exaustão. Tempo é consequência, nunca a métrica premiada.
2. **Nada essencial atrás de grind.** Todo conteúdo necessário para jogar de verdade (funções de operador, gadgets básicos de cada função, mapas, modos, acessibilidade) está disponível no início ou nas primeiras horas. Nível alto abre variedade lateral e reconhecimento, não o "jogo de verdade".
3. **Recompensa previsível e legível.** O jogador sempre sabe o que ganha, por quê e quanto falta. Sem aleatoriedade paga, sem caixa surpresa, sem moeda opaca com câmbio confuso. Se um dia houver qualquer item obtido por sorteio gratuito, ele nunca pode ser a única via para algo funcional.
4. **Desbloqueio lateral, nunca vertical.** Operador ou gadget novo é uma **opção diferente**, com vantagens e desvantagens próprias — nunca objetivamente mais forte que o inicial. Um jogador de nível 1 com o conjunto inicial deve poder vencer um de nível 30 por habilidade e coordenação.
5. **Sem pay-to-win, sem pressão de gasto.** Nada que afete partida (operador, gadget, arma, acessório com efeito) é vendido nem acelerado por pagamento de forma exclusiva. Se houver monetização, ela é cosmética e opcional (seção 14, P-05).
6. **Respeito ao tempo e à ausência.** Sem punição por ficar dias sem jogar: sem perda de nível, sem streak que quebra, sem recompensa que expira gerando culpa. Objetivos acumulam (seção 9).
7. **Cooperação vale tanto quanto abate.** O sistema premia comunicação, suporte, objetivo e fair play — não só eliminação. Isso é também a principal ferramenta anti-toxicidade da progressão (seção 7.3).
8. **Quem joga só contra IA progride igual.** Treino, IA e offline (se aplicável) concedem XP e desbloqueios nas mesmas tabelas do multiplayer. Ninguém é forçado a entrar no online para "merecer" o conteúdo.
9. **Dificuldade e assistência são direitos, não trapaça.** Ajustáveis a qualquer momento, sem redução de XP, sem marca de vergonha, sem recompensa menor (seção 6).
10. **Offline e sem conta como padrão recomendado.** Progressão local completa; conta (se existir) serve para sincronizar e jogar online, nunca como pedágio para o conteúdo já obtido. **[CONFIRMAR COM JOÃO]** — P-06.

**Teste rápido de qualquer decisão futura neste sistema:** se uma mudança faz o jogador jogar por medo de perder algo, pagar para não ficar para trás ou repetir sem aprender, ela viola este documento.

---

## 2. Estrutura geral: nível, domínio e marcos

Três trilhas paralelas, para que nenhum jogador dependa de uma única forma de jogar:

| Trilha | O que mede | Como avança | O que abre |
|---|---|---|---|
| **Nível de conta (1–30)** | Experiência geral no jogo | XP de qualquer fonte (seção 4) | Desbloqueios `DE-xx`, recompensas `RE-xx` |
| **Domínio por função/operador** | Maestria em uma função (ex.: suporte, reconhecimento — funções finais a confirmar) | Desafios de treinamento `TR-xx` e feitos em partida com aquela função | Variantes laterais de gadget, cosméticos de função, verbetes `GU-xx` |
| **Marcos de cooperação e exploração** | Jogo em equipe e conhecimento de mapas/sistemas | Objetivos cooperativos, descobertas, guias lidos/aplicados | Cosméticos, títulos, conveniências |

Regras de convivência entre trilhas:

- **Caminhos alternativos para o mesmo desbloqueio funcional:** todo operador/gadget desbloqueável por nível também pode ser obtido pela trilha de domínio da função correspondente, e vice-versa. O jogador escolhe o caminho que combina com seu estilo; o outro caminho continua valendo para cosmético/reconhecimento, sem duplicar poder.
- **Nenhuma trilha exige multiplayer** nem exige IA: cada marco tem via equivalente nos dois ambientes (valores de XP iguais; feitos adaptados, ex.: "coordenar com aliado" vale com IA aliada ou humano).
- **Progresso nunca regride.** Derrota, queda de conexão, troca de plataforma ou ausência não removem XP, nível, domínio ou itens.

---

## 3. Níveis e XP

### 3.1 Faixa de níveis: 1–30 (justificativa)

- **30 níveis** dão marcos frequentes no começo (quando o jogador mais precisa de retorno) e espaçados no fim (quando o retorno é a própria maestria), sem inflar a escala a ponto de o nível perder significado.
- É uma faixa legível em interface Android e PC, fácil de comunicar ("nível 12 de 30") e de balancear: cada nível pode carregar no máximo um desbloqueio relevante, evitando despejos de conteúdo.
- Acima de 30, a progressão continua por **marcos de maestria** (seção 11), sem novos níveis de poder — o teto existe justamente para dizer "daqui em diante, é domínio, não grind".

### 3.2 Fórmula fechada

XP necessário para sair do nível `n` para o nível `n+1`, para `n` de 1 a 29:

```
XP(n) = arredondar_para_múltiplo_de_10( 100 × n^1,2 )
```

- **Arredondamento:** para o múltiplo de 10 mais próximo (metades para cima). Todos os valores da tabela são múltiplos de 10, o que mantém a interface limpa e as fontes de XP (também múltiplos de 5/10) somando sem frações.
- **Crescimento:** o expoente 1,2 faz o custo crescer de forma suave e previsível: cada nível custa em média ~13% mais que o anterior no início e ~4% mais no fim — nunca um "muro".
- **Verificação:** a tabela da seção 3.3 foi gerada por script a partir desta fórmula (não digitada à mão); o script e o método de tempo estão declarados em 3.4. Qualquer mudança de fórmula exige regenerar a tabela pelo mesmo método.

### 3.3 Tabela calculada nível a nível

"XP para o próximo" é o custo de sair daquele nível; "XP acumulado" é o total necessário para **chegar** ao nível; "tempo acumulado" é a estimativa para o jogador típico definido em 3.4.

| Nível | XP para o próximo | XP acumulado ao chegar | Tempo acumulado estimado (h) | Fase |
|---:|---:|---:|---:|---|
| 1 | 100 | 0 | 0,0 | Aprendizado |
| 2 | 230 | 100 | 0,1 | Aprendizado |
| 3 | 370 | 330 | 0,5 | Aprendizado |
| 4 | 530 | 700 | 1,0 | Aprendizado |
| 5 | 690 | 1.230 | 1,8 | Aprendizado |
| 6 | 860 | 1.920 | 2,7 | Aprendizado |
| 7 | 1.030 | 2.780 | 4,0 | Aprendizado |
| 8 | 1.210 | 3.810 | 5,4 | Consolidação |
| 9 | 1.400 | 5.020 | 6,8 | Consolidação |
| 10 | 1.580 | 6.420 | 8,3 | Consolidação |
| 11 | 1.780 | 8.000 | 10,1 | Consolidação |
| 12 | 1.970 | 9.780 | 12,1 | Consolidação |
| 13 | 2.170 | 11.750 | 14,3 | Consolidação |
| 14 | 2.370 | 13.920 | 16,7 | Consolidação |
| 15 | 2.580 | 16.290 | 19,3 | Consolidação |
| 16 | 2.790 | 18.870 | 22,2 | Desafio |
| 17 | 3.000 | 21.660 | 24,8 | Desafio |
| 18 | 3.210 | 24.660 | 27,7 | Desafio |
| 19 | 3.420 | 27.870 | 30,7 | Desafio |
| 20 | 3.640 | 31.290 | 34,0 | Desafio |
| 21 | 3.860 | 34.930 | 37,5 | Desafio |
| 22 | 4.080 | 38.790 | 41,1 | Desafio |
| 23 | 4.310 | 42.870 | 45,0 | Desafio |
| 24 | 4.530 | 47.180 | 49,1 | Maestria |
| 25 | 4.760 | 51.710 | 53,1 | Maestria |
| 26 | 4.990 | 56.470 | 57,2 | Maestria |
| 27 | 5.220 | 61.460 | 61,6 | Maestria |
| 28 | 5.450 | 66.680 | 66,1 | Maestria |
| 29 | 5.690 | 72.130 | 70,8 | Maestria |
| 30 | — (teto) | **77.820** | **75,8** | Maestria |

> **Conferência de leitura:** nível 2 chega em ~6 minutos de jogo típico (primeira sessão já premia); nível 8 (fim do aprendizado) em ~5,4 h; nível 15 em ~19 h; nível 30 em ~76 h. Todos os desbloqueios funcionais relevantes estão até o nível 15 (~19 h) ou têm caminho alternativo mais curto por domínio; do 16 ao 30 predominam cosméticos, conveniência e reconhecimento. Se a duração-alvo do jogo for outra, ajusta-se a **taxa de XP das fontes** (seção 4), não a forma da curva — ver alavancas na seção 12.

### 3.4 Método da estimativa de tempo (declarado)

- **Jogador típico:** joga sessões de 30–60 min, mistura treinamento/IA no início e partidas completas depois, conclui a maioria dos objetivos que tenta, não otimiza grind.
- **Taxa efetiva de XP/hora por fase** (já incluindo filas, intervalos, telas e derrotas):
  - Aprendizado (níveis 1–7): **700 XP/h** — sessões curtas de treino/IA. Composição de referência: 30 min com 2 desafios de treinamento (70 + 70), 1 objetivo contra IA (120), cooperação (40) e descobertas/guia (50) = 350 XP em 0,5 h.
  - Consolidação (8–15): **900 XP/h** — partidas contra IA normal e primeiras partidas online protegidas.
  - Desafio (16–23): **1.050 XP/h** — partidas completas. Composição de referência: partida de ~18 min com conclusão (120) + objetivos (90) + cooperação (60) + domínio (40) + aprendizado/exploração (20) = 330 XP, ou seja 1.100 XP/h de partida, ~1.050 XP/h com intervalos.
  - Maestria (24–29): **1.150 XP/h** — jogador eficiente, mais feitos de domínio por partida.
- **Cálculo:** tempo de cada nível = XP do nível ÷ taxa da fase; tempo acumulado é a soma. Valores arredondados a 0,1 h na tabela. É **estimativa de projeto**, a ser substituída por dados de playtest (seção 12); jogadores mais rápidos ou mais casuais variam, e isso é aceitável — a curva não pune nenhum dos dois.
- **Aritmética conferida por script** (Python, fórmula da seção 3.2, taxas acima): total **77.820 XP**, tempo total **75,8 h**. Os valores colados na tabela são a saída desse cálculo.

---

## 4. Fontes de XP

Valores-base por evento. Todos são **fixos e mostrados antes** (na tela do desafio/objetivo) e **detalhados depois** (resumo pós-partida linha a linha). Sem multiplicador pago, sem bônus por "voltar todo dia", sem XP por tempo logado.

| Fonte | XP | Regras |
|---|---:|---|
| Concluir partida/missão (qualquer resultado) | 120 | Derrota concede o mesmo valor-base; vencer adiciona no máximo +30 (ver abaixo). Quem sai no meio por queda de conexão mantém o proporcional aos objetivos já feitos. |
| Vitória da equipe | +30 | Bônus pequeno de propósito: o sistema não deve transformar derrota em "tempo perdido". |
| Objetivo principal concluído (equipe) | 60 cada, teto 180/partida | Creditado a toda a equipe, não só a quem executou o passo final — evita disputa interna pelo crédito. |
| Objetivo secundário / rota alternativa concluída | 40 cada, teto 80/partida | Premia exploração de abordagens, não só o caminho óbvio. |
| Desafio de treinamento `TR-xx` concluído (1ª vez) | 70–150 conforme a etapa | Valor exato exibido no cartão do desafio; desafios avançados valem mais. |
| Desafio de treinamento repetido | retorno decrescente (4.1) | Repetir para treinar é bem-vindo; repetir para farmar, não compensa. |
| Feito de cooperação (marcar posição/inimigo para a equipe, cobrir aliado, usar gadget em benefício de aliado, reanimar/ajudar se o sistema existir **[HIPÓTESE — confirmar com João]**) | 15 cada, teto 90/partida | Teto evita farm de gestos vazios; o feito precisa ter efeito real (ex.: marcação que um aliado aproveita). |
| Comunicação útil (ping/sinal que a equipe confirma ou que precede objetivo) | 10 cada, teto 40/partida | Premia comunicar sem microfone; nunca premia volume de mensagens. |
| Domínio: concluir objetivo sem sofrer dano | 40 | Uma vez por objetivo; rotulado como feito de domínio, não exigência. |
| Domínio: concluir objetivo sem ser detectado **[HIPÓTESE — confirmar com João]** (se houver sistema de detecção/furtividade) | 40 | Idem. Se o jogo não tiver detecção, substituir por "sem disparar" ou "sem usar gadget ofensivo", conforme o sistema real. |
| Domínio: precisão/uso eficiente de gadget (limiar exibido antes) | 30 | Limiar alcançável, não perfeccionista; falha não retira nada. |
| Exploração: descobrir rota, ponto de destruição útil, atalho ou área nova do mapa | 20 cada, teto 60/partida | Descoberta é por jogador e permanente: revisitar não rende de novo. |
| Aprendizado: concluir verbete `GU-xx` aplicado (ler + executar a ação no treino) | 25 | Ler sozinho não rende; aplicar, sim. Evita farm de cliques. |
| Elogio de fair play recebido de outro jogador (multiplayer) | 10, teto 30/dia de jogo | Ver salvaguardas anti-abuso em 7.3. Contra IA, equivalente: marco de cooperação com IA aliada. |
| Objetivo rotativo concluído (seção 9) | 50–100 | Modesto de propósito; nunca é a fonte principal de XP. |

**O que não rende XP:** abate isolado fora de objetivo (0 XP direto — abates contam para domínio apenas quando ligados a objetivo/defesa de aliado), tempo de partida, ficar parado, repetir descoberta, assistir a telas, gastar dinheiro. Isso desloca o incentivo de "caçar frag" para "jogar o objetivo com a equipe".

### 4.1 Tetos anti-grind e retorno decrescente

- **Repetição do mesmo desafio de treinamento no mesmo dia de jogo:** 100% → 60% → 36% → 22% → 13% → 8%… (fator 0,6 por repetição, arredondado ao inteiro; ex.: desafio de 100 XP rende 100, 60, 36, 22, 13, 8). No dia seguinte, volta a 100% — sem punição acumulada, apenas sem farm infinito. "Dia de jogo" é janela móvel de 24 h desde a primeira conclusão, para não criar horário de reset que pressione login.
- **Mesma partida/mapa repetido em sequência:** XP de conclusão integral nas 3 primeiras; a partir da 4ª seguida no mesmo mapa e modo, conclusão vale 70%, depois 50% (piso). Objetivos, cooperação e domínio **não** sofrem redução — só a parcela de "estar lá". Trocar de mapa/modo ou fazer um desafio de treinamento restaura o valor cheio.
- **Tetos por partida** já estão na tabela de fontes; o resumo pós-partida mostra quando um teto foi atingido e por quê, em linguagem simples.
- **Sem teto diário de XP total.** Limitar o quanto o jogador pode progredir por dia puniria quem tem pouco tempo livre concentrado (ex.: só joga no fim de semana). O anti-grind aqui ataca a **repetição sem aprendizado**, não o volume de jogo variado.

### 4.2 Exemplo de resumo pós-partida (legibilidade)

```
Partida concluída ............ 120 XP
Vitória da equipe ............  30 XP
Objetivos da equipe (2) ...... 120 XP
Cooperação (4 feitos) ........  60 XP
Domínio: objetivo sem dano ...  40 XP
Exploração: rota nova ........  20 XP
Total ........................ 390 XP   (faltam 610 para o nível 11)
```

---

## 5. Curva de dificuldade

### 5.1 Fases

A dificuldade cresce por **complexidade de decisão**, não só por números (vida/dano da IA sobem pouco e com teto; o que muda é coordenação, variedade e pressão de tempo de decisão).

| Fase | Níveis | O que o jogador está aprendendo | O que muda no jogo |
|---|---|---|---|
| **Aprendizado** | 1–7 | Movimentação FPS, mira, gadget da função inicial, ler objetivo, comunicar por ping, áudio 3D básico | Treinamento guiado `TU-xx`/`TR-xx`; IA inimiga lenta para reagir, previsível, em grupos pequenos; IA aliada competente e comunicativa; mapas em versão simplificada **[HIPÓTESE — confirmar com João]** (menos rotas abertas) ou objetivos mais guiados |
| **Consolidação** | 8–15 | Combinar funções, destruição modular a favor da equipe, rotas alternativas, gerenciar gadgets | IA usa gadgets, flanqueia ocasionalmente, defende objetivo; mapas completos; primeiras partidas online protegidas (seção 7) |
| **Desafio** | 16–23 | Leitura de intenção adversária, adaptação mid-partida, economia de recursos da partida | IA coordena entre si, varia rotas, pune posição repetida; modificadores opt-in disponíveis (seção 10) |
| **Maestria** | 24–30 | Otimização fina, liderança de equipe, domínio por função | IA no seu teto de coordenação; desafios de domínio e metas de precisão; o desafio passa a ser autoimposto (modificadores, metas), não imposto pelo jogo |

### 5.2 Escada contra IA antes do multiplayer

Caminho **recomendado e sinalizado**, nunca uma trava: o jogador pode ir ao multiplayer quando quiser (com as proteções da seção 7), e pode ficar contra IA para sempre progredindo igual.

1. **Treinamento** (`TU-xx` + `TR-xx` iniciais): sem adversário ou com alvos; ensina controles e sistemas um a um.
2. **IA Fácil:** inimigos reagem devagar, erram mais, não flanqueiam; aliados fortes. Para aprender o fluxo de uma partida inteira sem frustração.
3. **IA Normal:** o padrão do jogo; inimigos usam gadgets e defendem objetivo; aliados competentes.
4. **IA Difícil:** coordenação e variação de rotas; para quem quer desafio solo/cooperativo.
5. **IA Especialista [HIPÓTESE — confirmar com João]** (se houver um quarto degrau): teto de coordenação da IA, sem trapaça de mira/vida — a IA "sabe" mais e decide melhor, não atira impossível.
6. **Multiplayer:** apresentado como um modo a mais, não como "formatura". A interface sugere (sem bloquear) completar ao menos o treinamento básico e uma partida contra IA antes da primeira partida online.

Cada degrau é **escolha do jogador por partida**, não uma escada que se sobe uma vez só: voltar à IA Fácil para testar um operador novo é uso legítimo e rende XP normal (fontes de domínio podem exigir degrau mínimo apenas para feitos de maestria, sempre declarado antes).

### 5.3 Opções de dificuldade e assistência

- **Dificuldade da IA** (Fácil/Normal/Difícil/Especialista): ajustável a qualquer momento, inclusive entre rodadas **[HIPÓTESE — confirmar com João]** se o modo for por rodadas; vale a partir da rodada/partida seguinte, sem reiniciar progresso.
- **Assistências independentes** (cada uma liga/desliga e gradua separadamente): assistência de mira (essencial no Android), sensibilidade e curvas de mira, tamanho/opacidade de HUD, indicadores visuais de direção de som (complemento ao áudio 3D), legendas de sons relevantes, contraste de silhuetas, redução de tremor de câmera, modo daltônico, remapeamento completo de controles **[CONFIRMAR COM JOÃO]** (P-01), vibração ajustável no Android.
- **Sem punição:** usar qualquer assistência ou dificuldade menor **não** reduz XP, não bloqueia desbloqueio, não marca o perfil, não separa filas por vergonha. Feitos de domínio podem declarar condições ("sem assistência de mira") apenas como desafio opt-in de cosmético — nunca como requisito funcional.
- **Acessibilidade nunca é desbloqueável.** Todas as opções acima existem desde o primeiro minuto, nível 1, sem custo.

### 5.4 Dificuldade dinâmica: só como sugestão opt-in

- O jogo pode **sugerir** ("Você venceu 3 partidas seguidas contra IA Normal. Quer tentar IA Difícil?" / "Parece difícil — quer reduzir a IA ou ver um guia `GU-xx`?"), no máximo uma vez por sessão, com "não perguntar de novo" respeitado para sempre.
- **Nunca** ajustar escondido: nada de IA que fica mais forte/fraca sem avisar, nada de mira adversária que "compensa" o desempenho do jogador, nada de pareamento punitivo disfarçado. Se um dia houver pareamento por habilidade no multiplayer, ele é declarado, explicado em verbete `GU-xx` e serve para partidas equilibradas — não para forçar taxa de vitória.
- A sugestão é opt-in nas configurações ("Sugestões de dificuldade: ligado/desligado", padrão ligado apenas para a primeira sugestão de cada tipo **[CONFIRMAR COM JOÃO]** — P-07).

---

## 6. Regra de ouro da dificuldade

Em qualquer dúvida de balanceamento, a pergunta é: **"o jogador perdeu porque decidiu mal, ou porque o jogo não o ensinou / não o deixou ajustar?"** Se for a segunda, corrige-se ensino (`TU-xx`/`TR-xx`/`GU-xx`) ou assistência — não se exige que o jogador "aguente" até o nível seguinte. Dificuldade boa neste jogo é a que o jogador escolhe e entende; dificuldade imposta e opaca é defeito, não característica.

---

## 7. Multiplayer: onboarding protegido e anti-toxicidade

### 7.1 Primeiras partidas protegidas

- **Partidas de entrada:** as primeiras partidas online (proposta: até o nível 8 ou 10 partidas online, o que vier depois — **[CONFIRMAR COM JOÃO]**, P-08) pareiam apenas jogadores também em entrada, com opção de completar equipes com IA aliada/inimiga para reduzir espera e pressão.
- **Sem ranqueada no início:** modos competitivos com classificação (se existirem **[HIPÓTESE — confirmar com João]**) só são sugeridos após a fase de entrada e sempre como escolha; casual e contra IA permanecem modos plenos, com a mesma progressão.
- **Sem exposição pública de desempenho:** nas partidas de entrada, estatísticas individuais detalhadas não são exibidas para os outros; o resumo pessoal mostra feitos de equipe e aprendizado, não ranking de abates.
- **Saída sem punição:** abandonar partida casual/entrada não gera punição de progressão (no máximo, perde-se o XP de conclusão daquela partida). Penalidades por abandono, se existirem, valem só para modo ranqueado opt-in e são explicadas antes da primeira entrada nele.
- **Android × PC:** se houver jogo cruzado **[CONFIRMAR COM JOÃO]** (P-09), o jogador escolhe: fila só da própria plataforma, fila cruzada com assistência de mira calibrada, ou contra IA. A escolha nunca reduz XP.

### 7.2 Progressão de quem não joga online

- Todas as tabelas de XP, `DE-xx` e `RE-xx` valem contra IA/offline. Feitos que citam "aliado" aceitam IA aliada; feitos de elogio têm equivalente cooperativo contra IA (seção 4).
- Cosméticos e títulos não são exclusivos de multiplayer; se um dia houver item de evento online, ele precisa de via equivalente fora do online ou ser apenas cosmético de participação sem valor funcional.
- Sem conta e offline, a progressão local é completa e exportável/sincronizável depois, sem perda. **[CONFIRMAR COM JOÃO]** — P-06.

### 7.3 Anti-toxicidade refletida nas recompensas

- **Premiar o comportamento que queremos ver:** cooperação, comunicação por ping, cobertura, objetivo e elogio de fair play rendem XP (seção 4); abate isolado não rende. O placar de fim de partida destaca feitos de equipe antes de eliminações.
- **Elogios com salvaguarda:** elogio só entre jogadores que não estavam em grupo pré-formado juntos, teto diário (seção 4), sem valor em moeda, sem ranking público de "mais elogiado" que vire alvo de farm ou deboche.
- **Nada de recompensa por humilhar:** sem XP/título por provocação, por vencer com margem extrema contra novatos ou por feitos que exigem expor outro jogador. Emotes/comunicação rápida **[HIPÓTESE — confirmar com João]** devem ter opção de silenciar por jogador e global, sem custo.
- **Denúncia e silêncio acessíveis** desde a primeira partida online, ensinados no tutorial de multiplayer (`TU-xx`), sem exigir que a vítima "aguente" para progredir: silenciar um jogador não reduz nenhum ganho.

---

## 8. Desbloqueios `DE-xx` e recompensas `RE-xx`

### 8.0 Regras que valem para as duas tabelas

1. **Conjunto inicial completo por função:** no nível 1, o jogador já tem ao menos um operador de cada função e o gadget básico de cada função. Nenhuma função é "conteúdo de nível alto". (Quantidade de funções/operadores: **[CONFIRMAR COM JOÃO]** — P-02; a regra vale para qualquer quantidade.)
2. **Lateralidade:** operador/gadget desbloqueado troca um perfil por outro (ex.: mais mobilidade, menos blindagem; gadget de área menor, porém mais rápido de usar). A ficha de cada desbloqueio mostra **o que ganha e o que perde** em relação ao básico da função.
3. **Dois caminhos:** cada desbloqueio funcional pode vir por nível **ou** por domínio da função (desafios `TR-xx` + feitos), o que o jogador alcançar primeiro. Tempo-alvo do caminho mais curto: operador novo a cada ~1–3 h nas primeiras 15 h.
4. **Nunca por pagamento apenas, nunca por sorteio:** se houver loja, ela não vende operador/gadget funcional nem atalho exclusivo; no máximo cosmético. **[CONFIRMAR COM JOÃO]** — P-05.
5. **Acessibilidade e conteúdo essencial fora da tabela:** opções de assistência, mapas e modos não são desbloqueio de nível. Mapa/modo novo (atualização) entra para todos; no máximo é **apresentado** por um tutorial curto opcional.
6. **Prévia jogável:** antes de desbloquear, o jogador pode testar qualquer operador/gadget no treinamento livre. Desbloquear é poder levar para a partida, não poder conhecer.
7. Nomes abaixo são **funções genéricas de proposta**, não a lista final de operadores — a lista real é do João (P-02). Trocar nomes não muda a estrutura.

### 8.1 Desbloqueios `DE-xx`

| ID | Nível / marco | O que abre | Tipo | Por que ali |
|---|---|---|---|---|
| DE-01 | Nível 1 (início) | Um operador de cada função + gadget básico de cada função + treinamento livre completo | Conteúdo / habilidade | O jogo inteiro precisa ser jogável desde o início; escolha de função é decisão de estilo, não prêmio |
| DE-02 | Nível 2 (~0,1 h) | Primeiro cosmético de operador à escolha do jogador (entre opções exibidas) | Cosmético | Retorno imediato na primeira sessão; ensina que cosmético é escolha, não sorteio |
| DE-03 | Nível 3 (~0,5 h) **ou** domínio inicial de uma função | Segundo operador da função escolhida pelo jogador | Habilidade (lateral) | Cedo o bastante para experimentar; a escolha da função é do jogador, não da tabela |
| DE-04 | Nível 4 (~1,0 h) | Variante lateral de gadget da função mais jogada | Habilidade (lateral) | Apresenta o conceito de variante quando o básico já foi entendido |
| DE-05 | Nível 5 (~1,8 h) | Espaço extra de configuração salva (loadout) **[HIPÓTESE — confirmar com João]** | Conveniência | Conveniência nunca é vendida como necessidade; vem cedo e de graça |
| DE-06 | Nível 6 (~2,7 h) **ou** domínio intermediário | Terceiro operador (função à escolha) | Habilidade (lateral) | Ritmo de ~1 operador novo a cada poucas horas na fase de aprendizado |
| DE-07 | Nível 7 (~4,0 h) | Desafios de treinamento avançados `TR-xx` da fase de consolidação | Conteúdo | Fecha o aprendizado abrindo o próximo degrau de treino, não trancando o anterior |
| DE-08 | Nível 8 (~5,4 h) | Fim sugerido das partidas online protegidas; sugestão (não trava) de modos casuais completos | Conteúdo | Marco social, não de poder; quem prefere IA não perde nada |
| DE-09 | Nível 10 (~8,3 h) **ou** domínio avançado de uma função | Quarto operador (função à escolha) + variante de gadget de outra função | Habilidade (lateral) | Metade do elenco-alvo por volta de 8 h mantém descoberta sem esconder o jogo |
| DE-10 | Nível 12 (~12,1 h) | Modificadores opt-in de partida contra IA (seção 10) | Conteúdo / conveniência | Variedade autoimposta quando o jogador já domina o fluxo normal |
| DE-11 | Nível 14 (~16,7 h) **ou** domínio avançado em duas funções | Operador restante do elenco inicial **[HIPÓTESE — confirmar com João]** (se o elenco for maior, repetir este padrão a cada 2 níveis até completar, sempre com caminho por domínio) | Habilidade (lateral) | Todo o elenco funcional acessível até ~17 h pelo caminho lento — e bem antes pelo domínio |
| DE-12 | Nível 15 (~19,3 h) | Última variante funcional de gadget do conjunto inicial | Habilidade (lateral) | Daqui em diante, nenhum poder novo: só cosmético, conveniência e reconhecimento |
| DE-13 | Nível 18 (~27,7 h) | Configurações salvas adicionais + personalização de HUD avançada | Conveniência | Conveniência tardia é só organização extra; o essencial veio no DE-05 |
| DE-14 | Nível 21 (~37,5 h) | Desafios de maestria `TR-xx` (metas de domínio exigentes, cosmético como prêmio) | Conteúdo | Desafio para quem quer, sem refém funcional |
| DE-15 | Nível 24 (~49,1 h) | Títulos e insígnias de maestria por função | Cosmético | Reconhecimento público opcional (o jogador pode ocultar) |
| DE-16 | Nível 27 (~61,6 h) | Cosméticos de gadget/arma de alto reconhecimento | Cosmético | Prestígio visual, zero efeito em partida |
| DE-17 | Nível 30 (~75,8 h) | Marco de conclusão da trilha de nível: cosmético exclusivo de marco + acesso ao reinício voluntário de prestígio cosmético (seção 11) | Cosmético / conveniência | O teto celebra; não abre poder nem exige continuar |
| DE-18 | Qualquer nível — marco de cooperação | Cosméticos e títulos de equipe (por feitos de cooperação acumulados) | Cosmético | Quem joga em equipe é reconhecido em qualquer nível, inclusive contra IA |

### 8.2 Recompensas `RE-xx`

Recompensa é o que o jogador **recebe** num marco; desbloqueio é o que passa a poder **usar**. Funcionais são sempre laterais (novas opções, não poder bruto).

| ID | Marco | Recompensa | Tipo |
|---|---|---|---|
| RE-01 | Concluir o treinamento básico `TU-xx` | Cosmético de conclusão + verbetes `GU-xx` dos sistemas aprendidos marcados como lidos | Cosmético / aprendizado |
| RE-02 | Primeira partida completa (IA ou online) | Título inicial à escolha entre opções | Cosmético |
| RE-03 | Nível 5 | Variante lateral de gadget (via DE-04/DE-05) apresentada com ficha ganha/perde | Funcional lateral |
| RE-04 | 25 feitos de cooperação acumulados | Insígnia de equipe | Cosmético |
| RE-05 | Concluir todos os desafios `TR-xx` de uma função | Cosmético da função + variante lateral de gadget da função (se ainda não obtida) | Cosmético / funcional lateral |
| RE-06 | Explorar todos os pontos de descoberta de um mapa | Cosmético temático do mapa (sem estereótipo; arte a aprovar) | Cosmético |
| RE-07 | Nível 10 | Pacote de personalização (cores/emblemas à escolha, sem sorteio) | Cosmético |
| RE-08 | 100 feitos de cooperação acumulados | Título de cooperação + emote/comunicação rápida de agradecimento **[HIPÓTESE — confirmar com João]** | Cosmético |
| RE-09 | Concluir objetivo sem dano 10 vezes (acumulado) | Insígnia de domínio | Cosmético |
| RE-10 | Nível 15 | Última variante funcional (DE-12) + cosmético de consolidação | Funcional lateral / cosmético |
| RE-11 | Vencer contra IA Difícil em cada mapa disponível | Cosmético por mapa | Cosmético |
| RE-12 | Nível 20 | Personalização avançada de perfil (moldura/fundo à escolha) | Cosmético |
| RE-13 | Domínio avançado em todas as funções | Título de versatilidade | Cosmético |
| RE-14 | Nível 25 | Cosmético de operador de alto reconhecimento (função à escolha) | Cosmético |
| RE-15 | Concluir um conjunto de desafios de maestria `TR-xx` | Insígnia de maestria do conjunto | Cosmético |
| RE-16 | Nível 30 | Cosmético de marco final (DE-17) + registro permanente no perfil | Cosmético |
| RE-17 | Retornar após ausência longa e concluir a recapitulação (seção 10.2) | Nenhuma recompensa material — apenas retomada guiada (de propósito: voltar não é evento monetizável nem punível) | — |
| RE-18 | Objetivo rotativo concluído (seção 9) | XP modesto (50–100) e, a cada 10 objetivos, um cosmético à escolha de uma lista exibida | XP / cosmético |
| RE-19 | Medalha de maestria do treinamento TR-19 | Medalha cosmética de maestria (precisão) | Cosmético |
| RE-20 | Medalha de maestria do treinamento TR-20 | Medalha cosmética de maestria (eficiência) | Cosmético |
| RE-21 | Medalha de maestria do treinamento TR-22 | Medalha cosmética de maestria (restrição voluntária) | Cosmético |
| RE-22 | Medalha de maestria do treinamento TR-24 | Medalha cosmética de maestria (operação integradora) | Cosmético |

**Proibido nesta tabela:** moeda premium como recompensa de marco funcional, item aleatório, "passe" com prazo que faz perder o já pago/jogado, recompensa que só existe online, recompensa maior por usar menos assistência.

---

## 9. Objetivos rotativos éticos (sem relógio como padrão)

**Padrão recomendado: objetivos rotativos sem relógio.** Em vez de "diários/semanais" que expiram, o jogador tem sempre **3 objetivos ativos** sorteados de um conjunto variado (cooperação, exploração, função pouco jogada, gadget, mapa, domínio). Concluiu um, entra outro. Sem prazo, sem expiração, sem culpa.

- **Troca livre:** pode trocar um objetivo que não combina com seu estilo, sem custo e sem limite punitivo (no máximo, a troca sorteia outro do mesmo conjunto).
- **Recompensa modesta:** 50–100 XP (RE-18) — tempero, nunca a refeição. Quem ignorar os objetivos para sempre progride normalmente pelas fontes da seção 4.
- **Variedade anti-repetição:** o conjunto evita repetir o mesmo tipo em sequência e sugere funções/mapas menos jogados, sem obrigar.

**Se, mesmo assim, houver objetivos diários/semanais** **[CONFIRMAR COM JOÃO]** (P-04), as condições mínimas são:

1. **Acúmulo:** dias não jogados acumulam objetivos até um teto generoso (ex.: 7 diários guardados); nada some por ausência.
2. **Sem streak punitivo:** sequência de dias pode ser mostrada como estatística neutra, jamais como algo que "quebra" e tira recompensa. Sem "volte amanhã ou perca".
3. **Sem expiração de recompensa já ganha** e sem contagem regressiva em destaque na interface.
4. **Mesma recompensa modesta** dos rotativos, para o relógio nunca virar obrigação econômica.
5. **Desligável** nas configurações, sem perder XP de outras fontes.

---

## 10. Anti-repetição e retorno após ausência

### 10.1 Anti-repetição

- **Variação de desafios:** conjuntos `TR-xx` por função com metas diferentes (tempo, precisão, cooperação, rota), e desafios de domínio que mudam o **como**, não só o **quanto**.
- **Modificadores opt-in** (DE-10), sempre escolhidos pelo jogador, com efeito declarado e XP de domínio (não de conclusão) levemente maior quando o modificador aumenta a dificuldade de forma real. Exemplos **[HIPÓTESE — confirmar com João]**, dependem dos sistemas finais: gadgets limitados, destruição ampliada/reduzida, IA mais coordenada, objetivo com rota forçada alternativa, sem assistência de mira (cosmético). Modificador nunca é requisito para desbloqueio funcional.
- **Metas de domínio pessoais:** o jogo sugere metas a partir do histórico do próprio jogador ("concluir este mapa por uma rota nova"), nunca metas de comparação pública que envergonhem.
- **Rotas e abordagens alternativas** premiadas pelas fontes de exploração/objetivo secundário (seção 4), para o mapa continuar sendo descoberto depois de conhecido.
- **Rodízio sugerido, não forçado:** a tela de partida sugere mapa/modo/função menos jogados; ignorar a sugestão não custa nada (o retorno decrescente da seção 4.1 só atinge a parcela de conclusão após repetições seguidas, e é explicado).

### 10.2 Retorno após ausência

- **"Onde você parou":** ao voltar (qualquer ausência; destaque a partir de ~14 dias), uma tela curta e dispensável resume: nível e XP que falta, último modo/mapa, objetivos rotativos ativos (intactos), desbloqueio mais próximo e o que mudou no jogo desde a última sessão (se houve atualização).
- **Recapitulação jogável opcional:** um desafio curto de retomada (3–5 min) relembra controles e sistemas, com XP normal de treinamento. Pular não custa nada.
- **Sem perda alguma:** nível, XP, domínio, itens, objetivos e configurações exatamente como estavam. Sem "energia", sem decaimento de classificação casual, sem recompensa de retorno que crie ciclo de culpa (RE-17).
- **Se houve mudança de balanceamento** em operador/gadget que o jogador usa, o resumo aponta a ficha atualizada ganha/perde e oferece testar no treinamento livre.

---

## 11. Fim de jogo, pós-jogo e "New Game+"

Num FPS tático com multiplayer e IA, "fim de jogo" não é uma tela de créditos única — é o ponto em que a trilha de nível termina (nível 30) e resta domínio. Proposta:

- **Pós-jogo = maestria:** desafios `TR-xx` avançados, domínio por função, modificadores opt-in, metas pessoais e cosméticos de reconhecimento (DE-14 a DE-17, RE-13 a RE-16). Nada funcional novo depois do nível 15; depois do 30, nem nível novo.
- **Prestígio cosmético voluntário [HIPÓTESE — confirmar com João]:** ao chegar ao 30, o jogador pode **optar** por reiniciar a exibição de nível (ex.: "Prestígio I, nível 1") mantendo **todos** os operadores, gadgets, cosméticos e acessos. O que reseta é só o número exibido e a trilha de recompensas cosméticas de marco, que pode ser percorrida de novo por cosméticos variantes. Nunca é exigido, nunca dá poder, e pode ser desfeito na exibição do perfil.
- **Se houver campanha/missões narrativas [HIPÓTESE — confirmar com João]** (não consta da base definida): concluir a campanha não é requisito para multiplayer nem para desbloqueios; rejogar missões com modificadores e metas de domínio (sem dano, rota alternativa) rende XP pelas mesmas fontes, com o retorno decrescente da seção 4.1. "New Game+" nesse caso = rejogar com todo o elenco/variantes liberados e IA em degrau à escolha — sem inflar vida/dano dos inimigos como única mudança.
- **Temporadas/eventos, se existirem [CONFIRMAR COM JOÃO]** (P-04): conteúdo funcional novo entra para todos ao mesmo tempo; evento pode ter cosmético de participação, com via equivalente posterior ou retorno garantido — sem FOMO abusivo, sem passe que expira perdendo o já conquistado.

---

## 12. Balanceamento com playtest

### 12.1 Métricas a coletar (com consentimento e minimização de dados)

- Tempo real até cada nível (mediana e quartis), comparado à tabela 3.3.
- XP/hora real por fonte (seção 4) e por ambiente (treino / IA por degrau / multiplayer), Android × PC.
- Taxa de conclusão de objetivos e de vitória por degrau de IA e por faixa de nível.
- Distribuição de uso de funções/operadores/gadgets (lateralidade funcionando = uso espalhado, não um dominante).
- Abandono de partida, tempo de fila, entrada no multiplayer (quando acontece, se volta para IA).
- Uso de assistências (agregado, nunca para punir) e desempenho com/sem cada uma.
- Feitos de cooperação por partida; elogios dados/recebidos; denúncias e silêncios (agregado).
- Retorno após ausência: quantos voltam, se usam a recapitulação, se continuam jogando.

### 12.2 Sinais de curva errada

| Sinal | Leitura provável | Primeira reação |
|---|---|---|
| Mediana chega ao nível 8 em <2 h ou >10 h | Taxa de XP inicial alta/baixa demais (alvo ~5,4 h) | Ajustar fontes iniciais (treinamento/primeiras partidas), não a fórmula |
| Jogadores param entre os níveis 8–12 | Consolidação sem novidade percebida ou salto de dificuldade da IA | Antecipar um desbloqueio lateral ou suavizar o degrau IA Normal; verificar ensino `TU-xx` |
| Um operador/gadget domina o uso (>40% das partidas) | Lateralidade quebrada: ele é objetivamente melhor | Rebalancear ganha/perde dele ou dos pares — nunca nerfar o inicial para forçar desbloqueio |
| XP de abate indireto domina o resumo | Incentivo torto de volta ao frag | Reduzir feitos ligados a eliminação; aumentar objetivo/cooperação |
| Quem joga só contra IA progride muito mais devagar | Fontes equivalentes falhando | Igualar valores/tetos entre ambientes |
| Assistência ligada correlaciona com menos XP | Punição escondida (bug ou regra) | Corrigir como defeito prioritário |
| Repetição do mesmo desafio/mapa domina o XP | Anti-grind fraco ou variedade fraca | Revisar retorno decrescente e oferta de variação antes de cortar XP |
| Novatos abandonam o multiplayer e não voltam | Onboarding protegido falhando | Revisar pareamento de entrada, exposição de estatísticas e ensino de denúncia/silêncio |

### 12.3 Alavancas de ajuste, nesta ordem

1. **Ensino e clareza** (`TU-xx`, `TR-xx`, `GU-xx`, fichas ganha/perde) — a maioria dos "problemas de curva" é problema de compreensão.
2. **Valores das fontes de XP** (seção 4) por fase/ambiente — ajuste fino, reversível, sem tocar na tabela de níveis.
3. **Posição dos desbloqueios** `DE-xx` (antecipar/atrasar 1–2 níveis) mantendo os dois caminhos.
4. **Degraus de IA** (reação, coordenação, uso de gadget) antes de mexer em vida/dano.
5. **Fórmula de XP** (expoente/base) — só com dados de vários ciclos, regenerando a tabela por script e comunicando a mudança; nunca reduzir nível/XP já conquistado por jogador algum (se a curva encurtar, quem já passou recebe o reconhecimento equivalente).

### 12.4 Metas numéricas provisórias

> **PROVISÓRIAS — confirmar com João e substituir por dados de playtest.** São alvos de projeto para a primeira rodada de testes, não promessas ao jogador.

- Nível 2 na primeira sessão para ≥90% dos jogadores que concluem o treinamento básico.
- Nível 8 (fim do aprendizado) entre 4–7 h para o jogador mediano.
- Todo o elenco funcional acessível até ~17 h pelo caminho lento; operador novo a cada 1–3 h nas primeiras 15 h pelo caminho escolhido.
- Taxa de vitória contra IA Normal entre 45–60% para jogadores na fase de consolidação; IA Fácil ≥70% para quem concluiu o treinamento.
- Nenhum operador acima de 40% de uso nas partidas da sua função; nenhuma função abaixo de 10% do uso total.
- Feitos de cooperação presentes em ≥80% das partidas completas; XP de cooperação+objetivo ≥50% do XP médio de partida.
- Diferença de XP/hora entre jogar só contra IA e jogar multiplayer ≤15% para perfil semelhante.
- Retorno após 14+ dias: ≥50% dos que voltam concluem uma partida na primeira sessão de retorno.

---

## 13. Exemplo de jornada do jogador típico

**Perfil:** joga ~5 h por semana (ex.: 3 sessões de ~1 h 40 ou 5 de 1 h), mistura IA e multiplayer depois da entrada protegida, não otimiza grind. Tempos derivados da tabela 3.3 (método em 3.4) — **estimativa**, não compromisso.

| Semana | Horas acumuladas | Nível aproximado | O que vive nessa fase |
|---:|---:|---:|---|
| 1 | 5 | 7 | Treinamento, IA Fácil→Normal, primeiros operadores/variantes (DE-02 a DE-06), primeiras partidas online protegidas se quiser |
| 2 | 10 | 10 | Consolidação: rotas alternativas, destruição a favor da equipe, quarto operador (DE-09) |
| 3 | 15 | 13 | Domínio de uma função, modificadores opt-in (DE-10), elenco quase completo |
| 4 | 20 | 15 | Última variante funcional (DE-12): daqui em diante, só cosmético/conveniência/reconhecimento |
| 6 | 30 | 18 | Desafio: IA Difícil, metas de domínio, conveniências extras (DE-13) |
| 8 | 40 | 21 | Desafios de maestria (DE-14), títulos de cooperação (RE-08/RE-13 no caminho) |
| 10 | 50 | 24 | Maestria: insígnias por função (DE-15), jogo pelo domínio e pela equipe |
| 12 | 60 | 26 | Cosméticos de alto reconhecimento (DE-16) |
| 14 | 70 | 28 | Reta final da trilha de nível |
| 16 | ~76 | 30 | Marco final (DE-17/RE-16); pós-jogo de maestria e prestígio cosmético opcional |

Leituras importantes da jornada: **o jogo funcional inteiro está aberto na semana 4**; as semanas seguintes são profundidade e reconhecimento. Quem jogar 2 h/semana chega ao mesmo ponto em ~38 semanas sem perder nada no caminho; quem jogar 15 h/semana chega em ~5 semanas sem ser travado por teto diário. Os dois estão jogando certo.

---

## 14. Pendências — [CONFIRMAR COM JOÃO]

Cada item: pergunta exata, por que importa e valor provisório adotado neste documento.

| ID | Pergunta exata | Por que importa | Valor provisório adotado |
|---|---|---|---|
| P-01 | Quais são os controles exatos no Android (toque/giroscópio?) e no PC (teclado/mouse, controle?), e o remapeamento é total nas duas plataformas? | Define assistência de mira, tutoriais `TU-xx` e se feitos de domínio são justos entre plataformas | Remapeamento total + assistência de mira graduável no Android; feitos de domínio sem exigência de plataforma |
| P-02 | Qual é a lista final de funções, operadores por função e gadgets por operador? | Dimensiona DE-03/DE-06/DE-09/DE-11 e o ritmo de desbloqueio | Regra estrutural: 1 operador/função no nível 1; demais a cada ~2–3 níveis ou por domínio, elenco completo até ~nível 14 |
| P-03 | Quais modos estão confirmados (inclui campanha/missões? cooperativo contra IA? ranqueado?) e qual o tamanho das equipes/partidas e duração típica? | Fontes de XP por partida, onboarding e seção 11 dependem disso | Partida de ~18 min como referência de cálculo; cooperativo contra IA assumido; ranqueado apenas opt-in pós-entrada |
| P-04 | Haverá objetivos diários/semanais, temporadas ou eventos? | Risco de FOMO/expiração; muda a seção 9 | Padrão: objetivos rotativos sem relógio; se houver relógio, valem as 5 condições da seção 9 |
| P-05 | Haverá monetização? Se sim, o quê exatamente é vendido? | Linha pay-to-win: funcional nunca vendido nem com atalho exclusivo | Se houver, só cosmético; operador/gadget apenas por nível/domínio |
| P-06 | O jogo funciona offline e sem conta, com progressão local completa? Conta é só para online/sincronização? | Princípio 10; quem joga só contra IA | Sim: offline/sem conta com progressão completa; conta opcional para online |
| P-07 | As sugestões de dificuldade (seção 5.4) podem vir ligadas por padrão, uma vez por tipo, com "não perguntar de novo"? | Dificuldade dinâmica só é ética se for transparente e recusável | Ligado só para a primeira sugestão de cada tipo; desligável para sempre |
| P-08 | As partidas online protegidas duram até o nível 8 ou 10 partidas online (o que vier depois)? Equipes podem ser completadas com IA? | Onboarding e anti-toxicidade (seção 7.1) | Até nível 8 ou 10 partidas online; completar com IA permitido |
| P-09 | Haverá jogo cruzado Android × PC? O jogador pode escolher fila só da própria plataforma? | Justiça de mira/assistência e escolha do jogador | Escolha de fila pelo jogador, sem diferença de XP |
| ~~P-10~~ | ~~Nomes finais dos arquivos irmãos do pacote~~ **Resolvido na harmonização:** [02](02-modo-treinamento.md), [03](03-tutoriais-passo-a-passo.md), [04](04-guias-de-referencia.md), [06](06-especificacao-para-integracao-joao.md), [07](07-checklist-playtest-e-qualidade.md) | — | Links relativos inseridos |
| P-11 | Existe sistema de detecção/furtividade e de reanimação de aliado? | Fontes de XP de domínio/cooperação marcadas como hipótese dependem disso | Se não existirem, substituir por feitos equivalentes declarados (seção 4) |
| P-12 | Quais são os requisitos mínimos (Android/PC) e o desempenho-alvo? | Assistência, HUD e leitura de áudio 3D precisam caber no aparelho mínimo | Nenhum valor assumido; nenhuma decisão de progressão depende disso, mas a interface sim |

---

## 15. Resumo para integração (Godot)

- **Dados, não código espalhado:** tabela de níveis (3.3), fontes de XP (seção 4), `DE-xx`/`RE-xx` (seção 8) e objetivos rotativos (seção 9) como recursos/tabelas editáveis, com a fórmula da seção 3.2 como fonte da tabela (regenerar por script ao mudar).
- **Resumo pós-partida** linha a linha (4.2) é requisito de interface, não enfeite: é o que torna a recompensa previsível.
- **Salvamento local primeiro:** progresso gravado localmente a cada ganho; sincronização (se houver conta) é espelho, nunca fonte única da verdade que possa apagar progresso.
- **Telemetria de playtest** (12.1) atrás de consentimento claro, agregada, sem dado pessoal desnecessário.
- **Nenhuma regra deste documento** exige servidor para funcionar contra IA/offline.

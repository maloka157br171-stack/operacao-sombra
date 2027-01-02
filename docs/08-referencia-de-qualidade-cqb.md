# OPERAÇÃO SOMBRA — 08 · Referência de qualidade: CQB letal e acabamento

> Pacote: treinamento, tutoriais e progressão · Projeto do Mateus · Jogo/integração: João
> Status: adendo de design original, não publicado. Este arquivo traduz uma referência de qualidade indicada pelo Mateus para a nossa frente (ensinar e fazer avançar) e registra o que ela exige do pacote 00–07 — sem copiar conteúdo de nenhum jogo.

## 1. A referência e o limite do que foi observado

**O que foi recebido:** um vídeo curto público (13 s) de gameplay de CQB — combate em ambiente fechado — de um FPS tático, com a descrição "O CQB é Mortal… Um Erro e Já Era". A orientação do Mateus: usar o vídeo como **régua do padrão visual e de acabamento** que o OPERAÇÃO SOMBRA deve alcançar, acompanhada pela frente de treinamento, tutoriais e progressão. **Não é para copiar o conteúdo do vídeo.**

**Limite de observação declarado (superado em 2027-01-01, ver seção 8):** este adendo foi escrito originalmente a partir dos metadados públicos do vídeo (duração, descrição e tema) e do que essa referência representa — gameplay de CQB de FPS tático de alto acabamento —, **não** de uma análise quadro a quadro. A observação direta posterior está registrada na seção 8, sem reescrever as seções 1–7. Por isso, nenhum detalhe visual específico do vídeo é afirmado aqui: nada de "a iluminação do vídeo é X" ou "a animação Y faz Z". Se o Mateus ou o João quiserem uma leitura fina de algum aspecto (ritmo de entrada, mixagem de áudio, leitura de HUD), isso vira uma tarefa separada de observação, e o resultado entra como ajuste neste arquivo — nunca como cópia de mapa, operador, arma, animação, interface, nome ou identidade do jogo de referência.

**O que a régua estabelece:**

1. **CQB é letal e o erro custa caro.** Em ambiente fechado, a distância é curta, o tempo de reação é mínimo e quem entra mal expõe o corpo inteiro para quem já está esperando. A sensação-alvo é tensão informada: o jogador sabe que pode cair em um instante, mas também sabe *por quê* — e o que fazer diferente.
2. **Leitura de ambiente antes do tiro.** Vãos de porta, cantos, móveis como cobertura ou ocultação, luz e sombra, som atrás da parede: a informação que decide o confronto chega antes do confronto. Acabamento alto, aqui, é o ambiente ser legível o bastante para o jogador ler essa informação.
3. **Acabamento visual e sonoro como parte da jogabilidade.** Não é enfeite: silhueta distinguível do fundo, animação de arma que comunica estado (mirando, recarregando, trocando), áudio que localiza e dimensiona a ameaça. Quando o acabamento falha, o jogador morre sem entender — e isso é defeito de ensino, não dificuldade.
4. **Domínio parece calmo.** O jogador bom de CQB não é o mais rápido no gatilho; é o que chega ao vão já sabendo onde olhar, em que ordem, com a mira no lugar certo e a equipe cobrindo o que ele não vê. A régua, para a nossa frente, é ensinar essa calma metódica.

**O que a régua NÃO autoriza:**

- Copiar mapas, cômodos, operadores, gadgets, armas, animações, sons, interface, textos ou identidade visual do jogo de referência — nem "inspirado de perto". Traços genéricos do gênero (entrar em cômodo, fatiar ângulo, checar canto) são técnicas universais de FPS tático e podem ser ensinadas com palavras, cenários e exercícios próprios, como já vale na base definida do [arquivo 01](01-pressupostos-e-pendencias-joao.md) §1.
- Transformar letalidade em punição: a régua é o teto de qualidade e de tensão, não uma licença para frustrar iniciante. Os princípios do [arquivo 01](01-pressupostos-e-pendencias-joao.md) §2 continuam valendo inteiros (ensinar fazendo, escada contra IA sem tranca, erro no tutorial nunca pune, acessibilidade desde o início).
- Prometer paridade visual com um jogo específico em qualquer hardware: desempenho e requisitos são pendência B-08, e a meta se formula como critério de legibilidade (seção 4), não como comparação de captura de tela.

## 2. O que o jogador precisa aprender para sobreviver a esse CQB

A tabela abaixo é o coração do adendo: cada habilidade que o CQB letal exige, onde o pacote atual já a ensina (por código) e qual é a lacuna real em relação à régua. "Lacuna" aqui significa: sem esse reforço, o jogador chega ao cômodo sem a ferramenta que a referência pressupõe.

| # | Habilidade de CQB | Já existe no pacote | Lacuna em relação à régua |
|---|---|---|---|
| 1 | **Parar antes do vão e decidir** — porta não se atravessa no embalo; para-se, ouve-se, escolhe-se como entrar | TU-03 (abrir porta devagar, ruído nomeado); TR-03 (interações); GU-03 (ruído por superfície) | Nenhum tutorial ou treinamento ensina a *pausa de decisão* como passo próprio. TU-03 ensina a abrir devagar, mas o jogador nunca pratica "parar, ouvir, decidir" diante de um vão com ameaça possível |
| 2 | **Fatiar ângulos** — revelar o cômodo em fatias, girando em torno do vão sem expor o corpo inteiro de uma vez | GU-04 (agachar, inclinar e espiar esquinas, verbete preenchido); TR-17 menciona ângulos e fogo cruzado | É a maior lacuna do pacote: não há treinamento dedicado a fatiar ângulo nem verbete de entrada em cômodo. GU-04 ensina a espiar esquina; fatiar um cômodo inteiro, em ordem, com a mira acompanhando a fatia, não é praticado em nenhum TR |
| 3 | **Checar cantos em ordem** — os cantos próximos ao vão primeiro, depois o fundo do cômodo, sem virar as costas para área não verificada | TR-14 (entrada coordenada em cômodo, IA em dificuldade baixa); TR-15 (defender vãos) | TR-14 é um único cômodo, uma única vez, já com equipe executando o plano. Falta repetição curta e variada de checagem de cantos (cômodos com disposições diferentes) até virar reflexo |
| 4 | **Mira pré-posicionada** — a mira já aponta para onde a ameaça provavelmente aparece (altura e lado certos) antes de a fatia abrir | TR-02 (câmera e mira, sensibilidade); TR-04 (mirar e recuo em alvos de silhueta); GU-02, GU-06 | TR-04 usa alvos que surgem para serem atingidos; ninguém ensina a *colocar a mira antes* — a habilidade que separa quem reage de quem já estava esperando. Sem isso, o CQB letal vira teste de reflexo puro |
| 5 | **Disciplina de mira e gatilho** — rajadas curtas, não atirar em vulto, confirmar alvo antes do disparo (fogo amigo) | TR-04 (rajadas curtas, agrupamento como informação); GU-06 (recuo); GU-28 (fogo amigo e etiqueta, preenchido) | Cobertura boa. Reforço pontual: exercício de *não atirar* (aliado ou civil simulado cruza a linha) — hoje a disciplina é ensinada como precisão, não como contenção sob susto |
| 6 | **Ouvir antes de ver** — passos, porta, gadget e recarga atrás da parede localizam e dimensionam a ameaça | TR-11 (áudio 3D, 6 de 8 direções, com indicador visual equivalente); TU-09 (primeiro som tático); GU-25 e GU-26 (preenchidos) | Cobertura forte. Lacuna de integração: TR-11 treina direção de som em sala de instrução; falta aplicar a escuta *no vão*, como parte da decisão de entrar (ligar ao item 1) |
| 7 | **Gadget antes da entrada** — observar/distrair antes de expor o corpo; gadget gasto na hora certa vale mais que gadget guardado | TR-09 (gadgets por categoria); TU-07 (primeiro gadget); TU-13 (testar gadget novo); GU-09, GU-10, GU-12 | As categorias são provisórias (B-02) e o treino é por estação isolada. Falta o gesto completo: parar no vão → gadget → ler o resultado → entrar (ou não entrar) |
| 8 | **Destruição como ferramenta e como risco** — abrir ângulo novo, mas pagando em ruído e exposição; reconhecer a abertura que é armadilha | TR-10 (o que quebra, passagem útil × perigosa); TU-08, TU-12; GU-13, GU-14, GU-15 | Cobertura boa. Reforço: destruição *dentro* do CQB (abrir linha de visão para um cômodo já ocupado) aparece só em TR-17; vale uma variação repetível disso |
| 9 | **Comunicação curta em equipe** — chamadas de posição e de estado ("cômodo limpo", "contato", "recarregando") sem discurso | TR-12 (marcações e comandos rápidos, voz opcional); TU-10 (marcar para a equipe); GU-23 (preenchido), GU-21 e GU-24 (previstos, não preenchidos) | GU-21 (chamadas de posição) e GU-24 (voz em equipe) estão entre os 21 verbetes ainda não preenchidos — justamente os dois que o CQB em equipe mais usa. Também falta vocabulário de estado do cômodo nas mensagens rápidas |
| 10 | **Entrar com cobertura, não sozinho** — quem entra, quem cobre o vão, quem olha o corredor atrás | TR-14 (entrada com cobertura da IA); TR-16 (suporte); TR-17 (fogo cruzado); GU-16, GU-19 | Existe, mas tarde (trilha Avançado, depois de ~61 min de Fundamentos + Intermediário). Para a régua, o jogador precisa *ver* a entrada em equipe funcionando já na minioperação do onboarding, mesmo sem executá-la sozinho |
| 11 | **Recuperar-se do erro** — tomou tiro ou errou a entrada: sair da linha, recarregar em cobertura, socorrer, replanejar em vez de insistir no mesmo vão | TR-05 (recarregar em cobertura); TR-16 (socorrer aliado); TU-05 (recarga segura); TU-16 (revisão pós-operação) | Falta ensinar a *retirada curta* como jogada legítima: recuar do vão, fechar ângulo, tentar outra rota (TR-07 ensina rotas no mapa, não a desistência tática de um cômodo). Hoje o pacote ensina a entrar e a defender, não a abandonar uma entrada ruim |
| 12 | **Pressa × velocidade** — rápido é decidir cedo e mover-se sem hesitar no vão; pressa é correr sem ler. O vão se atravessa decidido, o corredor se lê devagar | TR-01 (andar, correr, ruído); TR-21 (rotas e rotação, tempo como registro pessoal); GU-03 | O conceito não é nomeado em nenhum arquivo. Sem nome, o jogador interpreta "CQB letal" como "preciso correr" — o oposto da régua. Precisa de verbete e de um exercício que premie decisão cedo, não cronômetro |

**Leitura da tabela:** o pacote cobre bem os *sistemas* (áudio, gadget, destruição, comunicação por marcação, recarga) e cobre mal o *gesto central do CQB* — a sequência parar → ouvir → fatiar → checar cantos → entrar com cobertura → comunicar estado. Hoje essa sequência só aparece inteira, uma vez, em TR-14, já na trilha Avançada. A régua pede o contrário: a sequência é o fundamento, apresentada cedo em versão segura e repetida em variações curtas até virar hábito. As propostas da seção 3 fazem isso **sem renumerar nada**: reaproveitam códigos existentes, acrescentam variações repetíveis (que o [arquivo 02](02-modo-treinamento.md) §4 já prevê) e preenchem verbetes já previstos.

## 3. Ajustes propostos ao pacote (para decisão do Mateus)

Nada abaixo foi aplicado ainda aos arquivos 02–05; são propostas concretas, dimensionadas para caber no pacote sem quebrar numeração, tempos declarados ou a curva de XP. Se o Mateus aprovar, a aplicação é edição localizada nos arquivos citados.

### 3.1 Treinamento (arquivo 02)

1. **Variação repetível "Cômodo em fatias" derivada de TR-14** (3–5 min, no molde dos desafios por função do §4.2): cômodos curtos com disposição variada (móveis, cantos, segunda porta), critério de conclusão = checar os cantos em ordem e comunicar o estado, com ou sem confronto. Medalha de domínio = concluir sem expor o corpo inteiro ao vão antes de fatiar (detectável por posição/ângulo, se o João confirmar viabilidade — senão, critério por resultado: sem tomar dano simulado). É a repetição que transforma TR-14 de demonstração em habilidade.
2. **Exercício de mira pré-posicionada dentro de TR-04** (sem mudar o tempo de 4 min): parte dos alvos passa a surgir em vãos e cantos, e o feedback mostra onde a mira estava *antes* do alvo aparecer ("sua mira já estava no vão" × "você procurou o alvo"). Ensina o item 4 sem treinamento novo.
3. **Estação de contenção em TR-09/TR-17**: alvo que não se atira (aliado de IA ou figura neutra simulada cruzando a linha) misturado aos alvos legítimos, com feedback que nomeia o acerto de *não* atirar. Reforça o item 5 e GU-28.
4. **Variação "entrada abandonada" em TR-17 ou TR-23**: cenário em que a entrada planejada se revela ruim (ameaça posicionada, gadget gasto) e a solução correta é recuar, fechar o ângulo e rotacionar. Critério de conclusão aceita a retirada como sucesso explícito — ensina o item 11.
5. **Minioperação do onboarding com entrada em equipe visível**: sem mudar TU-01…TU-10, a minioperação de 10–20 min (arquivo 03 §2.1) passa a incluir um cômodo em que aliados de IA executam a sequência parar → fatiar → entrar enquanto o jogador cobre o vão. O jogador vê a régua funcionando antes de precisar executá-la (item 10).

### 3.2 Tutoriais (arquivo 03)

6. **Passo contextual de pausa no vão**, acoplado a TU-03 ou ao primeiro vão da minioperação (15–30 s, sem tutorial novo): texto de tela curto — "Pare antes da porta. Ouça." — seguido de um som atrás da parede que o jogador localiza (reaproveita TU-09). Ensina o item 1 no momento em que ele importa, sem alongar os 9 min 30 s guiados de forma relevante; se o tempo total mudar, a seção 3.3 do arquivo 03 é recalculada na aplicação.
7. **Chamadas de estado nas mensagens rápidas** ensinadas em TU-10: além de marcar ponto, o jogador emite uma chamada de estado ("limpo" / "contato") numa situação preparada. Depende de o João confirmar o conjunto de mensagens rápidas (B-01/B-03); até lá, texto provisório rotulado.

### 3.3 Guias (arquivo 04)

8. **Preencher GU-21 (chamadas de posição e nomes de lugares) e GU-24 (voz em equipe)** — já previstos na taxonomia, hoje entre os 21 não preenchidos — com vocabulário curto de CQB: nome de cômodo/vão, estado do cômodo, pedido de cobertura, aviso de recarga. Sem inventar nomes de lugares de mapa nenhum: o verbete ensina o *molde* da chamada; os nomes reais entram quando B-04 fechar.
9. **Verbete novo de entrada em cômodo — proposta, exige decisão:** a taxonomia atual não tem verbete para a sequência de entrada (fatiar, cantos, vão). Opções: (a) ampliar GU-04 (espiar esquinas) com uma seção de entrada em cômodo; (b) criar GU-37 "Entrar num cômodo: fatiar, checar, comunicar", quebrando a contagem fechada de 36 verbetes registrada nos arquivos 00, 01 e 04. **Recomendação: (a)** — mantém a numeração e o ID estável, e GU-04 já é o verbete que o jogador abre ao pensar em esquina. Se o Mateus preferir verbete próprio, a renumeração é consciente e registrada.
10. **Nomear pressa × velocidade** dentro de GU-03 (mover-se e ruído, já preenchido): um parágrafo e um erro comum ("correr no vão para 'não dar tempo' — quem espera já está mirando; velocidade é decidir antes"). Fecha o item 12 sem verbete novo.

### 3.4 Progressão e dificuldade (arquivo 05) — sem tocar nos números

11. **Nenhuma mudança de XP, níveis ou desbloqueios é proposta.** A curva do arquivo 05 (níveis 1–30, 77.820 XP, conteúdo funcional até o nível 15) já comporta CQB letal porque a dificuldade cresce por complexidade de decisão (§5.1) e a escada contra IA (§5.2) separa *aprender o gesto* de *sobreviver ao gesto contra gente*. O que a régua pede é calibragem de conteúdo dentro dessa estrutura, detalhada na seção 5 abaixo.
12. **Feitos de domínio de CQB como cosmético opt-in** (se o Mateus quiser): medalhas de entrada limpa ligadas à variação do item 1, no molde RE-19…RE-22 — registro pessoal, sem vantagem, sem ranking. Exige IDs novos de recompensa; só entra com decisão registrada, para não quebrar a contagem DE-01–18/RE-01–22.

## 4. Critérios de aceitação de acabamento que afetam o aprendizado

Recomendações para o João, sem invadir a frente dele (jogo e integração): cada critério é formulado como **o que o jogador precisa conseguir perceber**, porque é isso que o treinamento pressupõe. Se um critério falhar, o conserto é de acabamento — não se compensa ensinando o jogador a "adivinhar". Nenhum número de hardware é inventado aqui; metas de desempenho continuam pendência B-08 e os critérios de aceitação testáveis vivem no [arquivo 06](06-especificacao-para-integracao-joao.md) §7 e no [arquivo 07](07-checklist-playtest-e-qualidade.md) §3–4.

| Critério de percepção | Por que o aprendizado depende dele | Ligação |
|---|---|---|
| **Silhueta legível em interior:** operador (aliado, inimigo, neutro) distinguível do fundo em cômodo claro, escuro e contra a luz da janela/porta, nas duas plataformas e no tamanho real de tela do Android | Fatiar ângulo e disciplina de gatilho (itens 2 e 5) pressupõem identificar antes de atirar; se a silhueta some no fundo, o erro é do jogo | B-08 (requisitos); GU-32 (contraste); arquivo 07 §4.2/4.4 |
| **Iluminação que informa, não que esconde:** cantos escuros existem como risco tático, mas a diferença entre "canto escuro verificável" e "preto absoluto" é consistente e aprendível | Checar cantos (item 3) só vira habilidade se o jogador puder aprender o que cada nível de sombra significa | B-04 (mapas); arquivo 07 §4.4 |
| **Feedback de acerto, dano e direção imediato e inequívoco:** o jogador sabe que acertou, que foi atingido e de onde veio, sem depender de um único canal (som + indicador visual + vibração ajustável no Android) | Recuperar-se do erro (item 11) exige saber a direção do dano no instante em que ele acontece; revisão pós-tentativa (TU-16) não substitui o feedback ao vivo | B-01 (controles/vibração); GU-26; arquivo 05 §5.3 |
| **Animações de arma legíveis:** mirar, recarregar, trocar e usar gadget têm leitura clara de início/fim, inclusive para quem observa um aliado; a arma não bloqueia o vão inteiro da tela ao mirar | Recarga em cobertura (TR-05) e gadget antes da entrada (item 7) são decisões de tempo; se o estado da arma é ambíguo, a decisão vira chute | B-02 (gadgets); TR-05, TU-05 |
| **Áudio posicional confiável:** direção, distância aproximada e abafamento por parede/piso consistentes entre fone, alto-falante do celular e indicador visual equivalente — sem contradição entre canais | Ouvir antes de ver (item 6) é fundamento do pacote (TR-11, TU-09); áudio que mente destrói a confiança que o treinamento constrói | GU-25, GU-26; arquivo 07 §3.1 (critério sem som × com fone) |
| **HUD mínima que não esconde ameaça:** objetivo, estado da equipe e marcadores legíveis sem cobrir cantos e vãos; tamanho/opacidade ajustáveis desde o nível 1 | O canto da tela é onde a ameaça aparece no CQB; HUD que ocupa esse espaço ensina o jogador a não olhar para lá | B-01; arquivo 05 §5.3 (assistências); GU-32 |
| **Desempenho estável no gesto, não só na média:** entrada em cômodo, destruição e vários operadores em tela não podem derrubar a fluidez justamente no instante da decisão, em Android e PC dentro dos requisitos que o João fechar | CQB letal com travamento vira morte injusta e quebra a regra de ouro do arquivo 05 §6 (perdeu porque decidiu mal, ou porque o jogo não deixou?) | B-08; GU-33; arquivo 07 §4.4 |
| **Movimentação previsível no vão:** parar, agachar, inclinar e atravessar respondem igual sempre, sem escorregar nem prender em batente/móvel | Fatiar ângulo (item 2) é controle fino de exposição; imprevisibilidade de colisão pune a técnica correta | B-01, A-01 (conjunto de movimentação); TR-01 |
| **Destruição legível:** o que quebra, o que não quebra e o estado de um módulo já danificado são reconhecíveis antes do gasto, com ruído proporcional ao tamanho da abertura | Destruição como ferramenta e risco (item 8) pressupõe leitura prévia do material (TU-08 já ensina "isto quebra, aquilo não") | GU-13, GU-14; TR-10 |

**Como usar esta tabela:** cada linha vira um item observável no playtest (seção 6) e, se o João concordar, um critério de aceitação no arquivo 06 §7. Nenhuma linha exige copiar solução visual de outro jogo — exige que a *nossa* solução seja legível.

## 5. CQB letal sem frustrar o iniciante (coerência com o arquivo 05)

A referência mostra o teto: um erro e acabou. O pacote mostra o caminho: ninguém começa no teto. As duas coisas convivem se a letalidade for **propriedade do confronto**, não do processo de aprender:

1. **Escada contra IA como amortecedor da letalidade** (arquivo 05 §5.2, sem mudança): IA Fácil reage devagar e erra mais — o jogador pratica a sequência de entrada inteira e sobrevive aos primeiros erros; IA Normal cobra a sequência; IA Difícil/Especialista cobra velocidade de decisão. O que muda entre degraus é reação, coordenação e variedade — **não** uma vida/dano que transforme o mesmo erro em morte só no degrau alto sem aviso. Se o João fechar dano/tempo-para-cair diferentes por modo (B-03), o treinamento declara a diferença antes, nunca descobre por punição.
2. **Punição que ensina:** cair num cômodo gera, na revisão (TU-16 e revisão pós-tentativa do arquivo 02 §5), a resposta a três perguntas — de onde veio, o que eu expus, qual era a alternativa (fatiar mais, gadget antes, outra rota, recuar). Sem essa revisão, letalidade só ensina medo; com ela, cada morte vira a lição que a referência resume em "um erro e já era" — só que aqui o jogador aprende qual foi o erro.
3. **Repetição curta de cômodo** (item 1 da seção 3.1): o antídoto da frustração não é deixar o CQB fácil, é deixar *tentar de novo* barato — cômodo de 3–5 min, reinício imediato, variação anunciada, critério visível antes. É o mesmo princípio dos desafios repetíveis do arquivo 02 §4 aplicado ao gesto central.
4. **Revisão espaçada de fundamentos:** fatiar, checar canto e mira pré-posicionada são fundamentos que enferrujam; os objetivos rotativos sem relógio do arquivo 05 §9 podem incluir, como proposta, um objetivo de fundamento ("limpe 3 cômodos checando os cantos") — sem streak, sem prazo, sem XP extra que vire obrigação. Entra só se o Mateus aprovar; não altera fontes nem tetos de XP do arquivo 05 §4.
5. **Multiplayer protegido continua valendo** (arquivo 05 §7, TU-14/TU-15): a régua de qualidade não muda a fila de estreia nem a etiqueta. Jogador novo em CQB contra veterano aprende só a cair; a proteção inicial é o que permite a ele chegar ao nível da referência um dia.
6. **Assistências não são vergonha** (arquivo 05 §5.3): assistência de mira no Android, indicadores visuais de som e contraste de silhueta são o que tornam o CQB letal *jogável* nas duas plataformas. A régua é de acabamento e tensão, não de exclusão de quem joga no toque ou sem fone.

**Proposta que depende de decisão do Mateus:** se um dia houver um modo ou degrau explicitamente "letal" (dano alto, pouca margem, para quem já domina), ele entra como **escolha declarada** no topo da escada — nunca como padrão escondido nem como requisito de progressão funcional. Isso não está no pacote atual e não é proposto como necessário; fica registrado porque a referência pode puxar essa conversa.

## 6. Checklist de verificação da régua no playtest

Para usar junto com o roteiro e os critérios do [arquivo 07](07-checklist-playtest-e-qualidade.md) (§1.5 tarefas, §1.6 observação, §3 aprovação), nos dois dispositivos separadamente. Cada item é observável sem perguntar opinião: ou o participante faz, ou não faz.

**O jogador aprendeu o gesto?**

- [ ] Diante de um vão novo, o participante **para antes de atravessar** sem o condutor lembrar (item 1).
- [ ] Ao entrar, **fatia o ângulo** em vez de expor o corpo inteiro de uma vez — ou, se expõe, percebe e corrige na tentativa seguinte (item 2).
- [ ] **Checa os cantos próximos** antes de avançar para o fundo do cômodo (item 3).
- [ ] A **mira já está no vão/canto** quando a ameaça aparece, em vez de procurar o alvo depois (item 4).
- [ ] Diante de figura que não deve ser atingida, **contém o disparo** (item 5).
- [ ] Usa **som ou indicador visual** para decidir antes de entrar, e a decisão combina com o que havia atrás da parede (item 6).
- [ ] Usa **gadget antes da entrada** quando ele está disponível, em vez de guardar até o fim (item 7).
- [ ] Comunica **estado do cômodo** por marcação/mensagem rápida sem precisar de voz (item 9).
- [ ] Após um erro, **recua, recarrega em cobertura ou muda de rota** em vez de repetir a mesma entrada do mesmo jeito (item 11).
- [ ] No pós-teste, descreve com as próprias palavras a diferença entre **pressa e velocidade** (item 12).

**O acabamento sustenta o gesto?** (seção 4, um item por linha da tabela)

- [ ] Nenhuma morte é atribuída pelo participante a "não vi / não ouvi / travou / a arma escondeu" sem que isso vire achado registrado com gravidade (arquivo 07 §1.8) — morte por decisão é esperada e bem-vinda; morte por ilegibilidade é defeito.
- [ ] Sem som, o participante localiza a ameaça pelo indicador visual; com fone, pelo áudio 3D; os dois canais não se contradizem (critério já existente no arquivo 07 §3.1, aqui aplicado ao vão).
- [ ] No Android, nenhum bloqueante de ergonomia aparece justamente nos botões do gesto (agachar, inclinar, gadget, marcação) durante a entrada.
- [ ] A entrada em cômodo com destruição e vários operadores mantém fluidez percebida estável nos dois dispositivos (dentro dos requisitos B-08 quando fechados).

**A letalidade ensina em vez de expulsar?**

- [ ] Após cair num cômodo, o participante sabe dizer **de onde veio e o que faria diferente** — ou encontra essa resposta na revisão sem ajuda do condutor.
- [ ] O participante **tenta de novo por vontade própria** (repetição curta) em vez de abandonar o treinamento/operação após a primeira queda.
- [ ] Ninguém relata a sensação de "morri e não sei por quê" como experiência dominante da sessão; se relatar, é achado de ensino/acabamento, não de "dificuldade boa".
- [ ] A curva percebida continua sem "parede" na primeira sessão (critério do arquivo 07 §3.2), mesmo com o CQB no nível da régua nos degraus altos da IA.

**Registro:** achados deste checklist entram na planilha de observação do arquivo 07 §1.6 com o código do item (1–12 da seção 2) ao lado, para a correção voltar ao arquivo certo: gesto não aprendido → 02/03/04; acabamento ilegível → João via arquivo 06; letalidade frustrante → calibragem da escada no arquivo 05, sem tocar em XP.

## 7. Decisões pendentes

**Para o Mateus:**

1. Aprovar os ajustes da seção 3 (itens 1–10) para aplicação nos arquivos 02–04 — em especial a variação repetível "Cômodo em fatias" e o preenchimento de GU-21/GU-24.
2. Verbete de entrada em cômodo: ampliar GU-04 (recomendado) ou criar GU-37 quebrando a contagem fechada de 36 (item 9).
3. Medalhas cosméticas de domínio de CQB e objetivo rotativo de fundamento (itens 12 e seção 5.4) — ambos opcionais, ambos exigem IDs/decisão registrada.
4. Se a referência deve puxar um degrau/modo "letal" opt-in no futuro (seção 5, proposta registrada, não necessária agora).

**Para o João** (somam-se às pendências do [arquivo 01](01-pressupostos-e-pendencias-joao.md), sem criar lista paralela):

5. B-01/B-03: conjunto de mensagens rápidas inclui chamadas de estado do cômodo? (item 7)
6. B-02: categorias finais de gadget sustentam o gesto "gadget antes da entrada" para todas as funções, ou alguma função entra sem essa ferramenta? (item 7 da seção 2)
7. B-04: o mapa de instrução tem cômodos variados o bastante para a repetição curta com disposições diferentes, ou a variação precisa de arena própria? (item 1 da seção 3.1)
8. B-08: requisitos e metas de desempenho que tornam os critérios da seção 4 testáveis em Android e PC reais.
9. Viabilidade de detectar "exposição no vão" para critério de medalha, ou o critério fica só por resultado (item 1 da seção 3.1).

Nada neste adendo muda a base definida, os princípios do arquivo 01 §2, os números de progressão do arquivo 05 ou a numeração fechada do pacote. A régua sobe o sarrafo do gesto central do jogo — e o pacote, com os ajustes acima, ensina esse gesto em vez de apenas pressupô-lo.

## 8. Atualização: observação direta do vídeo (2027-01-01)

O limite declarado na seção 1 foi superado: o vídeo de referência (13 s) foi assistido diretamente, com som, pelo player oficial de incorporação do TikTok, sem login, curtida, comentário, seguir ou download. O que segue é descrição objetiva do observado, para calibrar a régua — continua proibido copiar conteúdo, cenário, arma, animação ou identidade do jogo de referência.

**O que aparece, em ordem:**

- Primeira pessoa dentro de uma casa residencial, olhando por uma abertura em arco para um corredor com escada à esquerda, porta fechada ao fundo, tapete, móvel pequeno e estante com livros à direita. A câmera segura esse ângulo; não há sequência longa de limpeza de cômodos.
- Arma moderna escura com mira holográfica/reflex grande e detalhes de trilho; mão esquerda com luva clara, antebraço com dispositivo de pulso detalhado. Costura e desgaste da luva e bordas da arma são modelados com clareza.
- No início, a arma é inclinada perto da câmera por alguns segundos, em gesto de inspeção/checagem de carregador, e volta para o arco. Não dá para confirmar um ciclo completo de recarga; lê-se como manuseio da arma segurando o ângulo.
- No meio, um segundo operador em kit completo aparece adiante, à direita do arco: capacete com acessórios montados, máscara, equipamento em tons terrosos e fuzil. O ritmo é lento e deliberado — segurar o canto/arco, sem correr — até o confronto virar de repente.
- Por volta de 8–10 s a vista cai e inclina, a arma sai da posição pronta, surge uma vinheta avermelhada de dano e a câmera termina baixa, perto do chão, olhando o braço/perna do personagem e o fuzil ao lado: o jogador foi atingido e incapacitado. Os segundos finais têm um "zzzz" desenhado em branco, toque cômico de edição. Sem feed de eliminação nem tela de renascimento.

**Ambiente, luz e materiais:** luz interna quente com sombras suaves, paredes claras com uma seção verde-pálida, piso de madeira, tapete, guarnições pintadas, estante e livros, balaustrada da escada. Materiais convincentes para um FPS tático em acesso antecipado: parede fosca, veio da madeira, tecido da luva/equipamento, metal e polímero escuros da arma. A imagem é vertical, recortada e comprimida, então o detalhe fino de textura é mais suave que numa captura nativa de PC; algumas superfícies parecem limpas, com pouco desgaste.

**HUD:** nenhum HUD do jogo visível — sem mira fora da ótica, barra de vida, contador de munição, bússola, minimapa ou texto de objetivo. Os únicos elementos sobrepostos são a marca do criador, a interface do TikTok e o "zzzz" editado.

**Áudio:** uma fala em português é claramente audível, uma chamada de posição sobre estar olhando o corredor e haver uma cozinha e uma porta fechada perto da entrada do segundo andar. Sem música identificada. Efeitos sonoros individuais (tiro, passos, recarga, impacto) não puderam ser verificados com confiabilidade a partir da transcrição; o conteúdo audível confirmado é a chamada falada sobre o gameplay.

**O que a observação confirma e ajusta na régua:**

1. **Confirma o gesto central:** segurar o arco/corredor com calma, companheiro adiante cobrindo, chamada de posição curta e letalidade imediata quando o erro acontece. É exatamente a sequência parar → ouvir → fatiar → comunicar que a seção 2 aponta como lacuna do pacote; os ajustes propostos na seção 3 seguem válidos e ganham prioridade, em especial a pausa no vão, fatiar ângulos, mira pré-posicionada e GU-21/GU-24.
2. **Acabamento que se lê:** o que vende a qualidade no clipe é o modelo de arma/mãos detalhado, o kit do companheiro, os móveis domésticos reconhecíveis e a luz quente com sombra suave. Para a nossa frente, isso vira critério de legibilidade (seção 4): silhueta e estado da arma legíveis, ambiente doméstico lido de relance — sem prometer paridade visual.
3. **HUD ausente no clipe** não prova HUD ausente no jogo: o recorte vertical pode esconder as bordas. Nenhuma decisão de interface sai daqui; a leitura de HUD continua pendência de observação própria, se o Mateus quiser.
4. **Limites do clipe:** compressão, recorte vertical, trecho curto de movimento; sem arrombamento de porta, sem demonstração de lean, sem corrida e sem limpeza estendida de cômodos. A régua de ritmo vem do que foi visto — deliberado até o confronto — e não de inferência sobre o resto do jogo.

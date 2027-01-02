# OPERAÇÃO SOMBRA — Adaptação de treinamento e progressão para a réplica Roblox

> **Decisão do Mateus (2027-01-01):** réplica simplificada e jogável do OPERAÇÃO SOMBRA no Roblox, com todo mundo trabalhando nela, enquanto o jogo principal em UE5 espera mais Muses e o servidor. O UE5 continua separado e **nada da réplica substitui ele**. **Nada é publicado sem aprovação do Mateus e o custo é R$ 0.**
>
> **Parte desta frente (Kaio):** treinamento e progressão adaptados ao Roblox. Este documento adapta o que já existe no pacote — não inventa números novos e não decide pelo Mateus nem pelo João.
>
> **Fontes:** documento de design da réplica (especificações incorporadas abaixo), [dados/progressao.json](../dados/progressao.json), [12-progressao-skins-tempo-conquista-rank.md](../12-progressao-skins-tempo-conquista-rank.md), [13-conquistas-detalhadas.md](../13-conquistas-detalhadas.md), [02-modo-treinamento.md](../02-modo-treinamento.md), [03-tutoriais-passo-a-passo.md](../03-tutoriais-passo-a-passo.md) e [experiencia-jogador/01-rampa-de-entrada-e-tutorial.md](../experiencia-jogador/01-rampa-de-entrada-e-tutorial.md).

## 1. A réplica v1, como especificada

- **Formato:** FPS tático **5v5 ataque/defesa**, objetivo **maleta/extração**, sites **A e B**.
- **Mapas:** favela **Alto da Antena** primeiro (desenho do Mansn), fábrica abandonada depois; 5 mapas novos depois da v1.
- **Arsenal v1:** **12 armas iniciais** cobrindo as classes (as outras 69 entram por levas depois da v1); loadout de **1 pistola + até 2 grandes + 1 branca**; dano por região; peso/mochila de **25 kg**; **3 coletes livres desde o início + capacete**; penetração por calibre; **destruição simplificada por parede marcada**; granadas **M67/M18/M84 + C4**.
- **Clássicas:** 5v5 maleta/extração, **primeiro a 3** (máx. 5 rodadas), **troca de lado após a 2ª**, **sem efeito no rank**, XP por vitória/derrota/rodada/abate/objetivo.
- **Ranqueadas:** **5 divisões Bronze a Diamante**, **RP visível sem MMR escondido**, **primeiro a 4** (máx. 9, overtime até 3), **5 colocações por temporada**, reset suave, escudo de rebaixamento, **abandono = derrota + −15 RP**, temporada de 3 meses (proposta).
- **Progressão confirmada:** **30 níveis, 77.820 XP, ~75,8 h**, **42 conquistas**, skins só por **tempo, conquista e rank**, nada comprado, nada expira.
- **Fora da v1:** fotorrealismo, as 69 armas restantes, penetração por arma, sangramento, anti-cheat, ban de mapa/operador, grupo de 4, requisito nível 10 + 10 clássicas, fumaça avançada. (Ban, grupo de 4 e requisito de nível são **pendências de decisão do Mateus** — seção 7.)
- **Estrutura:** Luau/Roblox Studio — `ServerScriptService` / `ReplicatedStorage` / `StarterPlayer`; esqueleto em `roblox/` pronto para importar no Studio.
- **Divisão:** João núcleo Luau; Marcos visuais; Mansn mapa Alto da Antena; **Kaio treinamento e progressão**; Maik testes/apoio; Neison pesquisa FPS Roblox; Anderson não participa (só edições de vídeo).

## 2. O que transfere direto, sem mudar número

A progressão inteira transfere como está, porque já era dado, não desenho de motor:

| Peça | Como entra na réplica |
|---|---|
| 30 níveis, 77.820 XP, ~75,8 h | Tabela idêntica à do [progressao.json](../dados/progressao.json), já no módulo Luau |
| 12 skins de tempo (níveis 2, 3, 5, 8, 10, 12, 15, 18, 21, 24, 27, 30) | Mesmos IDs estáveis `skin_tempo_01`–`12`; visual do Marcos referencia o ID |
| 5 divisões Bronze a Diamante | Mesmas divisões decididas; a ranqueada da réplica se adapta a elas, com RP visível |
| Skin por divisão alcançada | Permanente pela maior divisão já alcançada; cair de divisão ou reset suave de temporada **não** remove skin |
| 42 conquistas CQ-01–42 | Mesmos IDs, requisitos, vias solo/IA e textos de tela; eventos emitidos pelo núcleo do João |
| Regra das skins | Só tempo/conquista/rank; nada expira, nada se compra, progresso nunca regride, nenhuma skin dá vantagem funcional ou de visibilidade |
| Arsenal livre | As 12 armas da v1, os 3 coletes e o capacete são livres desde o início — nenhum item funcional é desbloqueio de progressão. Arma nova que entrar por leva entra liberada para todos no mesmo dia |

**Módulo entregue:** [`ServerScriptService/Data/Progression.lua`](ServerScriptService/Data/Progression.lua) — tabela de XP dos 30 níveis (XP para o próximo e acumulado), função de nível a partir do XP total, skins de tempo por nível, 5 divisões com skin por divisão alcançada, 16 fontes de XP com tetos e as 42 conquistas como tabela de dados (id, nome, família, requisito numérico e texto, via solo, evento, skin, texto de tela). Comentado em PT-BR, só leitura: quem grava progresso é o servidor.

**Um conflito para reconciliar (não decido aqui):** o design diz que as clássicas dão XP por "vitória/derrota/rodada/**abate**/objetivo", mas a progressão vigente ([arquivo 12](../12-progressao-skins-tempo-conquista-rank.md) e JSON) fixa **abate isolado = 0 XP** — XP vem de objetivo, cooperação, exploração e treinamento. O módulo Luau mantém a regra vigente (abate isolado = 0, tetos por partida nas fontes). Se o Mateus quiser XP por abate nas clássicas da réplica, é mudança de regra dele: aí ajusto a fonte no módulo e registro a exceção. Até lá, "XP por abate" pode ser lido como o abate dentro do objetivo já coberto pelas fontes de objetivo/cooperação — **[HIPÓTESE — confirmar com Mateus]**.

## 3. Treinamentos TR adaptados à v1

Os 24 treinamentos ([arquivo 02](../02-modo-treinamento.md), 4 trilhas, 183 min no desenho UE5) miram agora os sistemas que existem na v1: maleta/extração, sites A/B, 12 armas, coletes livres, destruição por parede marcada, clássicas antes de ranqueadas. O que depende de sistema fora da v1 fica só no UE5, sem renumerar nada.

### Entra na réplica (versão simplificada)

| TR | Adaptação Roblox v1 |
|---|---|
| TR-01 Movimentação e ruído | Percurso curto no Alto da Antena ou área de instrução; andar/correr/agachar com noção de ruído. Controles do Roblox (teclado/mouse, toque, controle) conforme o núcleo do João |
| TR-02 Câmera e mira | Alvos em direções/alturas; sensibilidade ajustável com teste imediato |
| TR-03 Interações | Porta, pegar a maleta, ativar objeto, interagir com aliado — as interações reais da v1 |
| TR-04 Arma principal | Estande com as classes das 12 armas; rajadas curtas e recuo; agrupamento como informação, não nota |
| TR-05 Recarga e troca | Atrás de cobertura: recarregar, trocar entre pistola/grandes/branca do loadout, conferir munição |
| TR-06 Ler a interface | Minioperação guiada: objetivo maleta/extração, sites A/B, estado da equipe, abrir o guia |
| TR-07 Leitura de mapa | Planta do Alto da Antena: rotas para A e B, estrangulamentos, rotação entre sites |
| TR-08 Balística e materiais | Penetração **por calibre** (a da v1) em materiais marcados; prever antes se atravessa. Sem penetração por arma (fora da v1) |
| TR-09 Gadgets | Estações com o que a v1 tem: granadas M67/M18/M84 e C4 — observar/distrair/bloquear/abrir com o kit real |
| TR-10 Destruição | **Parede marcada**: o que quebra, o que não quebra, ruído e exposição ao abrir passagem; reconhecer a passagem que é má ideia |
| TR-11 Áudio como informação | Direção de passos/disparos/portas com indicador visual equivalente valendo igual (acessibilidade) |
| TR-12 Comunicação | Marcações e comandos rápidos com IA aliada; voz opcional, nunca exigida |
| TR-13–16 Funções | Reconhecimento/Entrada/Contenção/Suporte na versão simplificada que a v1 sustentar **[HIPÓTESE — confirmar com João quais funções/gadgets existem na réplica]**; coletes livres entram aqui como escolha, não desbloqueio |
| TR-17 Combate combinado | Cenário maleta/extração com destruição marcada + granada/C4 na mesma jogada |
| TR-18 Operação completa contra IA | Missão curta no Alto da Antena, sites A/B, objetivo principal e secundário opcional — a ponte para as clássicas |

### Fica só no UE5 por enquanto

| TR | Por quê |
|---|---|
| TR-19 Precisão extrema | Maestria fina depende do arsenal completo e da balística final; na réplica, o estande de TR-04 cobre a prática |
| TR-20 Eficiência | Depende de economia de recursos completa (peso 25 kg existe, mas o desenho fino é do UE5) |
| TR-21 Rotas e rotação avançada | Precisa de mapa completo com destruição modular plena; a rotação A↔B já está em TR-07 |
| TR-22 Restrição voluntária | Pode voltar como desafio repetível simples depois da v1; não é núcleo da réplica |
| TR-23 Improvisação com eventos | Eventos controlados de cenário são profundidade do UE5 |
| TR-24 Operação final integradora | Integração de todos os sistemas é do jogo principal; na réplica, TR-18 faz a ponte |

Consequência nas conquistas: CQ-04 (trilha Maestria, TR-19–24) e CQ-07 (TR-22 com 3 restrições) **não são completáveis na réplica v1** se a Maestria ficar só no UE5. Como conquista nunca expira e progresso nunca regride, elas ficam registradas e aguardando — mas, se a réplica for onde o jogador vive, o Mateus pode querer uma via equivalente simplificada. **[DECISÃO — Mateus]** Não alterei requisito nenhum no módulo.

## 4. Tutoriais TU adaptados à v1

Os 16 tutoriais ([arquivo 03](../03-tutoriais-passo-a-passo.md)) mantêm ordem, tempos guiados e textos-base; muda o referente:

- **TU-01–05** (mover, olhar/mirar, interagir, atirar, recarregar): direto, com os comandos reais do Roblox no lugar de `[TECLA_X]`/`[BOTÃO_X]` quando o João fechar os controles.
- **TU-06** (objetivo e planta): objetivo vira maleta/extração e a planta é a do Alto da Antena com sites A/B.
- **TU-07** (primeiro gadget): primeiro item real da v1 — granada ou C4, nomeado quando o kit fechar.
- **TU-08** (destruição): "Isto quebra. Aquilo, não." vira reconhecer a **parede marcada** e abrir a passagem.
- **TU-09** (som tático) e **TU-10** (marcação): direto na minioperação; voz continua opcional.
- **TU-11** (escolha de função): só as funções que existirem na v1, com os 3 coletes livres apresentados como escolha desde o início.
- **TU-12** (destruição que muda rota): abrir parede marcada criando rota nova entre A/B, avisando a equipe antes.
- **TU-13** (item novo): molde para cada leva de armas depois das 12 iniciais — testar sem gastar, 1 minuto.
- **TU-14** (antes do multiplayer): três combinados + localizar silenciar/bloquear/denunciar nas ferramentas do próprio Roblox.
- **TU-15** (primeiras partidas): vira a porta das **clássicas** — primeiro a 3, troca de lado após a 2ª, sem efeito no rank. A ranqueada só aparece depois, com TU próprio quando o jogador abrir a fila ranqueada: RP visível, 5 colocações, abandono = derrota + −15 RP **[texto a escrever quando o fluxo fechar — depende do João]**.
- **TU-16** (revisão pós-partida): direto; atalhos para verbete e treinamento.

## 5. Rampa de entrada adaptada

A escada de 6 degraus ([rampa](../experiencia-jogador/01-rampa-de-entrada-e-tutorial.md)) continua a mesma; os degraus 5–6 ganham nome de modo da réplica:

1. **Primeiro contato (0–1 min):** tela limpa, acessibilidade e "pular" visíveis, nenhuma venda.
2. **Fundamentos guiados (1–10 min):** TU-01–08 nos sistemas da v1.
3. **Minioperação (10–20 min):** maleta/extração curta contra IA com aliados de IA; TU-09/TU-10.
4. **Escada contra IA (~40 min fracionáveis):** TR-07–12 simplificados + TR-18, intercalados com operações contra IA.
5. **Clássicas (primeiras partidas online):** TU-14/TU-15 na porta; clássicas primeiro a 3, sem efeito no rank — é a partida protegida da réplica. XP normal, voltar à IA é grátis.
6. **Ranqueadas e profundidade (contínuo):** 5 divisões com RP visível para quem quiser competir; quem nunca entrar na ranqueada perde só as skins de rank. Sem "formatura": clássicas e IA continuam valendo para sempre, com a mesma progressão.

Princípios intactos: um sistema novo por vez, prontidão observável (não cronômetro), cobrança nunca passa do ensino, pular e voltar são direitos, acessibilidade nunca atrás de desbloqueio.

## 6. O que depende do João (núcleo Luau)

- **Controles finais** no Roblox (teclado/mouse, toque, controle) para fechar os textos TU sem placeholder.
- **Funções/operadores e gadgets da v1** — quais dos TR-13–16/TU-11 existem na réplica e com que kit além de M67/M18/M84 + C4.
- **Eventos de conquista:** emitir os eventos da coluna "evento" do [arquivo 13](../13-conquistas-detalhadas.md) (ex.: `treino_concluido`, `marcacao_confirmada`, `pausa_porta_realizada`) para o sistema contar; confirmar nomes finais e a detecção de pausa na porta, entrada fatiada e mira pré-posicionada (CQ-29, CQ-30, CQ-32).
- **DataStore:** persistência de XP, nível, skins ganhas, progresso de conquistas e maior divisão alcançada — fechar e abrir não perde nada; progresso nunca regride nem no reset suave de temporada.
- **IA aliada/inimiga** suficiente para a via solo das conquistas e para os degraus 3–4 da rampa (minioperação e escada contra IA).
- **Sites/rotas nomeadas do Alto da Antena** para CQ-22/CQ-23 ganharem número fechado (hoje `requisitoNumero = nil` no módulo, porque o total depende do mapa).
- **Regra de subida/descida de RP** dentro das 5 divisões (o design já fixa RP visível, colocações, escudo e abandono; os limiares de RP por divisão são do núcleo).

## 7. Decisões pendentes do Mateus (registradas, não decididas aqui)

1. **Ban de mapa/operador** nas ranqueadas — fora da v1; entra depois ou não entra?
2. **Grupo de 4** — fora da v1; fila em grupo de 4 entra depois ou não entra?
3. **Requisito para ranqueada** — nível 10 + 10 clássicas (fora da v1): vira requisito, vira só recomendação da rampa, ou não entra? A rampa atual recomenda clássicas antes sem trancar.
4. **XP por abate nas clássicas** × regra vigente abate isolado = 0 (seção 2).
5. **CQ-04/CQ-07 na réplica** — via equivalente simplificada da Maestria ou aguardam o UE5 (seção 3)?
6. **Temporada de 3 meses** — o design marca como proposta; confirmar duração e o que o reset suave preserva (skins e maior divisão, sempre).
7. **Cadência das 12 skins de tempo e skin por divisão** — desenho vigente mantido; confirmar.

## 8. O que ainda falta adaptar

- Textos TU finais com comandos reais do Roblox (depende dos controles do João).
- Tutorial de entrada na ranqueada (RP, colocações, abandono) quando o fluxo fechar.
- Verbete/guia dentro da réplica: os 36 verbetes GU existem no pacote; quais entram na v1 e em que tela é desenho com o João/Marcos.
- Números fechados de CQ-22/CQ-23 quando sites/rotas do Alto da Antena e da fábrica existirem.
- Desenho das skins (Marcos) referenciando os IDs do módulo, sem vantagem de visibilidade.
- Playtest da rampa na réplica (Maik, testes/apoio): degrau a degrau, com os sinais de falha já listados na [rampa](../experiencia-jogador/01-rampa-de-entrada-e-tutorial.md).

## 9. Verificação

- Módulo Luau gerado a partir do JSON e da tabela de conquistas, conferido por script: **30 níveis** com XP acumulado idêntico ao JSON, total **77.820**, **12 skins de tempo**, **5 divisões** Bronze–Diamante, **42 conquistas** CQ-01–42 (7 por família), **16 fontes de XP** com tetos e abate isolado = 0.
- Não há parser Luau/Lua neste ambiente; a sintaxe foi revisada manualmente (módulo simples, sem tipos, só tabelas e funções de consulta) e chaves/parênteses conferidos por script. A prova final é importar no Roblox Studio.
- Nenhum arquivo existente foi alterado; tudo novo vive em `roblox/`.

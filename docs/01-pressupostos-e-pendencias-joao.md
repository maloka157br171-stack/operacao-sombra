# OPERAÇÃO SOMBRA — 01 · Pressupostos e pendências para o João

> Pacote: treinamento, tutoriais e progressão · Projeto do Mateus · Jogo/integração: João
> Status: rascunho de design original, não publicado. Este arquivo é a **lista única** de hipóteses e perguntas do pacote: as pendências detalhadas de cada arquivo (02–06) foram consolidadas e deduplicadas aqui. Quando o João responder, atualize aqui primeiro e depois os arquivos afetados.

## 1. Base definida (recebida do projeto — não é hipótese)

- **FPS tático original, universo próprio**, inspirado apenas em traços do gênero (referências citadas pelo projeto: Rainbow Six Siege e Intruder), **sem copiar** conteúdo, operadores, mapas, nomes ou identidade de nenhum jogo.
- **Engine Godot**, exportando para **Android e PC**: teclado/mouse no PC e toque no Android (botões na tela, layout editável, ergonomia de toque).
- **Operadores originais por função**, **gadgets táticos**, **destruição ambiental modular**, **balística e sistema de armas avançado**, **movimentação FPS completa**.
- **IA de aliados e inimigos**, combate tático com interações contextuais, **mapas táticos detalhados** (incluindo um mapa de favela — cenário tratado com respeito e sem estereótipo, nunca caricatura; moradores nunca são alvos/ameaça), **modos de jogo variados** e **multiplayer online**.
- **Interface FPS moderna**, menu principal profissional, **áudio 3D espacial** como informação tática, com indicadores visuais equivalentes para acessibilidade.
- **Prioridade do João:** integrar tudo num jogo funcional e jogável primeiro. Por isso o [arquivo 06](06-especificacao-para-integracao-joao.md) separa "primeiro jogável" (J-1…J-6) de "pode esperar" (E-1…E-7).

## 2. Princípios que o pacote não negocia (proposta de design, para o Mateus aprovar)

Estes não dependem de resposta técnica do João; são decisões de design deste pacote. Se o Mateus quiser mudar algum, muda-se o pacote inteiro de forma consciente:

1. **Nada de dark patterns:** sem pay-to-win, loot box, FOMO abusivo, streak punitivo, pressão de gasto ou punição por ausência.
2. **Desbloqueio lateral:** operador/gadget novo troca um perfil por outro; nunca é objetivamente mais forte; nunca só por pagamento — por nível **ou** domínio, com prévia jogável no treinamento.
3. **Ensinar fazendo:** uma mecânica nova por vez, texto de tela curto (um comando por vez), erro no tutorial nunca pune, tudo pulável e recuperável.
4. **Escada contra IA antes do multiplayer** como recomendação forte, sem tranca: treinamento → IA Fácil → Normal → Difícil → multiplayer com partidas iniciais protegidas.
5. **XP premia objetivo, cooperação, comunicação e domínio** — abate isolado vale 0 XP direto.
6. **Acessibilidade não é desbloqueio:** assistência de mira, indicadores visuais de áudio, legendas, remapeamento e layout de toque editável disponíveis desde o início.
7. **Progressão completa também contra IA/offline** (recomendação; depende da pendência B-06).

## 3. Hipóteses de trabalho adotadas (valores provisórios usados no pacote)

| # | Hipótese provisória | Onde é usada |
|---|---|---|
| H-01 | Quatro funções genéricas de operador: Reconhecimento, Entrada, Contenção, Suporte; operador de exemplo "Farol" e gadget de exemplo "Sonda Muda", inventados e rotulados como exemplo provisório | 02 (TR-13–16), 04 (GU-10/11/17/18), 05 |
| H-02 | Movimentação: andar, correr (com ruído), agachar, inclinar; deitar/escalar como variação rotulada | 02 (TR-01), 03, 04 |
| H-03 | Partida de referência de ~18 min para os cálculos de XP/tempo | 05 (§3.4, §4) |
| H-04 | Níveis 1–30, `XP(n) = arredondar p/ múltiplo de 10 de (100 × n^1,2)`, total 77.820 XP, ~75,8 h para o jogador típico | 05 (§3) |
| H-05 | Fila de estreia/partidas protegidas até nível 8 ou 10 partidas online; colocação sem rebaixamento público | 02, 03 (TU-15), 05 (§7) |
| H-06 | Alvo de toque essencial mínimo de 48 dp; layout de botões editável | 02, 03, 07 |
| H-07 | Dados de conteúdo em JSON (`res://dados/`) + `.tres` só para referência a cena; save em `user://` versionado | 06 |
| H-08 | Objetivos rotativos sem relógio como padrão (diários/semanais só com acúmulo e sem streak) | 05 (§9) |
| H-09 | Fogo amigo ativo (verbete e tutorial previstos); se não houver, removem-se GU-28 e o passo correspondente | 03, 04 |
| H-10 | Detecção/furtividade e reanimação de aliado podem não existir; feitos de XP equivalentes já declarados | 05 (§4) |

## 4. Pendências bloqueantes — `[CONFIRMAR COM JOÃO]` (responder primeiro)

Bloqueante = sem a resposta, alguma parte do pacote não fecha (texto final, conteúdo ou implementação). Cada item: pergunta exata, por que importa, valor provisório e arquivos afetados.

| ID | Pergunta exata | Por que importa | Valor provisório | Afeta |
|---|---|---|---|---|
| B-01 | Quais são os controles exatos no PC (teclas, mouse, controle?) e no Android (botões virtuais e posições iniciais)? Quais os nomes finais das ações no InputMap? O remapeamento é total nas duas plataformas? Há atalho direto para o guia? | Fecha todos os placeholders `[TECLA_X]`/`[BOTÃO_X]`, textos de tela e ergonomia | Placeholders genéricos; um comando por instrução; layout editável | 02, 03, 04, 05, 06 |
| B-02 | Qual a lista final de operadores (codinomes, funções, limites) e de gadgets (nome, função, usos por rodada, contramedidas)? As quatro funções provisórias servem de molde? Qual operador/gadget estreia no tutorial? | Substitui exemplos provisórios; dimensiona treinamentos por função e ritmo de desbloqueio | H-01 | 02, 03, 04, 05, 06 |
| B-03 | Quais modos estão confirmados (solo contra IA, cooperativo, competitivo, ranqueado, campanha/missões)? Qual o tamanho das equipes e a duração típica de partida/rodada? | Define curva até o multiplayer, fontes de XP, pausa segura vs. tempo real no guia | H-03; cooperativo contra IA assumido; ranqueado opt-in | 02, 03, 04, 05, 06 |
| B-04 | Qual a lista final de mapas? Qual mapa é o de instrução do treinamento/onboarding? No mapa de favela, quais nomes/elementos foram revisados para respeito e ausência de estereótipo? | Treinamentos e tutoriais precisam de mapa real; cuidado editorial explícito | Mapa de instrução fictício e neutro; favela como bairro fictício respeitoso | 02, 03, 04, 06 |
| B-05 | Haverá monetização? Se sim, o que exatamente é vendido? Há moeda, passe, temporadas/eventos, objetivos diários/semanais? | Linha pay-to-win e risco de FOMO; o que pode aparecer no onboarding | Se houver, só cosmético; funcional nunca vendido; H-08 | 02, 03, 04, 05, 06 |
| B-06 | Qual a arquitetura do multiplayer (servidor dedicado/host, autoritativo, conta/login, onde mora a progressão online)? O jogo funciona offline e sem conta, com progressão local completa? Haverá crossplay Android × PC com escolha de fila? | Confiança da concessão de XP/desbloqueios, save, privacidade | Concessão local isolada/idempotente; offline/sem conta completos; escolha de fila | 05, 06 |
| B-07 | Qual a versão exata do Godot e a linguagem (GDScript/C#)? Dados em JSON, `.tres` ou misto? | APIs, exportação Android/PC e formato de dados variam | H-07 | 06 |
| B-08 | Quais os requisitos mínimos (Android e PC), FPS-alvo e tamanho mínimo de alvo de toque aceito? | Complexidade das arenas, botões, legibilidade e critérios de desempenho | H-06; metas provisórias no 06/07 | 02, 03, 04, 05, 06, 07 |

## 5. Pendências ajustáveis — `[CONFIRMAR COM JOÃO]` (não travam o primeiro jogável)

| ID | Pergunta exata | Valor provisório | Afeta |
|---|---|---|---|
| A-01 | Conjunto final de movimentação (deitar, inclinar, escalar, custo de ruído/fôlego ao correr)? | H-02 | 02, 03, 04 |
| A-02 | Existe exigência mínima antes do multiplayer ou só recomendação? Fila de estreia/colocação: existe, é opcional, quantas partidas? Equipes podem ser completadas com IA? | Recomendação sem tranca; H-05 | 02, 03, 05 |
| A-03 | Há fogo amigo e dano a aliados por destruição/gadget, em quais modos? Regras de abandono, denúncia, silenciar/bloquear? | H-09; ferramentas desde o início | 03, 04 |
| A-04 | Como funcionam voz e texto (quem fala com quem, moderação, idade/consentimento)? | Voz opcional; marcações bastam; autoproteção ensinada antes da 1ª partida | 03 |
| A-05 | Assistência de mira e indicadores visuais de áudio valem no competitivo, só no casual/contra IA, ou com limites? Giroscópio no Android? | Sempre em tutorial/treino/IA; regra competitiva transparente a fechar | 02, 03, 05 |
| A-06 | Existe sistema de detecção/furtividade e de reanimação de aliado? | H-10 | 05 |
| A-07 | O modo livre aceita sessão privada com amigos? Revisão pós-tentativa pode ser compartilhada (opt-in)? | Sessão privada como hipótese; revisão pessoal, compartilhamento opt-in | 02 |
| A-08 | Leitura por voz de tutoriais/verbetes, vídeos curtos e clipes dentro dos verbetes entram no escopo? Peso aceitável no Android? | Texto curto + fonte ajustável garantidos; voz/vídeo/clipe como hipótese | 02, 03, 04 |
| A-09 | Categorias finais do guia e gatilhos exatos de desbloqueio de cada verbete? | Taxonomia do 04; gatilhos por função, a amarrar aos eventos do 06 | 04, 06 |
| A-10 | Título/patente por nível? Tempo dos anúncios de nível/desbloqueio e se podem ser desligados? Tutorial novo em atualização aparece para quem já joga? | Título opcional; anúncio de 6 s dispensável; tutorial novo como "não visto" sem repetir os vistos | 06 |
| A-11 | Sugestões de dificuldade podem vir ligadas por padrão (uma vez por tipo, com "não perguntar de novo")? | Só a primeira de cada tipo; desligável para sempre | 05 |
| A-12 | Prazo de retenção dos dados brutos de playtest e quem acessa os relatórios? Idiomas além de PT-BR previstos? Haverá falas que exijam legendas e efeitos com flash? | Apagar após o relatório, teto provisório de 90 dias; PT-BR fonte com chaves prontas; legendas e redução de flashes previstos | 06, 07 |

## 6. Já resolvido na harmonização do pacote (não é pendência)

- **Numeração fechada:** treinamentos TR-01–24, tutoriais TU-01–16, verbetes GU-01–36, desbloqueios DE-01–18, recompensas RE-01–22.
- **Medalhas de maestria numeradas:** TR-19 → RE-19, TR-20 → RE-20, TR-22 → RE-21, TR-24 → RE-22 (registradas no [02](02-modo-treinamento.md) e na tabela RE do [05](05-progressao-e-dificuldade.md)).
- **Teto de progressão proposto:** níveis 1–30 com tabela calculada no [05](05-progressao-e-dificuldade.md) (resta só A-10, título por nível).
- **Nomes dos arquivos do pacote** e links relativos entre eles.

## 7. Como usar esta lista

1. João responde B-01…B-08 (pode ser em qualquer ordem; B-01, B-02 e B-03 destravam mais texto).
2. Cada resposta substitui a hipótese correspondente nos arquivos afetados; exemplos provisórios ("Farol", "Sonda Muda", funções genéricas) viram conteúdo final ou são removidos.
3. Nada aqui exige esperar: o primeiro jogável (J-1…J-6 do [06](06-especificacao-para-integracao-joao.md)) pode ser implementado com os valores provisórios.

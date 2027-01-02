# OPERAÇÃO SOMBRA — Matriz lição × protótipo jogável

> Para revisão do analista antes de ir ao João. Nada publicado.
> Base: estado relatado em 2027-01-01 (versão `sombra_3d-c62a34a5.html`, análise 56), revisão do analista e, no mesmo dia, **conferência direta do código** dos arquivos c62a34a5 e 587c9f83 (análise 63). A conferência é de código, não de partida jogada: sistema presente no código pode ainda falhar em aparelho real, e isso está marcado onde importa.

## 1. Como ler

O status é do **sistema que a lição ensina**, não da lição implementada no jogo — nenhuma cena de tutorial foi relatada como implementada.

- **Já jogável** — o sistema existe no protótipo e a lição pode ser ensinada nele hoje, com os controles reais.
- **Parcial** — parte do sistema existe; a lição precisa ser reduzida ao que funciona ou espera o elemento que falta, indicado na linha.
- **Depende de versão futura** — o sistema não existe ou não foi confirmado; a lição fica desenhada, mas fora da rampa do protótipo.

## 2. Estado relatado do protótipo (resumo fiel)

**Existe e funciona:** arquivo HTML único autocontido, three.js embutido, sem CDN, tela de carregamento e erro visível; menu e JOGAR; movimento com joystick e arrastar para olhar; tiro com headshot fatal; sangue; tiro cego da cobertura, com queda da arma e recuperação; destruição de paredes (3 de demonstração + internas, buraco parcial virando abertura); balística por material e ângulo, com pitch; gadgets drone, câmera, sensor e bloqueador; 5 operadores com habilidades, recarga de 30 s só no sucesso — Brecha (destruição de parede a menos de 6 m), Muralha (barricada, limite 2), Sombra (sensor de 18 m + silencioso), Amparo (cura +30) e Vigia (câmera); guardas inimigos com patrulha; rank e XP na tela; modo maleta (ataque/defesa, extração, placar); código WebRTC no arquivo; botões Android ATIRAR, MIRA, RECARREGAR, TIRO CEGO, HABILIDADE, OPERADOR e DESTRUIÇÃO; lean, pular, agachar, correr; travamento de landscape.

**Ainda não existe:** modelos humanos reais e animações realistas (personagens de caixa); texturas PBR reais; modos além da maleta; sons reais (ainda beeps); skins além de cor lisa; lean movendo arma e cabeça juntas; teste real em dois celulares; versão UE5. O que existe é o protótipo web.

**Não confirmado:** controles de PC; IA aliada; se os guardas inimigos atiram; multiplayer funcionando (há código WebRTC, sem teste real em dois celulares); portas e interações contextuais; planta/mapa tático; marcação (ping), mensagens rápidas e voz; se algum operador é desbloqueável; regras completas de vitória, derrota e duração do modo maleta; recuo da arma como mecânica e agrupamento de disparos; troca de arma e munição visível; sensibilidade ajustável e remapeamento; acessibilidade; salvamento/persistência de XP e rank; desbloqueios.

**Plataforma:** a UE5 é a plataforma final; o protótipo web em three.js é a base jogável atual; o Godot está superado. A matriz classifica pelo jogável atual e marca como versão futura o que só a UE5 (ou uma versão posterior do protótipo) entrega.

## 3. Treinamentos TR-01 a TR-24

| Código | Lição | Status | Base no protótipo / o que falta |
|---|---|---|---|
| TR-01 | Movimentação FPS | Parcial | Joystick/WASD, correr, agachar, pular, lean e modo QUIETO funcionam; ruído existe como suspeita dos guardas, sem sensor de ruído para o jogador |
| TR-02 | Câmera e mira | Já jogável | Olhar arrastando, MIRA e botão SENS com 4 níveis salvos no aparelho |
| TR-03 | Interações contextuais | Parcial | Botão PORTA abre/fecha devagar perto da porta; pegar maleta é por permanência no ponto; outras interações não existem |
| TR-04 | Arma principal e recuo | Parcial | Recuo agora sobe a mira com desvio horizontal por arma e recuperação; agrupamento exibido não existe |
| TR-05 | Recarregar e trocar de arma | Já jogável | RECARREGAR, tiro cego, botão ARMA troca entre fuzil, pistola e precisão (200 XP), munição e reserva no HUD |
| TR-06 | Ler a interface | Parcial | HUD completo, minimapa e mapa tático em painel 320×320 centralizado; guia dentro do jogo é o painel de treino |
| TR-07 | Leitura de mapa | Parcial | Mapa tático em painel 320×320 centralizado com paredes, sites A/B e direção; rotas R1–R5 nomeadas no mapa Alto da Antena |
| TR-08 | Balística aplicada | Já jogável | Balística por material e ângulo com pitch funciona; trajetória exibida após o disparo não confirmada, mas não é pré-requisito |
| TR-09 | Gadgets táticos | Já jogável | Drone, câmera, sensor e bloqueador funcionam; reescrever as estações para os 4 gadgets reais |
| TR-10 | Destruição ambiental | Já jogável | Paredes de demonstração e internas quebram, buraco parcial vira abertura; ruído e segurança estrutural não confirmados |
| TR-11 | Áudio 3D como informação | Parcial | Sons procedurais de passo e metal, pan e volume por distância; sem áudio real gravado |
| TR-12 | Comunicação em equipe | Parcial | Aliado de IA segue e atira, botão VOZ grava/envia e há WebRTC com servidor de sinalização; marcação e mensagens rápidas não existem |
| TR-13 | Função Reconhecimento | Parcial | Sombra (sensor de 18 m + silencioso), Vigia (câmera), drone e guardas com patrulha existem; marcação de posições não confirmada |
| TR-14 | Função Entrada | Parcial | Brecha, gadgets, tiro, guardas que percebem, alertam e atiram, e aliado que cobre; entrada coordenada desenhada não existe |
| TR-15 | Função Contenção | Parcial | Muralha (barricada, limite 2), bloqueador e defesa no modo maleta existem; ondas de IA e rotação de posição não confirmados |
| TR-16 | Função Suporte | Parcial | Amparo (cura +30) existe; escolta, reabastecimento e socorro a aliado caído não confirmados |
| TR-17 | Combate tático combinado | Parcial | Objetivo plantar/desarmar nos sites A/B e modo eliminação somam ao maleta; cenário desenhado de treino não existe |
| TR-18 | Operação completa contra IA | Parcial | Guardas com patrulha/percepção/tiro, aliado de IA e maleta completa no código; planejamento na planta não existe |
| TR-19 | Precisão extrema | Parcial | Tiro e headshot existem; estande avançado, alvos móveis e pontuação de conclusão não relatados |
| TR-20 | Eficiência de recursos | Parcial | Munição/gadgets existem como sistemas; cenário com recursos reduzidos não relatado |
| TR-21 | Rotas e rotação | Parcial | Movimento e destruição permitem rotas; mapa completo de instrução e registro de tempo não relatados |
| TR-22 | Restrição voluntária | Parcial | O jogador pode se impor a regra no modo maleta; sistema de restrição e medalha não existem |
| TR-23 | Improvisação com eventos | Parcial | Eventos do modo maleta e IA reativa existem; eventos controlados de improvisação não foram desenhados |
| TR-24 | Operação final integradora | Parcial | Operação maleta completa com XP persistente; revisão pós-operação e multiplayer confirmado faltam |

**Resumo TR:** 5 já jogáveis (TR-02, TR-05, TR-08, TR-09, TR-10), 19 parciais, 0 dependem de versão futura.

## 4. Tutoriais TU-01 a TU-16

| Código | Lição | Status | Base no protótipo / o que falta |
|---|---|---|---|
| TU-01 | Mover e agachar | Já jogável | Joystick, agachar, correr, pular e lean com botões reais |
| TU-02 | Olhar, mirar, sensibilidade | Já jogável | Olhar, MIRA e SENS ajustável e salvo |
| TU-03 | Interagir (porta e objeto) | Parcial | PORTA perto da porta abre devagar; objeto/maleta por permanência; interação genérica não existe |
| TU-04 | Atirar e recuo | Parcial | Recuo com subida e desvio por arma; agrupamento não exibido |
| TU-05 | Recarregar em cobertura | Já jogável | RECARREGAR com reserva, TIRO CEGO da cobertura e munição visível no HUD |
| TU-06 | Objetivo e planta | Já jogável | Objetivo nos sites A/B com plantio, desarme, timer e mapa tático |
| TU-07 | Primeiro gadget | Já jogável | 4 gadgets reais para nomear no texto, sem placeholder |
| TU-08 | Destruição básica | Já jogável | Botão DESTRUIÇÃO e paredes que quebram; o que não quebra precisa ser confirmado no mapa |
| TU-09 | Áudio 3D e indicador | Parcial | Pan estéreo e volume por distância nos beeps/tiros; indicador visual de direção não existe |
| TU-10 | Marcação e comunicação | Parcial | VOZ e aliado de IA existem; marcação e mensagens rápidas não |
| TU-11 | Função de operador | Já jogável | Brecha, Muralha, Sombra, Amparo e Vigia funcionam, HABILIDADE com recarga de 30 s só no sucesso; texto final pode nomear cada um |
| TU-12 | Destruição que muda rota | Parcial | Paredes internas abrem rota; marcar antes e cobertura da IA não existem |
| TU-13 | Gadget/operador novo | Parcial | Gadgets e operadores existem para testar; desbloqueio e cena de teste sem custo não relatados |
| TU-14 | Etiqueta e anti-toxicidade | Depende de versão futura | Silenciar, bloquear e denunciar não relatados |
| TU-15 | Fila de estreia | Depende de versão futura | Multiplayer sem teste real; fila não relatada |
| TU-16 | Revisão pós-operação | Parcial | Rank e XP na tela existem; revisão de eventos e atalhos para guia/treino não relatados |

**Resumo TU:** 7 já jogáveis (TU-01, TU-02, TU-05, TU-06, TU-07, TU-08, TU-11), 7 parciais, 2 dependem de versão futura (TU-14, TU-15).

## 5. Guias GU-01 a GU-36

| Código | Verbete | Status | Base no protótipo / o que falta |
|---|---|---|---|
| GU-01 | Controles básicos | Já jogável | Android por botões e PC por WASD + arrastar o mouse para olhar; demais ações no PC são pelos botões na tela |
| GU-02 | Sensibilidade, mira e remapeamento | Parcial | SENS ajustável e MOVER BOTÕES arrasta e salva posições; remapear teclas do PC não existe |
| GU-03 | Mover-se e ruído | Parcial | QUIETO reduz velocidade e ruído, correr aumenta suspeita; ruído por piso não existe |
| GU-04 | Agachar, inclinar e espiar | Parcial | Agachar e lean existem; lean ainda não move arma e cabeça juntas |
| GU-05 | Escalar, pular e atravessar vãos | Parcial | Pular existe; escalar não relatado |
| GU-06 | Mirar e controlar o recuo | Parcial | Recuo por arma com desvio horizontal; controlar agrupamento ainda não é exibido |
| GU-07 | Balística e superfícies | Já jogável | Material, ângulo e pitch funcionam — verbete pode citar os materiais reais quando o João listar |
| GU-08 | Recarregar, trocar de arma e munição | Já jogável | Recarregar, trocar de arma pelo botão ARMA e munição/reserva no HUD; precisão desbloqueia com 200 XP |
| GU-09 | Gadgets: equipar, usar e economizar | Já jogável | 4 gadgets reais; economia ligada à recarga de 30 s só no sucesso |
| GU-10 | Gadget de reconhecimento | Já jogável | Drone, câmera e sensor reais substituem o exemplo provisório |
| GU-11 | Gadget de abertura | Parcial | Abertura hoje é destruição de parede; gadget de abertura dedicado não relatado |
| GU-12 | Contramedidas | Parcial | Bloqueador existe; gadgets adversários e contramedidas não confirmados |
| GU-13 | Destruição modular | Já jogável | Paredes que quebram e buraco parcial virando abertura |
| GU-14 | Abrir rotas e linhas de visão | Parcial | Paredes internas abrem rota; linhas de visão e prévia na planta não relatadas |
| GU-15 | Defender vãos e bloquear | Parcial | Bloqueador existe; reforçar vão não relatado |
| GU-16 | Operadores por função | Já jogável | Brecha, Muralha, Sombra, Amparo e Vigia, com habilidades conhecidas |
| GU-17 | Operador de reconhecimento | Já jogável | Sombra (sensor de 18 m + silencioso) e Vigia (câmera) são os reais |
| GU-18 | Operador de abertura | Já jogável | Brecha (destruição de parede a menos de 6 m) é o real |
| GU-19 | Sinergia de equipe | Parcial | Aliado de IA segue, atira e neutraliza; sinergia entre jogadores depende de multiplayer confirmado |
| GU-20 | Ler o mapa e a planta | Já jogável | Mapa tático em painel 320×320 centralizado com paredes, sites A/B, jogador e direção |
| GU-21 | Chamadas de posição | Parcial | Sites e rotas têm nomes (Centro Comunitário, Oficina, R1–R5); chamadas rápidas não existem |
| GU-22 | Objetivo da rodada | Já jogável | Maleta, objetivo plantar/desarmar e eliminação, com timers e placar |
| GU-23 | Marcar e mensagens rápidas | Parcial | VOZ existe; marcar e mensagens rápidas não |
| GU-24 | Voz em equipe | Parcial | Botão VOZ com gravação e WebRTC via servidor de sinalização; funcionamento entre aparelhos não testado |
| GU-25 | Áudio 3D | Parcial | Passos e metal procedurais com pan/volume; sons reais não |
| GU-26 | Indicadores visuais de som | Parcial | Indicador de dano, suspeita em % e mensagens de estado; indicador direcional de som não existe |
| GU-27 | Multiplayer: rodadas e equipes | Parcial | Código WebRTC e voz com servidor de sinalização; sem teste real em dois celulares, não confirmado funcionando |
| GU-28 | Fogo amigo e etiqueta | Parcial | Aliado tem cor própria e segue o jogador; fogo amigo não aparece no código |
| GU-29 | Denunciar, silenciar e sair | Depende de versão futura | Ferramentas não relatadas |
| GU-30 | Desbloqueios | Parcial | XP salva no aparelho, rank por divisões e precisão com 200 XP; desbloqueios listados no código ainda não têm efeito confirmado |
| GU-31 | Desafios e recompensas | Depende de versão futura | Não relatados |
| GU-32 | Acessibilidade | Parcial | Botões grandes, mover botões e sensibilidade, todos salvos; contraste, legendas e assistência não existem |
| GU-33 | Desempenho Android e PC | Parcial | Protótipo web jogável com botões e WASD/mouse; desempenho real em Android/PC não medido aqui |
| GU-34 | Conexão caiu no meio da partida | Parcial | Voz/WebRTC dependem de servidor; queda de conexão em partida não tratada no código lido |
| GU-35 | Controles não respondem | Parcial | Botões Android conhecidos; o verbete pode ser escrito para o protótipo web |
| GU-36 | Treinar contra IA antes do online | Parcial | Guardas, aliado, treino guiado em 10 passos e modos; escada de dificuldade não existe |

**Resumo GU:** 11 já jogáveis, 23 parciais, 2 dependem de versão futura (GU-29, GU-31).

## 6. Rampa de entrada (6 degraus) e progressão

| Degrau | Status | Leitura |
|---|---|---|
| 1 — Primeiro contato (0–1 min) | Parcial | Menu, JOGAR, carregamento e erro visível existem; acessibilidade e "pular" visível não relatados |
| 2 — Fundamentos guiados (1–10 min) | Parcial | TU-01, TU-07 e TU-08 inteiros; TU-02, TU-04, TU-05 e TU-06 reduzidos; TU-03 fora |
| 3 — Minioperação (10–20 min) | Parcial | Modo maleta jogável como fechamento; TU-09 (áudio) e TU-10 (marcação) fora até existirem |
| 4 — Escada contra IA | Parcial | Guardas percebem, alertam e atiram e há aliado de IA; ladder de dificuldade não existe |
| 5 — Partidas protegidas | Depende de versão futura | Voz/WebRTC com servidor, sem teste real em dois celulares; TU-14/TU-15 sem ferramentas |
| 6 — Multiplayer aberto | Depende de versão futura | Idem degrau 5 |

**Progressão conferida no código:** XP salva no aparelho (`localStorage`), rank por divisões a cada 500 XP, arma de precisão desbloqueia com 200 XP e skin/mira escolhidas também salvam. Os 5 operadores são todos abertos, trocados pelo botão OPERADOR, sem desbloqueio. A lista de desbloqueios no código (operador suporte, skin areia, uniforme oliva) ainda não tem efeito confirmado. A curva desenhada no arquivo 05 continua sendo desenho; o que vale hoje é XP por vitória de rodada e o desbloqueio da precisão.

## 7. Rampa do protótipo: só o que já dá para ensinar

Ordem proposta usando apenas sistemas relatados, com os nomes reais dos botões Android. PC fica fora até o João confirmar os controles.

1. **Menu e JOGAR** — entrar, tela de carregamento, erro visível (degrau 1 reduzido).
2. **Mover e olhar** — joystick, arrastar para olhar, correr, agachar, pular, lean (TU-01 + TU-02 sem sensibilidade).
3. **Mirar e atirar** — MIRA, ATIRAR, headshot fatal, sangue como confirmação de acerto (TU-04 sem recuo).
4. **Recarregar e tiro cego** — RECARREGAR atrás de cobertura, TIRO CEGO com queda e recuperação da arma (TU-05).
5. **Destruição** — DESTRUIÇÃO nas paredes de demonstração, buraco parcial virando abertura, parede interna abrindo rota (TU-08 + TU-12 sem marcação).
6. **Balística** — mesmo disparo em materiais e ângulos diferentes, pitch (TR-08/GU-07).
7. **Operadores e habilidade** — OPERADOR, HABILIDADE, recarga de 30 s só no sucesso, nomeando Brecha, Muralha, Sombra, Amparo e Vigia (TU-11).
8. **Gadgets** — drone, câmera, sensor e bloqueador, um de cada vez (TU-07/TR-09).
9. **Modo maleta** — ataque/defesa e extração com guardas em patrulha e placar, como minioperação do protótipo (degrau 3 reduzido).
10. **Rank e XP** — ler a tela de resultado e o que ela significa hoje, sem prometer desbloqueio (TU-16 reduzido).

Fora da rampa do protótipo, aguardando sistema: portas/interações, planta, áudio, marcação/comunicação, IA aliada, multiplayer confirmado, anti-toxicidade, acessibilidade e progressão completa. Os ajustes CQB do arquivo 08 seguem propostos, não aplicados; os que dependem de áudio, marcação e IA aliada só entram quando esses sistemas existirem.

## 8. Perguntas respondidas pelo código (2027-01-01)

Conferência direta dos arquivos c62a34a5 e 587c9f83. As 5 perguntas que iam ao João foram respondidas pelo código; o que resta é teste em aparelho real, não pergunta de existência.

2. **Controles de PC: existem, parciais.** WASD move e arrastar o mouse olha (sensibilidade fixa). Atirar, mirar, recarregar e demais ações continuam pelos botões na tela; não há teclas para elas nem pointer lock no código.
7. **Porta e mapa: existem, parciais.** Botão PORTA abre/fecha devagar a menos de 3 m da porta; minimapa mostra jogador, aliado e objetivo; botão MAPA alterna cenário e posição do objetivo. Planta tática completa e interação genérica não existem.
8. **XP e rank salvam; desbloqueio existe.** XP persiste no aparelho, rank sobe de divisão a cada 500 XP, arma de precisão desbloqueia com 200 XP e skin/mira salvam. Nenhum operador é desbloqueável: os 5 são abertos.
9. **Recuo é visual; troca de arma e munição existem.** O recuo levanta a câmera e decai, sem dispersão/agrupamento como mecânica. Botão ARMA alterna fuzil, pistola e precisão; HUD mostra munição e reserva.
10. **Sensibilidade, remapeamento e acessibilidade: existem na fff00bd3.** Botão SENS alterna 4 níveis e salva; MOVER BOTÕES arrasta os botões e salva as posições; BOTÕES GRANDES aumenta fonte e área de toque e salva. Remapear teclas do PC, contraste e legendas continuam não existindo.

**Correções ao relato anterior, achadas no código:** guardas percebem por visão e audição, alertam uns aos outros e atiram no jogador; existe aliado de IA que segue e neutraliza defensores; modo maleta tem preparação, tempo de rodada, placar, troca de lado e XP; há botão VOZ com WebRTC dependente de servidor de sinalização; skins e miras são escolhíveis e salvam. Nada disso foi testado jogando em aparelho real nesta conferência.

**O que mudou na 587c9f83 em relação à c62a34a5:** mão na arma, buraco de parede parcial com laterais e colisão próprias (nova linha de visão por cima), animações de membros/flash/cápsula/carregador e materiais PBR nas paredes.

**O que mudou na fff00bd3 (versão atual conferida):** sensibilidade ajustável, botões grandes e mover botões, todos salvos; mapa tático em painel 320×320 centralizado; mapa Alto da Antena com sites A/B e rotas R1–R5; objetivo plantar/desarmar com canal interrompível e timer; modo eliminação; painel e treino guiado da rampa em 10 passos; sons procedurais de passo e metal; skins camufladas; recuo com desvio horizontal por arma; lean movendo a arma; preparo de 45 s e ação de 180 s. As classificações da matriz valem para esta versão.

## 9. Verificação

- Cobertura: TR-01–24, TU-01–16, GU-01–36, 6 degraus da rampa, DE-01–18 e RE-01–22 classificados.
- Sistemas foram promovidos só com evidência no código dos dois arquivos; o que o código não mostra continua marcado como inexistente ou não confirmado, e nada foi testado jogando em aparelho real.
- Nenhum arquivo anterior foi reescrito; esta matriz é um arquivo novo da rodada de experiência do jogador.
- Contagens após a conferência da fff00bd3: TR 5/19/0, TU 7/7/2, GU 11/23/2 (já jogável / parcial / depende de versão futura), conferidas por script. Na c62a34a5 eram TR 4/20/0, TU 5/9/2, GU 10/21/5.

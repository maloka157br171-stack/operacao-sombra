# Treino e progressão alinhados ao greybox UE5

> Para revisão do Mateus e integração do João. Alinha o pacote de treinamento, tutoriais, progressão e experiência do jogador ao próximo passo: greybox no UE5, como um jogo normal, em vez de seguir no protótipo web. O protótipo web (fff00bd3) vira referência de sistemas já provados, não a base. Nada aqui inventa especificação do João: onde o greybox ainda não decidiu, está marcado como hipótese com a pergunta exata.

## 1. O que já está pronto (deste lado)

| Peça | Estado | Onde |
|---|---|---|
| Modo treinamento: 24 treinos TR-01–24 em 4 trilhas, 183 min, caminho pré-multiplayer de 61 min | Pronto, desenhado | `02-modo-treinamento.md` |
| Tutoriais: 16 tutoriais TU-01–16, 17 min guiados, onboarding de 20 min | Pronto, textos PT-BR prontos | `03-tutoriais-passo-a-passo.md` |
| Guias de referência GU-01–36 (15 escritos, 21 planejados) | Parcial | `04-guias-de-referencia.md` |
| Progressão: níveis 1–30, curva de XP, 18 desbloqueios, 22 recompensas, sem pay-to-win | Pronto, desenhado | `05-progressao-e-dificuldade.md` |
| Rampa de entrada em 6 degraus + experiência do jogador + 20 lições da comunidade aplicadas | Pronto | `experiencia-jogador/01–04` |
| Matriz lição × protótipo conferida no código (fff00bd3): TR 5/19/0, TU 7/7/2, GU 11/23/2 | Pronto, vira checklist do greybox | `experiencia-jogador/05-matriz-prototipo.md` |
| Adendo de qualidade CQB com observação verificada do vídeo de referência | Pronto, 10 ajustes propostos aguardando decisão | `08-referencia-de-qualidade-cqb.md` |
| Projetos GitHub de licença limpa para o núcleo | Pronto, adoção passa pelo João | `09-projetos-github-nucleo.md` |

## 2. O que o jogador aprende antes da partida (greybox)

A rampa não muda com a troca de engine; muda o cenário onde ela acontece. No greybox, o aprendizado acontece no próprio mapa em blocos, sem depender de arte final:

1. **Primeiro contato (0–1 min):** menu limpo, JOGAR, acessibilidade e pular visíveis. Nada de conta ou venda antes de jogar.
2. **Fundamentos guiados (1–10 min):** mover, olhar, mirar, atirar, recarregar, agachar, lean, porta devagar — um sistema por vez, no greybox do mapa de instrução, com alvos de treino (seção 3).
3. **Mini-operação (10–20 min):** som como informação, marcação, aliado de IA competente cobrindo a entrada. Fecha o onboarding de 20 min.
4. **Escada contra IA (~40 min fracionáveis):** guardas que percebem, alertam e atiram (já provado no protótipo), dificuldade legível, morte que explica.
5. **Partidas protegidas:** etiqueta, silenciar/bloquear/denunciar e comunicação sem voz antes da fila.
6. **Multiplayer aberto:** profundidade TR-13–24, voltar à IA sempre livre, sem punição por pausa.

Critério de cada degrau é observável (o jogador faz X sem ajuda), nunca nota ou tempo mínimo forçado. Pular e voltar sem punição em todos os degraus.

## 3. Alvos de treino no greybox

Especificação mínima para o João montar no greybox, em ordem de valor:

| Alvo | Ensina | Comportamento mínimo |
|---|---|---|
| Alvo parado com zonas (cabeça/torso) | Mira, headshot, recuo | Registra acerto por zona, cai e levanta, mostra dano |
| Alvo que aparece por tempo curto | Mira pré-posicionada, reação | Surge em pontos variados, some, registra tempo de acerto |
| Alvo em movimento lateral | Acompanhar alvo, rajada controlada | Atravessa um corredor em velocidades crescentes |
| Alvo atrás de cobertura parcial | Lean, tiro cego, altura de mira | Expõe frações diferentes do corpo |
| Parede destrutível de treino | Brecha, buraco parcial, linha de visão | Estados: intacta, furada, aberta; reseta |
| Porta de treino | Abrir devagar, parar e escutar, fatiar ângulo | Abre em velocidades, com som de dobradiça |
| Guarda de treino (IA simples) | Percepção, suspeita, alerta, tiro | Patrulha, suspeita visível, atira com erro legível |
| Aliado de treino (IA) | Entrada em dupla, cobertura | Segue, para na porta, cobre o ângulo oposto |

Regras: alvo nunca pune (sem dano ao jogador no treino básico), reset instantâneo, contador de acertos visível e desligável, e cada alvo ligado ao código TR/TU que ele ensina.

## 4. XP e ranks no greybox

Duas camadas, sem misturar:

- **Provado no protótipo e mantido:** XP persiste, rank sobe de divisão a cada 500 XP (Bronze → Diamante), arma de precisão desbloqueia com 200 XP, skin e mira salvam. No UE5 isso vira save versionado, não localStorage.
- **Desenhado e aguardando decisão:** curva de níveis 1–30 do arquivo 05 (77.820 XP até o teto, conteúdo funcional todo aberto no nível 15, ~19 h), desbloqueios laterais DE-01–18 e recompensas RE-01–22. XP vem de objetivo e cooperação; abate isolado vale 0. Nada funcional vendido.

Para o greybox, o mínimo jogável de progressão é: XP por rodada vencida e por objetivo, rank visível no menu e no HUD, um desbloqueio funcional cedo (precisão, 200 XP) e save que sobrevive a fechar o jogo. O resto entra depois do playtest do greybox, com a curva ajustada por dados, não por chute.

## 5. O que falta (e de quem depende)

**Deste lado, pronto para produzir quando decidirem:**
- Aplicar os 10 ajustes CQB nos arquivos 02–04 (aguarda aprovação do Mateus).
- Escrever os 21 guias GU restantes, começando por GU-21 (chamadas de posição) e GU-24 (voz de equipe).
- Textos de tela do greybox (menu, treino, HUD) por chave de localização, assim que o João fechar os controles.
- Atualizar a matriz a cada versão nova, agora contra o greybox.

**Depende do João (perguntas exatas já registradas nos arquivos 01 e 04):**
- B-01 controles finais PC/Android, nomes de ação e remapeamento no UE5.
- B-02 lista final de operadores e gadgets.
- B-03 modos confirmados, tamanho de equipe e duração da partida.
- B-04 mapa de instrução do greybox e revisão de respeito do mapa favela.
- B-06 arquitetura multiplayer, conta/offline, crossplay — e o teste real em dois aparelhos.
- B-09–B-12 sessão privada com amigos, moderação, anti-cheat e canal de avisos.

**Depende do Mateus:**
- Aprovar os princípios (sem pay-to-win, sem dark pattern) e a ambição da progressão (~76 h até o teto, funcional aberto em ~19 h).
- Monetização: o pacote assume só cosmético direto; funcional nunca vendido.
- Multiplayer com trava mínima ou só recomendação (o pacote recomenda sem trava).

## 6. Como isto entra no repositório

Este arquivo e o pacote vão para `docs/` do repositório compartilhado, por branch ou PR, sem excluir nem sobrescrever nada sem revisão. Projetos externos só públicos, gratuitos e de licença limpa, registrados com nome, link, licença e onde usam; o João decide o que entra no núcleo. Nenhum segredo commitado.

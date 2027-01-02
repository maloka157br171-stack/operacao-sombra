# OPERAÇÃO SOMBRA — Treinamento, tutoriais, progressão e experiência do jogador · Índice do pacote

> Projeto do Mateus · Jogo e integração: João · Esta frente: o conteúdo que ensina o jogador, faz ele avançar e cuida da experiência dele na jornada inteira.
> Status: **rascunho completo para revisão do Mateus — nada publicado.** Tudo original; nenhum conteúdo, operador, mapa, nome ou identidade de outro jogo é copiado.

## O jogo (base definida recebida do projeto)

**FPS tático original, universo próprio**, em **Godot** para **Android e PC** (teclado/mouse e toque), inspirado apenas em traços do gênero. Operadores originais por função, gadgets táticos, destruição ambiental modular, balística e armas avançadas, movimentação FPS completa, IA de aliados e inimigos, combate tático com interações contextuais, mapas táticos detalhados (incluindo um mapa de favela tratado com respeito e sem estereótipo), modos variados, multiplayer online, interface FPS moderna e áudio 3D espacial com indicadores visuais equivalentes. O João está integrando um jogo funcional e jogável primeiro — este pacote prioriza o que entra nesse primeiro jogável.

## Como usar

- **Mateus:** revise nesta ordem — [01](01-pressupostos-e-pendencias-joao.md) (princípios e o que falta decidir), [02](02-modo-treinamento.md) e [03](03-tutoriais-passo-a-passo.md) (a experiência de aprender), [05](05-progressao-e-dificuldade.md) (como o jogador avança), [08](08-referencia-de-qualidade-cqb.md) (a régua de qualidade do CQB e os ajustes propostos) e a rodada [experiencia-jogador/](experiencia-jogador/00-indice-da-rodada.md) (rampa de entrada, as 20 lições da pesquisa da comunidade aplicadas, jornada completa e divisão de trabalho proposta). Os demais são referência e implementação.
- **João:** comece pelo [06](06-especificacao-para-integracao-joao.md), seção "primeiro jogável" (J-1…J-6), pelo [04 da rodada de experiência](experiencia-jogador/04-divisao-de-trabalho-e-pendencias.md) (entregas prontas para integração e pendências atualizadas B-01…B-12/A-01…A-18) e responda as pendências bloqueantes quando puder — nada trava esperando resposta, os valores provisórios estão declarados.
- **Como ler os rótulos:** *base definida* = recebido do projeto; `[HIPÓTESE — confirmar com João]` / *exemplo provisório* = preenchido para o pacote ficar completo, substituível sem quebrar a estrutura; `[CONFIRMAR COM JOÃO]` = pergunta exata registrada no arquivo 01.

## Mapa dos arquivos

| Arquivo | O que é | Números-chave |
|---|---|---|
| [00-indice.md](00-indice.md) | Este índice | — |
| [01-pressupostos-e-pendencias-joao.md](01-pressupostos-e-pendencias-joao.md) | Base definida, princípios, hipóteses H-01…H-10 e lista única de pendências: 8 bloqueantes (B-01…B-08) e 12 ajustáveis (A-01…A-12) | 20 perguntas |
| [02-modo-treinamento.md](02-modo-treinamento.md) | Currículo do modo treinamento por sistema e por função de operador, desafios repetíveis, avaliação sem punição, curva contra IA, acessibilidade | 24 treinamentos TR-01–24 em 4 trilhas; 183 min no total; caminho pré-multiplayer de 61 min |
| [03-tutoriais-passo-a-passo.md](03-tutoriais-passo-a-passo.md) | Onboarding minuto a minuto e tutoriais com texto de tela pronto em PT-BR (PC e Android), ajuda escalonada, pular/recuperar, onboarding do multiplayer com etiqueta e anti-toxicidade | 16 tutoriais TU-01–16; 17 min guiados no total |
| [04-guias-de-referencia.md](04-guias-de-referencia.md) | Guia de referência rápida: acesso sem travar a partida, formato-padrão de verbete, taxonomia FPS tático, regras editoriais | 36 verbetes previstos GU-01–36; 15 preenchidos por completo |
| [05-progressao-e-dificuldade.md](05-progressao-e-dificuldade.md) | Níveis/XP com fórmula e tabela calculada, fontes de XP, dificuldade, desbloqueios laterais de operadores/gadgets sem pay-to-win, recompensas, objetivos sem relógio, balanceamento | Níveis 1–30; 77.820 XP até o teto; ~75,8 h (jogador típico); 18 desbloqueios DE-01–18; 22 recompensas RE-01–22 |
| [06-especificacao-para-integracao-joao.md](06-especificacao-para-integracao-joao.md) | Especificação Godot para o João: primeiro jogável × pode esperar, 6 tabelas de dados, JSON de exemplo validado, eventos, save versionado, métricas com consentimento, critérios de aceitação | J-1…J-6 + E-1…E-7; 22 eventos; 28 critérios CA |
| [07-checklist-playtest-e-qualidade.md](07-checklist-playtest-e-qualidade.md) | Roteiro de playtest com jogadores novos (PC e Android separados, IA antes de multiplayer), critérios de aprovação e checklist final de qualidade/acessibilidade/localização | 5 jogadores/dispositivo por rodada (provisório) |
| [08-referencia-de-qualidade-cqb.md](08-referencia-de-qualidade-cqb.md) | Adendo a partir da referência de qualidade indicada pelo Mateus (gameplay de CQB letal, sem copiar conteúdo): o que o jogador precisa aprender para sobreviver ao cômodo, lacunas do pacote por código TR/TU/GU, ajustes propostos, critérios de acabamento que afetam o aprendizado e checklist da régua no playtest | 12 habilidades de CQB mapeadas; 10 ajustes propostos sem renumerar o pacote |
| [experiencia-jogador/00-indice-da-rodada.md](experiencia-jogador/00-indice-da-rodada.md) | Índice da rodada de experiência do jogador, a partir do briefing "Comunidade FPS Táticos" (coleta 29–31/12/2026): rampa de entrada, aplicação das 20 lições, jornada completa, ajuda ao João e divisão de trabalho proposta | 5 arquivos; ~21,9 mil palavras |
| [experiencia-jogador/01-rampa-de-entrada-e-tutorial.md](experiencia-jogador/01-rampa-de-entrada-e-tutorial.md) | A escada do primeiro minuto ao multiplayer: degraus com critério observável de prontidão, dificuldade justa, comunicação, PC × Android, sinais de falha | 6 degraus; ~60 min até partidas protegidas |
| [experiencia-jogador/02-aplicacao-das-20-licoes.md](experiencia-jogador/02-aplicacao-das-20-licoes.md) | As 10 lições para incorporar e as 10 para evitar aplicadas uma a uma à jornada, com decisão pendente e verificação observável | 20 lições (I-01–I-10, E-01–E-10) |
| [experiencia-jogador/03-experiencia-do-jogador.md](experiencia-jogador/03-experiencia-do-jogador.md) | Jornada completa, comunicação com o jogador, dificuldade justa/IA legível, anti-toxicidade, sem pay-to-win | 8 hipóteses para o João |
| [experiencia-jogador/04-divisao-de-trabalho-e-pendencias.md](experiencia-jogador/04-divisao-de-trabalho-e-pendencias.md) | Proposta de divisão João × Marcos × Kaio, entregas prontas para integração e pendências atualizadas | B-01…B-12, A-01…A-18; 8 decisões para o Mateus |

## A experiência desenhada, em resumo

1. **Primeiros 20 minutos:** onboarding guiado fazendo (mover, mirar, interagir, atirar, gadget, áudio 3D), minioperação contra IA com aliados competentes, autonomia sem punição — 9 min 30 s de instrução guiada dentro da janela.
2. **Treinamento:** 4 trilhas (Fundamentos → Sistemas → Funções de operador → Maestria), cada desafio com critério visível antes, conclusão permanente, medalhas cosméticas opcionais e variação anti-repetição.
3. **Guia sempre à mão:** verbetes curtos que desbloqueiam conforme o jogador encontra o sistema, acessíveis sem pausar partida ao vivo (com aviso) e com pausa segura no treino/contra IA.
4. **Progressão honesta:** nível 2 em ~6 min, todo o conteúdo funcional aberto até o nível 15 (~19 h) ou antes por domínio; operador/gadget novo é troca lateral, nunca poder comprável; XP premia objetivo e cooperação, abate isolado vale 0.
5. **Multiplayer sem trauma:** escada contra IA recomendada, partidas iniciais protegidas, etiqueta e autoproteção (silenciar/bloquear/denunciar) ensinadas antes da primeira partida.

## Pendências em uma linha

Bloqueantes para fechar texto/conteúdo (detalhe no [01](01-pressupostos-e-pendencias-joao.md) e atualização no [04 da rodada de experiência](experiencia-jogador/04-divisao-de-trabalho-e-pendencias.md)): **controles exatos PC/Android (B-01)**, **lista final de operadores/gadgets (B-02)**, **modos, equipes e duração (B-03)**, **mapas e mapa de instrução (B-04)**, **monetização (B-05)**, **arquitetura do multiplayer e offline/conta (B-06)**, **versão do Godot e formato de dados (B-07)**, **requisitos mínimos (B-08)** e, novas nesta rodada, **sessão privada com amigos (B-09)**, **moderação de denúncias (B-10)**, **tratamento de trapaça (B-11)** e **canal oficial de avisos (B-12)**. Todo o resto já tem valor provisório declarado e não trava o primeiro jogável.

## Verificação do pacote

- IDs contínuos e sem colisão: TR-01–24, TU-01–16, GU-01–36, DE-01–18, RE-01–22.
- Tabela de XP do arquivo 05 gerada por script a partir da fórmula declarada (total 77.820 XP; tempos pelo método da seção 3.4 daquele arquivo); tempos de treinamento (183 min) e tutoriais (17 min) somados e conferidos.
- Blocos JSON do arquivo 06 validados com parser; links relativos entre os arquivos conferidos.
- Sem dark patterns em nenhum arquivo: sem pay-to-win, loot box, FOMO, streak punitivo ou pressão de gasto.

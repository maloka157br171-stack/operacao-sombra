# OPERAÇÃO SOMBRA — Experiência do jogador · Índice da rodada

> Projeto do Mateus · Jogo e integração: João · Esta frente (Kaio): treinamento, tutoriais, guias, progressão e, a partir desta rodada, a experiência do jogador.
> Status: **rascunho completo para revisão do Mateus — nada publicado.** Tudo original; nenhum conteúdo, operador, mapa, nome ou identidade de outro jogo é copiado.
> Fonte da rodada: briefing **"Comunidade FPS Táticos"** (pesquisa da comunidade em 10 FPS táticos, coleta de 29–31/12/2026, números de agregadores na data da coleta; TikTok e Reddit direto não verificados). Nenhum dado novo da pesquisa foi inventado; todo número citado vem do briefing com a data.

## Por que esta rodada existe

O Mateus pediu para colocar tudo no jogo, ajudar o João e dividir mais trabalho entre os três (João, Marcos e Kaio). A frente do Kaio cresceu: além de treino, tutoriais e progressão, passa a cuidar da **experiência do jogador** inteira. A prioridade declarada é **tutorial e rampa de entrada primeiro** — a reclamação nº 1 da comunidade nos jogos parecidos, segundo o briefing, é falta de tutorial e curva de aprendizado sem rampa. A tese central da pesquisa orienta tudo: o núcleo tático é amado; o que mata esses jogos é o entorno — IA injusta ou burra, trapaça, toxicidade, curva sem rampa, silêncio dos desenvolvedores e base de jogadores que morre.

Esta rodada **não reescreve** o pacote anterior ([../00-indice.md](../00-indice.md), arquivos 00–08): ela aplica a pesquisa sobre o que já existe, estende o escopo para a jornada completa e atualiza as pendências. IDs TR/TU/GU/DE/RE e pendências B/A existentes são referenciados, nunca renumerados; pendências novas entram como continuação (B-09…, A-13…).

## Ordem de leitura

- **Mateus:** [01](01-rampa-de-entrada-e-tutorial.md) (a prioridade: a escada do primeiro minuto ao multiplayer), [02](02-aplicacao-das-20-licoes.md) (as 10 lições para incorporar e as 10 para evitar, aplicadas uma a uma), [03](03-experiencia-do-jogador.md) (a jornada completa e a comunicação com o jogador) e [04](04-divisao-de-trabalho-e-pendencias.md) (proposta de divisão entre João, Marcos e Kaio e as decisões consolidadas para você).
- **João:** comece pelo [04](04-divisao-de-trabalho-e-pendencias.md) (o que esta frente entrega pronto para integração, na ordem J-1…J-6/E-1…E-7 do [arquivo 06](../06-especificacao-para-integracao-joao.md), e a lista atualizada de pendências) e pelo [01](01-rampa-de-entrada-e-tutorial.md), seção de degraus e critérios de prontidão. Nada trava esperando resposta: todo valor provisório está declarado e rotulado.

## Mapa dos arquivos da rodada

| Arquivo | O que é | Números-chave |
|---|---|---|
| [00-indice-da-rodada.md](00-indice-da-rodada.md) | Este índice | — |
| [01-rampa-de-entrada-e-tutorial.md](01-rampa-de-entrada-e-tutorial.md) | A escada completa do primeiro minuto até estar pronto para multiplayer: degraus nomeados com duração-alvo, o que aprende, o que o jogo comunica, critério observável de "pronto para o próximo degrau", pular/voltar sem punição, dificuldade justa, PC × Android e sinais de falha da rampa | 6 degraus; onboarding de 20 min e caminho pré-multiplayer de ~60 min coerentes com TU/TR existentes; 10 ajustes CQB do arquivo 08 mapeados com/sem aprovação |
| [02-aplicacao-das-20-licoes.md](02-aplicacao-das-20-licoes.md) | As 20 lições do briefing aplicadas uma a uma à jornada: onde entra, o que muda no desenho, decisão pendente com pergunta exata e verificação observável; tabela-resumo ao fim | 20 lições (I-01–I-10 incorporar, E-01–E-10 evitar); cobertura forte prévia em 9, desenho novo concentrado em comunicação fora da partida |
| [03-experiencia-do-jogador.md](03-experiencia-do-jogador.md) | O escopo novo: jornada completa (primeiro contato, onboarding, primeiras partidas, progressão social, retorno após pausa), comunicação com o jogador dentro e fora do jogo, dificuldade justa e IA legível, ferramentas contra toxicidade, sem pay-to-win mantido | 8 hipóteses rotuladas para o João; sinais observáveis de playtest por bloco |
| [04-divisao-de-trabalho-e-pendencias.md](04-divisao-de-trabalho-e-pendencias.md) | Ajuda ao João: proposta de divisão João × Marcos × Kaio com fronteiras e entregas prontas para integração; pendências B/A atualizadas uma a uma com o que a pesquisa ajuda a decidir; decisões consolidadas para o Mateus | B-01…B-12 e A-01…A-18 (novas: B-09–B-12, A-13–A-18); 8 decisões para o Mateus |
| [05-matriz-prototipo.md](05-matriz-prototipo.md) | Matriz lição × protótipo jogável relatado (`sombra_3d-c62a34a5.html`): cada TR, TU, GU, degrau da rampa e item de progressão marcado como já jogável, parcial ou depende de versão futura, com rampa reduzida só ao que já funciona e perguntas levantadas | TR 3/15/6, TU 4/7/5, GU 7/15/14 após revisão; rampa do protótipo em 10 passos; 5 perguntas restantes para o João |

## A rodada em resumo

1. **Rampa com escada, não curva vertical:** seis degraus do primeiro contato ao multiplayer aberto, cada um ensinando uma coisa, com critério de prontidão observável no comportamento (não só tempo jogado), ajuda escalonada, morte que explica e voltar à IA sempre grátis. Tutorial e rampa primeiro, como pedido.
2. **As 20 lições viram desenho, não cartaz:** cada lição tem lugar na jornada, mudança concreta, decisão pendente nomeada e sinal observável. Nove já tinham cobertura forte no pacote anterior; o desenho novo de verdade é a comunicação fora da partida (comunicação constante, registro de promessas, fim do silêncio dos desenvolvedores).
3. **Experiência do jogador como escopo:** co-op como coração e solo com IA competente para o jogo não depender de base grande; retorno após pausa sem punição nem FOMO; toxicidade com ferramentas reais do ponto de vista do jogador, com os limites de moderação declarados; sem pay-to-win em toda a jornada.
4. **Ajuda ao João e divisão proposta:** João decide e integra; Kaio entrega aprendizado e experiência em formatos prontos (markdown, tabelas, textos de tela PT-BR, JSON de exemplo); Marcos com frente proposta de qualidade, comunidade e operação — **proposta para o Mateus confirmar**, pois a frente dele não estava detalhada no material recebido.

## Decisões pendentes (detalhe nos arquivos)

- **Mateus:** aprovar os 10 ajustes CQB do [arquivo 08](../08-referencia-de-qualidade-cqb.md) e a contabilidade do degrau 4 da rampa; ampliar GU-04 × criar GU-37; duração das partidas protegidas; proibir anúncio/oferta nos degraus iniciais; aprovar ou ajustar a frente proposta do Marcos; co-op e solo como coração declarado; moderação como custo real; canal, dono e cadência da comunicação constante; monetização dentro da linha "só cosmético direto" (B-05); proteção de novatos por padrão; nenhuma promessa pública de data, preço ou número de jogadores.
- **João:** as pendências B-01…B-12 e A-01…A-18 do [arquivo 04](04-divisao-de-trabalho-e-pendencias.md), com prioridade sugerida para B-01 (controles), B-02 (operadores/gadgets) e B-03 (modos e duração) — sem travar o primeiro jogável.

## Verificação da rodada

- Links relativos do pacote inteiro (arquivos 00–08 e esta rodada) conferidos por script, zero quebrados.
- Nenhuma contradição com os princípios do [arquivo 01](../01-pressupostos-e-pendencias-joao.md): sem dark patterns, sem pay-to-win, sem FOMO abusivo, sem loot box, acessibilidade nunca atrás de desbloqueio, mapa de favela com respeito e sem estereótipo, moradores nunca são alvos.
- Números da pesquisa sempre atribuídos ao briefing "Comunidade FPS Táticos" com a coleta de 29–31/12/2026; nenhuma data, preço, número de jogadores ou especificação de hardware prometidos ou inventados.

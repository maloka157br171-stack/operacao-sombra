# OPERAÇÃO SOMBRA — 04 · Ajuda ao João, divisão de trabalho e pendências

> **Projeto:** Mateus · **Jogo e integração:** João · **Frentes:** João, Marcos e Kaio (proposta na seção 2, para o Mateus confirmar).
> **Status:** rascunho original para revisão do Mateus — **nada publicado**. Nenhum conteúdo, nome, mapa, operador ou identidade de outro jogo é copiado.
> **Rodada:** [índice da rodada](00-indice-da-rodada.md) · [rampa de entrada e tutorial](01-rampa-de-entrada-e-tutorial.md) · [aplicação das 20 lições](02-aplicacao-das-20-licoes.md) · [experiência do jogador](03-experiencia-do-jogador.md)
> **Pacote anterior:** [índice](../00-indice.md) · [pressupostos e pendências](../01-pressupostos-e-pendencias-joao.md) · [progressão e dificuldade](../05-progressao-e-dificuldade.md) · [especificação para integração](../06-especificacao-para-integracao-joao.md)

## 1. O pedido e o que este arquivo faz

O Mateus pediu para **colocar tudo no jogo, ajudar o João e dividir mais trabalho entre os três** — João, Marcos e Kaio. A frente do Kaio, que já cuidava de treinamento, tutoriais, guias e progressão, cresce para a **experiência do jogador** ([arquivo 03 desta rodada](03-experiencia-do-jogador.md)). Este arquivo transforma o pedido em proposta operável:

1. uma **divisão de trabalho** entre João, Marcos e Kaio, com justificativa e fronteiras claras — quem decide o quê, quem entrega o quê para quem;
2. o que esta frente **entrega pronto para integração**, em que formatos, como o João consome cada entrega e em que ordem, ligando às entregas J-1…J-6 e E-1…E-7 do [arquivo 06 do pacote](../06-especificacao-para-integracao-joao.md);
3. a **lista atualizada de pendências** B-01…B-08 e A-01…A-12, dizendo para cada uma o que a pesquisa da comunidade ajuda a decidir e o que continua aberto, mais as **novas pendências** desta rodada, numeradas como continuação sem colidir com as existentes;
4. as **decisões para o Mateus** nesta rodada, consolidadas.

A evidência citada é o briefing **“Comunidade FPS Táticos” (coleta de 29–31/12/2026)**: o núcleo tático é amado; o que mata FPS táticos é o entorno — IA injusta/burra, trapaça, toxicidade, curva sem rampa, silêncio dos desenvolvedores, base que morre. Lições aplicadas: co-op como coração, solo com IA competente, comunicação constante, customização sem grind. Erros a evitar: toxicidade sem ferramentas, depender de base grande, prometer e não entregar, silêncio dos desenvolvedores, depender de um único modo. Nenhum dado novo é inventado além desse briefing.

Princípios inegociáveis: sem dark patterns, pay-to-win, FOMO abusivo ou loot box; acessibilidade nunca atrás de desbloqueio; favela com respeito, moradores nunca alvos; nenhuma data, preço ou número de jogadores prometido.

## 2. Proposta de divisão de trabalho

### 2.1 O que já está definido e o que é proposta

Definido pelo projeto: **João é o responsável pelo jogo e pela integração** — é ele quem integra tudo num jogo funcional e jogável primeiro, em Godot para Android e PC. Definido nesta rodada: **a frente do Kaio** cobre treinamento, tutoriais, guias, progressão e experiência do jogador.

**A frente do Marcos não está detalhada no material recebido.** Por isso, o que segue para o Marcos é **proposta para o Mateus confirmar**, construída a partir do que falta para o jogo existir e durar — não é afirmação sobre o que o Marcos já faz, nem sobre as habilidades dele. Se as habilidades reais forem outras, troca-se o conteúdo da frente mantendo a lógica: cada lacuna crítica tem um dono nomeado, e ninguém é dono de tudo.

### 2.2 As três frentes propostas

| Frente | Dono proposto | Entrega principal | Por que essa frente existe |
|---|---|---|---|
| **Jogo e integração** | João | O jogo jogável em Godot (Android e PC): gameplay, IA, mapas, multiplayer, build; integração de tudo o que as outras frentes entregam | É a base definida do projeto; sem integração, conteúdo vira documento |
| **Qualidade, comunidade e operação** | Marcos *(proposta)* | Playtest organizado, triagem de bugs, balanceamento acompanhado por dados, moderação e comunicação com jogadores, operação de avisos e atualizações | É exatamente o “entorno” que o briefing mostra matar FPS táticos: toxicidade sem ferramentas, trapaça, silêncio dos desenvolvedores, base que morre |
| **Aprendizado e experiência do jogador** | Kaio | Treinamento, tutoriais, guias, progressão, jornada do jogador, textos de tela em PT-BR, critérios de experiência e sinais de playtest | Curva sem rampa e IA percebida como injusta são causas de morte do gênero; alguém precisa ser dono de como o jogador aprende, confia e volta |

**Justificativa da frente proposta para o Marcos.** Hoje, no material recebido, ninguém é dono de: rodar playtest com jogadores novos e transformar observação em decisão; triar bug e denúncia; acompanhar balanceamento com dados em vez de impressão; falar com a comunidade com cadência; operar avisos de atualização e de problema conhecido. Sem dono, essas tarefas caem no João — que já é o gargalo da integração — ou simplesmente não acontecem, e o briefing mostra o resultado: silêncio, toxicidade sem resposta e base que encolhe. A proposta tira do João tudo o que não exige escrever o jogo, sem tirar dele nenhuma decisão sobre o jogo.

**Alternativa:** se as habilidades do Marcos forem de arte, áudio ou mapas/missões, a frente dele vira **conteúdo e produção** — e qualidade/comunidade precisa de outro dono nomeado. O Mateus decide a versão; deixar o entorno sem dono não é opção.

### 2.3 Fronteiras: quem decide o quê

| Decisão | Decide | Consulta obrigatória | Quem executa |
|---|---|---|---|
| Sistemas de jogo, IA, mapas, arquitetura multiplayer | João | Kaio (impacto em ensino/experiência), Marcos (impacto em teste/operação) | João |
| Controles, InputMap, requisitos mínimos | João | Kaio (textos de tela, acessibilidade) | João |
| Currículo de treinamento, tutoriais, verbetes, curva de XP, desbloqueios | Kaio | João (viabilidade), Marcos (dados de playtest) | Kaio entrega dados/textos; João integra |
| Jornada, comunicação no jogo, ferramentas anti-toxicidade (desenho) | Kaio | João (arquitetura), Marcos (moderação real) | Kaio desenha; João implementa; Marcos opera |
| Playtest: roteiro, recrutamento, relatório | Marcos *(proposta)* | Kaio (sinais observáveis), João (build testável) | Marcos |
| Balanceamento fino após dados | João + Marcos *(proposta)* | Kaio (fichas ganha/perde, comunicação da mudança) | João altera; Kaio comunica no jogo |
| Moderação: triagem, consequência, recurso | Marcos *(proposta)* | Mateus (limites e valores) | Marcos |
| Avisos à comunidade e notas de atualização | Marcos *(proposta)*, com textos de tela do Kaio | João (o que de fato mudou/quebrou) | Marcos publica; ninguém promete data/preço |
| Monetização, escopo, prioridades, o que entra ou sai | **Mateus** | Os três | Conforme a decisão |
| Princípios inegociáveis (seção 1) | **Mateus** para mudar, de forma consciente e registrada | Os três | Todos |

Regras de fronteira que valem para qualquer versão da divisão:

- **Ninguém integra o que não passou pelo João.** Kaio e Marcos entregam conteúdo, dados, textos e relatórios; quem coloca no jogo é o João, na ordem J-1…J-6/E-1…E-7. Isso protege o primeiro jogável de virar colcha de retalhos.
- **Ninguém promete ao jogador o que o João não confirmou pronto.** Comunicação constante sim; promessa vazia nunca — é um dos erros fatais do briefing.
- **Pendência tem dono e pergunta exata.** B-01…B-08 e A-01…A-12 continuam sendo perguntas para o João, consolidadas no [arquivo 01 do pacote](../01-pressupostos-e-pendencias-joao.md); as novas desta rodada indicam dono proposto na seção 4.3.
- **Discordância de desenho sobe para o Mateus com opções e custo**, não se resolve por quem entregar primeiro.

### 2.4 Como as frentes se alimentam

João disponibiliza build jogável e responde B-01, B-02 e B-03 primeiro; Kaio entrega dados e textos com valores provisórios declarados; Marcos *(proposta)* roda playtest e devolve relatório curto do que travou, confundiu e encantou. Os três decidem o ajuste seguinte — ensino, balanceamento ou sistema, nessa ordem (arquivo 05, seção 12.3) — e o Mateus arbitra escopo e prioridades.

## 3. O que esta frente entrega pronto para integração

A frente do Kaio não entrega “ideias”: entrega artefatos que o João consome sem precisar reinterpretar. Os formatos abaixo são os que o [arquivo 06](../06-especificacao-para-integracao-joao.md) já especifica — esta seção só amarra cada entrega desta rodada a eles.

### 3.1 Formatos de entrega

| Formato | O que é | Como o João consome |
|---|---|---|
| **Markdown de desenho** | Este pacote: princípios, jornada, critérios, sinais de playtest, pendências com pergunta exata | Leitura e decisão; nada aqui entra no jogo por cópia automática |
| **Tabelas de dados** | TR-01–24, TU-01–16, GU-01–36, DE-01–18, RE-01–22, níveis/XP, fontes de XP — com IDs estáveis que nunca são reutilizados | Vira JSON em `res://dados/` (H-07) validado pelo carregador J-1; referência sempre por ID, nunca por título |
| **Textos de tela em PT-BR** | Frases curtas, um comando por vez, versões PC e Android, com placeholders `[TECLA_X]`/`[BOTÃO_X]` até B-01 fechar | Entram como **chaves de localização** (`tu01.passo1`), nunca texto solto no código; a UI traduz a ação nomeada do InputMap para o comando do dispositivo |
| **JSON de exemplo validado** | Esquemas e exemplo conferido com parser (arquivo 06, seção 3.10), incluindo arquivo de localização PT-BR | Molde direto do carregador J-1 e das validações de esquema; valores finais de XP vêm do arquivo 05 |
| **Eventos e critérios de aceitação** | Catálogo de 22 eventos, fila de anúncios, 28 critérios CA testáveis (arquivo 06, seções 4 e 7) | Sinais Godot entre jogo e módulo; critério CA vira teste automatizado ou item de checklist de playtest |
| **Sinais observáveis de playtest** | Por bloco de experiência (arquivo 03 desta rodada) e checklist do pacote | Roteiro de observação de quem roda o playtest; sinal falhando aponta a alavanca de ajuste |

### 3.2 Ordem sugerida, ligada a J-1…J-6 e E-1…E-7

A ordem de integração continua sendo a do arquivo 06: **primeiro jogável antes de tudo**. As entregas desta rodada entram sem inverter essa ordem — experiência do jogador não é desculpa para atrasar o jogável, nem enfeite para depois do lançamento.

| Etapa do João | O que esta frente entrega para ela | O que o jogador ganha |
|---|---|---|
| **J-1** Carregador de dados + validação | Esquemas TR/TU/GU/DE/RE, JSON de exemplo validado, regras de validação | Conteúdo muda sem retrabalho; erro nomeia o ID culpado |
| **J-2** Save local versionado + eventos de tutorial | Estados de tutorial/guia/progresso a persistir, regra “pular = não mostrar de novo” | Fechar e reabrir mantém tudo; retorno sem perda |
| **J-3** Formato de tutorial em cena | Textos de tela PT-BR por chave, botão pular, acessibilidade básica | Jogador novo aprende ou pula sem travar, PC e Android |
| **J-4** Tutorial mínimo contra IA | TU-01–TU-10 e minioperação; contrato de onboarding (arquivo 03, seção 2.2) | Primeira partida contra IA de ponta a ponta |
| **J-5** XP/nível/desbloqueio básicos | Tabela de níveis, fontes de XP, DE/RE, resumo pós-partida linha a linha | Progresso legível e idempotente, sem duplicar |
| **J-6** Guia mínimo | Verbetes GU liberados sem spoiler, busca por termos | Ajuda sempre à mão, sem vazar o que não abriu |
| **E-1** Treinamentos completos | TR-01–24 por sistema e função, um por sistema que existir | Prática profunda sem punição |
| **E-2** Maestria e cosméticos | DE-14–17, RE-13–22, customização sem grind | Reconhecimento sem poder comprável |
| **E-3** Acessibilidade completa | Critérios CA-15–CA-20b, indicadores visuais de áudio 3D | Acessibilidade desde o início, completa aqui |
| **E-4** Progressão multiplayer | Desenho de partidas protegidas, autoproteção TU-14/TU-15, limites honestos de moderação | Online sem trauma — quando a arquitetura B-06 fechar |
| **E-5** Métricas consentidas | Lista fechada de métricas, consentimento e retenção (arquivo 06, seção 6) | Playtest vira dado sem virar vigilância |
| **E-6** Migração de save e testes | Regras de migração aditiva, saves-fixture, critérios CA | Atualização sem apagar progresso de ninguém |
| **E-7** Localização além de PT-BR | Chaves prontas desde J-3, PT-BR como idioma-fonte | Novo idioma sem reescrever telas |

Entregas desta rodada já prontas: contrato de jornada e sinais de playtest do [arquivo 03](03-experiencia-do-jogador.md) (alimentam J-4, E-4 e o roteiro de playtest), divisão/fronteiras da seção 2 e pendências da seção 4. Textos novos de aviso seguem o formato de chave de localização e entram quando B-01 e B-06 fecharem, sem travar J-1…J-6.

## 4. Pendências atualizadas

As pendências B-01…B-08 (bloqueantes) e A-01…A-12 (ajustáveis) continuam sendo a lista única do [arquivo 01 do pacote](../01-pressupostos-e-pendencias-joao.md), com pergunta exata, motivo e valor provisório lá registrados — **nada é renumerado**. O que esta seção acrescenta, para cada uma, é: o que a pesquisa da comunidade (briefing “Comunidade FPS Táticos”, coleta de 29–31/12/2026) **ajuda a decidir** e o que **continua aberto** mesmo com a evidência. A pesquisa orienta a direção; ela não responde pelo João nem pelo Mateus.

### 4.1 Bloqueantes B-01…B-08

| ID | Tema | O que a pesquisa ajuda a decidir | O que continua aberto |
|---|---|---|---|
| B-01 | Controles exatos PC/Android, InputMap, remapeamento | Curva sem rampa mata: controle confuso no Android é rampa quebrada. Remapeamento total e layout editável deixam de ser “extra” e viram requisito de entrada | Teclas, botões, posições iniciais e nomes finais das ações — só o João fecha; placeholders seguem até lá |
| B-02 | Lista final de operadores e gadgets | Customização sem grind e desbloqueio lateral: elenco precisa nascer lateral, com função completa desde o nível 1, para ninguém comprar ou farmar poder | Codinomes, funções, limites, usos e contramedidas reais; H-01 segue como molde provisório |
| B-03 | Modos, equipes e duração | Co-op como coração, solo com IA competente e nunca depender de um único modo: a lista de modos precisa garantir caminho completo sem fila cheia | Quais modos estão confirmados, tamanho de equipe e duração típica; H-03 segue para cálculo |
| B-04 | Mapas e mapa de instrução | Primeiro contato e confiança: mapa legível ensina; mapa de favela com respeito e moradores nunca alvos é condição de reputação, não detalhe de arte | Lista final de mapas, mapa de instrução e revisão editorial de nomes/elementos da favela |
| B-05 | Monetização | Customização sem grind e o erro de prometer e não entregar: se houver venda, só cosmético direto e transparente; pay-to-win e loot box estão fora pelos princípios | Se haverá venda, o que exatamente, moeda, passe/temporadas — decisão do Mateus com o João; nada é prometido antes |
| B-06 | Arquitetura multiplayer, offline/conta, crossplay | Não depender de base grande e toxicidade sem ferramentas: offline/sem conta completos e solo/co-op plenos protegem o jogo de fila vazia; arquitetura decide o que bloqueio/denúncia realmente fazem | Servidor/host, autoridade, conta, onde mora a progressão online, crossplay com escolha de fila |
| B-07 | Versão do Godot e formato de dados | Comunicação constante exige atualizar sem quebrar save nem progresso: formato de dados versionado e validável é o que permite corrigir rápido e avisar com honestidade | Versão exata, linguagem e JSON/`.tres`/misto; H-07 segue provisório |
| B-08 | Requisitos mínimos e FPS-alvo | Base que morre começa por quem não consegue rodar: requisito mínimo honesto e alvo de toque digno (H-06) protegem justamente o jogador de Android modesto | Números finais de Android/PC e metas de desempenho; nenhuma promessa pública antes de medir |

### 4.2 Ajustáveis A-01…A-12

| ID | Tema | O que a pesquisa ajuda a decidir | O que continua aberto |
|---|---|---|---|
| A-01 | Movimentação final (deitar, inclinar, escalar, ruído) | IA justa e legível: ruído de corrida precisa ser regra ensinável e obedecida pela IA, não só pelo jogador | Conjunto final de movimentos e custos; H-02 segue provisório |
| A-02 | Exigência antes do multiplayer, fila de estreia, completar com IA | Curva sem rampa e base que morre: recomendação forte sem tranca, partidas protegidas (H-05) e completar equipe com IA reduzem espera e esmagamento de novato | Se a fila existe, é opcional, quantas partidas dura e se IA completa vagas com aviso claro |
| A-03 | Fogo amigo, abandono, denúncia, silenciar/bloquear | Toxicidade sem ferramentas mata: autoproteção desde a primeira partida e abandono casual sem punição de progressão | Regras exatas por modo e consequências; desenho de experiência já entregue, falta a regra do jogo |
| A-04 | Voz e texto, moderação, idade/consentimento | Comunicação segura: marcações e mensagens rápidas bastam; voz opcional protege novato sem impedir quem quer falar | Quem fala com quem, padrão ligado/desligado, moderação e consentimento |
| A-05 | Assistência de mira e indicadores de áudio no competitivo | Confiança: regra de assistência precisa ser pública e explicada, nunca descoberta por boato; acessibilidade nunca atrás de desbloqueio | Onde cada assistência vale e com que limites; giroscópio no Android |
| A-06 | Detecção/furtividade e reanimação de aliado | Co-op como coração: socorrer aliado e ser detectado por regra legível fortalecem o jogo em equipe | Se os sistemas existem; H-10 já declara feitos equivalentes |
| A-07 | Sessão privada com amigos e compartilhar revisão | Jogar com amigos sem fricção sustenta a base melhor que qualquer evento; revisão compartilhada só opt-in, para não virar exposição | Se a sessão privada existe e como o convite funciona (ver também B-09) |
| A-08 | Leitura por voz, vídeos curtos e clipes no guia | Rampa de entrada: quem não lê bem texto longo precisa de outro caminho para o mesmo conteúdo | Escopo e peso aceitável no Android; texto curto e fonte ajustável já garantidos |
| A-09 | Categorias do guia e gatilhos de verbete | Comunicação dentro do jogo: verbete certo na hora certa é o antídoto diário ao “não entendi e desisti” | Taxonomia final e gatilhos amarrados aos eventos do arquivo 06 |
| A-10 | Título por nível, anúncios, tutorial novo em atualização | Retorno sem FOMO: tutorial novo aparece como convite “não visto”, nunca repete os vistos nem pune quem voltou | Título/patente, tempo de anúncio e condição de disparo |
| A-11 | Sugestões de dificuldade ligadas por padrão | Dificuldade justa é escolhida e entendida: sugestão transparente e recusável, nunca ajuste escondido da IA | Padrão inicial e “não perguntar de novo” |
| A-12 | Retenção de dados de playtest, idiomas, legendas/flashes | Confiança e comunicação: coletar só o necessário, com consentimento, e avisar em linguagem simples sustenta a relação com a comunidade | Prazo de retenção, quem acessa relatórios, idiomas além de PT-BR |

### 4.3 Novas pendências desta rodada (continuação, sem colidir)

Numeradas como continuação das séries existentes — B-09 em diante para bloqueantes, A-13 em diante para ajustáveis. Cada uma traz pergunta exata, por que importa e valor provisório adotado. Dono proposto indica quem responde ou decide; nenhuma trava J-1…J-6.

| ID | Pergunta exata | Por que importa | Valor provisório adotado | Dono proposto |
|---|---|---|---|---|
| B-09 | “Haverá sessão privada de co-op só com amigos convidados? O convite funciona entre Android e PC? Amigo de nível diferente entra sem pedágio de nível, conta ou compra?” | Co-op como coração e progressão social dependem de jogar com amigos sem fricção; sem isso, o coração do desenho fica teórico | Sessão privada sim; convite entre plataformas a confirmar; sem pedágio para acompanhar o grupo | João, com decisão do Mateus |
| B-10 | “Quem recebe, tria e decide as denúncias de toxicidade e trapaça, com que tempo dedicado, que consequências pode aplicar e como funciona o recurso de quem foi punido?” | Denúncia sem moderação é promessa não entregue — erro fatal do briefing; ferramenta na tela não é moderação | Autoproteção completa na tela; denúncia com confirmação; nenhuma promessa pública de prazo ou punição até fechar | Mateus decide; Marcos opera *(proposta)* |
| B-11 | “Como o jogo trata trapaça: onde mora a autoridade da partida, o que é detectável, e o jogador limpo é protegido de punição quando a partida é arruinada por trapaceiro?” | Trapaça é causa de morte do gênero e de perda de confiança; a experiência precisa prometer só o que a arquitetura sustenta | Nenhuma promessa de detecção; derrota não pune; denúncia de trapaça com categoria própria | João (arquitetura, ligada a B-06) |
| B-12 | “Qual é o canal oficial de avisos ao jogador dentro e fora do jogo, quem escreve e aprova cada aviso, e qual a cadência mínima de comunicação mesmo sem novidade?” | Silêncio dos desenvolvedores mata; comunicação constante precisa de canal, dono e cadência, não de boa intenção | Tela de avisos no jogo + um canal externo; textos do Kaio; nenhuma data/preço prometido | Mateus decide; Marcos publica *(proposta)* |
| A-13 | “Qual é a lista final de mensagens rápidas e marcações, e ela cobre tudo o que uma equipe precisa dizer sem voz?” | Comunicação segura: se marcação não basta, o jogador é empurrado para a voz e para a toxicidade | Marcações e mensagens rápidas bastam para jogar bem e rendem XP de comunicação útil | Kaio propõe; João confirma viabilidade |
| A-14 | “A tela de retorno ‘onde você parou’ mostra o quê exatamente, a partir de quantos dias de ausência ela ganha destaque, e ela pode ser desligada?” | Reentrada suave sem FOMO é o que traz o jogador de volta; tela errada vira culpa ou muro de novidades | Resumo curto e dispensável, destaque a partir de ~14 dias, recapitulação opcional | Kaio propõe; João integra |
| A-15 | “Quais categorias de cosmético existirão, como a prévia funciona antes de escolher/comprar, e quem aprova arte temática para não cair em estereótipo?” | Customização sem grind exige escolha visível e prévia honesta; arte da favela exige aprovação editorial | Escolha entre opções exibidas, sem sorteio; aprovação editorial explícita para RE-06 | Mateus aprova; Kaio desenha o fluxo |
| A-16 | “Quais configurações de comunicação vêm ligadas por padrão para desconhecidos (voz, texto, convite, mensagem fora de partida) e como o novato é protegido no primeiro contato?” | Proteção de novatos decide se a primeira semana vira permanência ou desistência | Voz de desconhecidos desligada; sem mensagem de desconhecido fora de partida por padrão | Kaio propõe; Mateus decide |
| A-17 | “A revisão pós-operação mostrará a causa da eliminação de forma legível, sem revelar posição atual de ninguém nem ajudar trapaça ou perseguição?” | Morte que ensina sustenta a confiança na IA e no multiplayer; morte sem explicação vira suspeita | Causa e contexto só para o próprio jogador | João confirma; Kaio escreve os textos |
| A-18 | “Haverá legendas para voz de outros jogadores ou transcrição de comunicação rápida, e indicadores visuais equivalentes para todos os sons táticos relevantes?” | Acessibilidade nunca atrás de desbloqueio, inclusive na comunicação com a equipe | Indicadores visuais de áudio 3D garantidos; legenda de voz como hipótese a dimensionar | João dimensiona; Kaio especifica |

## 5. Decisões para o Mateus nesta rodada (consolidadas)

**Não decididas** por este arquivo:

1. **Divisão de trabalho:** aprovar, ajustar ou trocar a frente proposta para o Marcos — qualidade, comunidade e operação (playtest, triagem, moderação, comunicação) ou, se as habilidades forem outras, conteúdo e produção, nomeando outro dono para o entorno.
2. **Co-op e solo como coração declarado**, com competitivo/ranqueado como modos a mais, nunca como pedágio de progressão (B-03).
3. **Moderação como custo real:** quem lê denúncias, tempo dedicado, consequências e recurso (B-10) — ou a decisão consciente de não prometer moderação.
4. **Comunicação constante com dono e cadência:** canal oficial dentro e fora do jogo, quem escreve/aprova e cadência mínima mesmo sem novidade (B-12).
5. **Monetização:** se haverá, o que pode ser vendido dentro da linha “só cosmético direto, sem grind, sem sorteio” e o que fica proibido por decisão do projeto (B-05).
6. **Proteção de novatos por padrão:** voz de desconhecidos desligada, sem mensagem de desconhecido fora de partida, partidas iniciais protegidas (A-04, A-16, H-05).
7. **Nenhuma promessa pública de data, preço ou número de jogadores** até haver o que cumprir, em nenhum canal.
8. **Prioridade de respostas do João:** confirmar que B-01, B-02 e B-03 vêm primeiro, por destravarem mais texto e conteúdo, sem travar o primeiro jogável J-1…J-6 com os valores provisórios.

## 6. Resumo

Kaio é dono de como o jogador aprende, confia, joga com amigos e volta; Marcos *(proposta)*, do entorno que o briefing mostra matar FPS táticos; João decide e integra o jogo. B-01…B-08 e A-01…A-12 ganharam o que a pesquisa ajuda a decidir e o que segue aberto; B-09…B-12 e A-13…A-18 cobrem o que esta rodada abriu. Nada trava J-1…J-6, e as oito decisões da seção 5 são do Mateus.

# OPERAÇÃO SOMBRA — 07 · Checklist de playtest e qualidade

> Pacote: treinamento, tutoriais e progressão.
> Arquivos relacionados: [05 — Progressão e dificuldade](05-progressao-e-dificuldade.md) · [06 — Especificação para integração (João)](06-especificacao-para-integracao-joao.md)

## Base definida e limites deste documento

**Definido:** OPERAÇÃO SOMBRA é um **FPS tático original, de universo próprio** — inspirado apenas em traços do gênero (referências citadas pelo projeto: Rainbow Six Siege e Intruder), **sem copiar conteúdo, operadores, mapas, nomes ou identidade**. Engine **Godot**, exportando **Android e PC** (versão exata: [CONFIRMAR COM JOÃO], ver P-01 em [06](06-especificacao-para-integracao-joao.md)). Sistemas: operadores por função, gadgets, destruição modular, balística/armas, movimentação FPS, IA aliada e inimiga, mapas táticos (incl. favela, sem estereótipo), modos variados, multiplayer online, áudio 3D espacial com indicadores visuais equivalentes.

**Prioridade:** primeiro um **jogo funcional e jogável** (fases J-1…J-6 em [06](06-especificacao-para-integracao-joao.md)); playtest inicial valida esse primeiro jogável — tutorial mínimo, primeira partida **contra IA antes de multiplayer**, progressão básica — nos **dois dispositivos: PC e Android real**.

**Ainda não fechado** — tratar como **[HIPÓTESE — confirmar com João]** e não como fato no teste: controles exatos PC/Android, lista final de operadores/gadgets, modos confirmados, lista de mapas, progressão/monetização, requisitos mínimos, tamanho de equipes/partidas, arquitetura do multiplayer. As perguntas exatas estão na seção 9 de [06](06-especificacao-para-integracao-joao.md) (P-01…P-14); este documento só aponta onde cada resposta muda o teste.

**Regras do pacote:** tudo original, nada publicado; sem dark patterns (sem pay-to-win, loot box, FOMO, pressão de gasto); métricas só com consentimento e minimização (LGPD em termos gerais, sem aconselhamento jurídico — seção 6 de [06](06-especificacao-para-integracao-joao.md)). Terminologia: treinamento, tutorial, guia, progressão, desafio, verbete. IDs: `TR-`, `TU-`, `GU-`, `DE-`, `RE-`.

---

## 1. Roteiro de playtest com jogadores novos

### 1.1 Objetivo de cada rodada

Uma rodada responde **uma pergunta principal** (ex.: "jogador novo entende movimentação/mira/objetivo sem ajuda?"), não "o jogo está bom?". Antes da rodada, registrar por escrito: pergunta, build (versão Godot + commit/export), dispositivo(s), tarefas, metas provisórias (seção 3). Sem isso, o resultado vira opinião solta.

### 1.2 Recrutamento e perfil

- **Perfil-alvo da rodada inicial:** pessoas que **nunca jogaram OPERAÇÃO SOMBRA**; misturar (a) quem joga FPS tático, (b) quem joga outros gêneros, (c) quem joga pouco — o tutorial precisa funcionar para (b) e (c), não só para (a). Registrar experiência prévia por faixa (nunca / casual / frequente em FPS), sem coletar dados pessoais desnecessários.
- **Separar por dispositivo:** rodada de PC e rodada de Android são rodadas distintas (input, tela e ergonomia mudam tudo). Nunca concluir "tutorial aprovado" testando só um dispositivo.
- **Android real, não só emulador/editor:** pelo menos um aparelho de faixa baixa/média (requisitos mínimos: [CONFIRMAR COM JOÃO] P-12 em [06](06-especificacao-para-integracao-joao.md)); anotar modelo/faixa e versão do Android na planilha — sem identificador do aparelho.
- **Quem não recrutar para validar tutorial:** equipe do projeto, quem já viu o jogo, quem foi instruído antes. Essas pessoas servem para teste técnico, não para "jogador novo".
- **Consentimento:** explicar antes o que será observado/anotado (e gravado, se for o caso), para quê, por quanto tempo fica guardado e que pode parar a qualquer momento sem prejuízo. Participante identificado só por código (P1, P2…), nunca por nome nos registros. Menores de idade só com responsável e regras próprias — na dúvida, não recrutar menores para playtest.
- **Acessibilidade no recrutamento:** incluir, quando possível e com consentimento, jogadores que usam legendas, fonte grande, indicadores visuais de áudio ou controles adaptados — eles encontram barreiras que o resto não vê. Não tratar como "caso especial" separado do relatório.

### 1.3 Quantos participantes por rodada (sugerido, com justificativa)

| Tipo de rodada | N sugerido | Justificativa |
|---|---|---|
| Qualitativa inicial (tutorial/primeiro jogável) | **5 por dispositivo** (5 PC + 5 Android) | Problemas graves de compreensão aparecem repetidos já nos primeiros participantes; acima disso, retorno diminui e o custo de análise sobe. Serve para **encontrar** problemas, não para estatística |
| Reteste após correção | **3–5 novos** por dispositivo afetado | Participante novo de verdade (quem já jogou não valida tutorial de novo); confirma se o problema sumiu sem criar outro |
| Quantitativa (metas % da seção 3 com alguma confiança) | **20+ por dispositivo** | Percentuais com N=5 são ruído (1 pessoa = 20%). Só usar % como meta dura com N maior; com N pequeno, usar contagem ("4 de 5") e gravidade |
| Acessibilidade focada | **3–5** com o recurso em uso | Cada barreira encontrada é acionável mesmo sendo 1 pessoa |

> Metas numéricas da seção 3 são **provisórias** até fechar requisitos/público com João e Mateus; com N pequeno, julgar por padrão repetido + gravidade (1.7), não por percentual isolado.

### 1.4 Preparação da sessão (antes do participante chegar)

- [ ] Build limpa instalada nos dois dispositivos; save zerado (apagar `user://` de teste) para cada participante.
- [ ] Mesmo conteúdo/versão em PC e Android; anotar versão na planilha.
- [ ] Fone de ouvido disponível (áudio 3D) **e** opção de jogar sem som (indicadores visuais) — testar os dois canais (1.6).
- [ ] Planilha de observação (1.6) aberta; cronômetro; papel para anotação rápida.
- [ ] Roteiro de briefing impresso/lido igual para todos (1.5) — não improvisar explicação diferente por participante.
- [ ] Combinado interno: quem observa não ajuda; quem conduz só intervém nos critérios de 1.5.3.

### 1.5 Sessão passo a passo

#### 1.5.1 Briefing sem contaminar (2–3 min, texto-modelo)

> "Obrigado por testar. Você vai jogar uma versão em desenvolvimento de um jogo de tiro tático. Estamos testando **o jogo, não você** — se algo ficar confuso, isso é informação valiosa para nós, não erro seu. Jogue como jogaria em casa. Se puder, fale em voz alta o que está pensando/esperando. Eu vou observar e anotar, e em geral não vou responder perguntas durante o jogo — anoto a dúvida e conversamos no fim. Você pode parar quando quiser. Alguma dúvida antes de começar?"

Não dizer: gênero de referência, "é parecido com…", objetivos além do que o jogo mostra, comandos, dicas, o que "deveria" acontecer. Não elogiar desempenho durante a sessão ("isso aí!") — contamina o comportamento seguinte.

#### 1.5.2 Tarefas (ordem sugerida — primeiro jogável)

Dar **uma tarefa por vez**, em linguagem de objetivo, sem ensinar o caminho:

1. **T1 — Entrar e começar:** "Comece a jogar do início, como se tivesse acabado de instalar." (Observa: menu, primeiro tutorial TU, pular/concluir.)
2. **T2 — Aprender o básico:** deixar o tutorial conduzir; não nomear comandos. (Observa: movimentação FPS, olhar/mirar, interagir, leitura dos textos nos dois dispositivos.)
3. **T3 — Primeira partida contra IA:** "Jogue uma partida contra o computador até o fim ou até eu pedir para parar." **Sempre contra IA antes de multiplayer** — multiplayer mistura aprendizado com pressão social e habilidade de outros jogadores, e esconde problemas do tutorial.
4. **T4 — Usar um sistema novo:** quando o jogo apresentar gadget/destruição modular/operador [HIPÓTESE — confirmar com João: qual sistema já existe no primeiro jogável], observar se o TU/TR correspondente ensina sem ajuda externa.
5. **T5 — Consultar o guia:** "Se quiser rever como algo funciona, onde você procuraria?" (Observa: descobre o guia? acha o verbete GU? busca funciona?)
6. **T6 — Progressão:** ao fim da partida, "O que você ganhou/entendeu que desbloqueou? O que faria a seguir?" (Observa: XP/nível/DE/RE compreendidos; valores finais em [05](05-progressao-e-dificuldade.md).)
7. **T7 — Só em rodada posterior:** partida multiplayer (quando existir e P-04 estiver fechado), repetindo T3–T6; comparar com contra-IA.

Tempo de sessão sugerido: 30–45 min de jogo + 10 min de perguntas. Encerrar tarefa que travar por tempo excessivo registrando o ponto de trava — travar é dado, não fracasso do participante.

#### 1.5.3 Observação silenciosa e intervenção

- Observar sem corrigir, sem apontar para a tela, sem completar frase do participante.
- Intervir **só** se: (a) bug impede continuar; (b) participante pede para parar ou demonstra desconforto; (c) trava total além do limite combinado (provisório: 3 min sem progresso no mesmo passo) — nesse caso, dar a **menor ajuda possível**, registrar "ajuda dada em T_, passo TU-__" e seguir; essa tarefa conta como **não concluída sem ajuda**.
- Anotar falas literais curtas ("achei que era para…") — valem mais que interpretação do observador.

### 1.6 O que observar e registrar — planilha de observação modelo

Uma linha por participante × tarefa. Sem nome, sem dado pessoal.

| Campo | Como preencher |
|---|---|
| Participante | Código (P1, P2…) |
| Dispositivo | PC / Android (modelo-faixa, sem identificador) |
| Experiência prévia | Nunca / casual / FPS frequente |
| Build | Versão do export Godot testado |
| Tarefa | T1…T7 |
| Concluiu sem ajuda? | Sim / Não / Com ajuda (registrar qual) |
| Tempo na tarefa | mm:ss (início → conclusão ou abandono) |
| Tutorial | TU envolvidos; concluiu / pulou / travou no passo N |
| Erros/travas | Onde (`trecho_id`/passo), quantas falhas, motivo aparente |
| Falas relevantes | Citação curta literal |
| Áudio × visual | Usou fone? Percebeu direção por áudio 3D? Viu/usou indicador visual? |
| Toque (Android) | Toques errados, botão fora de alcance, dedo cobrindo informação, gesto confundido |
| Gravidade | Bloqueante / Importante / Menor (1.7) |
| Observação livre | Fato observado, separado de interpretação |

Observações dirigidas por sistema definido:

- **Movimentação/mira FPS:** entende olhar × mover? No Android, polegar de mira × botões de ação competem? Ergonomia de toque: alcance, tamanho dos botões, toques acidentais, cansaço em 15+ min.
- **Gadgets/operador por função:** entende **para que serve** a função antes de usar? Escolha de operador é informada ou aleatória?
- **Destruição modular:** percebe o que é destrutível sem tentar tudo? Indicador visual é claro sem poluir?
- **Balística/armas:** entende recuo/dispersão/recarga pelo feedback, ou atribui a "bug"? [HIPÓTESE — confirmar com João: modelo de balística]
- **IA aliada/inimiga:** comportamento legível? Aliado ajuda ou atrapalha/confunde? Inimigo justo para quem está aprendendo?
- **Mapa tático (incl. favela):** orientação, leitura de rotas/cobertura, pontos de referência; representação respeitosa, sem estereótipo — registrar qualquer percepção negativa do participante literalmente.
- **Áudio 3D × indicadores visuais:** com fone, localiza a fonte? Sem som, o indicador visual equivalente comunica direção/tipo a tempo? Os dois canais concordam ou se contradizem?
- **Progressão:** percebe XP/nível/desbloqueio, entende como ganhar o próximo, sente recompensa justa (sem pressão de gasto/retorno)?

### 1.7 Perguntas pós-teste (abertas, sem induzir)

Perguntar nesta ordem, sem sugerir resposta; silêncio após a pergunta é permitido:

1. "Como foi jogar? Me conta do começo."
2. "Teve algum momento em que você não sabia o que fazer? Qual?"
3. "O que você entendeu que era o objetivo da partida?"
4. "Teve algo que você tentou fazer e não conseguiu? O que esperava que acontecesse?"
5. "Como você aprendeu os comandos — pelo jogo ou por tentativa?" *(PC e Android: "algum comando foi difícil de alcançar/usar?")*
6. "Você percebeu sons indicando de onde algo vinha? E sinais na tela para isso?" *(sem nomear "áudio 3D/indicador" antes do participante)*
7. "Ao terminar, o que você entendeu que ganhou ou desbloqueou? O que faria em seguida se continuasse?"
8. "Se pudesse mudar uma coisa para quem joga pela primeira vez, qual seria?"
9. "Algo te incomodou ou pareceu injusto/confuso na apresentação de algum lugar ou personagem?"

Evitar: "Você gostou do tutorial?", "Foi fácil mirar, né?", qualquer pergunta com resposta embutida ou que defenda o jogo ("mas tinha um texto explicando…"). Não explicar o jogo durante as perguntas; se o participante perguntar, responder só no fim.

### 1.8 Classificação dos achados

| Gravidade | Definição | Exemplo | Ação |
|---|---|---|---|
| **Bloqueante** | Impede concluir tarefa/progredir, perde progresso, quebra acessibilidade ou exclui um dispositivo | Não entende como começar partida; botão de pular inalcançável no Android; save apaga progresso | Corrigir antes da próxima rodada; retestar |
| **Importante** | Conclui com esforço/ajuda, entende errado um sistema, frustração repetida | Usa gadget sem entender função; ignora indicador visual; acha que XP é moeda de compra | Corrigir na iteração seguinte; retestar se mexer em TU/TR |
| **Menor** | Cosmético, preferência, hesitação breve sem custo | Texto longo mas lido; ícone pouco claro mas aprendido | Agrupar e corrigir em lote; não bloqueia rodada |

Regra: gravidade é do **efeito no jogador**, não do esforço de correção. Um achado bloqueante em 1 de 5 participantes continua bloqueante até prova em contrário.

### 1.9 Ciclo de correção e reteste

1. **Relatório da rodada (até poucos dias):** pergunta da rodada, N por dispositivo, tabela de achados com gravidade, citações, tempos, decisão por achado (corrigir / investigar / aceitar com justificativa).
2. **Correção priorizada:** bloqueantes primeiro; mudança em tutorial/progressão atualiza os dados (TU/TR/GU/DE/RE) e, se mudar esquema, [06](06-especificacao-para-integracao-joao.md); valores de XP/curva só em [05](05-progressao-e-dificuldade.md).
3. **Reteste com participantes novos** (1.3), mesma tarefa e mesmo briefing — comparar "antes/depois" na mesma métrica.
4. **Fechar o achado** só após reteste sem recorrência (ou recorrência menor e reclassificada com justificativa). Achado sem reteste fica "corrigido, não verificado".
5. Repetir por dispositivo: correção validada no PC **não** valida o Android, e vice-versa.

---

## 2. Métricas da rodada (resumo operacional)

Coletar conforme seção 6 de [06](06-especificacao-para-integracao-joao.md) (consentimento, anonimização, minimização). Na rodada presencial, a planilha (1.6) é a fonte primária; telemetria, quando existir (fase E-5), complementa — nunca substitui observação.

Mínimo por rodada: conclusão/pulo por TU e passo · tempo até primeiro objetivo · tempo até autonomia (1ª partida contra IA concluída sem tutorial ativo) · falhas por trecho · tentativas por TR/desafio · XP/nível ao fim da sessão · verbetes liberados × lidos · ajudas dadas pelo condutor (contam contra a meta).

---

## 3. Critérios objetivos de aprovação (metas provisórias)

> **Metas provisórias — confirmar com João/Mateus** após fechar público, requisitos (P-12) e valores de [05](05-progressao-e-dificuldade.md). Com N pequeno, ler como contagem (ex.: 4 de 5), não como percentual estatístico. Aprovação exige cumprir **nos dois dispositivos separadamente**.

### 3.1 "Tutorial aprovado"

- [ ] ≥ 80% dos participantes novos (provisório; ex.: 4 de 5 por dispositivo) concluem T1+T2 **sem ajuda** do condutor.
- [ ] Nenhum passo de TU concentra trava de ≥ 2 participantes no mesmo ponto sem correção e reteste.
- [ ] Tempo mediano até o primeiro objetivo concluído ≤ meta provisória de **5 min** desde abrir o jogo [CONFIRMAR COM JOÃO].
- [ ] 100% conseguem **pular** o tutorial quando querem e **rever** pelo guia depois (T5), sem perder progresso.
- [ ] No pós-teste, ≥ 80% (provisório) descrevem corretamente, com as próprias palavras, objetivo da partida e comandos básicos do seu dispositivo.
- [ ] Android: nenhum bloqueante de ergonomia de toque aberto (alcance, tamanho, toque acidental sistemático).
- [ ] Sem som: participantes localizam evento relevante pelo indicador visual equivalente; com fone: pelo áudio 3D — sem contradição entre canais.

### 3.2 "Progressão aprovada"

- [ ] ≥ 80% (provisório) percebem que ganharam XP/subiram de nível/desbloquearam algo ao fim da 1ª partida contra IA, sem o condutor apontar.
- [ ] ≥ 80% (provisório) sabem dizer **como** ganhar o próximo desbloqueio/recompensa (transparência; valores em [05](05-progressao-e-dificuldade.md)).
- [ ] Tempo mediano até autonomia (concluir partida contra IA sem tutorial ativo) ≤ meta provisória de **20 min** de sessão [CONFIRMAR COM JOÃO].
- [ ] Nenhum participante interpreta progressão como obrigação de pagar, voltar todo dia ou correr contra prazo — se interpretar, é achado importante de ética/comunicação, mesmo sem monetização implementada.
- [ ] Nenhuma perda de progresso/recompensa duplicada observada em fechar/reabrir nos dois dispositivos.
- [ ] Curva percebida: ninguém relata "parede" (tempo longo sem nenhum avanço) na primeira sessão; relatos de avanço rápido demais são registrados para ajuste em [05](05-progressao-e-dificuldade.md).

Se uma meta falhar: não é "reprovar o jogo" — é abrir achado com gravidade (1.8), corrigir e retestar (1.9). Meta só muda com decisão registrada de João/Mateus, nunca para fazer a rodada passar.

---

## 4. Checklist final de qualidade

Marcar só com verificação real (build exportada Godot para PC **e** Android), não só no editor. Itens [CONFIRMAR COM JOÃO] remetem à seção 9 de [06](06-especificacao-para-integracao-joao.md).

### 4.1 Conteúdo e originalidade

- [ ] Todo conteúdo (operadores, gadgets, mapas, nomes, textos, identidade) é original; referências de gênero não viraram cópia de conteúdo/operador/mapa/nome de outro jogo.
- [ ] Mapa de favela (e qualquer mapa realista) revisado quanto a estereótipo: arquitetura, textos, falas, objetivos e recompensas não reforçam preconceito; se possível, revisão por quem conhece o contexto.
- [ ] Um conceito por tutorial; cada sistema definido (operador, gadget, destruição, balística, IA, modo) tem TU/TR/GU correspondente ou decisão registrada de não ter.
- [ ] IDs únicos e referências válidas (validação J-1 de [06](06-especificacao-para-integracao-joao.md)); nenhum pré-requisito em ciclo; nenhum spoiler vazando em guia/desbloqueio.
- [ ] Valores de XP/níveis/recompensas conferem com [05](05-progressao-e-dificuldade.md) — nenhuma tabela divergente em outro documento.

### 4.2 Acessibilidade

- [ ] Legendas para falas e sons relevantes, ligáveis/desligáveis, tamanho legível nos dois dispositivos [P-13].
- [ ] Indicadores visuais equivalentes ao áudio 3D espacial (direção/tipo), ligáveis/desligáveis, ensinados no tutorial.
- [ ] Contraste de texto/UI ≥ meta provisória 4.5:1; informação nunca só por cor (forma/texto/ícone junto).
- [ ] Tamanho de fonte ajustável (provisório 100%–200%) sem cortar texto nem quebrar layout PC/Android.
- [ ] Remapeamento de controles no PC e ajuste de layout/tamanho de botões de toque no Android [P-02]; textos de tutorial refletem o comando atual (ação nomeada do InputMap).
- [ ] Redução de movimento e de flashes; aviso de fotossensibilidade quando aplicável [P-13]; nenhum flash obrigatório sem alternativa.
- [ ] Tutorial pulável e revisível; nenhum passo exige leitura rápida, gesto simultâneo complexo ou dois dispositivos.
- [ ] Dificuldade/assistências (mira, IA) ajustáveis sem punição de progressão [HIPÓTESE — confirmar com João: quais assistências existirão].

### 4.3 Localização PT-BR e preparo para outros idiomas

- [ ] 100% dos textos visíveis vêm de chave de localização; nenhuma chave crua, texto solto no código/cena ou texto embutido em imagem.
- [ ] PT-BR revisado (ortografia, clareza, tom consistente; termos do pacote: treinamento, tutorial, guia, progressão, desafio, verbete).
- [ ] Variáveis por marcador nomeado (`{quantidade}`), sem concatenação; frases robustas a plural/concordância.
- [ ] UI tolera texto 30–40% mais longo (expansão típica de tradução) sem cortar — testar com texto fictício longo.
- [ ] Formatos de número/data/hora pelo locale quando exibidos; idioma persistido no save.

### 4.4 Desempenho (PC e Android real)

- [ ] Tutorial/guia não derrubam FPS além da meta provisória (queda ≤ 10%, quadro ≤ 100 ms — CA-21/CA-22 em [06](06-especificacao-para-integracao-joao.md)) no Android de faixa baixa/média e no PC mínimo [P-12].
- [ ] Input sem atraso adicionado pelo tutorial (CA-22); toque responde no primeiro contato, sem "comer" toque.
- [ ] Carregamento de partida/treinamento com indicador de progresso; nenhum congelamento sem feedback.
- [ ] Bateria/aquecimento em sessão Android de 30 min registrados (observação qualitativa até fechar requisitos).
- [ ] Exportações Godot Android e PC geradas da mesma base, mesma versão de dados (`versao_dados`).

### 4.5 Save e robustez

- [ ] Fechar/reabrir (e matar o app no Android) mantém progresso, tutoriais vistos/pulados, guia e acessibilidade.
- [ ] Save de versão anterior migra sem perda; cópia de segurança antes de migrar; save corrompido não trava o jogo nem apaga em silêncio (seção 5 de [06](06-especificacao-para-integracao-joao.md)).
- [ ] Offline: tutorial/treinamento/partida contra IA e progressão local funcionam sem conexão; multiplayer sem conexão falha com mensagem localizada e sem perder progresso.
- [ ] Concessão de XP/DE/RE idempotente (repetir evento/recarregar não duplica), inclusive ao cair a conexão no meio de partida online [arquitetura: P-04].
- [ ] Dado de conteúdo inválido não impede abrir o jogo em build final (item ignorado + log local).

### 4.6 Ética — sem dark patterns

- [ ] Sem pay-to-win, sem loot box/caixa aleatória paga, sem FOMO (oferta/evento com prazo pressionando), sem recompensa por sequência de dias, sem punição por ausência.
- [ ] Monetização, se um dia existir [P-06], não compra vantagem competitiva nem acelera progressão de forma a coagir — decisão registrada fora deste pacote antes de implementar qualquer loja.
- [ ] Como ganhar cada DE/RE é visível no guia em linguagem simples; nenhuma caixa-preta de recompensa.
- [ ] Consentimento de métricas recusável com o mesmo esforço de aceitar; recusar não perde nada do jogo; revogar apaga fila local.
- [ ] Nenhum aviso envergonha/pressiona o jogador por pular tutorial, perder partida ou ficar ausente.

### 4.7 Revisão de textos e comunicação

- [ ] Textos de TU curtos (uma instrução por passo), verbo de ação, comando do dispositivo correto (tecla no PC, botão de toque no Android).
- [ ] Anúncios de nível/desbloqueio/recompensa legíveis, um de cada vez, dispensáveis, sem interromper ação crítica.
- [ ] Mensagens de erro (conexão, save, multiplayer) em linguagem simples, dizendo o que aconteceu e o que fazer — nunca código cru.
- [ ] Nomes de operadores/gadgets/mapas/modos consistentes entre jogo, guia e documentos do pacote.
- [ ] Leitura final em voz alta dos textos de tutorial por alguém fora da escrita — frase que tropeça na leitura tropeça no jogo.

### 4.8 Fechamento da rodada/versão

- [ ] Relatório da rodada arquivado (pergunta, N por dispositivo, achados, decisões) sem dados pessoais de participantes.
- [ ] Achados bloqueantes fechados **com reteste** ou explicitamente aceitos por João/Mateus com justificativa.
- [ ] Pendências P-01…P-14 de [06](06-especificacao-para-integracao-joao.md) revisadas: o que foi respondido sai da lista e entra nos documentos como definido.
- [ ] Critérios de aceitação CA-01…CA-27 de [06](06-especificacao-para-integracao-joao.md) verificados na build exportada dos dois dispositivos.

---

*Fim do documento 07. Especificação de implementação: [06 — Especificação para integração (João)](06-especificacao-para-integracao-joao.md). Valores finais de progressão: [05 — Progressão e dificuldade](05-progressao-e-dificuldade.md).*

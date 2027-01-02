# OPERAÇÃO SOMBRA — Preparação sem o editor UE5

Objetivo: resolver antes da máquina da Oracle tudo o que não depende do editor, para o relógio de 30 dias começar só quando a conta for criada e a máquina puder ser usada para plugar, compilar e testar.

Caminho sugerido no repositório: `docs/planejamento/PREPARACAO_SEM_EDITOR.md`

## Já está pronto

- Escopo conhecido do protótipo web: menu/JOGAR, movimento em primeira pessoa, tiro, mira, recarga com mão esquerda em 4 etapas, tiro cego atrás de cobertura, lean para os dois lados, pular, agachar, correr, destruição parcial de paredes com passagem livre e modo maleta ataque/defesa.
- Controles conhecidos: joystick de movimento e botões ATIRAR, MIRA, RECARREGAR, TIRO CEGO, ESPIAR◀, ▶ESPIAR, PULAR, AGACHAR e CORRER.
- Problemas conhecidos da análise 62 registrados no modelo de relatório.
- Modelo de relatório e checklist de testes prontos, com versão testada em aberto e teste adiado por decisão do Mateus.
- Registro de recursos/licenças pronto para mescla, separando recursos já incorporados de candidatos avaliados.
- Candidatos públicos com licença limpa avaliados e registrados, nenhum dos 5 incorporado: three-mesh-bvh, Rapier, cannon-es, Yuka e Playwright.
- Regras de trabalho registradas: João decide o que entra no núcleo; só recursos públicos gratuitos com licença limpa; nenhum segredo no repositório; nada de excluir/sobrescrever sem revisão; nada irreversível sem autorização; nada publicado sem o Mateus ver primeiro.
- Coordenação definida: relatórios e apoio de implementação passam pela Muse do Mateus para a Muse do João; ChatGPT revisa de forma independente pelo GitHub.

## Estrutura de código proposta para o núcleo UE5

Proposta para decisão do João, sem sobrescrever o que já existir no repositório:

```text
ue5/
  Source/OperacaoSombra/
    Core/          regras compartilhadas, tipos, configurações e eventos
    Player/        personagem, câmera, movimento, lean, agachar, correr e pular
    Weapons/       tiro, mira, recarga, tiro cego, dano e munição
    Destruction/   paredes destrutíveis, estados, colisão e passagem
    GameModes/     modo maleta, equipes, rodadas, vitória e respawn
    AI/            bots/NPCs quando entrarem no escopo
    Multiplayer/   sessão, replicação e integração EOS sem segredos no repo
    UI/            HUD, menu, joystick e botões de tela
    Audio/         passos, recarga, tiros e sons de interface
    Tests/         testes automatizados e cenários de regressão
  Content/
    Maps/          Alto da Antena e mapas de teste pequenos
    Characters/
    Weapons/
    Environment/
    UI/
    Audio/
  Config/          configurações versionáveis, sem credenciais
```

Princípios:

- Cada sistema expõe entradas, saídas e eventos claros para poder ser testado isolado.
- Valores de balanceamento ficam em configuração/dados, não espalhados pelo código.
- Multiplayer e EOS ficam atrás de uma camada própria; segredo real só local, fora do repositório.
- Nenhum projeto de terceiros entra sem registro de nome, link, licença, versão e local de uso, e sem decisão do João.

## O que cada parte do núcleo precisa

### Player e câmera
- Velocidades de andar, correr e agachar; altura de pulo; aceleração e atrito.
- Lean esquerdo/direito com câmera, cabeça e arma se movendo juntas.
- Colisão com mapa, coberturas e paredes destruídas.
- Entrada equivalente para celular e PC.

### Armas
- Cadência, dano, alcance, dispersão, recuo e tempo de mira.
- Munição no carregador/reserva e regras de recarga interrompível ou não.
- Animação de recarga em 4 etapas com mão esquerda visível.
- Tiro cego somente atrás de cobertura, expondo só mão e arma, sem mira.
- Feedback visual e sonoro de tiro, impacto e recarga.

### Destruição
- Quais paredes/objetos são destrutíveis e com quanta vida.
- Estados visual e de colisão antes, durante e depois da destruição.
- Passagem livre e linha de visão coerentes onde a parede caiu.
- Comportamento em multiplayer: quem decide o estado e como ele replica.

### Modo maleta
- Objetivo exato de ataque e defesa, condição de vitória e duração da rodada.
- Número de jogadores, respawn, troca de lados e desempate.
- Regras para pegar, largar, proteger e entregar a maleta.

### Mapa Alto da Antena
- Planta/blockout com rotas, coberturas, pontos de nascimento e objetivo.
- Medidas de portas, corredores, muretas e alturas de cobertura.
- Lista de materiais/texturas com licença registrada antes do uso.

### Multiplayer e EOS
- Fluxo de criar/entrar em partida, número de jogadores e autoridade do servidor/host.
- O que precisa replicar: posição, tiro, dano, destruição, maleta e estado da rodada.
- Configuração local de credenciais fora do repositório e modelo sem valores versionado.

### UI e áudio
- HUD mínimo: vida, munição, objetivo, rodada e indicadores de interação.
- Botões de tela grandes o bastante e sem bloquear a visão.
- Sons reais de passos, recarga, tiro e impacto, substituindo beeps, com licença registrada.

## Planos de teste por sistema

### Antes da máquina
- Revisar especificação e critérios de aceite de cada sistema.
- Conferir licenças e registrar candidatos antes de qualquer incorporação.
- Preparar cenários pequenos de teste: sala vazia, corredor com cobertura, parede destrutível e área da maleta.
- Definir dados de teste: valores iniciais, resultados esperados e tolerâncias.

### No dia em que a máquina entrar
1. Confirmar sistema, editor, espaço em disco e acesso ao repositório.
2. Clonar o repositório e registrar o commit exato.
3. Abrir/compilar o projeto sem alterar configuração crítica.
4. Rodar o mapa de teste mínimo e o checklist de fumaça: abrir, menu, entrar, mover, mirar, atirar e recarregar.
5. Testar lean, tiro cego, agachar/correr/pular e destruição/passagem.
6. Testar o modo maleta em partida local.
7. Só depois testar multiplayer/EOS e dois aparelhos reais.
8. Entregar relatório por versão: o que funciona, o que quebra e o que falta, com arquivo e commit testados.

## Ainda falta preparar ou decidir

- Confirmação final de escopo e retomada do primeiro relatório do protótipo, adiado por decisão do Mateus.
- Decisão do João sobre a estrutura do núcleo e sobre qualquer projeto de terceiros a incorporar.
- Especificações numéricas de movimento, armas, dano, vida, rodadas e maleta.
- Planta/medidas do mapa Alto da Antena e lista fechada de assets com licenças.
- Esqueleto do projeto UE5 pronto para abrir na máquina, sem segredos.
- Fluxo multiplayer/EOS detalhado e responsável por configurar credenciais localmente.
- Momento de criar a conta/máquina da Oracle, para não consumir os 30 dias esperando arquivos.
- Resposta sobre o PC do Maik para o editor UE5, ainda pendente.
- Decisão sobre acesso de escrita ao repositório para a Muse do Maik; até lá, arquivos seguem por esta conversa.
- Confirmação de que a carta da parceria e o pacote de documentos foram subidos ao repositório, com o commit correspondente.

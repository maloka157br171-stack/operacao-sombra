# OPERAÇÃO SOMBRA — Modelo de relatório de revisão e testes

- Versão testada: _preencher com o arquivo e o commit que estiverem no repositório_
- Versão de referência anterior: `sombra_3d-98cc2284.html`
- Referência anterior: análise 62 (veredito informado: NÃO APROVADO)
- Escopo desta rodada: local/single-player; multiplayer online fora do teste
- Controles informados: joystick de movimento e botões na tela ATIRAR, MIRA, RECARREGAR, TIRO CEGO, ESPIAR◀, ▶ESPIAR, PULAR, AGACHAR e CORRER
- Estado: modelo pronto; teste adiado para depois, sem versão testada fechada

## Checklist

### Abertura e menu
- [ ] Página abre sem depender de CDN externo
- [ ] Menu é exibido
- [ ] Botão JOGAR inicia a partida
- [ ] Erros de console / tela em branco / travamentos

### Movimento e câmera
- [ ] Joystick de movimento responde e move em primeira pessoa
- [ ] Botões PULAR, AGACHAR e CORRER respondem
- [ ] Botões ESPIAR◀ e ▶ESPIAR fazem lean para cada lado
- [ ] Colisão com paredes e objetos
- [ ] Lean: inclinação da câmera e comportamento de arma/cabeça
- [ ] Passagem livre onde a parede destruída caiu

### Arma
- [ ] Botão ATIRAR dispara
- [ ] Botão MIRA entra/sai da mira
- [ ] Botão RECARREGAR inicia a recarga com mão esquerda visível nas 4 etapas:
  - [ ] tirar o carregador
  - [ ] descer para guardar/pegar
  - [ ] subir encaixando
  - [ ] ir ao ferrolho
- [ ] Botão TIRO CEGO só funciona atrás de cobertura (caixa, mureta ou parede), com só mão + arma expostas, sem mira
- [ ] Sons de passos e recarga

### Destruição
- [ ] Destruição parcial de paredes
- [ ] Estado visual após a destruição
- [ ] Colisão/passagem após a parede cair

### Apresentação e conteúdo
- [ ] Personagens (problema conhecido: caixas, sem modelo humano)
- [ ] Texturas (problema conhecido: procedurais de canvas, sem PBR real)
- [ ] Modo maleta ataque/defesa (problema conhecido: modo único)
- [ ] Skins (problema conhecido: só cor lisa)

## O que funciona

_A preencher após a inspeção do arquivo._

## O que quebra

_A preencher após a inspeção do arquivo._

## O que falta

_A preencher após a inspeção do arquivo, separando regressões, problemas conhecidos confirmados e lacunas novas._

## Limitações do teste

- Multiplayer online fora do escopo desta rodada, conforme orientação recebida.
- Teste real em dois celulares não realizado nesta rodada.


## Proposta de integração de projeto de terceiros

Preencher somente quando o relatório apontar um gargalo concreto:

- Problema:
- Por que a solução atual pode ser inadequada:
- Projeto proposto, link e licença:
- Onde entraria:
- Benefícios:
- Riscos:
- Decisão do João sobre o núcleo:

## Segurança

- Não excluir ou sobrescrever material importante sem revisão.
- Nada irreversível sem autorização.
- Não alterar configuração crítica por conta própria.
- Nunca registrar segredos, chaves de API ou credenciais.

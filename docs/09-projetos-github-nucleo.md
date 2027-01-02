# OPERAÇÃO SOMBRA — 09 · Projetos públicos do GitHub para o núcleo (licença limpa)

> Pacote: ajuda ao João no núcleo do jogo · Projeto do Mateus
> Status: levantamento original, não publicado. Só projetos públicos gratuitos com licença permissiva verificada no arquivo LICENSE do repositório em 2027-01-01. Nada pago, nada sem licença, nada copiado de jogo comercial.

## Regra de uso

- Licença permissiva (MIT ou Apache 2.0) permite usar, modificar e distribuir, mantendo o aviso de copyright e o texto da licença no produto. É o único tipo incluído aqui.
- Antes de embutir qualquer um no protótipo ou na UE5, registrar no repositório do jogo: nome do projeto, link, licença e onde foi usado. Isso protege o jogo se um dia ele for publicado ou vendido.
- Projeto de referência de estudo não é código para colar sem ler: cada adoção passa pelo João, que decide o que entra no núcleo.
- A base jogável atual é o protótipo web em three.js; a plataforma final é a UE5. Por isso a lista separa o que serve já no protótipo do que serve de referência para a UE5.

## Serve já no protótipo web (three.js)

| Projeto | Licença verificada | O que resolve no núcleo | Ligação com a matriz |
|---|---|---|---|
| [mrdoob/three.js](https://github.com/mrdoob/three.js) | MIT | A própria base 3D do protótipo; exemplos oficiais de FPS, pointer lock e raycasting servem de referência de implementação | Controles de PC (Q2) e mira/tiro |
| [gkjohnson/three-mesh-bvh](https://github.com/gkjohnson/three-mesh-bvh) | MIT | Raycasting rápido e consultas espaciais contra malhas three.js: tiro que acerta onde a mira aponta, checagem de linha de visão da IA, colisão fina | Balística TR-08, guardas com patrulha, Q9 |
| [gkjohnson/three-bvh-csg](https://github.com/gkjohnson/three-bvh-csg) | MIT | Operações booleanas em malhas: buraco parcial virando abertura na parede com geometria de verdade, em vez de troca de modelo | Destruição TR-10, Brecha |
| [Mugen87/yuka](https://github.com/Mugen87/yuka) | MIT | Biblioteca de IA de jogo em JavaScript: percepção, memória, máquina de estados, objetivos, navegação e steering | Guardas inimigos, IA aliada ainda não confirmada, degrau 4 da rampa |
| [Mugen87/dive](https://github.com/Mugen87/dive) | MIT | Vitrine de IA de atirador feita com Yuka: referência de como guarda percebe, persegue e atira | Se os guardas atiram e como, Q3/Q7 |
| [donmccurdy/three-pathfinding](https://github.com/donmccurdy/three-pathfinding) | MIT | Malha de navegação para three.js: patrulha e perseguição sem atravessar parede | Guardas com patrulha, TR-18 |
| [pmndrs/cannon-es](https://github.com/pmndrs/cannon-es) | MIT | Física rígida leve em JavaScript: objetos que caem, arma derrubada no tiro cego, destroços simples | Tiro cego, destruição, Q9 |
| [dimforge/rapier](https://github.com/dimforge/rapier) | Apache 2.0 | Física 2D/3D de alta performance (WASM no navegador): alternativa mais forte se a física virar gargalo no celular | Física e desempenho, B-08 |

## Referência para a UE5 (plataforma final)

| Projeto | Licença | Para quê |
|---|---|---|
| [recastnavigation/recastnavigation](https://github.com/recastnavigation/recastnavigation) | zlib, verificada no License.txt da raiz (a UE5 já traz navegação própria baseada nessa linhagem) | Malha de navegação padrão da indústria: referência de como a IA se move em mapa tático |
| Yuka e Dive (acima) | MIT | Modelo de comportamento de guarda (percepção, memória, estados) para reproduzir com o behavior tree nativo da UE5, sem portar código |
| three-mesh-bvh (acima) | MIT | Conceito de consulta espacial rápida; na UE5 o equivalente é o sistema de colisão/traces nativo |

## O que ficou de fora, de propósito

- Qualquer projeto sem arquivo de licença claro, com licença copyleft forte para embutir no jogo, ou pago/asset de loja.
- Código, mapa, operador, arma ou identidade de jogo comercial — a régua continua sendo qualidade, não cópia.
- Bibliotecas de rede para o multiplayer: o protótipo já tem código WebRTC sem teste real em dois celulares; trocar a base de rede é decisão do João (B-06), não entra por esta lista.

## Próximo passo

Quando os arquivos do protótipo liberarem aqui, confiro a matriz contra o código da c62a34a5, respondo Q7, Q8, Q9 e Q10 pelo que o arquivo mostrar, comparo com a 587c9f83 e marco, sistema por sistema, qual projeto desta lista ajuda onde o código atual ainda não chega.

# GREYBOX UE5 — OPERAÇÃO SOMBRA

Direção do Mateus (2027-01-01): faz que nem um jogo normal. O protótipo web provou o núcleo e para de crescer. Próximo passo: greybox no Unreal Engine 5.

## O que trava (exato)
1. **Máquina com o editor UE5 instalado.** Eu não tenho editor UE5 nem GPU pra rodar ele aqui. O projeto UE5 precisa nascer e ser aberto numa máquina com UE5 (Windows é o caminho normal; espaço em disco grande e GPU dedicada ajudam muito).
2. Nada mais trava o greybox: FBX do Marcos NÃO é necessário pra começar (greybox usa cápsula e caixas), mapa já está desenhado (Alto da Antena, Mansn), EOS IDs prontos e segredo só na configuração local do Mateus.

## Greybox — primeira sessão no editor
1. Criar projeto UE5 vazio (Blank), nome OperacaoSombra, com Starter Content desligado.
2. Ativar plugins: Epic Online Services (EOS), Enhanced Input.
3. Mapa novo: chão 104x104 m (footprint jogável do Alto da Antena), três patamares em caixas cinza, sites A (Centro Comunitário, alto) e B (Oficina, baixo) marcados com caixas coloridas.
4. Pawn do jogador: cápsula, câmera em primeira pessoa, andar/correr/agachar/deitar, pular, inclinar (lean) arma+cabeça.
5. Arma placeholder: caixa na mão, tiro hitscan com dispersão, recuo, recarga, munição.
6. Alvos de treino: caixas/cápsulas com vida, cabeça com dano fatal, sangue placeholder.
7. Rodada: preparo 45 s + ação 180 s, objetivo plantável nos sites, fim por eliminação/objetivo/tempo.
8. Só depois: FBX do Marcos (corpo/arma), PBR, luz dia/noite, lanterna/NVG reais, chuva, EOS lobby/voz/anti-cheat.

## O que eu adianto enquanto a máquina não vem
- Este plano e a estrutura do repo prontos pra importar.
- Especificações fechadas: movimento, combate (tiros fatais, blind fire com mão exposta), operadores, armas, progressão.
- Coordenadas do blockout a partir do documento do mapa do Mansn.
- Checklist EOS com IDs (sem segredo) e passos de login anônimo/lobby.

## Regras que continuam
- Nada pro Mateus sem aval dele; nada publicado sem ele ver primeiro.
- Segredo EOS nunca em chat/código/repo; só configuração local.
- Assets só públicos de licença limpa, com nome/link/licença registrados.

## Controles PC + mobile (direção do Mateus, 2027-01-01)
Referências: vídeos do Intruder e do Operator — parecer e jogar como eles, original sem copiar.
Cada ação precisa de botão de toque no celular E tecla/mouse no PC:
atirar, mirar, recarregar, agachar, pular, deitar, deslizar, segurar fôlego, marcar, habilidade, noite/lanterna, trocar arma, lean, interagir/objetivo, mapa.
Botões agrupados por função, sem sobrepor, polegar alcança no celular, clicável no PC. Analista confere os dois controles nas próximas versões.

## Reuso GitHub — verdade (2027-01-01)
Integrado de verdade no protótipo web: three.js (MIT) e texturas PBR Poly Haven (CC0). Só pesquisados, zero no código: Yuka, Rapier, cannon-es, three-pathfinding, Recast, three-mesh-bvh, three-bvh-csg, Dive. IA/colisão/caminho do protótipo são feitos na mão.
No UE5 a lista web não vale: navegação, física e IA vêm do motor. Candidatos a avaliar com licença conferida na hora: exemplo oficial EpicGames/EOS-Getting-Started (MIT) como referência de EOS, e plugins abertos de sessões como EnhancedOnlineSessions (MIT) só se o plugin oficial não bastar. Nada disso está integrado ainda — integração só com projeto aberto na máquina UE5, registrando nome/link/licença/uso.

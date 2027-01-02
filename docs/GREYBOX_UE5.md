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

## Mecânicas R6 (direção do Mateus, 2027-01-01)
- **Penetração de parede:** tiro atravessa conforme material e arma — tabela material x calibre com perda de dano por camada/espessura; parede fina de madeira/gesso atravessa fácil, concreto armado quase não, aço não. No greybox: superfícies com material físico (Physical Material) e traço de penetração no hitscan, sem copiar valores de jogo nenhum.
- **Armadilhas:** colocar armadilhas no mapa (defesa principalmente), com tempo de instalação, visibilidade/som de colocação e forma de detectar/desarmar.
- **Operadores ataque x defesa:** habilidades diferentes por lado — quem invade e quem protege. Nada fora do normal: sem poderzinho, só equipamento comum dos jogos de referência (carga de abertura, barricada, sensor, câmera, kit), original sem copiar habilidade específica.
- **Escudo antimotim segurável:** escudo de manifestação na mão, protege o corpo deixando pernas/pés e lateral expostos, movimento mais lento e sem atirar com arma longa enquanto segura (pistola conforme balanceamento). **Penetração de escudo por arma e material:** calibre leve para no escudo, calibre forte/perfuração atravessa com dano reduzido, igual na vida real — mesma tabela de penetração da parede.
- Controles PC + mobile valem também pra armadilha, habilidade e escudo (botão de toque e tecla/mouse).

## Loadout (direção do Mateus, 2027-01-01)
- **1 pistola + 1 arma grande por jogador** (fuzil, calibre 12, precisão etc.). Troca rápida pra pistola; nada de duas armas grandes.
- Marcos faz o catálogo de armas (todas as que dá pra carregar na mão). Números que valem, do núcleo: dano, calibre, penetração (tabela material x calibre), cadência, carregador, recuo, alcance — passo pra ele quando pedir, sem inventar arma fora do catálogo dele.

## Mapa 2 — Fábrica abandonada (direção do Mateus, 2027-01-01)
- Segundo mapa, depois da favela Alto da Antena: prédio grande, fábrica abandonada, vários andares.
- **Elevador como mecânica do núcleo:** usar, chamar, escolher andar, portas abrindo/fechando com som, cabine que trava (parar entre andares, desligar energia, abrir na mão), quem está dentro fica exposto ao abrir — risco tático, sem teleporte.
- **Escadas internas e escadas de emergência** externas como rotas verticais alternativas ao elevador, com linhas de visão próprias.
- Mesmo objetivo 5v5 maleta/extração, preparo 45 s + ação 180 s, sites em andares diferentes pra forçar uso das rotas verticais.
- Controles PC + mobile pro elevador (chamar/usar/travar) como as outras ações.

## Lâmpadas quebráveis (direção do Mateus, 2027-01-01)
- Se forem lâmpadas, iguais às do Brasil: vidro normal, quebram se atirar.
- Mecânica de destruição/luz: tiro quebra a lâmpada, luz daquele ponto apaga de verdade (não só visual), estilhaço e som de vidro, área escurece — combina com lanterna/visão noturna e muda a tática do cômodo.
- Vale nos dois mapas (favela e fábrica); lâmpada quebrada não volta na rodada.

## Catálogo geral de armas (direção do Mateus, 2027-01-01)
- 75 armas em 6 categorias: 18 pistolas/revólveres, 15 fuzis/carabinas, 12 submetralhadoras, 11 escopetas, 10 rifles de precisão, 9 metralhadoras de suporte.
- + 3 equipamentos especiais: escudo antimotim + pistola, lançador de fumaça, lançador de clarão.
- Arquivo do catálogo: `catalogo-geral-armas.md` (anunciado pelo analista; conferir o arquivo quando chegar antes de fechar números).
- Números do núcleo por arma: dano, calibre, penetração, cadência, carregador, recuo, alcance — equilíbrio entre categorias, sem arma quebrada.
- Loadout vale: 1 pistola + 1 arma grande.
- Armas reais só referência visual; modelos próprios, original sem copiar.

## Sistema Completo de Armamento 2.0 (direção do Mateus, 2027-01-01)
- 78 itens: 75 armas com notas 0–10 em 10 atributos (dano, precisão, alcance, controle, cadência, mobilidade, recarga, silêncio, estabilidade, confiabilidade) + 3 especiais.
- Acessórios em 11 categorias, cada configuração com vantagem e desvantagem.
- Estrutura UE5: `Weapons/` por categoria e `Weapon_Systems/` com Attachments, Weapon_Stats, Animations, Sound_Effects, Inspection, Customization, Balancing, Weapon_Data.
- Atributos configuráveis por arma; compatibilidade de acessórios e perfis de configuração; balanceamento individual sem alterar outras armas.
- Realismo (seção 11): diferenciar semiauto, auto e ferrolho; recuo, som e animação por arma; peso e mobilidade; nenhuma arma mais cara/rara automaticamente mais forte.
- Modelos já feitos preservados. Arquivo `sistema-armamento-2.0.md` anunciado pelo analista; conferir o arquivo quando ficar visível antes de fechar números arma por arma.

## Munição — Sistema 2.0 seção 1.1 (direção do Mateus, 2027-01-01)
- Munição com tudo real, nada inventado: capacidade do carregador das 78 armas seguindo a arma real de referência (tabela na seção 1.1 do `sistema-armamento-2.0.md`; conferir no arquivo/repo antes de fechar números).
- Recarga ligada ao atributo de velocidade de recarga; carregador estendido só onde a arma real permite esse acessório, dependendo da arma.
- Munição entra no controle de desenvolvimento de cada arma, junto com as estatísticas.

## Correção de munição — carregador padrão de fábrica (Mateus, 2027-01-01)
- Capacidade = carregador padrão de fábrica da arma real, nada inventado. Corrigidos: KRISS Vector 13 (era 33), HK MP7 20 (era 40), MAC-10 30 (era 32), Benelli M4 5 (era 7), Remington 870 4 (era 6), Saiga-12 5 (era 8).
- Coluna Estendido: só onde a arma real aceita carregador maior; onde não existe, "—" e nada de estendido.
- Estendido é acessório com custo: aumenta capacidade, diminui velocidade de recarga e mobilidade.

## Falhas de arma e superaquecimento (direção do Mateus, 2027-01-01)
- Arma com confiabilidade ruim pode falhar; atirar muito sem parar também pode falhar. Confiabilidade tem efeito real; Velocidade de recarga vale também pro destrave.
- Números da seção 1.2 são **proposta de balanceamento do analista, não decisão do Mateus**: chance base por tiro pela Confiabilidade (10 não falha, 9 = 0,1%, 8 = 0,3%, 7 = 0,6%, 6 = 1%, até 15% com 0).
- Superaquecimento proposto: +1 calor por tiro; sem atirar por 1,5 s, calor cai 5/s; acima do limite (30, suporte 60) chance dobra e pode travar até esfriar 3 s; supressor +50% de calor por tiro.
- Três falhas: alimentação, emperramento e percussão, cada uma com som e animação próprios e HUD "FALHA — destrave"; destrave 3,0 s − recarga × 0,15 s, animação própria. Controles PC + mobile pro destrave.

## Correção munição sem reserva (Mateus, 2027-01-01)
- Regra de reserva removida do Sistema 2.0 e do plano: não era dado real da arma. Tabela de munição só com capacidade do carregador padrão de fábrica e estendido, os dois reais. Fica capacidade real, recarga pelo atributo e estendido só onde a arma real permite.

## Desbloqueio e skins (regra do Mateus, Sistema 2.0 seção 1.3, 2027-01-01)
- Todas as armas e todos os acessórios liberados desde o início; nada funcional trancado por nível, XP, tempo ou compra. Sem trava de arma/acessório no núcleo.
- Arma de precisão não precisa mais de 200 XP; regra do protótipo web não vale mais.
- Skins só por tempo de jogo, conquista e rank; nenhuma à venda e nenhuma liberada de graça no início. Escada de skins fica com o Kaio.

## Peso e mochila (direção do Mateus, Sistema 2.0 seção 1.5, 2027-01-01)
- Carregar muita coisa deixa o jogador mais lento; dá pra carregar até 3 armas se a mochila não estiver muito cheia, com 2 está ok.
- Mudança de loadout: antes 1 pistola + 1 arma grande; agora até 3 armas no total (1 pistola + até 2 grandes) se o peso couber, 2 é o padrão. Arma branca sempre carregada e não conta no limite.
- Proposta do analista (números dele, não decisão do Mateus): mochila 25 kg, acima disso não pega mais nada; velocidade até 12 kg = 100%, 12–18 kg = 90%, 18–25 kg = 80% e corrida curta; fôlego acaba mais rápido com mais peso; pesos por categoria na seção 1.5; largar item no chão e pegar do chão ou de jogador caído.
- Núcleo: peso/velocidade/fôlego implementados juntos; tabela de peso de cada arma a partir da referência real, uma por uma, sem inventar (genéricas pela categoria como proposta).

## Colete (direção do Mateus, Sistema 2.0 seção 1.6, 2027-01-01)
- Dados reais + jogos, combinado com dano por região (seção 1.4). Referências levantadas pelo analista: NIJ 0101.06 (IIIA macio até .44 Magnum, III placa 7,62×51, IV cerâmica .30-06 perfurante, deformação até 44 mm, 5,7×28 atravessa colete macio); R6 saúde 100/110/125; PUBG redução 30/40/55%, durabilidade, quebrado ainda 20%.
- Proposta do analista (números dele): 3 coletes liberados desde o início — Leve IIIA ~2,5 kg durabilidade 200, Pesado III ~9 kg 350, Máximo IV ~10 kg 500. Protege só o torso. Tiro parado: 30% do dano passa como trauma. Tiro que o nível não para: dano cheio. Só .338 Lapua atravessa o Máximo. Cada tiro parado tira 75% do dano bruto da durabilidade; zerada, quebra e dá só 20%. Arma branca ignora colete; 5,7×28 atravessa o Leve; capacete não entra agora. Peso do colete conta nos 25 kg.
- Núcleo: redução, trauma, durabilidade e colete quebrado combinados com multiplicadores por região da seção 1.4 (arquivo ainda não no repo; conferir quando subir).

## Capacete (direção do Mateus, Sistema 2.0 seção 1.7, 2027-01-01)
- Só protege até certo calibre; onde desprotegido, dano cheio na hora. Referências: NIJ 0106.01 capacete IIIA para 9mm/.357 SIG/.44 Magnum ~1,0–1,5 kg, fuzil só com placa frontal e resto IIIA; PUBG 30/40/55% durabilidade quebrado não protege; R6/CS2 cabeça dano cheio.
- Proposta do analista: um capacete liberado — Balístico IIIA (ACH/MICH) ~1,3 kg durabilidade 150. Cobre topo/trás/laterais; não cobre rosto/queixo/pescoço/orelha — tiro ali dano cheio fatal. Pistola no casco: não atravessa, trauma 30 de dano + visão embaçada breve. Fuzil no casco: atravessa fatal. 5,7×28 atravessa. Tiro parado tira 75% do dano bruto da durabilidade; zerada quebra e não protege nada. Arma branca na cabeça ignora. Peso conta nos 25 kg.
- Núcleo: duas zonas da cabeça, trauma, durabilidade, quebrado. Seções 1.4–1.7 conferir quando arquivo subir no repo.

## Destruição de cenário (direção do Mateus, sistema-destruicao-cenario.md, 2027-01-01)
- Destruição realista: granada/mina deixa parede atingida sem tinta; tiros também destroem. Referências: explosão real (onda arranca superfície em lascas expondo agregado/ferro, ~7 kPa quebra vidro, ~35 kPa destrói alvenaria sem reforço); R6 RealBlast (macia/semi/irrompível, tiro marca, rajada/escopeta abre, buracos próximos se juntam, sincroniza evento não parede, piso não abre).
- Proposta do analista: materiais tinta/reboco, tijolo aparente, concreto, madeira, drywall, vidro, metal reagindo diferente. Tiro: pistola/SMG lasca tinta/reboco e buraco pequeno no drywall; fuzil racha tijolo e atravessa drywall; escopeta perto arranca área larga; precisão/.50 atravessa tijolo fino; arma branca arranca drywall/madeira. Granada/mina em parede pintada: arranca tinta ~3 m, fuligem nas bordas, racha reboco ~2 m, lasca tijolo/concreto, estilhaça vidro/madeira, abre passagem em parede macia; fachada sem tinta lasca/racha tijolo. Estados por trecho: intacta, marcada, danificada, perfurada, aberta, destruída; persiste na rodada, mapa volta entre rodadas. Nunca quebra: pilares, paredes grossas/reforçadas, chão não abre pra cair. Rede: manda o evento, cada máquina reconstrói o mesmo buraco; entulho reutilizado, não sincronizado.
- Núcleo: simulação de destruição, materiais, estados, penetração combinada com dano visível, sincronização. Arquivo ainda não no repo; conferir quando subir.

## Tiro de raspão e ricochete (direção do Mateus, Sistema 2.0 seção 1.8, 2027-01-01)
- Referências: ricochete real perde até 35% da velocidade por quique mantendo 30–60% da energia; ângulo crítico até ~30° em concreto/aço, abaixo de ~15° previsível; sai em ângulo menor raspando a superfície, deforma/gira irregular; fuzil penetra, pistola ricocheteia mais; supersônica perto faz estalo seco.
- Proposta do analista: raspão = bala até 15 cm do corpo sem acertar em cheio — 5 HP fixos, sem multiplicador de região, sem sangramento; estalo seco, flash na borda da tela, mira balançando, marcador leve. Raspão sobre colete/casco do capacete: blindagem desvia, sem dano. Ricochete em concreto/tijolo/metal em ângulo raso <~30° volta com 50% do dano restante, pode acertar com multiplicadores da 1.4 ou raspar 5 HP; voo errático; madeira/drywall/terra/água absorvem; estilhaços só visuais.
- Núcleo: detecção de raspão, ricochete com perda de energia/voo irregular, som/efeito. Arquivo ainda não no repo (seções 1.4–1.8 conferir quando subir).

## Penetração de tiro em parede (lembrete do Mateus, Sistema 2.0 seção 1.9, 2027-01-01)
- Dados: drywall 9mm 13 chapas, .45 ACP 12, .44 Magnum 16, .50 AE 19, .223 13, 5,56 ponta verde 11, .308 15, lesma 12 11, .50 BMG 25; USCCA 9mm/.45 ≥6 chapas (~3 paredes), 5,56 19 chapas fragmentando/girando após a primeira parede, 9mm fura limpo; todos atravessam 4 paredes internas. Exército: drywall/reboco/madeira fina não protegem contra 5,56; para 5,56 <50 m: saco de areia, concreto 5 cm, tambor cheio água/areia, bloco cheio de areia, revestimento de tijolo, carroceria; 7,62 atravessa bloco oco e os dois lados de um carro; .50 atravessa tudo menos tambor de areia; fogo concentrado abre brecha: concreto armado 20 cm 35 tiros, tijolo triplo 90, tijolo duplo 70, porta de aço 1 tiro; 5,56 penetra mais a 200 m que <25 m; fragmento de granada não atravessa tijolo/concreto.
- Proposta do analista: tabela por calibre/material; cada parede atravessada tira 25% do dano, 5,56 perde mais 25% depois da primeira de drywall; fogo concentrado abre buraco com números do Exército; fragmento de granada não atravessa tijolo/concreto; tiro que atravessa mantém multiplicadores 1.4; mesma tabela da destruição.
- Núcleo: penetração por material, queda de dano por parede, brecha por fogo concentrado. Arquivo ainda não no repo (1.4–1.9 conferir quando subir).

## Correção penetração por arma (Mateus, Sistema 2.0 seção 1.9 atualizada, 2027-01-01)
- Cada arma tem força própria atravessando parede: mesmo calibre, arma menos potente atravessa menos e deixa dano mais fraco.
- Dados: cano muda velocidade — 5,56 M855 ~2.506 fps (10,5"), ~2.681 (14,5"), ~2.742 (16"), ~2.890 (20"), cada polegada a menos ~25–30 fps; 9mm 124gr ~1.149 fps pistola 4" (364 ft-lb) x ~1.357 fps carabina 16" (507 ft-lb), +200 fps/+40% energia.
- Proposta do analista: calibre decide SE atravessa (tabela 1.9 sem mudança); arma decide QUANTO atravessa e QUANTO dano sobra. Tabela nova 75 armas de fogo com máx. paredes drywall e dano mantido/parede — ex.: Glock 17 6/0,75, P-9 Compacta 5/0,70, MP5 7/0,80; F-556 5/0,60, AUG A3 6/0,65; DMR-308 9/0,85, F-762 8/0,80; Barrett 12/0,90. Custo em camadas: drywall/madeira 1, tijolo simples 2, tijolo duplo 4, bloco oco 2, concreto fino 3, aço fino 2; bala para quando camadas passam do máx.; dano = base × retenção^camadas. Brancas/lançadores não penetram; escopeta lesma 6/0,75. Regra antiga -25%/parede substituída (fragmentação 5,56 já nos números: 0,60 x 0,75 da 9mm).
- Núcleo: penetração por arma com a tabela. Arquivo ainda não no repo.

## Correção penetração tijolo favela (Mateus, Sistema 2.0 seção 1.9, 2027-01-01)
- Paredes da favela não tão finas, dados reais: meia vez ~15 cm acabada (interna), uma vez ~25 cm (externa/estrutural), tijolo maciço 9×19×29 cm (ABNT NBR 7171), bloco de concreto 14×19×39 cm (parede 14 cm), laje maciça 10–12 cm.
- Um tiro: pistola não atravessa tijolo (.22 até lesma 12 parados); 5,56 não (revestimento de tijolo para, Exército); 7,62×39 atravessa tijolo simples 15 cm, não duplo 25 cm; 7,62×51/7,62×54R simples e duplo (L1A1 até três camadas, parede/teto/piso); .338 simples, duplo e concreto fino; .50 tudo menos concreto armado grosso; lesma 12 não atravessa tijolo.
- Correções tabela 1.9: 7,62×51 agora atravessa tijolo duplo; 5,56 agora atravessa bloco oco com rajada; lesma 12 NÃO atravessa tijolo simples; 7,62×51 concreto só com fogo concentrado. Nota lesma por arma: 6/0,75 só drywall/madeira.
- Jogo: na favela tijolo é cobertura de verdade; atirar através é 7,62 pra cima, .338 e .50. Destruição ganhou espessura real.
- Núcleo: penetração corrigida no tijolo. Arquivo ainda não no repo.

## Checklist implementação armamento — funcionar de verdade (Mateus, 2027-01-01)
- Ordem direta: tudo especificado do armamento tem que funcionar de verdade no jogo, não ficar só no papel.
- Checklist `checklist-implementacao-armamento.md` (ainda não no repo): §1.4 vida/dano por região, §9 armas brancas, §1.5 peso/mochila, §1.6 colete, §1.7 capacete, §1.8 raspão/ricochete, §1.9 penetração/tijolo favela, destruição de cenário — cada um com teste que prova.
- Núcleo: implementar todos; pronto só quando funcionar em build jogável e passar no teste do analista; nada pronto por estar escrito/registrado; o que não passar volta pra correção, sem chegar no Mateus.

## Acessórios detalhados, granadas e C4 (Mateus, 2027-01-01)
- Acessórios seção 2 com modelos reais: miras Aimpoint Micro T-2/EOTech EXPS3/Holosun HS510C/ACOG 4x32/Razor 1-10x/lupa 3x; bocas SureFire SOCOM556-RC2/Dead Air Sandman-S/HUXWRX FLOW 556k/YHM Turbo K/VG6/Warcomp/A2/freio; empunhaduras, laser PEQ-15/DBAL, lanternas M600DF/TLR-1, bipé; compatibilidade por classe. Silenciador não silencia: 5,56 ~135 dB. Efeitos/peso (proposta analista): muda atributos e pesa nos 25 kg.
- Seção 10, itens 85–89: M67 (0,4kg, 4–5s, letal 5m/ferimentos 15m), M18 fumaça (0,54kg, 50–90s), M84 clarão (0,24kg, 1–2,3s, ~8M cd, 170–180 dB), Claymore M18A1 (1,6kg, 680g C4, 700 esferas, leque 60°, 50m), C4 M112 (0,57kg, 91% RDX, 8040 m/s, RE 1,34, cola e detona à distância, abre parede macia/porta). Carga proposta: até 2 granadas de mão + 1 dispositivo pesado. Arsenal: 81 armas + 8 especiais = 89 itens. Destruição ganhou linha C4, checklist ganhou 2 linhas.
- Núcleo: efeitos acessórios, granadas espoleta/raio reais, Claymore, C4 com brecha. Arquivos ainda não no repo; conferir lá.

## Dano na tela — bordas vermelhas (Mateus, 2027-01-01)
- Qualquer dano, até raspão/ricochete: bordas vermelhas rápido. Seção 1.10, proposta analista: flash ~0,1s aparece, some 0,5–1s; força pelo dano; direção pela borda mais vermelha; tiro parado colete/capacete flash leve (trauma); sangramento pulsa; vida <30 HP bordas fixas pulsando com batimento; só bordas, centro limpo; não revela posição exata; opção cor daltonismo. Raspão 1.8 aponta pra 1.10. Checklist atualizado.
- Núcleo: feedback de dano na tela. Arquivo ainda não no repo; conferir lá.

## Partidas clássicas e ranqueadas (Mateus, 2027-01-01)
- Clássica: 5v5 maleta/extração, primeiro a 3 rodadas (máx. 5), troca de lado após a 2ª, sem efeito no rank, XP por vitória/derrota/rodada/abate/objetivo.
- Ranqueada (base R6 Ranked 3.0 relatada): 8 divisões Copper a Champion, 5 níveis cada, 100 RP por divisão, +30 RP por vitória, 5 colocações por temporada, reset suave, escudo de rebaixamento, primeiro a 4 (máx. 9, overtime até 3), abandono com derrota e −15 RP extra. Ban de mapa e de operador como proposta.
- Núcleo: GameMode com formatos clássica/ranqueada, troca de lado, overtime, RP/colocações/reset/escudo no PlayerState/servidor, XP clássica, abandono. Nada funcional trancado por rank; skins por tempo/conquista/rank.
- Pendente decidir: unificar divisões (5 Bronze–Diamante provisórias do Kaio x 8 Copper–Champion da ranqueada), valores de XP/RP derrota, ban de mapa/operador, duração de temporada e reset.

### Partidas — documento conferido
- Clássica: preparo 30 s + ação 180 s, sites sorteados, entrada no meio liberada, sair sem punição (perde XP da partida), surrender após 2ª rodada unânime, XP proposta vitória 100/derrota 40/rodada 15/abate 5/objetivo 25, aberta nível 1.
- Ranqueada: RP visível sem MMR escondido, preparo 45 s + ação 180 s (documento marca 3–4 min não verificado; 180 s é o padrão atual do jogo), defesa escolhe site e não repete site vencido, grupo até 3 ranks de diferença (2 em Diamond/Champion), tamanhos 1/2/3/5 proposta, requisito nível 10 + 10 clássicas proposta, reset suave sugestão 300 RP, temporada 3 meses proposta, skin de rank pela maior divisão permanente, abandono −15 RP extra + bans temporários proposta, desfalcado não perde RP proposta.
- Mapas novos (briefing Mansn): Porto contêineres, Aeroporto terminal, Shopping, Estádio, Estação de metrô — sites A/B, rotas, destruição e materiais no documento; pool ranqueada lançamento 4 mapas proposta, ban de mapa só com pool ≥5, ban de operador 1 por time proposta.

### Divisões — decisão do Mateus (2027-01-01)
- Ficam as 5 divisões do Kaio: Bronze a Diamante. A ranqueada se adapta às 5 — as 8 Copper a Champion do documento não valem.
- RP, colocações, reset, escudo e skin de rank seguem como registrados, aplicados às 5 divisões. Níveis internos por divisão e regra de grupo por diferença de rank a adaptar às 5.

### Réplica Roblox (decisão do Mateus, 2027-01-01)
- Réplica do OPERAÇÃO SOMBRA no Roblox com todo mundo, enquanto o UE5 espera mais Muses e o servidor. Versão jogável simplificada; UE5 continua separado, réplica não substitui. Nada publicado sem aprovação do Mateus, R$ 0.
- Núcleo Luau (João): GameMode clássica primeiro a 3 / ranqueada 5 divisões Bronze a Diamante, rodadas troca de lado/overtime, 12 armas iniciais, dano por região com colete/capacete, penetração por calibre, times.
- Chat réplica Roblox (Mateus): aproximação em texto (quem está perto vê, inclusive inimigo, revela posição) + chat do time qualquer distância, via TextChatService (voz proximidade só 13+ verificado). Raio proposta 50 studs (~14 m), testar.

### Vocabulário de técnicas visuais — vídeo Douglas Tecilla (Mateus, 2027-01-02)
- Origem relatada pelo analista: vídeo TikTok https://vt.tiktok.com/YSJXcLyeqt/ — demonstração visual renderizada, ainda não jogável; valor é o vocabulário de 24 técnicas, não o jogo pronto. Não assistido/verificado aqui.
- Técnicas: operação booleana, chanfro (bevel), kit modular, projeção triplanar, deslocamento, ambientação (set dressing), traçado de caminhos (path tracing), redução de ruído (denoiser), poeira em suspensão, anisotropia, desgaste de borda, mira holográfica, recuo por mola, luz dinâmica, corpo rígido, simulação de fluidos, distorção de calor, paralaxe, ricochete, fratura de Voronoi, destruição procedural, exposição automática, flare anamórfico, grão de filme.
- Uso: referência de visual/realismo pro UE5 (barra Operator/Unrecord), aplicar onde couber no greybox sem mudar design sem decisão do Mateus. Ricochete e destruição procedural já são sistemas nossos, continuam como desenhados. Réplica Roblox é blocky; técnicas valem principalmente pro UE5.
- Mateus pediu passar a lista pro João e pro Marcos.

# Núcleo sem editor — o que dá pra escrever antes da máquina UE5

Preparado sem editor. Quando a máquina chegar: abrir o esqueleto em `ue5/`, importar/criar os assets greybox, compilar, plugar e testar sistema a sistema pelo checklist. Nada aqui é "pronto" — pronto é funcionando em build jogável e passando no teste do analista.

## Já pronto (escrito)
- Esqueleto UE5: `ue5/OperacaoSombra.uproject` (EOS, EnhancedInput, GameplayAbilities, ModelingTools), `ue5/Config/DefaultEngine.ini` (EOS só IDs não secretos), módulo C++ com dependências, `ue5/docs/REUSO_CONECTADO.md`.
- Plano greybox `docs/GREYBOX_UE5.md`: primeira sessão, controles PC+mobile, mecânicas R6, loadout, mapa 2, lâmpadas, catálogo, sistema 2.0, munição, falhas, desbloqueio, peso, colete, capacete, destruição, raspão, penetração/tijolo, checklist, acessórios/granadas/C4, dano na tela.
- Catálogo/sistema 2.0 conferidos no repo (commit 69e96ce): 75 armas + 3 especiais, depois 89 itens com granadas/C4.
- Protótipo web final (análise 261) como referência do core loop.

## Estrutura do código do núcleo (a escrever em C++/Blueprint no editor)
- `Source/OperacaoSombra/Core/`: GameMode (rodada 45+180, objetivo, fim), GameState, PlayerState (XP/rank/time), PlayerController (input PC+mobile).
- `Character/`: pawn cápsula, movimento (andar/correr/agachar/deitar/pular/deslizar/lean), câmera 1ª pessoa, fôlego, peso/velocidade.
- `Weapons/`: por categoria (pistolas, fuzis, SMGs, escopetas, precisão, suporte, brancas, especiais) + `Weapon_Systems/` (Attachments, Weapon_Stats, Animations, Sound_Effects, Inspection, Customization, Balancing, Weapon_Data). Hitscan com dispersão/recuo/recarga/munição de fábrica, falhas/superaquecimento, penetração por arma/material.
- `Combat/`: dano por região (§1.4), colete (§1.6), capacete (§1.7), raspão/ricochete (§1.8), penetração/tijolo (§1.9), dano na tela (§1.10), sangue, tiro de cobertura.
- `Inventory/`: peso/mochila 25 kg (§1.5), loadout até 3 armas, largar/pegar, granadas/C4 (carga proposta).
- `World/`: destruição por material/estado com sincronização por evento, lâmpadas quebráveis, elevador/escadas (mapa 2), armadilhas, escudo antimotim.
- `Online/`: EOS login anônimo/lobby primeiro; voz/anti-cheat/amigos/conquistas depois. Segredo nunca no código/repo/build.
- `UI/`: HUD, menu, telas, dano na tela, controles toque + tecla/mouse pra cada ação.

## Ordem de implementação
1. Projeto abre, pawn anda/olha (PC+mobile), greybox Alto da Antena em caixas, sites A/B.
2. Tiro hitscan, recarga, munição, alvos cabeça fatal, rodada/objetivo.
3. Movimento completo: correr/agachar/deitar/pular/deslizar/lean/fôlego.
4. Dano por região, colete, capacete, dano na tela.
5. Peso/mochila/loadout, largar/pegar.
6. Penetração por arma/material + regra do tijolo, raspão/ricochete.
7. Destruição de cenário + lâmpadas.
8. Falhas/superaquecimento, acessórios, granadas/Claymore/C4.
9. Operadores ataque/defesa, armadilhas, escudo, mapa 2/elevador.
10. EOS lobby; arte/FBX/luz/noite/chuva reais depois do greybox jogável.

## O que cada sistema precisa pra testar (quando a máquina chegar)
- Movimento/câmera: pawn no greybox, controles PC e mobile conferidos pelo analista.
- Tiro/dano: alvos com vida por região; valores §1.4 conferidos do arquivo atualizado antes de fechar números.
- Peso/colete/capacete: tabela de peso arma por arma (a montar do peso real, sem inventar) e seções 1.5–1.7 conferidas no repo.
- Destruição/penetração: materiais físicos nas paredes greybox com espessura real da favela; tabela §1.9 corrigida conferida no repo.
- Acessórios/granadas/C4: seção 2 e seção 10 conferidas no repo.
- Online: IDs EOS já configurados; segredo só local do Mateus.

## Ainda falta escrever / conferir
- Classes C++ do núcleo (acima é estrutura, não código compilado — sem editor não compila nem testa).
- Tabela de peso arma por arma.
- Conferir no repo, quando subirem: §1.4–1.10, seção 2, seção 10, destruição e checklist atualizados.
- Blockout UE5, FBX do Marcos, luz/arte: só na máquina com editor.

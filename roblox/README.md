# Réplica Roblox — OPERAÇÃO SOMBRA (núcleo)

Decisão do Mateus (2027-01-01): réplica jogável simplificada no Roblox
enquanto o UE5 espera mais Muses e o servidor. UE5 continua separado.
**Nada publicado sem aprovação do Mateus. R$ 0.**

Design: `replica-roblox-design.md` (pasta compartilhada).

## Estrutura (importar no Roblox Studio)
- `ReplicatedStorage/Config.lua` — 12 armas, dano por calibre/região,
  colete/capacete, penetração por calibre, partidas, 5 divisões.
- `ServerScriptService/Damage.lua` — dano por região, trauma, raspão, penetração.
- `ServerScriptService/Weapons.lua` — loadout (1 pistola + até 2 grandes
  + branca), mochila 25 kg, velocidade por peso.
- `ServerScriptService/Teams.lua` — times 5v5, troca de lado.
- `ServerScriptService/GameMode.server.lua` — clássica primeiro a 3
  (máx. 5, troca após a 2ª), ranqueada primeiro a 4 (máx. 9, overtime
  até 3, troca após a 3ª), RP/colocações/reset/escudo.
- `ServerScriptService/Chat.server.lua` — chat de aproximação
  (raio proposta 50 studs ≈14 m, inimigo perto também vê) e chat do
  time (qualquer distância), texto via TextChatService.
- `StarterPlayer/StarterPlayerScripts/DamageScreen.client.lua` — bordas
  vermelhas de dano.

## Pronto / falta
Pronto (código, **não testado no Studio** — sem Studio aqui): regras acima
em módulos Luau com TODOs marcados.
Falta: mapa Alto da Antena (Mansn), modelos/visuais (Marcos), progressão
(Kaio), ligar spawn/objetivo maleta/fim de rodada/XP-RP persistente,
tiro/hitscan e HUD, peso real arma por arma, dano do .50 na ficha,
RP de derrota (decisão pendente), teste no Studio e aprovação do Mateus
antes de publicar qualquer coisa.

Nomes de arma na réplica são sem marca (P-9, SMG-5, E-12 Semi,
F-50 Precisao), decisão final do Mateus pelo risco de remoção no
Roblox; o X no final saiu. No UE5 os nomes continuam como estão.

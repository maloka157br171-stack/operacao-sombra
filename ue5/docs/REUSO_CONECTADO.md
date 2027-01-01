# Reuso conectado — núcleo/greybox UE5

Ordem do Mateus (2027-01-01): conectar tudo que ajuda, não fazer na mão o que já existe. Só público gratuito com licença limpa, registrando nome, link, licença e onde usa.

## Conectado de verdade agora (arquivos no repo, prontos pra abrir no editor)
- **Plugins oficiais do motor** (licença do Unreal Engine): OnlineSubsystemEOS, EnhancedInput, GameplayAbilities, ModelingToolsEditorMode — ligados no `ue5/OperacaoSombra.uproject`. Navegação, física (Chaos) e IA (Behavior Tree/EQS) vêm do motor, sem biblioteca externa.
- **EOS oficial**: IDs não secretos configurados em `ue5/Config/DefaultEngine.ini` (Product/Sandbox/Deployment/Client). Segredo fora do repo, só configuração local do Mateus.
- **Módulo C++ do jogo**: `ue5/Source/OperacaoSombra/OperacaoSombra.Build.cs` já dependendo de EnhancedInput, GameplayAbilities, OnlineSubsystem, AIModule e NavigationSystem — base do pawn/arma/rodada sem reinventar input, habilidade, online, IA nem caminho.

## Referência oficial pra integração (não copiado, seguir o exemplo)
- **EpicGames/EOS-Getting-Started** — https://github.com/EpicGames/EOS-Getting-Started — MIT — exemplo oficial de EOS no UE (login, sessões, lobby, voz, anti-cheat). Usar como guia na máquina UE5, sem colar código sem revisar licença/versão.

## Candidato só se o oficial não bastar
- **EnhancedOnlineSessions** — https://github.com/MajorTomAW/EnhancedOnlineSessions — MIT — sessões EOS/Steam. Só entra se o plugin oficial travar, com licença reconferida na hora.

## Não conectado (verdade)
- Lista web (Yuka, Rapier, cannon-es, three-pathfinding, Recast, three-mesh-bvh, three-bvh-csg, Dive): zero no código, não vale no UE5.
- Nenhum plugin de terceiro está compilado/integrado ainda: isso só fecha com o projeto aberto numa máquina com editor UE5.

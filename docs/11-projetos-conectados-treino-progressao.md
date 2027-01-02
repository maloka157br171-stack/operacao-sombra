# Projetos conectados — treino e progressão

> Registro exigido pela regra da equipe: só projeto público gratuito com licença limpa, com nome, link, licença e onde usa. Licenças conferidas no arquivo LICENSE de cada repositório em 2027-01-01. Adoção final de cada um passa pelo João; nada aqui foi embutido no jogo ainda — "conectado" significa avaliado, registrado e pronto para o João plugar no greybox sem refazer na mão o que já existe.

## 1. Já vem no UE5 (não refazer na mão)

| Recurso | Link | Licença | Onde usa na minha parte |
|---|---|---|---|
| Gameplay Ability System (GAS) | Plugin nativo do UE5 | EULA do Unreal Engine | Habilidades dos operadores, atributos, efeitos e cooldowns; base dos treinos por função |
| Gameplay Tags | Nativo do UE5 | EULA do Unreal Engine | Eventos de treino concluído, desbloqueios e condições de progressão |
| SaveGame | Nativo do UE5 | EULA do Unreal Engine | XP, rank, desbloqueios e configurações salvos com versão |
| Enhanced Input | Plugin nativo do UE5 | EULA do Unreal Engine | Controles PC/Android e remapeamento |
| CommonUI | Plugin nativo do UE5 | EULA do Unreal Engine | Menu, HUD, telas de treino e progressão |
| Epic Online Services (EOS) | https://dev.epicgames.com/docs/epic-online-services | Termos do serviço EOS (gratuito) | Conquistas, rankings e estatísticas quando houver conta online; decisão do João (B-06) |

## 2. Projetos públicos gratuitos, licença verificada

| Projeto | Link | Licença | Onde usa na minha parte |
|---|---|---|---|
| SimpleQuest | https://github.com/TheGeebus/SimpleQuest | MIT (verificada no LICENSE) | Framework de progressão para UE5.6+: fluxo de tutoriais que se adapta, árvore de desbloqueios, conquistas e recompensas compostas (XP/moeda) em grafo visual. É exatamente a rampa + desbloqueios DE-01–18 sem programar o motor de fluxo na mão |
| GASDocumentation | https://github.com/tranek/GASDocumentation | MIT (verificada no LICENSE) | Guia + projeto de exemplo multiplayer do GAS: referência para montar habilidades/atributos dos operadores e os treinos por função |
| UnrealCoreFramework | https://github.com/nievesj/UnrealCoreFramework | MIT (verificada no LICENSE) | Plugin UE5.3+ com save/load, pilha de UI CommonUI, interação e configurações: acelera menu, HUD e persistência de XP/rank. Beta/experimental, avaliar antes de adotar |
| gamification-engine | https://github.com/ActiDoo/gamification-engine | MIT (verificada no LICENSE) | Serviço REST de conquistas multinível, metas e rankings: opção para progressão online fora do cliente, se o João quiser backend próprio em vez de EOS |

## 3. Já registrados antes (núcleo, arquivo 09)

Yuka, Dive e three-pathfinding (IA), three-mesh-bvh e three-bvh-csg (tiro/destruição), cannon-es e Rapier (física), three.js e Recast (base/navegação) — todos com licença verificada e registro completo em `09-projetos-github-nucleo.md`. Para o greybox UE5, o equivalente de navegação e IA já vem no engine (NavMesh/Recast, Behavior Tree, State Tree, EQS).

## 4. O que continua sendo desenho nosso (não existe pronto)

- A rampa de entrada em 6 degraus e os textos PT-BR dos tutoriais.
- A curva de XP, os valores de desbloqueio e o equilíbrio sem pay-to-win.
- Os 8 alvos de treino especificados e os critérios observáveis de cada degrau.
- As regras de etiqueta, moderação e comunicação com o jogador.

Projeto pronto resolve o motor; o desenho do que ensinar, em que ordem e com que valores é a parte que nenhum repositório entrega.

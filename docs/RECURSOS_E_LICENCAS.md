# Recursos e licenças — OPERAÇÃO SOMBRA

> Arquivo pronto para mesclar em `docs/RECURSOS_E_LICENCAS.md`, sem sobrescrever registros existentes sem revisão.

## Recursos já incorporados

| Recurso | Origem | Licença | Onde usa |
|---|---|---|---|
| three.js r128 | https://github.com/mrdoob/three.js | MIT | Motor 3D do protótipo web, embutido em prototipo-web/sombra_3d.html |
| concrete_wall_008 (diffuse+roughness 512) | Poly Haven | CC0 | Paredes PBR do protótipo web, embutido |
| asphalt_floor (diffuse+roughness 512) | Poly Haven | CC0 | Chão PBR do protótipo web, embutido |

## Candidatos avaliados

Regra da equipe: somente projetos públicos e gratuitos com licença limpa. Para cada projeto incorporado, registrar nome, link, licença e onde é usado. O João decide o que entra no núcleo.

> Estado atual dos candidatos: nenhum dos 5 projetos abaixo foi instalado ou incorporado ao jogo. Isso não se aplica aos recursos já incorporados registrados na seção anterior.

| Projeto | Link | Licença | Uso previsto | Estado |
|---|---|---|---|---|
| three-mesh-bvh | http://github.com:443/gkjohnson/three-mesh-bvh | MIT | Raycasting e consultas espaciais/colisão no three.js | Candidato prioritário se colisão/raycast for o gargalo |
| Rapier | https://github.com/dimforge/rapier | Apache-2.0 | Física 3D via JavaScript/WebAssembly | Candidato; escolher no máximo um motor de física |
| cannon-es | https://github.com/pmndrs/cannon-es | MIT | Física 3D leve em JavaScript | Candidato alternativo ao Rapier |
| Yuka | http://github.com:443/Mugen87/yuka | MIT | IA de jogo: percepção, steering e pathfinding | Só quando a IA entrar no escopo |
| Playwright | https://github.com/microsoft/playwright | Apache-2.0 | Testes automatizados/regressão do protótipo web | Ferramenta de teste; não substitui teste real em dois celulares |

## Ao incorporar um projeto

1. Confirmar a licença no repositório oficial na versão adotada.
2. Registrar versão/commit adotado e o caminho no jogo onde ele é usado.
3. Manter os avisos de copyright e o texto da licença exigidos.
4. Nunca commitar segredos, chaves de API ou credenciais.

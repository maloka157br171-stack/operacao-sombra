# OPERAÇÃO SOMBRA

FPS tático original, Android + PC, motor final Unreal Engine 5.

## Estrutura
- `prototipo-web/` — protótipo web autocontido, referência de jogabilidade aprovada em código pelo analista; falta teste com dois celulares reais.
- `plano-ue5/` — plano do jogo final UE5, mapa Alto da Antena e Epic Online Services.
- `docs/` — recursos/licenças, parceria de revisão e onde o segredo EOS mora localmente.
- `config/eos.local.env.example` — modelo sem valor; o segredo real fica fora do repositório, colado pelo dono na máquina dele.

## Regras
- Só recursos públicos gratuitos com licença limpa, registrados em `docs/RECURSOS_E_LICENCAS.md`.
- Nenhum segredo, chave ou token neste repositório. `.gitignore` bloqueia `eos.local.env`.
- Nada publicado/lançado sem o Mateus ver primeiro.

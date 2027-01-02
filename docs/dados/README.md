# Dados de progressão — OPERAÇÃO SOMBRA

`progressao.json` traz as tabelas de progressão prontas para importar quando a máquina UE5 chegar, na regra do Mateus (2027-01-01): **tudo funcional liberado desde o primeiro minuto; skins só por tempo, conquista e rank.** Fontes: `../05-progressao-e-dificuldade.md` (curva e fontes de XP) e `../12-progressao-skins-tempo-conquista-rank.md` (regra nova). Números gerados por script a partir da fórmula `XP(n) = múltiplo de 10 mais próximo de 100 × n^1,2`; total conferido: **77.820 XP** até o nível 30, ~75,8 h típicas.

## Como importar no UE5

1. **DataAsset/DataTable:** crie uma struct Blueprint/C++ espelhando os campos de `niveis` (nivel, xp_para_proximo, xp_acumulado, skin_tempo) e importe o JSON via *Import* no Content Browser, ou leia o arquivo em runtime com o plugin Json Blueprint Utilities / `FJsonSerializer` em C++ e monte o DataAsset na inicialização.
2. **Skins:** `skins_tempo`, `rank.divisoes[].skin` e `conquistas_familias` são IDs estáveis; o visual de cada skin (Marcos) referencia o ID, nunca o contrário. Save guarda IDs ganhos, não nomes.
3. **Fontes de XP:** `fontes_xp` vira tabela de constantes do sistema de XP; tetos por partida/dia são aplicados no servidor ou no GameMode, e o resumo pós-partida lê os mesmos valores.
4. **Arsenal:** `arsenal_liberado` não é tabela de desbloqueio — é a regra de que não existe cadeado funcional. A tela de arsenal lista tudo selecionável desde a primeira partida.

## Campos

- `meta` — versão dos dados, regra, fórmula, totais.
- `arsenal_liberado` — o que está aberto desde o início (tudo funcional).
- `regras_skins` — nada expira, nada se compra, progresso não regride, sem vantagem funcional/visibilidade, conquista com via solo.
- `niveis[30]` — XP para o próximo (null no 30), XP acumulado ao chegar, tempo típico acumulado, skin de tempo entregue ou null.
- `skins_tempo[12]` — níveis 2, 3, 5, 8, 10, 12, 15, 18, 21, 24, 27, 30.
- `fontes_xp` — valores e tetos do arquivo 05, incluindo abate isolado = 0.
- `anti_grind` — retorno decrescente de repetição; sem teto diário de XP total.
- `rank` — 5 divisões decididas pelo Mateus (Bronze a Diamante), cada uma com sua skin; skin permanente pela maior divisão alcançada.
- `conquistas_familias` — as 6 famílias do arquivo 12 (treinamento, domínio de função, cooperação, exploração, CQB, fair play); conquistas individuais entram como linhas novas com requisito exato e via solo.

## Hipóteses aguardando decisão

- **João:** regra de subida/descida de rank (B-03/B-06) — as 5 divisões Bronze a Diamante foram decididas pelo Mateus em 2027-01-01 e a ranqueada se adapta a elas; conta online ou só local para rank/conquistas; sistema de detecção/furtividade para a fonte `dominio_objetivo_sem_deteccao`; lista final de armas/acessórios da tela de arsenal.
- **Mateus:** confirmar cadência das 12 skins de tempo e skin de rank por divisão; confirmar que monetização não toca skins.
- **Marcos:** visual das skins por via, sem vantagem de visibilidade.

Mudou a fórmula ou a cadência? Regenerar o JSON por script a partir da fórmula nova e subir `meta.versao_dados` — nunca editar número à mão.

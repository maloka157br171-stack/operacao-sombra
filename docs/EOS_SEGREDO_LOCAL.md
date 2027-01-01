# EOS - onde o Client Secret mora

Decisao do Mateus registrada: manter o segredo atual, sem revogar e sem gerar novo.

Local exato (fora do repositorio, o Mateus cola o valor ele mesmo):
- Windows: `C:\Users\<seu-usuario>\operacao-sombra-segredos\eos.local.env`
- Linux: `~/operacao-sombra-segredos/eos.local.env`
- Ou variavel de ambiente local `EOS_CLIENT_SECRET`.

Modelo sem valor em `config/eos.local.env.example`. O `.gitignore` da raiz ja bloqueia `eos.local.env` e `*.local.env`.
O valor nao entra em chat, cofre compartilhado, codigo, README nem build distribuido ao jogador.

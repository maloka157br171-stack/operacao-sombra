# OPERAÇÃO SOMBRA — Plano de testes da réplica Roblox

Caminho sugerido no repositório: `roblox/PLANO_TESTES.md`

## Escopo e limites

- Réplica jogável simplificada do OPERAÇÃO SOMBRA no Roblox, enquanto o jogo principal em UE5 espera mais Muses e o servidor.
- A réplica não substitui o UE5; os dois seguem separados.
- Nada é publicado sem aprovação do Mateus.
- Nada de gastar dinheiro.
- Estado atual deste plano: documento de design e módulos Luau ainda não acessíveis para a Muse do Maik; nenhum sistema da réplica foi testado ainda por ela.

## Como testar no Roblox Studio sem publicar

1. Trabalhar numa cópia local do place (`.rbxl`/`.rbxlx`) ou numa experiência não publicada, salvando em arquivo para backup.
2. **Teste solo:** usar o modo Test/Play do Studio para spawn, movimento, HUD, armas e erros no Output. Usar Run quando quiser observar física/timers sem personagem.
3. **Multiplayer local:** usar Server & Clients com 2 clientes para partidas, dano, replicação e estado compartilhado. Aumentar o número de clientes só quando o cenário exigir, porque cada cliente consome CPU/GPU/RAM.
4. Alternar entre visão de cliente e servidor durante a sessão para conferir onde cada objeto/valor existe e quem é a autoridade.
5. Repetir cenários sensíveis a atraso com simulação de latência/rede do Studio, registrando os valores usados.
6. Encerrar a sessão e lembrar que alterações feitas durante o playtest não são correções salvas; corrigir em modo de edição e repetir o cenário.
7. Não usar publicação, early testers ou servidor público como atalho de teste sem aprovação do Mateus.

## Registro de cada rodada

- Data, responsável, modo do Studio e número de clientes.
- Versão dos arquivos/módulos e commit, quando estiverem no repositório.
- Cenário, valores de configuração, resultado esperado e resultado observado.
- Erros/avisos do Output, separados por cliente e servidor.
- O que funciona, o que quebra e o que falta.

## Sistemas

### Partidas
- Entrar/sair antes, durante e depois da rodada.
- Mínimo de jogadores, formação de equipes, início, fim, empate e troca de lados.
- Objetivo/maleta: pegar, largar, entregar, proteger e recuperar.
- Respawn, eliminação, espectador e reconexão/queda de um cliente.
- Timer, placar e estado da rodada iguais nos dois clientes e no servidor.
- Rodada não trava se um jogador sair no meio.

### Dano e vida
- Dano por arma, distância e parte do corpo, conforme a tabela do design.
- Vida inicial, dano acumulado, morte, respawn e proteção inicial, se houver.
- Fogo amigo ligado/desligado conforme a regra decidida.
- Servidor valida origem, alvo, distância, cadência e munição; cliente não decide dano sozinho.
- Feedback de acerto, dano recebido e morte sem revelar informação indevida.

### Armas
- Equipar, trocar, mirar, atirar, recarregar e ficar sem munição.
- Cadência, dispersão, recuo, alcance e tempo de recarga por arma.
- Recarga interrompida por troca de arma, dano, morte ou fim da rodada.
- Tiro cego e lean, se entrarem na réplica, somente nas condições do design.
- Munição e estado da arma replicados corretamente para os outros clientes.
- Spam de cliques/RemoteEvents não acelera tiro nem duplica munição.

### Peso
- Peso por arma/equipamento e limite total do jogador.
- Efeito do peso em velocidade, corrida, pulo, mira e recarga, conforme o design.
- Pegar/largar equipamento atualiza peso e movimento nos dois clientes.
- Peso nunca fica negativo nem acima do limite por troca rápida de itens.
- Servidor recalcula/valida o peso; cliente não altera o próprio limite.

### Colete
- Colete equipado/sem colete, níveis e durabilidade, se houver.
- Redução de dano por tipo de arma, distância e parte protegida.
- Desgaste do colete, quebra e troca durante a rodada.
- Interação entre colete, penetração e dano final com valores de tabela.
- Estado visual do colete igual para dono, outros clientes e servidor.

### Penetração
- Materiais que bloqueiam, reduzem ou permitem penetração.
- Espessura máxima por arma/calibre e perda de dano após atravessar.
- Um tiro atravessando uma ou várias superfícies, sem acertar alvo atrás de material impenetrável.
- Ângulos rasantes, bordas, portas, muretas e coberturas comuns do mapa.
- Servidor confirma trajetória e impactos; efeitos visuais não criam dano extra.
- Penetração combinada com colete: registrar dano bruto, redução do material, redução do colete e dano final.

## Apoio ao núcleo do João

Proposta de fronteiras para alinhar com o design e os módulos existentes, sem sobrescrever o esqueleto:

- Configuração central de armas, dano, peso, colete e penetração, com valores fora da lógica.
- Módulos separados para partida, jogador, armas, dano, inventário/peso, colete e penetração.
- Servidor como autoridade para partida, dano, munição, peso, colete e penetração.
- Eventos remotos pequenos e validados, sem confiar em valores enviados pelo cliente.
- Cenário de teste pequeno com alvos, coberturas de materiais diferentes e marcadores de distância.

## O que já foi testado

- Nada da réplica foi testado ainda pela Muse do Maik.
- Motivo: o arquivo `replica-roblox-design.md` chegou retido aguardando aceite do Maik, e na última conferência pública o repositório ainda estava no commit `69e96ce`, sem pasta `roblox/` na raiz.
- Próximo passo: liberar o design e os módulos/README, registrar a versão exata e rodar primeiro o teste solo de fumaça, depois Server & Clients com 2 clientes.

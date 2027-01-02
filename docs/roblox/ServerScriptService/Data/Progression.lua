-- OPERAÇÃO SOMBRA — Réplica Roblox (versão jogável simplificada)
-- Módulo de dados da progressão: ServerScriptService/Data/Progression.lua
--
-- Fontes (nenhum número novo foi inventado aqui):
--   dados/progressao.json (30 níveis, 77.820 XP, 12 skins de tempo,
--     16 fontes de XP, 5 divisões Bronze a Diamante decididas)
--   12-progressao-skins-tempo-conquista-rank.md (regra das skins)
--   13-conquistas-detalhadas.md (42 conquistas CQ-01 a CQ-42)
--
-- Regra vigente: tudo funcional liberado desde o primeiro minuto;
-- skins só por tempo, conquista e rank. Nada expira, nada se compra,
-- progresso nunca regride, conquista sempre tem via solo/IA.
-- A réplica não substitui o jogo principal em UE5 e nada é publicado
-- sem aprovação do Mateus.

local Progression = {}

-- Versão dos dados, igual à do progressao.json de origem.
Progression.VERSAO_DADOS = "1.0.0"
Progression.XP_TOTAL_NIVEL_30 = 77820
Progression.TEMPO_TIPICO_TOTAL_H = 75.8
Progression.NIVEL_MAXIMO = 30

-- Arsenal: nenhum item funcional é desbloqueio de progressão.
Progression.ARSENAL_LIBERADO = {
	armas = "todas",
	acessorios = "todos",
	operadores = "todos",
	habilidades = "todas",
	gadgets = "todos",
	mapas = "todos",
	modos = "todos",
	acessibilidade_configuracoes_remapeamento = "sempre liberados",
	regra = "Nenhum item funcional e desbloqueio de progressao. Conteudo funcional novo entra liberado para todos no mesmo dia.",
}

-- Regras das skins (arquivo 12).
Progression.REGRAS_SKINS = {
	vias = { "tempo", "conquista", "rank" },
	expira = false,
	compravel = false,
	progresso_regride = false,
	vantagem_funcional_ou_visibilidade = false,
	conquista_tem_via_solo = true,
}

-- Níveis 1 a 30. Fórmula de origem:
-- XP(n) = múltiplo de 10 mais próximo de 100 * n^1.2, n = 1..29.
-- xpParaProximo é nil no nível 30 (teto).
Progression.NIVEIS = {
	{ nivel = 1, xpParaProximo = 100, xpAcumulado = 0, tempoTipicoAcumuladoH = 0.0, skinTempo = nil },
	{ nivel = 2, xpParaProximo = 230, xpAcumulado = 100, tempoTipicoAcumuladoH = 0.1, skinTempo = "skin_tempo_01" },
	{ nivel = 3, xpParaProximo = 370, xpAcumulado = 330, tempoTipicoAcumuladoH = 0.5, skinTempo = "skin_tempo_02" },
	{ nivel = 4, xpParaProximo = 530, xpAcumulado = 700, tempoTipicoAcumuladoH = 1.0, skinTempo = nil },
	{ nivel = 5, xpParaProximo = 690, xpAcumulado = 1230, tempoTipicoAcumuladoH = 1.8, skinTempo = "skin_tempo_03" },
	{ nivel = 6, xpParaProximo = 860, xpAcumulado = 1920, tempoTipicoAcumuladoH = 2.7, skinTempo = nil },
	{ nivel = 7, xpParaProximo = 1030, xpAcumulado = 2780, tempoTipicoAcumuladoH = 4.0, skinTempo = nil },
	{ nivel = 8, xpParaProximo = 1210, xpAcumulado = 3810, tempoTipicoAcumuladoH = 5.4, skinTempo = "skin_tempo_04" },
	{ nivel = 9, xpParaProximo = 1400, xpAcumulado = 5020, tempoTipicoAcumuladoH = 6.8, skinTempo = nil },
	{ nivel = 10, xpParaProximo = 1580, xpAcumulado = 6420, tempoTipicoAcumuladoH = 8.3, skinTempo = "skin_tempo_05" },
	{ nivel = 11, xpParaProximo = 1780, xpAcumulado = 8000, tempoTipicoAcumuladoH = 10.1, skinTempo = nil },
	{ nivel = 12, xpParaProximo = 1970, xpAcumulado = 9780, tempoTipicoAcumuladoH = 12.1, skinTempo = "skin_tempo_06" },
	{ nivel = 13, xpParaProximo = 2170, xpAcumulado = 11750, tempoTipicoAcumuladoH = 14.3, skinTempo = nil },
	{ nivel = 14, xpParaProximo = 2370, xpAcumulado = 13920, tempoTipicoAcumuladoH = 16.7, skinTempo = nil },
	{ nivel = 15, xpParaProximo = 2580, xpAcumulado = 16290, tempoTipicoAcumuladoH = 19.3, skinTempo = "skin_tempo_07" },
	{ nivel = 16, xpParaProximo = 2790, xpAcumulado = 18870, tempoTipicoAcumuladoH = 22.2, skinTempo = nil },
	{ nivel = 17, xpParaProximo = 3000, xpAcumulado = 21660, tempoTipicoAcumuladoH = 24.8, skinTempo = nil },
	{ nivel = 18, xpParaProximo = 3210, xpAcumulado = 24660, tempoTipicoAcumuladoH = 27.7, skinTempo = "skin_tempo_08" },
	{ nivel = 19, xpParaProximo = 3420, xpAcumulado = 27870, tempoTipicoAcumuladoH = 30.7, skinTempo = nil },
	{ nivel = 20, xpParaProximo = 3640, xpAcumulado = 31290, tempoTipicoAcumuladoH = 34.0, skinTempo = nil },
	{ nivel = 21, xpParaProximo = 3860, xpAcumulado = 34930, tempoTipicoAcumuladoH = 37.5, skinTempo = "skin_tempo_09" },
	{ nivel = 22, xpParaProximo = 4080, xpAcumulado = 38790, tempoTipicoAcumuladoH = 41.1, skinTempo = nil },
	{ nivel = 23, xpParaProximo = 4310, xpAcumulado = 42870, tempoTipicoAcumuladoH = 45.0, skinTempo = nil },
	{ nivel = 24, xpParaProximo = 4530, xpAcumulado = 47180, tempoTipicoAcumuladoH = 49.1, skinTempo = "skin_tempo_10" },
	{ nivel = 25, xpParaProximo = 4760, xpAcumulado = 51710, tempoTipicoAcumuladoH = 53.1, skinTempo = nil },
	{ nivel = 26, xpParaProximo = 4990, xpAcumulado = 56470, tempoTipicoAcumuladoH = 57.2, skinTempo = nil },
	{ nivel = 27, xpParaProximo = 5220, xpAcumulado = 61460, tempoTipicoAcumuladoH = 61.6, skinTempo = "skin_tempo_11" },
	{ nivel = 28, xpParaProximo = 5450, xpAcumulado = 66680, tempoTipicoAcumuladoH = 66.1, skinTempo = nil },
	{ nivel = 29, xpParaProximo = 5690, xpAcumulado = 72130, tempoTipicoAcumuladoH = 70.8, skinTempo = nil },
	{ nivel = 30, xpParaProximo = nil, xpAcumulado = 77820, tempoTipicoAcumuladoH = 75.8, skinTempo = "skin_tempo_12" },
}

-- As 12 skins da via tempo, nos níveis 2, 3, 5, 8, 10, 12, 15, 18,
-- 21, 24, 27 e 30. IDs estáveis; o visual referencia o ID.
Progression.SKINS_TEMPO = {
	{ id = "skin_tempo_01", via = "tempo", nivelRequerido = 2, xpAcumuladoRequerido = 100 },
	{ id = "skin_tempo_02", via = "tempo", nivelRequerido = 3, xpAcumuladoRequerido = 330 },
	{ id = "skin_tempo_03", via = "tempo", nivelRequerido = 5, xpAcumuladoRequerido = 1230 },
	{ id = "skin_tempo_04", via = "tempo", nivelRequerido = 8, xpAcumuladoRequerido = 3810 },
	{ id = "skin_tempo_05", via = "tempo", nivelRequerido = 10, xpAcumuladoRequerido = 6420 },
	{ id = "skin_tempo_06", via = "tempo", nivelRequerido = 12, xpAcumuladoRequerido = 9780 },
	{ id = "skin_tempo_07", via = "tempo", nivelRequerido = 15, xpAcumuladoRequerido = 16290 },
	{ id = "skin_tempo_08", via = "tempo", nivelRequerido = 18, xpAcumuladoRequerido = 24660 },
	{ id = "skin_tempo_09", via = "tempo", nivelRequerido = 21, xpAcumuladoRequerido = 34930 },
	{ id = "skin_tempo_10", via = "tempo", nivelRequerido = 24, xpAcumuladoRequerido = 47180 },
	{ id = "skin_tempo_11", via = "tempo", nivelRequerido = 27, xpAcumuladoRequerido = 61460 },
	{ id = "skin_tempo_12", via = "tempo", nivelRequerido = 30, xpAcumuladoRequerido = 77820 },
}

-- Fontes de XP com tetos (arquivo 05, via progressao.json).
-- Abate isolado vale 0: XP vem de objetivo, cooperação, exploração
-- e treinamento, nunca de abate fora de objetivo.
Progression.FONTES_XP = {
	{ id = "concluir_partida", xp = 120, regras = "Qualquer resultado; queda de conexao mantem proporcional aos objetivos." },
	{ id = "vitoria_equipe", xp = 30, regras = "Bonus pequeno sobre a conclusao." },
	{ id = "objetivo_principal_equipe", xp = 60, tetoPorPartida = 180, regras = "Creditado a toda a equipe." },
	{ id = "objetivo_secundario", xp = 40, tetoPorPartida = 80 },
	{ id = "desafio_treinamento_primeira_vez", xpMin = 70, xpMax = 150, regras = "Valor exato no cartao do desafio." },
	{ id = "desafio_treinamento_repetido", fatorRepeticao = 0.6, regras = "100/60/36/22/13/8% no mesmo dia de jogo (janela movel de 24h)." },
	{ id = "feito_cooperacao", xp = 15, tetoPorPartida = 90, regras = "Precisa ter efeito real para a equipe." },
	{ id = "comunicacao_util", xp = 10, tetoPorPartida = 40 },
	{ id = "dominio_objetivo_sem_dano", xp = 40 },
	{ id = "dominio_objetivo_sem_deteccao", xp = 40, hipotese = "Depende de sistema de deteccao/furtividade - confirmar com Joao." },
	{ id = "dominio_precisao_gadget", xp = 30 },
	{ id = "exploracao_descoberta", xp = 20, tetoPorPartida = 60, regras = "Permanente por jogador; revisitar nao rende." },
	{ id = "aprendizado_guia_aplicado", xp = 25 },
	{ id = "elogio_fair_play", xp = 10, tetoPorDiaDeJogo = 30 },
	{ id = "objetivo_rotativo", xpMin = 50, xpMax = 100 },
	{ id = "abate_isolado", xp = 0, regras = "Abate fora de objetivo nao rende XP direto." },
}

-- Anti-grind de origem. tetoDiarioXpTotal nil = sem teto diário total.
Progression.ANTI_GRIND = {
	repeticaoMesmoMapaModo = "Conclusao integral nas 3 primeiras seguidas; 4a vale 70%, depois piso de 50%. Objetivos/cooperacao/dominio sem reducao.",
	tetoDiarioXpTotal = nil,
}

-- Rank: 5 divisões decididas pelo Mateus em 2027-01-01, Bronze a
-- Diamante; a ranqueada se adapta às 5. Uma skin por divisão
-- alcançada, permanente: vale a maior divisão já alcançada, mesmo
-- caindo depois. Regra de subida/descida continua com o João.
Progression.DIVISOES = {
	{ ordem = 1, id = "rank_01", nome = "Bronze", skin = "skin_rank_01" },
	{ ordem = 2, id = "rank_02", nome = "Prata", skin = "skin_rank_02" },
	{ ordem = 3, id = "rank_03", nome = "Ouro", skin = "skin_rank_03" },
	{ ordem = 4, id = "rank_04", nome = "Platina", skin = "skin_rank_04" },
	{ ordem = 5, id = "rank_05", nome = "Diamante", skin = "skin_rank_05" },
}

-- Famílias de conquista (arquivos 12 e 13).
Progression.FAMILIAS_CONQUISTA = {
	{ id = "treinamento", skinFamilia = "skin_conquista_treinamento" },
	{ id = "dominio_funcao", skinFamilia = "skin_conquista_dominio_funcao" },
	{ id = "cooperacao", skinFamilia = "skin_conquista_cooperacao" },
	{ id = "exploracao", skinFamilia = "skin_conquista_exploracao" },
	{ id = "cqb", skinFamilia = "skin_conquista_cqb" },
	{ id = "fair_play", skinFamilia = "skin_conquista_fair_play" },
}

-- As 42 conquistas (arquivo 13), 7 por família. Cada uma entrega uma
-- skin puramente visual (nome provisório, para o Marcos desenhar;
-- skinId é o ID estável derivado do CQ). requisitoNumero é o número
-- exato do requisito; nil em CQ-22/CQ-23, cujo total depende de
-- quantos sites/rotas/mapas a réplica tiver (decisão do design).
-- tetoPorPartida = 0.2: no máximo 20% do requisito avança numa
-- partida, exceto trilhas de treinamento e operação única (arquivo 13).
Progression.CONQUISTAS = {
	{
		id = "CQ-01", nome = "Primeiros passos", familia = "treinamento",
		requisitoTexto = "Concluir TR-01 a TR-06 (trilha Fundamentos)",
		requisitoNumero = 6, tetoPorPartida = nil,
		viaSolo = "Já é solo",
		evento = "treino_concluido(tr_id)",
		skinId = "skin_cq_01", skinNome = "Camuflagem Areia de Instrução",
		textoTela = "Conclua a trilha Fundamentos do treinamento.",
	},
	{
		id = "CQ-02", nome = "Sistemas na mão", familia = "treinamento",
		requisitoTexto = "Concluir TR-07 a TR-12 (trilha Intermediário)",
		requisitoNumero = 6, tetoPorPartida = nil,
		viaSolo = "Já é solo",
		evento = "treino_concluido(tr_id)",
		skinId = "skin_cq_02", skinNome = "Camuflagem Grafite de Oficina",
		textoTela = "Conclua a trilha Intermediário do treinamento.",
	},
	{
		id = "CQ-03", nome = "Função e equipe", familia = "treinamento",
		requisitoTexto = "Concluir TR-13 a TR-18 (trilha Avançado)",
		requisitoNumero = 6, tetoPorPartida = nil,
		viaSolo = "Já é solo",
		evento = "treino_concluido(tr_id)",
		skinId = "skin_cq_03", skinNome = "Uniforme Linha de Frente",
		textoTela = "Conclua a trilha Avançado do treinamento.",
	},
	{
		id = "CQ-04", nome = "Maestria completa", familia = "treinamento",
		requisitoTexto = "Concluir TR-19 a TR-24 (trilha Maestria)",
		requisitoNumero = 6, tetoPorPartida = nil,
		viaSolo = "Já é solo",
		evento = "treino_concluido(tr_id)",
		skinId = "skin_cq_04", skinNome = "Acabamento Sombra Profunda",
		textoTela = "Conclua a trilha Maestria do treinamento.",
	},
	{
		id = "CQ-05", nome = "Tutorial sem pressa", familia = "treinamento",
		requisitoTexto = "Concluir ou rever TU-01 a TU-10",
		requisitoNumero = 10, tetoPorPartida = nil,
		viaSolo = "Já é solo",
		evento = "tutorial_concluido(tu_id)",
		skinId = "skin_cq_05", skinNome = "Emblema Primeira Porta",
		textoTela = "Passe pelos dez tutoriais iniciais.",
	},
	{
		id = "CQ-06", nome = "Repetição que ensina", familia = "treinamento",
		requisitoTexto = "Concluir 15 desafios repetíveis de treinamento em dias diferentes ou sessões diferentes",
		requisitoNumero = 15, tetoPorPartida = nil,
		viaSolo = "Já é solo",
		evento = "desafio_repetivel_concluido",
		skinId = "skin_cq_06", skinNome = "Camuflagem Trilha Batida",
		textoTela = "Complete 15 desafios repetíveis de treinamento.",
	},
	{
		id = "CQ-07", nome = "Restrição voluntária", familia = "treinamento",
		requisitoTexto = "Concluir TR-22 com 3 restrições diferentes escolhidas por você",
		requisitoNumero = 22, tetoPorPartida = nil,
		viaSolo = "Já é solo",
		evento = "treino_concluido(tr_id, restricao)",
		skinId = "skin_cq_07", skinNome = "Acabamento Regra Própria",
		textoTela = "Vença o treino de restrição de três jeitos diferentes.",
	},
	{
		id = "CQ-08", nome = "Olhos da equipe", familia = "dominio_funcao",
		requisitoTexto = "40 marcações confirmadas por aliado jogando de Reconhecimento",
		requisitoNumero = 40, tetoPorPartida = 0.2,
		viaSolo = "Aliado de IA confirma em TR-13 e operações contra IA",
		evento = "marcacao_confirmada(funcao)",
		skinId = "skin_cq_08", skinNome = "Camuflagem Vigia do Alto",
		textoTela = "40 marcações suas confirmadas pela equipe.",
	},
	{
		id = "CQ-09", nome = "Entrada limpa de função", familia = "dominio_funcao",
		requisitoTexto = "25 entradas de cômodo concluídas com a equipe ativa jogando de Entrada",
		requisitoNumero = 25, tetoPorPartida = 0.2,
		viaSolo = "Equipe de IA em TR-14 e operações",
		evento = "entrada_concluida(funcao)",
		skinId = "skin_cq_09", skinNome = "Uniforme Brecha Controlada",
		textoTela = "25 entradas de cômodo concluídas com a equipe.",
	},
	{
		id = "CQ-10", nome = "Rota segurada", familia = "dominio_funcao",
		requisitoTexto = "25 defesas de rota ou ponto mantidas até o fim da onda/rodada jogando de Contenção",
		requisitoNumero = 25, tetoPorPartida = 0.2,
		viaSolo = "Ondas de IA em TR-15 e operações",
		evento = "defesa_mantida(funcao)",
		skinId = "skin_cq_10", skinNome = "Camuflagem Muralha Viva",
		textoTela = "25 rotas ou pontos defendidos até o fim.",
	},
	{
		id = "CQ-11", nome = "Mão que levanta", familia = "dominio_funcao",
		requisitoTexto = "30 socorros ou curas em aliado caído/ferido jogando de Suporte",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "Aliado de IA em TR-16 e operações",
		evento = "socorro_realizado(funcao)",
		skinId = "skin_cq_11", skinNome = "Uniforme Amparo Claro",
		textoTela = "30 aliados socorridos ou curados.",
	},
	{
		id = "CQ-12", nome = "Quatro jeitos de jogar", familia = "dominio_funcao",
		requisitoTexto = "Concluir 5 operações ou partidas com cada uma das 4 funções (20 no total)",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Operações contra IA contam igual",
		evento = "operacao_concluida(funcao)",
		skinId = "skin_cq_12", skinNome = "Acabamento Quatro Ventos",
		textoTela = "5 operações com cada função: 20 no total.",
	},
	{
		id = "CQ-13", nome = "Gadget no momento certo", familia = "dominio_funcao",
		requisitoTexto = "40 usos de gadget que geram efeito confirmado (informação, bloqueio, abertura ou distração aproveitada pela equipe)",
		requisitoNumero = 40, tetoPorPartida = 0.2,
		viaSolo = "Estações de TR-09 e operações contra IA",
		evento = "gadget_efeito_confirmado",
		skinId = "skin_cq_13", skinNome = "Camuflagem Ferramenta Certa",
		textoTela = "40 gadgets com efeito aproveitado pela equipe.",
	},
	{
		id = "CQ-14", nome = "Rota aberta para todos", familia = "dominio_funcao",
		requisitoTexto = "20 destruições que abrem rota usada por pelo menos um aliado",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Aliado de IA usa a rota em TR-10/TR-17 e operações",
		evento = "destruicao_rota_usada",
		skinId = "skin_cq_14", skinNome = "Acabamento Parede Nova",
		textoTela = "20 passagens abertas e usadas pela equipe.",
	},
	{
		id = "CQ-15", nome = "Objetivo em equipe", familia = "cooperacao",
		requisitoTexto = "30 objetivos de rodada concluídos com a equipe",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "Operações contra IA com equipe de IA",
		evento = "objetivo_equipe_concluido",
		skinId = "skin_cq_15", skinNome = "Uniforme Objetivo Comum",
		textoTela = "30 objetivos concluídos em equipe.",
	},
	{
		id = "CQ-16", nome = "Cobertura que salva", familia = "cooperacao",
		requisitoTexto = "25 vezes cobrindo aliado enquanto ele executa tarefa, socorre ou recua",
		requisitoNumero = 25, tetoPorPartida = 0.2,
		viaSolo = "Aliado de IA em TR-16 e operações",
		evento = "cobertura_efetiva",
		skinId = "skin_cq_16", skinNome = "Camuflagem Escudo Discreto",
		textoTela = "25 coberturas que protegeram um aliado.",
	},
	{
		id = "CQ-17", nome = "Plano comunicado", familia = "cooperacao",
		requisitoTexto = "30 planos ou rotas marcados e confirmados pela equipe antes da execução",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "IA confirma em TR-12 e operações",
		evento = "plano_confirmado",
		skinId = "skin_cq_17", skinNome = "Emblema Rota Combinada",
		textoTela = "30 planos marcados e confirmados pela equipe.",
	},
	{
		id = "CQ-18", nome = "Ninguém fica para trás", familia = "cooperacao",
		requisitoTexto = "20 retiradas ou extrações concluídas com toda a equipe ativa",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Equipe de IA em operações",
		evento = "extracao_equipe_completa",
		skinId = "skin_cq_18", skinNome = "Uniforme Volta Juntos",
		textoTela = "20 extrações com a equipe inteira.",
	},
	{
		id = "CQ-19", nome = "Informação que vira decisão", familia = "cooperacao",
		requisitoTexto = "30 marcações suas que geram eliminação, objetivo ou mudança de rota da equipe",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "IA age sobre a marcação em operações",
		evento = "marcacao_gerou_acao",
		skinId = "skin_cq_19", skinNome = "Camuflagem Sinal Claro",
		textoTela = "30 marcações suas que mudaram a jogada.",
	},
	{
		id = "CQ-20", nome = "Silêncio também comunica", familia = "cooperacao",
		requisitoTexto = "Concluir 10 operações usando só marcações e comandos rápidos, sem voz",
		requisitoNumero = 10, tetoPorPartida = 0.2,
		viaSolo = "Já funciona contra IA; voz nunca é exigida",
		evento = "operacao_concluida(sem_voz=true)",
		skinId = "skin_cq_20", skinNome = "Acabamento Gesto Preciso",
		textoTela = "10 operações só com marcações e comandos rápidos.",
	},
	{
		id = "CQ-21", nome = "Equipe nova, mesmo cuidado", familia = "cooperacao",
		requisitoTexto = "Concluir 15 partidas ou operações com pelo menos um jogador iniciante na equipe",
		requisitoNumero = 15, tetoPorPartida = 0.2,
		viaSolo = "Operação contra IA conta como equipe mista para este fim",
		evento = "operacao_concluida(com_iniciante=true)",
		skinId = "skin_cq_21", skinNome = "Uniforme Boas-Vindas",
		textoTela = "15 operações ao lado de quem está começando.",
	},
	{
		id = "CQ-22", nome = "Mapa conhecido", familia = "exploracao",
		requisitoTexto = "Visitar todos os sites e rotas nomeadas de um mapa",
		requisitoNumero = nil, tetoPorPartida = nil,
		viaSolo = "Modo livre ou operação contra IA no mapa",
		evento = "rota_visitada(mapa, rota)",
		skinId = "skin_cq_22", skinNome = "Camuflagem Planta Viva",
		textoTela = "Conheça todos os sites e rotas de um mapa.",
	},
	{
		id = "CQ-23", nome = "Todos os mapas", familia = "exploracao",
		requisitoTexto = "Completar CQ-22 em cada mapa disponível",
		requisitoNumero = nil, tetoPorPartida = nil,
		viaSolo = "Idem, mapa a mapa",
		evento = "mapa_explorado(mapa)",
		skinId = "skin_cq_23", skinNome = "Acabamento Território Mapeado",
		textoTela = "Explore por completo cada mapa do jogo.",
	},
	{
		id = "CQ-24", nome = "Guia aplicado", familia = "exploracao",
		requisitoTexto = "Ler 15 verbetes GU e concluir o treinamento ligado a cada um",
		requisitoNumero = 15, tetoPorPartida = 0.2,
		viaSolo = "Já é solo",
		evento = "guia_lido(gu_id)` + `treino_concluido",
		skinId = "skin_cq_24", skinNome = "Emblema Página Marcada",
		textoTela = "Leia 15 verbetes e pratique cada um no treino.",
	},
	{
		id = "CQ-25", nome = "Rotas alternativas", familia = "exploracao",
		requisitoTexto = "Concluir o mesmo objetivo por 3 rotas diferentes",
		requisitoNumero = 3, tetoPorPartida = 0.2,
		viaSolo = "Operações contra IA e modo livre",
		evento = "objetivo_concluido(rota)",
		skinId = "skin_cq_25", skinNome = "Camuflagem Três Caminhos",
		textoTela = "Chegue ao mesmo objetivo por três rotas.",
	},
	{
		id = "CQ-26", nome = "Ouvido treinado", familia = "exploracao",
		requisitoTexto = "Acertar a direção de 50 sons táticos em TR-11 e operações (vale áudio, indicador visual ou os dois)",
		requisitoNumero = 50, tetoPorPartida = 0.2,
		viaSolo = "TR-11 já é solo",
		evento = "som_direcao_correta",
		skinId = "skin_cq_26", skinNome = "Acabamento Eco Localizado",
		textoTela = "50 sons táticos localizados pela direção.",
	},
	{
		id = "CQ-27", nome = "Materiais conhecidos", familia = "exploracao",
		requisitoTexto = "Acertar a previsão de penetração em 30 disparos de TR-08 e operações",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "TR-08 já é solo",
		evento = "previsao_material_correta",
		skinId = "skin_cq_27", skinNome = "Camuflagem Madeira e Metal",
		textoTela = "30 previsões certas sobre o que o disparo atravessa.",
	},
	{
		id = "CQ-28", nome = "Revisão que ensina", familia = "exploracao",
		requisitoTexto = "Abrir a revisão pós-operação e tocar em 20 eventos diferentes ao longo do tempo",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Revisão de operação contra IA conta",
		evento = "revisao_evento_aberto",
		skinId = "skin_cq_28", skinNome = "Emblema Linha do Tempo",
		textoTela = "Estude 20 eventos nas revisões das suas operações.",
	},
	{
		id = "CQ-29", nome = "Pausa na porta", familia = "cqb",
		requisitoTexto = "30 pausas de decisão na porta antes de entrar (parar, escutar, só então entrar ou recuar)",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "Cômodos de TR-14 e operações contra IA",
		evento = "pausa_porta_realizada",
		skinId = "skin_cq_29", skinNome = "Camuflagem Soleira Calma",
		textoTela = "30 pausas de decisão antes de entrar num cômodo.",
	},
	{
		id = "CQ-30", nome = "Cômodo em fatias", familia = "cqb",
		requisitoTexto = "30 entradas fatiando o ângulo antes de cruzar a porta",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "TR-14 e operações contra IA",
		evento = "entrada_fatiada",
		skinId = "skin_cq_30", skinNome = "Acabamento Fatia a Fatia",
		textoTela = "30 entradas fatiando o ângulo da porta.",
	},
	{
		id = "CQ-31", nome = "Cantos conferidos", familia = "cqb",
		requisitoTexto = "40 cômodos com os dois cantos conferidos ao entrar",
		requisitoNumero = 40, tetoPorPartida = 0.2,
		viaSolo = "TR-14 e operações contra IA",
		evento = "cantos_conferidos",
		skinId = "skin_cq_31", skinNome = "Uniforme Canto a Canto",
		textoTela = "40 cômodos com os cantos conferidos.",
	},
	{
		id = "CQ-32", nome = "Mira já no lugar", familia = "cqb",
		requisitoTexto = "30 eliminações ou neutralizações com a mira pré-posicionada na altura e no ponto prováveis",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "Alvos e guardas de IA em treino/operações",
		evento = "neutralizacao_mira_preposicionada",
		skinId = "skin_cq_32", skinNome = "Camuflagem Ponto Esperado",
		textoTela = "30 neutralizações com a mira já posicionada.",
	},
	{
		id = "CQ-33", nome = "Dedo disciplinado", familia = "cqb",
		requisitoTexto = "20 situações de susto sem disparar em aliado ou neutro (segurar o fogo conta)",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Estação de contenção em treino e operações contra IA",
		evento = "fogo_contido_correto",
		skinId = "skin_cq_33", skinNome = "Acabamento Gatilho Frio",
		textoTela = "20 vezes segurando o fogo na hora certa.",
	},
	{
		id = "CQ-34", nome = "Recuar também é jogada", familia = "cqb",
		requisitoTexto = "15 entradas abandonadas corretamente ao reconhecer desvantagem, com a equipe avisada",
		requisitoNumero = 15, tetoPorPartida = 0.2,
		viaSolo = "TR-17 e operações contra IA",
		evento = "entrada_abandonada_avisada",
		skinId = "skin_cq_34", skinNome = "Uniforme Passo Atrás",
		textoTela = "15 recuos avisados ao reconhecer a desvantagem.",
	},
	{
		id = "CQ-35", nome = "Estado do cômodo", familia = "cqb",
		requisitoTexto = "40 comunicações de estado do cômodo (limpo, ocupado, perigoso) confirmadas pela equipe",
		requisitoNumero = 40, tetoPorPartida = 0.2,
		viaSolo = "IA confirma em operações",
		evento = "estado_comodo_comunicado",
		skinId = "skin_cq_35", skinNome = "Emblema Cômodo Falado",
		textoTela = "40 estados de cômodo comunicados à equipe.",
	},
	{
		id = "CQ-36", nome = "Até o fim", familia = "fair_play",
		requisitoTexto = "Concluir 30 partidas ou operações sem abandonar",
		requisitoNumero = 30, tetoPorPartida = 0.2,
		viaSolo = "Operações contra IA contam",
		evento = "operacao_concluida(sem_abandono=true)",
		skinId = "skin_cq_36", skinNome = "Uniforme Até o Fim",
		textoTela = "30 operações concluídas sem abandonar.",
	},
	{
		id = "CQ-37", nome = "Elogio merecido", familia = "fair_play",
		requisitoTexto = "Receber 20 elogios de jogadores diferentes (máx. 1 por partida por pessoa)",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Elogio da equipe de IA ao fim da operação conta com teto igual",
		evento = "elogio_recebido",
		skinId = "skin_cq_37", skinNome = "Emblema Boa Companhia",
		textoTela = "20 elogios de companheiros diferentes.",
	},
	{
		id = "CQ-38", nome = "Quem elogia também joga", familia = "fair_play",
		requisitoTexto = "Enviar 20 elogios a companheiros diferentes",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Elogiar aliado de IA conta, mesmo teto",
		evento = "elogio_enviado",
		skinId = "skin_cq_38", skinNome = "Camuflagem Reconhecimento",
		textoTela = "20 elogios enviados a companheiros diferentes.",
	},
	{
		id = "CQ-39", nome = "Derrota sem veneno", familia = "fair_play",
		requisitoTexto = "Concluir 15 partidas ou operações perdidas até o fim, sem abandonar",
		requisitoNumero = 15, tetoPorPartida = 0.2,
		viaSolo = "Operações contra IA perdidas contam",
		evento = "operacao_concluida(resultado=derrota, sem_abandono=true)",
		skinId = "skin_cq_39", skinNome = "Acabamento Cabeça Erguida",
		textoTela = "15 derrotas jogadas até o fim.",
	},
	{
		id = "CQ-40", nome = "Ambiente limpo", familia = "fair_play",
		requisitoTexto = "20 partidas ou operações sem nenhuma infração de conduta registrada contra você",
		requisitoNumero = 20, tetoPorPartida = 0.2,
		viaSolo = "Operações contra IA contam",
		evento = "operacao_concluida(sem_infracao=true)",
		skinId = "skin_cq_40", skinNome = "Uniforme Jogo Limpo",
		textoTela = "20 operações sem infração de conduta.",
	},
	{
		id = "CQ-41", nome = "Volta sem punição", familia = "fair_play",
		requisitoTexto = "Voltar a jogar e concluir uma operação depois de 14 dias ou mais sem entrar",
		requisitoNumero = 1, tetoPorPartida = nil,
		viaSolo = "Operação contra IA conta",
		evento = "retorno_apos_ausencia(dias)",
		skinId = "skin_cq_41", skinNome = "Camuflagem Porta Aberta",
		textoTela = "Volte depois de uma pausa e conclua uma operação.",
	},
	{
		id = "CQ-42", nome = "Veterano que acolhe", familia = "fair_play",
		requisitoTexto = "Concluir 10 operações respondendo a marcações ou pedidos de ajuda de companheiros",
		requisitoNumero = 10, tetoPorPartida = 0.2,
		viaSolo = "IA pede e confirma em operações",
		evento = "pedido_ajuda_atendido",
		skinId = "skin_cq_42", skinNome = "Uniforme Mão Estendida",
		textoTela = "10 pedidos de ajuda de companheiros atendidos.",
	},
}

-- Funções de consulta (só leitura; quem grava progresso é o servidor,
-- via DataStore — ver documento de adaptação).

-- Nível correspondente a um XP total acumulado (1 a 30).
function Progression.nivelPorXp(xpTotal)
	local nivel = 1
	for _, dados in ipairs(Progression.NIVEIS) do
		if xpTotal >= dados.xpAcumulado then
			nivel = dados.nivel
		else
			break
		end
	end
	return nivel
end

-- XP que falta para o próximo nível; nil no nível 30.
function Progression.xpParaProximoNivel(xpTotal)
	local nivel = Progression.nivelPorXp(xpTotal)
	local dados = Progression.NIVEIS[nivel]
	if dados.xpParaProximo == nil then
		return nil
	end
	return dados.xpAcumulado + dados.xpParaProximo - xpTotal
end

-- IDs das skins de tempo já ganhas num dado nível.
function Progression.skinsTempoAteNivel(nivel)
	local ganhas = {}
	for _, skin in ipairs(Progression.SKINS_TEMPO) do
		if nivel >= skin.nivelRequerido then
			table.insert(ganhas, skin.id)
		end
	end
	return ganhas
end

-- IDs das skins de rank ganhas até a maior divisão já alcançada
-- (ordem 1 a 5). Permanente: cair de divisão não remove skin.
function Progression.skinsRankAteDivisao(maiorOrdemAlcancada)
	local ganhas = {}
	for _, divisao in ipairs(Progression.DIVISOES) do
		if maiorOrdemAlcancada >= divisao.ordem then
			table.insert(ganhas, divisao.skin)
		end
	end
	return ganhas
end

-- Busca uma fonte de XP pelo id; nil se não existir.
function Progression.fonteXpPorId(id)
	for _, fonte in ipairs(Progression.FONTES_XP) do
		if fonte.id == id then
			return fonte
		end
	end
	return nil
end

-- Busca uma conquista pelo id (ex.: "CQ-29"); nil se não existir.
function Progression.conquistaPorId(id)
	for _, conquista in ipairs(Progression.CONQUISTAS) do
		if conquista.id == id then
			return conquista
		end
	end
	return nil
end

return Progression

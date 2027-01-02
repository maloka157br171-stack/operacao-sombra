-- OPERACAO SOMBRA (replica Roblox) - configuracao do nucleo
-- Dados do design: replica-roblox-design.md (Sistema de Armamento 2.0)
local Config = {}

Config.HPBase = 100
Config.MochilaKg = 25
-- velocidade por peso: {limiteKg, multiplicador}
Config.VelocidadePorPeso = { {12, 1.0}, {18, 0.90}, {25, 0.80} }

-- Dano base por calibre (energia real, design secao dano por regiao)
Config.DanoCalibre = {
	["9mm"] = 26, [".45 ACP"] = 26, ["5.56x45"] = 38, ["7.62x51"] = 60,
	[".338 Lapua"] = 90, ["12 slug"] = 70, ["12 buck"] = 12, -- buck: por projetil
	[".50 BMG"] = 90, -- TODO conferir na ficha da F-50 Precisao (design nao traz o numero)
}

-- Multiplicador por regiao; cabeca/pescoco fatais (nil = fatal)
Config.Regiao = {
	Cabeca = "fatal", Pescoco = "fatal", Peito = 1.5, Abdomen = 1.0,
	Bracos = 0.5, Pernas = 0.5, Maos = 0.3, Pes = 0.3,
}
Config.RaspaoHP = 5 -- proposta: ate 15 cm sem acerto direto

-- 12 armas iniciais (outras 69 depois, por levas)
-- pesoKg: TODO peso real arma por arma; valores de categoria sao proposta
Config.Armas = {
	{ nome = "P-9", classe = "Pistola", calibre = "9mm", pesoKg = 0.9 },
	{ nome = "P-45 Pesada", classe = "Pistola", calibre = ".45 ACP", pesoKg = 1.1 },
	{ nome = "F-556", classe = "Rifle", calibre = "5.56x45", pesoKg = 3.4 },
	{ nome = "F-762 Pesado", classe = "Rifle", calibre = "7.62x51", pesoKg = 4.4 },
	{ nome = "SMG-5", classe = "SMG", calibre = "9mm", pesoKg = 2.9 },
	{ nome = "SMG-9", classe = "SMG", calibre = "9mm", pesoKg = 2.7 },
	{ nome = "E-12 Pump", classe = "Shotgun", calibre = "12 buck", pesoKg = 3.2 },
	{ nome = "E-12 Semi", classe = "Shotgun", calibre = "12 buck", pesoKg = 3.8 },
	{ nome = "DMR-308", classe = "DMR", calibre = "7.62x51", pesoKg = 4.6 },
	{ nome = "F-50 Precisao", classe = "Precisao", calibre = ".50 BMG", pesoKg = 13.5 },
	{ nome = "LMG-100", classe = "Suporte", calibre = "5.56x45", pesoKg = 7.5 },
	{ nome = "Faca de Combate", classe = "Branca", calibre = "branca", pesoKg = 0.3 },
}
-- Loadout: 1 pistola + ate 2 grandes (max 3) + branca sempre
Config.LoadoutMaxArmas = 3

-- Coletes (NIJ): so torso; parado passa 30% trauma; quebrado protege 20%
Config.Coletes = {
	Leve = { nivel = "IIIA", pesoKg = 2.5, durabilidade = 200 },
	Pesado = { nivel = "III", pesoKg = 9.0, durabilidade = 350 },
	Maximo = { nivel = "IV", pesoKg = 10.0, durabilidade = 500 },
}
Config.ColeteTrauma = 0.30
Config.ColeteQuebrado = 0.20
-- Capacete IIIA: casca (topo/atras/lados) para pistola (30 trauma);
-- rosto/mandibula/pescoco/orelha desprotegidos = dano cheio fatal;
-- fuzil na casca penetra, fatal
Config.Capacete = { nivel = "IIIA", pesoKg = 1.3, durabilidade = 150, traumaPistola = 30 }

-- Penetracao v1 por calibre: dano apos atravessar =
-- base x retencao do calibre ^ custo em camadas do material
-- (correcao do analista 2027-01-02; NAO e divisao).
-- Ex.: 7.62x51 base 60 por tijolo simples (custo 2) = 60 x 0,85^2 = 43,35.
Config.CustoCamada = {
	drywall = 1, madeira = 1, tijoloSimples = 2, tijoloDuplo = 4,
	blocoOco = 2, concretoFino = 3, acoFino = 2,
}
-- maxCamadas por calibre (design: pistola/5.56 nao atravessam tijolo num tiro;
-- 7.62x51 simples e duplo; .338/.50 quase tudo).
-- retencao por calibre (analista 2027-01-02): 9mm/.45 0,75; 5.56 0,60;
-- 7.62x39 0,80; 7.62x51 0,85; .50 0,90; 12 lesma 0,75.
-- .338 0,85 e 12 buck 0,60 conferidos com a tabela do UE5 (analista 2027-01-02).
Config.Penetracao = {
	["9mm"] = { maxCamadas = 1, retencao = 0.75 },
	[".45 ACP"] = { maxCamadas = 1, retencao = 0.75 },
	["5.56x45"] = { maxCamadas = 1, retencao = 0.60 },
	["7.62x39"] = { maxCamadas = 2, retencao = 0.80 }, -- simples sim, duplo nao; dano base TODO
	["7.62x51"] = { maxCamadas = 4, retencao = 0.85 },
	[".338 Lapua"] = { maxCamadas = 6, retencao = 0.85 },
	[".50 BMG"] = { maxCamadas = 8, retencao = 0.90 },
	["12 slug"] = { maxCamadas = 1, retencao = 0.75 },
	["12 buck"] = { maxCamadas = 1, retencao = 0.60 },
}

-- Partidas
Config.Classica = { vitorias = 3, maxRodadas = 5, trocaApos = 2, preparo = 30, acao = 180,
	xp = { vitoria = 100, derrota = 40, rodada = 15, abate = 5, objetivo = 25 } }
Config.Ranqueada = { vitorias = 4, maxRodadas = 9, overtime = 3, trocaApos = 3,
	preparo = 45, acao = 180, colocacoes = 5, rpVitoria = 30, rpAbandonoExtra = -15,
	rpDerrota = nil, -- TODO decisao pendente
	resetSuaveRP = 300, temporadaMeses = 3 } -- proposta
Config.Divisoes = { "Bronze", "Prata", "Ouro", "Platina", "Diamante" } -- 5, decisao Mateus
Config.RPPorDivisao = 100

-- Granadas/C4: max 2 de mao + 1 pesado
Config.Granadas = { mao = { "M67", "M18", "M84" }, pesado = { "Claymore", "C4" },
	maxMao = 2, maxPesado = 1 }

-- Chat (decisao Mateus): aproximacao revela posicao (risco Intruder),
-- chat do time a qualquer distancia. Texto via TextChatService
-- (voz por proximidade no Roblox e so 13+ verificado).
Config.Chat = {
	raioAproximacaoStuds = 50, -- proposta: ~14 m; ajustar em teste
	canalAproximacao = "Aproximacao",
	canalTime = "Time",
}

return Config

-- GameMode: classica primeiro a 3 / ranqueada primeiro a 4 (5 divisoes)
-- TODO ligar: spawn nos sites A/B, objetivo maleta/extracao, fim de rodada
-- por eliminacao/objetivo/tempo, placar na tela, XP/RP persistentes (DataStore)
local Config = require(game.ReplicatedStorage:WaitForChild("Config"))
local Teams = require(script.Parent:WaitForChild("Teams"))

local modo = "Classica" -- TODO escolha no lobby
local regras = Config[modo]
local placar = { Ataque = 0, Defesa = 0 }
local rodada = 0

local function partidaAcabou()
	local limite = regras.maxRodadas
	if modo == "Ranqueada" and placar.Ataque == 3 and placar.Defesa == 3 then
		limite = regras.maxRodadas + regras.overtime -- overtime ate 3
	end
	if placar.Ataque >= regras.vitorias and rodada >= regras.vitorias then
		-- na ranqueada 3-3 vai pro overtime: so fecha com 5 no overtime
		if modo == "Ranqueada" and placar.Defesa >= 3 and placar.Ataque < 5 then return false end
		return true
	end
	if placar.Defesa >= regras.vitorias and rodada >= regras.vitorias then
		if modo == "Ranqueada" and placar.Ataque >= 3 and placar.Defesa < 5 then return false end
		return true
	end
	return rodada >= limite
end

local function rodadaTerminou(vencedor)
	rodada += 1
	placar[vencedor] += 1
	print(string.format("Rodada %d: %s | Ataque %d x %d Defesa",
		rodada, vencedor, placar.Ataque, placar.Defesa))
	if rodada == regras.trocaApos then
		Teams.trocarLados()
		placar.Ataque, placar.Defesa = placar.Defesa, placar.Ataque
		print("Troca de lado")
	end
	return partidaAcabou()
end

-- RP ranqueada: vitoria +30, abandono derrota + -15 extra,
-- escudo de rebaixamento (cai de divisao fica com 0 RP na atual),
-- 5 colocacoes, reset suave. RP de derrota: decisao pendente (Config).
local function aplicarRP(rpAtual, resultado)
	if resultado == "vitoria" then return rpAtual + Config.Ranqueada.rpVitoria end
	if resultado == "abandono" then
		return math.max(0, rpAtual + (Config.Ranqueada.rpDerrota or 0)
			+ Config.Ranqueada.rpAbandonoExtra)
	end
	return rpAtual -- derrota: aguardando valor
end

-- TODO loop real: preparo -> acao -> fim de rodada -> proxima
print("GameMode pronto:", modo, "| divisoes:", table.concat(Config.Divisoes, ", "))

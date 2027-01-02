-- Dano por regiao com colete e capacete (servidor, autoritativo)
local Config = require(game.ReplicatedStorage:WaitForChild("Config"))
local Damage = {}

local function ehPistola(calibre)
	return calibre == "9mm" or calibre == ".45 ACP"
end

-- Retorna dano final (numero) ou "fatal"
function Damage.calcular(calibre, regiao, alvo)
	-- alvo: { colete = "Leve"|"Pesado"|"Maximo"|nil, coleteQuebrado = bool,
	--         capacete = bool, zonaCapacete = "casca"|"rosto" }
	local base = Config.DanoCalibre[calibre]
	if not base then return 0 end
	local mult = Config.Regiao[regiao]
	if mult == "fatal" then
		if regiao == "Cabeca" and alvo.capacete and alvo.zonaCapacete == "casca" then
			if ehPistola(calibre) then return Config.Capacete.traumaPistola end
			return "fatal" -- fuzil penetra a casca
		end
		return "fatal" -- rosto/mandibula/pescoco/orelha ou sem capacete
	end
	local dano = base * mult
	if (regiao == "Peito" or regiao == "Abdomen") and alvo.colete then
		if alvo.coleteQuebrado then
			dano = dano * (1 - Config.ColeteQuebrado)
		else
			-- TODO: checar se o calibre atravessa o nivel do colete
			-- (ex.: .338 atravessa o Maximo; 5.7 atravessa o Leve)
			dano = dano * Config.ColeteTrauma
		end
	end
	return dano
end

function Damage.raspao()
	return Config.RaspaoHP
end

-- Penetracao por calibre: paredes = lista de materiais atravessados
-- Retorna dano restante ou nil se a bala para
function Damage.penetracao(calibre, danoBase, paredes)
	local p = Config.Penetracao[calibre]
	if not p then return nil end
	local camadas = 0
	for _, material in ipairs(paredes) do
		local custo = Config.CustoCamada[material]
		if not custo then return nil end
		camadas += custo
	end
	if camadas > p.maxCamadas then return nil end
	return danoBase * (p.retencao ^ camadas)
end

return Damage

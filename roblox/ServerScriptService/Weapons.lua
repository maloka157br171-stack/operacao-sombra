-- Loadout, peso e velocidade
local Config = require(game.ReplicatedStorage:WaitForChild("Config"))
local Weapons = {}

local porNome = {}
for _, arma in ipairs(Config.Armas) do porNome[arma.nome] = arma end

-- Valida loadout: 1 pistola + ate 2 grandes + branca sempre; peso <= 25 kg
function Weapons.validarLoadout(nomes, pesoExtraKg)
	local pistolas, grandes, peso = 0, 0, pesoExtraKg or 0
	for _, nome in ipairs(nomes) do
		local arma = porNome[nome]
		if not arma then return false, "arma desconhecida: " .. nome end
		if arma.classe == "Pistola" then pistolas += 1
		elseif arma.classe ~= "Branca" then grandes += 1 end
		peso += arma.pesoKg
	end
	if pistolas > 1 then return false, "maximo 1 pistola" end
	if grandes > 2 then return false, "maximo 2 armas grandes" end
	if pistolas + grandes > Config.LoadoutMaxArmas then return false, "maximo 3 armas" end
	if peso > Config.MochilaKg then return false, "mochila acima de 25 kg" end
	return true, peso
end

function Weapons.velocidade(pesoKg)
	for _, faixa in ipairs(Config.VelocidadePorPeso) do
		if pesoKg <= faixa[1] then return faixa[2] end
	end
	return 0 -- acima de 25 kg nao pega mais nada
end

return Weapons

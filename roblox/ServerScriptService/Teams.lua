-- Times 5v5 ataque/defesa
local Teams = {}
Teams.Ataque = {}
Teams.Defesa = {}

function Teams.entrar(jogador)
	if #Teams.Ataque <= #Teams.Defesa and #Teams.Ataque < 5 then
		table.insert(Teams.Ataque, jogador)
		return "Ataque"
	elseif #Teams.Defesa < 5 then
		table.insert(Teams.Defesa, jogador)
		return "Defesa"
	end
	return nil -- cheio: espectador/fila (TODO)
end

function Teams.trocarLados()
	Teams.Ataque, Teams.Defesa = Teams.Defesa, Teams.Ataque
end

return Teams

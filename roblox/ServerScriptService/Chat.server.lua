-- Chat em texto (TextChatService): aproximacao + time
-- Aproximacao: quem esta dentro do raio ve, inclusive inimigo
-- (falar perto revela a posicao, risco estilo Intruder).
-- Time: so o proprio time, qualquer distancia.
local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")
local Config = require(game.ReplicatedStorage:WaitForChild("Config"))

local function posicao(jogador)
	local char = jogador and jogador.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	return root and root.Position or nil
end

local function mesmoTime(a, b)
	return a:GetAttribute("Time") ~= nil
		and a:GetAttribute("Time") == b:GetAttribute("Time")
end

local function criarCanal(nome, deveEntregar)
	local canal = TextChatService:FindFirstChild(nome)
	if not canal then
		canal = Instance.new("TextChannel")
		canal.Name = nome
		canal.Parent = TextChatService
	end
	-- ShouldDeliverCallback roda no servidor por destinatario
	canal.ShouldDeliverCallback = function(mensagem, fonteDestino)
		local remetente = Players:GetPlayerByUserId(mensagem.TextSource.UserId)
		local destino = Players:GetPlayerByUserId(fonteDestino.UserId)
		if not remetente or not destino then return false end
		if remetente == destino then return true end
		return deveEntregar(remetente, destino)
	end
	return canal
end

criarCanal(Config.Chat.canalAproximacao, function(remetente, destino)
	local a, b = posicao(remetente), posicao(destino)
	if not a or not b then return false end
	return (a - b).Magnitude <= Config.Chat.raioAproximacaoStuds
end)

criarCanal(Config.Chat.canalTime, function(remetente, destino)
	return mesmoTime(remetente, destino)
end)

-- TODO: interface de troca de canal no cliente (tecla/botao PC+mobile),
-- indicador visual de qual canal esta ativo, e teste no Studio do
-- ShouldDeliverCallback com 2+ jogadores (distancia e time).
print("Chat pronto: aproximacao", Config.Chat.raioAproximacaoStuds, "studs + time")

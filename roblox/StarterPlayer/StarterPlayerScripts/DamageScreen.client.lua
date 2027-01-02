-- Dano na tela: bordas vermelhas em qualquer dano (ate raspao),
-- forca pelo dano, HP < 30 pulsa. TODO ligar no evento de dano do servidor
-- e na direcao do tiro (borda do lado de onde veio).
local Players = game:GetService("Players")
local gui = Instance.new("ScreenGui")
gui.Name = "DanoNaTela"
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local bordas = {}
for _, lado in ipairs({ "Topo", "Baixo", "Esquerda", "Direita" }) do
	local f = Instance.new("Frame")
	f.Name = lado
	f.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
	f.BackgroundTransparency = 1
	f.BorderSizePixel = 0
	f.Parent = gui
	bordas[lado] = f
end
-- TODO posicionar as bordas nas extremidades e animar o flash (~0.1s,
-- some em 0.5-1s); centro da tela sempre limpo


local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(240, 220)
frame.Position = UDim2.new(0.5, -120, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
title.Text = "亗 ERRO 亗"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Parent = frame

local function criarBotao(nome, y)
    local b = Instance.new("TextButton")
    b.Name = nome
    b.Size = UDim2.new(0.9, 0, 0, 35)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(65, 20, 20)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextScaled = true
    b.Text = nome
    b.Parent = frame
    return b
end

local velocidade = criarBotao("VELOCIDADE", 50)
local minhaBase = criarBotao("MINHA BASE", 95)
local fechar = criarBotao("FECHAR MENU", 140)

local mensagem = Instance.new("TextLabel")
mensagem.Size = UDim2.new(1, -10, 0, 25)
mensagem.Position = UDim2.new(0, 5, 0, 185)
mensagem.BackgroundTransparency = 1
mensagem.TextColor3 = Color3.new(1, 1, 1)
mensagem.TextScaled = true
mensagem.Text = "Bem-vindo!"
mensagem.Parent = frame

minhaBase.MouseButton1Click:Connect(function()
    mensagem.Text = "Base: Base de kzzin_xp"
end)

velocidade.MouseButton1Click:Connect(function()
    mensagem.Text = "Botao selecionado!"
end)

fechar.MouseButton1Click:Connect(function()
    gui:Destroy()
end)




local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 180)
frame.Position = UDim2.new(0.5, -110, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
title.Text = "亗 ERRO 亗"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Parent = frame

local function criarBotao(nome, texto, posicao)
    local botao = Instance.new("TextButton")
    botao.Name = nome
    botao.Size = UDim2.new(0.9, 0, 0, 35)
    botao.Position = posicao
    botao.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    botao.TextColor3 = Color3.new(1, 1, 1)
    botao.Text = texto
    botao.TextScaled = true
    botao.Parent = frame
    return botao
end

local velocidade = criarBotao(
    "Velocidade",
    "VELOCIDADE",
    UDim2.new(0.05, 0, 0, 55)
)

local minhaBase = criarBotao(
    "MinhaBase",
    "MINHA BASE",
    UDim2.new(0.05, 0, 0, 100)
)

local fechar = criarBotao(
    "Fechar",
    "FECHAR MENU",
    UDim2.new(0.05, 0, 0, 145)
)

minhaBase.MouseButton1Click:Connect(function()
    StarterGui:SetCore("SendNotification", {
        Title = "亗 ERRO 亗",
        Text = "Sua base: Base de kzzin_xp",
        Duration = 5
    })
end)

velocidade.MouseButton1Click:Connect(function()
    StarterGui:SetCore("SendNotification", {
        Title = "亗 ERRO 亗",
        Text = "Botão de velocidade selecionado",
        Duration = 3
    })
end)

fechar.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

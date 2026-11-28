
-- 亗 ERRO 亗
-- Menu visual seguro para Roblox Studio
-- Coloque em StarterPlayer > StarterPlayerScripts
-- Tipo: LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local antigo = playerGui:FindFirstChild("ERRO_MENU")
if antigo then
    antigo:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO_MENU"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 340)
frame.Position = UDim2.new(0.5, -135, 0.5, -170)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "亗 ERRO 亗"
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.TextSize = 30
title.Font = Enum.Font.GothamBold
title.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.fromOffset(10, 300)
status.BackgroundTransparency = 1
status.Text = "亗 MENU CARREGADO"
status.TextColor3 = Color3.fromRGB(255, 70, 70)
status.TextSize = 12
status.Font = Enum.Font.GothamBold
status.Parent = frame

local function criarBotao(nome, posicao, funcao)
    local botao = Instance.new("TextButton")
    botao.Size = UDim2.fromOffset(230, 40)
    botao.Position = UDim2.fromOffset(20, posicao)
    botao.BackgroundColor3 = Color3.fromRGB(35, 0, 0)
    botao.TextColor3 = Color3.new(1, 1, 1)
    botao.Text = nome
    botao.TextSize = 15
    botao.Font = Enum.Font.GothamBold
    botao.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = botao

    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(255, 0, 0)
    s.Thickness = 1
    s.Parent = botao

    botao.MouseButton1Click:Connect(funcao)
end

criarBotao("MINHA BASE", 65, function()
    status.Text = "BASE: kzzin_xp"
end)

criarBotao("CONFIGURACOES", 115, function()
    status.Text = "CONFIGURACOES ABERTAS"
end)

criarBotao("EFEITOS VISUAIS", 165, function()
    status.Text = "EFEITOS VISUAIS"
end)

criarBotao("REDEFINIR MENU", 215, function()
    status.Text = "MENU REINICIADO"
end)

criarBotao("FECHAR MENU", 265, function()
    gui.Enabled = false
end)

UIS.InputBegan:Connect(function(input, processado)
    if processado then return end

    if input.KeyCode == Enum.KeyCode.Insert then
        gui.Enabled = not gui.Enabled
    end
end)

print("亗 ERRO 亗 carregado!")


-- 亗 ERRO 亗
-- Menu visual para Roblox Studio

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ERRO_MENU")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO_MENU"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 330)
frame.Position = UDim2.new(0.5, -130, 0.5, -165)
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

local function criarBotao(nome, posicao, funcao)
    local botao = Instance.new("TextButton")
    botao.Size = UDim2.new(0, 220, 0, 38)
    botao.Position = UDim2.new(0, 20, 0, posicao)
    botao.BackgroundColor3 = Color3.fromRGB(35, 0, 0)
    botao.TextColor3 = Color3.fromRGB(255, 255, 255)
    botao.Text = nome
    botao.TextSize = 15
    botao.Font = Enum.Font.GothamBold
    botao.Parent = frame

    local arredondado = Instance.new("UICorner")
    arredondado.CornerRadius = UDim.new(0, 7)
    arredondado.Parent = botao

    local contorno = Instance.new("UIStroke")
    contorno.Color = Color3.fromRGB(255, 0, 0)
    contorno.Thickness = 1
    contorno.Parent = botao

    botao.MouseButton1Click:Connect(funcao)
    return botao
end

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 25)
status.Position = UDim2.new(0, 10, 0, 285)
status.BackgroundTransparency = 1
status.Text = "亗 MENU CARREGADO"
status.TextColor3 = Color3.fromRGB(255, 70, 70)
status.TextSize = 12
status.Font = Enum.Font.GothamBold
status.Parent = frame

criarBotao("MINHA BASE", 65, function()
    status.Text = "BASE: kzzin_xp"
end)

criarBotao("CONFIGURACOES", 110, function()
    status.Text = "CONFIGURACOES ABERTAS"
end)

criarBotao("EFEITOS VISUAIS", 155, function()
    status.Text = "EFEITOS VISUAIS"
end)

criarBotao("REDEFINIR MENU", 200, function()
    status.Text = "MENU REINICIADO"
end)

criarBotao("FECHAR MENU", 245, function()
    gui.Enabled = false
end)

-- Tecla INSERT para abrir e fechar
UIS.InputBegan:Connect(function(input, processado)
    if processado then return end

    if input.KeyCode == Enum.KeyCode.Insert then
        gui.Enabled = not gui.Enabled
    end
end)

print("亗 ERRO 亗 carregado!")

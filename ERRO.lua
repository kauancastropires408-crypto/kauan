
-- 亗 ERRO 亗
-- MENU VERMELHO E PRETO

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO_MENU"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 270)
frame.Position = UDim2.new(0.5, -150, 0.5, -135)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
frame.Parent = gui
frame.Active = true
frame.Draggable = true

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = Color3.fromRGB(190, 0, 0)
title.Text = "亗 ERRO 亗"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = frame

Instance.new("UICorner", title)

local function criarBotao(nome, posicao)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 260, 0, 40)
    b.Position = UDim2.fromOffset(20, posicao)
    b.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = nome
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Parent = frame

    Instance.new("UICorner", b)

    return b
end

local velocidade = criarBotao("VELOCIDADE: OFF", 60)
local base = criarBotao("MINHA BASE", 110)
local fechar = criarBotao("FECHAR MENU", 160)

local velocidadeAtiva = false

velocidade.MouseButton1Click:Connect(function()
    velocidadeAtiva = not velocidadeAtiva
    velocidade.Text = velocidadeAtiva and
        "VELOCIDADE: ON" or "VELOCIDADE: OFF"

    local humanoid = player.Character
        and player.Character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed = velocidadeAtiva and 24 or 16
    end
end)

base.MouseButton1Click:Connect(function()
    print("亗 ERRO 亗 - Base: Base de kzzin_xp")
end)

fechar.MouseButton1Click:Connect(function()
    gui:Destroy()
end)


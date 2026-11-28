
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 300)
frame.Position = UDim2.new(0.5, -130, 0.5, -150)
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
    b.Size = UDim2.new(0.9, 0, 0, 32)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(65, 20, 20)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextScaled = true
    b.Text = nome
    b.Parent = frame
    return b
end

local minhaBase = criarBotao("MINHA BASE", 50)
local aumentar = criarBotao("+ AUMENTAR", 90)
local diminuir = criarBotao("- DIMINUIR", 130)
local resetar = criarBotao("RESET", 170)
local fechar = criarBotao("FECHAR MENU", 210)

local mensagem = Instance.new("TextLabel")
mensagem.Size = UDim2.new(1, -10, 0, 30)
mensagem.Position = UDim2.new(0, 5, 0, 255)
mensagem.BackgroundTransparency = 1
mensagem.TextColor3 = Color3.new(1, 1, 1)
mensagem.TextScaled = true
mensagem.Text = "Velocidade: 16"
mensagem.Parent = frame

local velocidade = 16

aumentar.MouseButton1Click:Connect(function()
    velocidade = math.min(velocidade + 2, 100)
    mensagem.Text = "Velocidade: " .. velocidade
end)

diminuir.MouseButton1Click:Connect(function()
    velocidade = math.max(velocidade - 2, 0)
    mensagem.Text = "Velocidade: " .. velocidade
end)

resetar.MouseButton1Click:Connect(function()
    velocidade = 16
    mensagem.Text = "Velocidade: 16"
end)

minhaBase.MouseButton1Click:Connect(function()
    mensagem.Text = "Sua base: kzzin_xp"
end)

fechar.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local UserInputService = game:GetService("UserInputService")

frame.Active = true
frame.Draggable = true
if not game:IsLoaded() then game.Loaded:Wait() end

cloneref = cloneref or function(o) return o end
local getupvalues = (debug and debug.getupvalues) or getupvalues
local getprotos = (debug and debug.getprotos) or getprotos
if not getupvalues then return end

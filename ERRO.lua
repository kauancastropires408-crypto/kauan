
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(250, 230)
frame.Position = UDim2.new(0.5, -125, 0.5, -115)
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
    b.Size = UDim2.new(0.9, 0, 0, 35)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(65, 20, 20)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextScaled = true
    b.Text = nome
    b.Parent = frame
    return b
end

local minhaBase = criarBotao("MINHA BASE", 55)
local fechar = criarBotao("FECHAR MENU", 100)

local mensagem = Instance.new("TextLabel")
mensagem.Size = UDim2.new(1, -10, 0, 55)
mensagem.Position = UDim2.new(0, 5, 0, 155)
mensagem.BackgroundTransparency = 1
mensagem.TextColor3 = Color3.new(1, 1, 1)
mensagem.TextScaled = true
mensagem.Text = "Localizador pronto"
mensagem.Parent = frame

local marcador = Instance.new("BillboardGui")
marcador.Name = "MarcadorBase"
marcador.Size = UDim2.fromOffset(180, 50)
marcador.StudsOffset = Vector3.new(0, 5, 0)
marcador.AlwaysOnTop = true

local texto = Instance.new("TextLabel")
texto.Size = UDim2.fromScale(1, 1)
texto.BackgroundTransparency = 1
texto.Text = "⬇ MINHA BASE"
texto.TextColor3 = Color3.fromRGB(255, 50, 50)
texto.TextScaled = true
texto.Parent = marcador

minhaBase.MouseButton1Click:Connect(function()
    marcador.Parent = nil

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if string.find(string.lower(obj.Text), "kzzin_xp", 1, true) then
                local parte = obj:FindFirstAncestorWhichIsA("BasePart")

                if parte then
                    marcador.Adornee = parte
                    marcador.Parent = player:WaitForChild("PlayerGui")
                    mensagem.Text = "Placa encontrada!"
                    return
                end
            end
        end
    end

    mensagem.Text = "Placa nao encontrada."
end)

fechar.MouseButton1Click:Connect(function()
    gui:Destroy()
    marcador:Destroy()
end)

local velocidadeAtual = 16

local infoVelocidade = Instance.new("TextLabel")
infoVelocidade.Size = UDim2.new(0.9, 0, 0, 30)
infoVelocidade.Position = UDim2.new(0.05, 0, 0, 125)
infoVelocidade.BackgroundTransparency = 1
infoVelocidade.TextColor3 = Color3.new(1, 1, 1)
infoVelocidade.Text = "Velocidade: 16"
infoVelocidade.Parent = frame

local aumentar = criarBotao("+ AUMENTAR", 160)
local diminuir = criarBotao("- DIMINUIR", 200)

aumentar.MouseButton1Click:Connect(function()
    velocidadeAtual = math.min(velocidadeAtual + 2, 100)
    infoVelocidade.Text = "Velocidade: " .. velocidadeAtual
end)

diminuir.MouseButton1Click:Connect(function()
    velocidadeAtual = math.max(velocidadeAtual - 2, 0)
    infoVelocidade.Text = "Velocidade: " .. velocidadeAtual
end)



local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 365)
frame.Position = UDim2.new(0.5, -140, 0.5, -182)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
title.Text = "亗 ERRO 亗"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 32
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function criarBotao(nome, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.9, 0, 0, 35)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextScaled = true
    b.Font = Enum.Font.GothamBold
    b.Text = nome
    b.Parent = frame
    return b
end

local minhaBase = criarBotao("MINHA BASE", 60)
local capa = criarBotao("MANTA DE INVISIBILIDADE", 105)
local aumentar = criarBotao("+ AUMENTAR", 150)
local diminuir = criarBotao("- DIMINUIR", 195)
local resetar = criarBotao("RESET", 240)
local fechar = criarBotao("FECHAR MENU", 285)

local mensagem = Instance.new("TextLabel")
mensagem.Size = UDim2.new(1, -10, 0, 30)
mensagem.Position = UDim2.new(0, 5, 0, 325)
mensagem.BackgroundTransparency = 1
mensagem.TextColor3 = Color3.fromRGB(255, 50, 50)
mensagem.TextSize = 17
mensagem.Font = Enum.Font.GothamBold
mensagem.Text = "Velocidade: 16"
mensagem.Parent = frame

-- VELOCIDADE: INDICADOR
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

-- MANTA DE INVISIBILIDADE
capa.MouseButton1Click:Connect(function()
    local mochila = player:FindFirstChildOfClass("Backpack")
    local personagem = player.Character
    local ferramenta

    if mochila then
        for _, item in ipairs(mochila:GetChildren()) do
            if item:IsA("Tool") and
                string.find(string.lower(item.Name), "manta de invisibilidade", 1, true) then
                ferramenta = item
                break
            end
        end
    end

    if not ferramenta and personagem then
        for _, item in ipairs(personagem:GetChildren()) do
            if item:IsA("Tool") and
                string.find(string.lower(item.Name), "manta de invisibilidade", 1, true) then
                ferramenta = item
                break
            end
        end
    end

    if ferramenta and personagem then
        local humanoid = personagem:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid:EquipTool(ferramenta)
            mensagem.Text = "MANTA EQUIPADA!"
        end
    else
        mensagem.Text = "MANTA NAO ENCONTRADA"
    end
end)

-- MARCADOR DA BASE
local marcador = Instance.new("BillboardGui")
marcador.Name = "MarcadorBase"
marcador.Size = UDim2.fromOffset(240, 65)
marcador.StudsOffset = Vector3.new(0, 7, 0)
marcador.AlwaysOnTop = true

local texto = Instance.new("TextLabel")
texto.Size = UDim2.fromScale(1, 1)
texto.BackgroundTransparency = 1
texto.Text = "⬇ MINHA BASE"
texto.TextColor3 = Color3.fromRGB(255, 0, 0)
texto.TextStrokeTransparency = 0
texto.TextScaled = true
texto.Font = Enum.Font.GothamBlack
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
                    mensagem.Text = "BASE ENCONTRADA!"
                    return
                end
            end
        end
    end

    mensagem.Text = "PLACA NAO ENCONTRADA"
end)

-- FECHAR MENU
fechar.MouseButton1Click:Connect(function()
    marcador:Destroy()
    gui:Destroy()
end)

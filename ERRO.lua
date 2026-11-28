
-- 亗 ERRO 亗 | Brainrot Menu
-- Menu visual para Roblox Studio

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ERRO_MENU")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ERRO_MENU"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(290, 390)
frame.Position = UDim2.new(0.5, -145, 0.5, -195)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(25, 0, 0)
title.Text = "亗 ERRO 亗"
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.TextSize = 29
title.Font = Enum.Font.GothamBold
title.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 35)
status.Position = UDim2.fromOffset(10, 345)
status.BackgroundTransparency = 1
status.Text = "MENU CARREGADO"
status.TextColor3 = Color3.fromRGB(255, 70, 70)
status.TextSize = 13
status.Font = Enum.Font.GothamBold
status.Parent = frame

local function createButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 42)
    button.Position = UDim2.fromOffset(15, y)
    button.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
    button.Text = name
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(255, 0, 0)
    outline.Parent = button

    button.MouseButton1Click:Connect(callback)
end

createButton("MINHA BASE", 70, function()
    status.Text = "BASE: kzzin_xp"
end)

createButton("LISTA DE BRAINROTS", 120, function()
    status.Text = "LISTA VISUAL SELECIONADA"
end)

createButton("MARCADOR VISUAL", 170, function()
    status.Text = "MARCADOR VISUAL"
end)

createButton("CONFIGURACOES", 220, function()
    status.Text = "CONFIGURACOES ABERTAS"
end)

createButton("FECHAR MENU", 270, function()
    gui.Enabled = false
end)

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.Insert then
        gui.Enabled = not gui.Enabled
    end
end)

print("亗 ERRO 亗 carregado!")

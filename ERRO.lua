
-- 亗 ERRO 亗
-- Menu vermelho e preto

local CoreGui = game:GetService("CoreGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ERRO_MENU"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 300, 0, 260)
Frame.Position = UDim2.new(0.5, -150, 0.5, -130)
Frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
Frame.Active = true
Frame.Draggable = true

Instance.new("UICorner", Frame).CornerRadius =
    UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Parent = Frame
Stroke.Color = Color3.fromRGB(255, 0, 0)
Stroke.Thickness = 2

local Title = Instance.new("TextLabel")
Title.Parent = Frame
Title.Size = UDim2.new(1, 0, 0, 48)
Title.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
Title.Text = "亗 ERRO 亗"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold

Instance.new("UICorner", Title).CornerRadius =
    UDim.new(0, 10)

local function CreateButton(name, position)
    local Button = Instance.new("TextButton")
    Button.Parent = Frame
    Button.Size = UDim2.new(0, 260, 0, 38)
    Button.Position = UDim2.new(0, 20, 0, position)
    Button.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.Text = name
    Button.TextSize = 16
    Button.Font = Enum.Font.GothamBold

    Instance.new("UICorner", Button)

    return Button
end

local Auto = CreateButton("AUTO ROUBAR: OFF", 65)
local Speed = CreateButton("VELOCIDADE: OFF", 112)
local Base = CreateButton("MINHA BASE", 159)
local Close = CreateButton("FECHAR MENU", 206)

local autoEnabled = false
local speedEnabled = false

Auto.MouseButton1Click:Connect(function()
    autoEnabled = not autoEnabled
    Auto.Text = autoEnabled and
        "AUTO ROUBAR: ON" or "AUTO ROUBAR: OFF"
end)

Speed.MouseButton1Click:Connect(function()
    speedEnabled = not speedEnabled
    Speed.Text = speedEnabled and
        "VELOCIDADE: ON" or "VELOCIDADE: OFF"
end)

Base.MouseButton1Click:Connect(function()
    print("Minha base selecionada")
end)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)


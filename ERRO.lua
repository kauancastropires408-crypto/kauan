-- language: Lua, executor: Synapse X / KRNL / Fluxus / Hydrogen
-- target: Roblox Brainrot games (Italian Brainrot, Brainrot Clicker, etc.)
-- features: Infinite Jump · Walk/JumpPower Sliders · Transparent Self
--           Noclip · Player ESP · Item AutoGrab · Teleport to Player · Server Log

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")
local TweenService     = game:GetService("TweenService")

local lp         = Players.LocalPlayer
local gui_parent = (gethui and gethui()) or game.CoreGui

-- ================================================================
--  STATE
-- ================================================================
local S = {
    infiniteJump = false,
    transparent  = false,
    esp          = false,
    noclip       = false,
    walkSpeed    = 16,
    jumpPower    = 50,
    grabLoop     = false,
    grabLoopConn = nil,
}

-- ================================================================
--  HELPERS
-- ================================================================
local function getChar()
    return lp.Character
end

local function getHRP()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end

-- ================================================================
--  GUI BASE
-- ================================================================
pcall(function()
    if gui_parent:FindFirstChild("BrainrotHub") then
        gui_parent.BrainrotHub:Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name           = "BrainrotHub"
ScreenGui.ResetOnSpawn   = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent         = gui_parent

local Main = Instance.new("Frame")
Main.Name             = "Main"
Main.Size             = UDim2.new(0, 320, 0, 540)
Main.Position         = UDim2.new(0.5, -160, 0.5, -270)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
Main.BorderSizePixel  = 0
Main.ClipsDescendants = true
Main.Parent           = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

-- Title bar
local TitleBar = Instance.new("Frame")
TitleBar.Size             = UDim2.new(1, 0, 0, 36)
TitleBar.BackgroundColor3 = Color3.fromRGB(90, 0, 220)
TitleBar.BorderSizePixel  = 0
TitleBar.Parent           = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 8)

-- patch bottom corners of titlebar
local TFix = Instance.new("Frame")
TFix.Size             = UDim2.new(1, 0, 0, 8)
TFix.Position         = UDim2.new(0, 0, 1, -8)
TFix.BackgroundColor3 = Color3.fromRGB(90, 0, 220)
TFix.BorderSizePixel  = 0
TFix.Parent           = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size               = UDim2.new(1, -10, 1, 0)
TitleLabel.Position           = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3         = Color3.fromRGB(255, 255, 255)
TitleLabel.Text               = "🧠  BrainrotHub  v1.0"
TitleLabel.Font               = Enum.Font.GothamBold
TitleLabel.TextSize           = 15
TitleLabel.TextXAlignment     = Enum.TextXAlignment.Left
TitleLabel.Parent             = TitleBar

-- drag
local dragging, dragStart, startPos
TitleBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging  = true
        dragStart = inp.Position
        startPos  = Main.Position
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
        local d = inp.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + d.X,
            startPos.Y.Scale, startPos.Y.Offset + d.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ================================================================
--  SCROLL CONTAINER
-- ================================================================
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size                   = UDim2.new(1, 0, 1, -36)
Scroll.Position               = UDim2.new(0, 0, 0, 36)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel        = 0
Scroll.ScrollBarThickness     = 4
Scroll.ScrollBarImageColor3   = Color3.fromRGB(90, 0, 220)
Scroll.CanvasSize             = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize    = Enum.AutomaticSize.Y
Scroll.Parent                 = Main

local Layout = Instance.new("UIListLayout")
Layout.SortOrder   = Enum.SortOrder.LayoutOrder
Layout.Padding     = UDim.new(0, 6)
Layout.Parent      = Scroll

local Padding = Instance.new("UIPadding")
Padding.PaddingLeft   = UDim.new(0, 10)
Padding.PaddingRight  = UDim.new(0, 10)
Padding.PaddingTop    = UDim.new(0, 8)
Padding.PaddingBottom = UDim.new(0, 8)
Padding.Parent        = Scroll

-- ================================================================
--  UI FACTORY
-- ================================================================
local PURPLE  = Color3.fromRGB(90, 0, 220)
local DGRAY   = Color3.fromRGB(22, 22, 32)
local WHITE   = Color3.fromRGB(255, 255, 255)
local LGRAY   = Color3.fromRGB(160, 160, 180)

local function makeToggle(label, order, callback)
    local row = Instance.new("Frame")
    row.Size             = UDim2.new(1, 0, 0, 34)
    row.BackgroundColor3 = DGRAY
    row.BorderSizePixel  = 0
    row.LayoutOrder      = order
    row.Parent           = Scroll
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size                  = UDim2.new(1, -60, 1, 0)
    lbl.Position              = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3            = WHITE
    lbl.Text                  = label
    lbl.Font                  = Enum.Font.Gotham
    lbl.TextSize              = 13
    lbl.TextXAlignment        = Enum.TextXAlignment.Left
    lbl.Parent                = row

    local btn = Instance.new("TextButton")
    btn.Size             = UDim2.new(0, 46, 0, 22)
    btn.Position         = UDim2.new(1, -54, 0.5, -11)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    btn.TextColor3       = LGRAY
    btn.Text             = "OFF"
    btn.Font             = Enum.Font.GothamBold
    btn.TextSize         = 11
    btn.BorderSizePixel  = 0
    btn.Parent           = row
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        btn.BackgroundColor3 = active and PURPLE or Color3.fromRGB(50, 50, 60)
        btn.TextColor3       = active and WHITE  or LGRAY
        btn.Text             = active and "ON"   or "OFF"
        callback(active)
    end)

    return btn
end

local function makeSlider(label, order, minV, maxV, default, callback)
    local row = Instance.new("Frame")
    row.Size             = UDim2.new(1, 0, 0, 52)
    row.BackgroundColor3 = DGRAY
    row.BorderSizePixel  = 0
    row.LayoutOrder      = order
    row.Parent           = Scroll
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size                  = UDim2.new(1, -60, 0, 20)
    lbl.Position              = UDim2.new(0, 10, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3            = WHITE
    lbl.Text                  = label .. ": " .. default
    lbl.Font                  = Enum.Font.Gotham
    lbl.TextSize              = 12
    lbl.TextXAlignment        = Enum.TextXAlignment.Left
    lbl.Parent                = row

    local track = Instance.new("Frame")
    track.Size             = UDim2.new(1, -20, 0, 6)
    track.Position         = UDim2.new(0, 10, 0, 32)
    track.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    track.BorderSizePixel  = 0
    track.Parent           = row
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size             = UDim2.new((default - minV) / (maxV - minV), 0, 1, 0)
    fill.BackgroundColor3 = PURPLE
    fill.BorderSizePixel  = 0
    fill.Parent           = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("TextButton")
    knob.Size             = UDim2.new(0, 14, 0, 14)
    knob.AnchorPoint      = Vector2.new(0.5, 0.5)
    knob.Position         = UDim2.new((default - minV) / (maxV - minV), 0, 0.5, 0)
    knob.BackgroundColor3 = WHITE
    knob.Text             = ""
    knob.BorderSizePixel  = 0
    knob.Parent           = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local sliding = false
    knob.MouseButton1Down:Connect(function() sliding = true end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then sliding = false end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if sliding and inp.UserInputType == Enum.UserInputType.MouseMovement then
            local trackAbs = track.AbsolutePosition
            local trackW   = track.AbsoluteSize.X
            local rel      = math.clamp((inp.Position.X - trackAbs.X) / trackW, 0, 1)
            local val      = math.floor(minV + rel * (maxV - minV))
            fill.Size      = UDim2.new(rel, 0, 1, 0)
            knob.Position  = UDim2.new(rel, 0, 0.5, 0)
            lbl.Text       = label .. ": " .. val
            callback(val)
        end
    end)
end

local function makeButton(label, order, callback)
    local btn = Instance.new("TextButton")
    btn.Size             = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3 = PURPLE
    btn.TextColor3       = WHITE
    btn.Text             = label
    btn.Font             = Enum.Font.GothamBold
    btn.TextSize         = 13
    btn.BorderSizePixel  = 0
    btn.LayoutOrder      = order
    btn.Parent           = Scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function makeInput(placeholder, order)
    local box = Instance.new("TextBox")
    box.Size                  = UDim2.new(1, 0, 0, 34)
    box.BackgroundColor3      = DGRAY
    box.TextColor3            = WHITE
    box.PlaceholderText       = placeholder
    box.PlaceholderColor3     = LGRAY
    box.Text                  = ""
    box.Font                  = Enum.Font.Gotham
    box.TextSize              = 13
    box.BorderSizePixel       = 0
    box.ClearTextOnFocus      = false
    box.LayoutOrder           = order
    box.Parent                = Scroll
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 8)
    pad.Parent = box
    return box
end

local function makeSeparator(text, order)
    local lbl = Instance.new("TextLabel")
    lbl.Size                  = UDim2.new(1, 0, 0, 20)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3            = PURPLE
    lbl.Text                  = "— " .. text .. " —"
    lbl.Font                  = Enum.Font.GothamBold
    lbl.TextSize              = 11
    lbl.LayoutOrder           = order
    lbl.Parent                = Scroll
    return lbl
end

-- ================================================================
--  BUILD UI ELEMENTS
-- ================================================================
makeSeparator("MOVEMENT", 1)

makeToggle("Infinite Jump", 2, function(on)
    S.infiniteJump = on
end)

makeSlider("WalkSpeed", 3, 16, 200, 16, function(v)
    S.walkSpeed = v
    local h = getHum()
    if h then h.WalkSpeed = v end
end)

makeSlider("JumpPower", 4, 50, 300, 50, function(v)
    S.jumpPower = v
    local h = getHum()
    if h then h.JumpPower = v end
end)

makeToggle("Noclip", 5, function(on)
    S.noclip = on
end)

makeSeparator("VISUAL", 6)

makeToggle("Transparent Self", 7, function(on)
    S.transparent = on
    local c = getChar()
    if not c then return end
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
            p.LocalTransparencyModifier = on and 0.8 or 0
        end
    end
end)

makeToggle("Player ESP", 8, function(on)
    S.esp = on
end)

makeSeparator("UTILITY", 9)

makeToggle("Item AutoGrab", 10, function(on)
    S.grabLoop = on
    if S.grabLoopConn then
        S.grabLoopConn:Disconnect()
        S.grabLoopConn = nil
    end
    if on then
        S.grabLoopConn = RunService.Heartbeat:Connect(function()
            local hrp = getHRP()
            if not hrp then return end
            -- generic: touch every part named like a collectible
            local keywords = {"item", "pet", "coin", "gem", "brainrot", "collect", "pickup", "drop"}
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") or obj:IsA("MeshPart") then
                    local nameLow = obj.Name:lower()
                    for _, kw in ipairs(keywords) do
                        if nameLow:find(kw) then
                            -- fire touch event via a tween to position
                            local dist = (hrp.Position - obj.Position).Magnitude
                            if dist < 60 then
                                hrp.CFrame = CFrame.new(obj.Position + Vector3.new(0, 3, 0))
                            end
                            break
                        end
                    end
                end
            end
        end)
    end
end)

local tpInput = makeInput("Teleport → player name", 11)

makeButton("Teleport", 12, function()
    local name = tpInput.Text
    if name == "" then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= lp and plr.Name:lower():find(name:lower()) then
            local tHRP = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
            local mHRP = getHRP()
            if tHRP and mHRP then
                mHRP.CFrame = tHRP.CFrame * CFrame.new(2, 0, 0)
            end
            return
        end
    end
end)

makeButton("Server Log (Output)", 13, function()
    print("=== SERVER PLAYERS ===")
    for _, plr in ipairs(Players:GetPlayers()) do
        print(string.format("[%s]  Ping: %d  Team: %s",
            plr.Name,
            plr:GetNetworkPing and math.floor(plr:GetNetworkPing() * 1000) or -1,
            plr.Team and plr.Team.Name or "none"
        ))
    end
    print("=== END LOG ===")
end)

-- ================================================================
--  RUNTIME LOOPS
-- ================================================================

-- Infinite jump
UserInputService.JumpRequest:Connect(function()
    if S.infiniteJump then
        local h = getHum()
        if h and h:GetState() ~= Enum.HumanoidStateType.Jumping then
            h:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Noclip
RunService.Stepped:Connect(function()
    if S.noclip then
        local c = getChar()
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.CanCollide = false
                end
            end
        end
    end
end)

-- ESP
local espLabels = {}

RunService.RenderStepped:Connect(function()
    -- clean dead labels
    for plr, lbl in pairs(espLabels) do
        if not Players:FindFirstChild(plr.Name) or not plr.Character then
            lbl:Destroy()
            espLabels[plr] = nil
        end
    end

    if not S.esp then
        for _, lbl in pairs(espLabels) do lbl.Visible = false end
        return
    end

    local cam = workspace.CurrentCamera
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == lp then continue end
        local c = plr.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if not root then continue end

        if not espLabels[plr] then
            local bg = Instance.new("BillboardGui")
            bg.Size          = UDim2.new(0, 100, 0, 30)
            bg.AlwaysOnTop   = true
            bg.StudsOffset   = Vector3.new(0, 3, 0)
            bg.Adornee       = root
            bg.Parent        = root

            local tx = Instance.new("TextLabel")
            tx.Size               = UDim2.new(1, 0, 1, 0)
            tx.BackgroundTransparency = 1
            tx.TextColor3         = Color3.fromRGB(255, 80, 80)
            tx.TextStrokeTransparency = 0
            tx.Font               = Enum.Font.GothamBold
            tx.TextSize           = 14
            tx.Parent             = bg

            espLabels[plr] = tx
        end

        local lbl   = espLabels[plr]
        local dist  = (cam.CFrame.Position - root.Position).Magnitude
        lbl.Visible = true
        lbl.Text    = string.format("%s\n%.0fm", plr.Name, dist)
    end
end)

-- Reapply walkspeed/jumppower on respawn
lp.CharacterAdded:Connect(function(c)
    local h = c:WaitForChild("Humanoid", 5)
    if h then
        task.wait(0.5)
        h.WalkSpeed = S.walkSpeed
        h.JumpPower = S.jumpPower
    end
end)

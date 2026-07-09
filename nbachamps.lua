-- NBA Champions - All Features Script
-- Made for Gigglesaures15

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

-- =============================================
-- SCAN ALL REMOTES
-- =============================================
local Remotes = {}
local function ScanRemotes()
    Remotes = {}
    local function scan(obj)
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
            Remotes[obj.Name] = obj
        end
        for _, child in ipairs(obj:GetChildren()) do
            scan(child)
        end
    end
    pcall(function() scan(ReplicatedStorage) end)
    pcall(function() scan(Workspace) end)
end
ScanRemotes()

local function FireRemote(name, ...)
    for rName, remote in pairs(Remotes) do
        if rName:lower():find(name:lower()) then
            pcall(function()
                local args = {...}
                if #args > 0 then remote:FireServer(unpack(args))
                else remote:FireServer() end
            end)
        end
    end
end

local function FireAllRemotesWithKeywords(keywords, ...)
    for _, kw in ipairs(keywords) do
        FireRemote(kw, ...)
    end
end

-- =============================================
-- CREATE SIMPLE UI
-- =============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NBAScript"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 500)
MainFrame.Position = UDim2.new(0.01, 0, 0.15, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
MainFrame.Draggable = true
MainFrame.Active = true
MainFrame.ClipsDescendants = true

local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, -10, 1, -35)
ScrollingFrame.Position = UDim2.new(0, 5, 0, 30)
ScrollingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 6
ScrollingFrame.Parent = MainFrame
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 1400)

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = ScrollingFrame
UIListLayout.Padding = UDim.new(0, 4)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(200, 50, 0)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Text = "NBA CHAMPIONS SCRIPT"
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.Parent = MainFrame

-- UI Helper Functions
local function AddLabel(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, 20)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(200, 200, 200)
    label.Text = text
    label.Font = Enum.Font.SourceSans
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = ScrollingFrame
    return label
end

local function AddToggle(text, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.BorderSizePixel = 0
    frame.Parent = ScrollingFrame
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 60, 1, 0)
    button.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = "OFF"
    button.Font = Enum.Font.SourceSansBold
    button.TextSize = 13
    button.BorderSizePixel = 0
    button.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -70, 1, 0)
    label.Position = UDim2.new(0, 65, 0, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Text = text
    label.Font = Enum.Font.SourceSans
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggled = false
    button.MouseButton1Click:Connect(function()
        toggled = not toggled
        if toggled then
            button.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
            button.Text = "ON"
        else
            button.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
            button.Text = "OFF"
        end
        callback(toggled)
    end)
end

local function AddButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 35)
    button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = text
    button.Font = Enum.Font.SourceSansBold
    button.TextSize = 13
    button.BorderSizePixel = 0
    button.Parent = ScrollingFrame
    button.MouseButton1Click:Connect(callback)
    return button
end

local function AddSlider(text, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 50)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.BorderSizePixel = 0
    frame.Parent = ScrollingFrame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 18)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Text = text .. ": " .. default
    label.Font = Enum.Font.SourceSans
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local sliderFrame = Instance.new("Frame")
    sliderFrame.Size = UDim2.new(1, 0, 0, 25)
    sliderFrame.Position = UDim2.new(0, 0, 0, 22)
    sliderFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    sliderFrame.BorderSizePixel = 0
    sliderFrame.Parent = frame
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
    fill.BorderSizePixel = 0
    fill.Parent = sliderFrame
    
    local sliderButton = Instance.new("TextButton")
    sliderButton.Size = UDim2.new(0, 20, 1, 0)
    sliderButton.Position = UDim2.new((default - min) / (max - min), -10, 0, 0)
    sliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    sliderButton.Text = ""
    sliderButton.BorderSizePixel = 0
    sliderButton.Parent = sliderFrame
    sliderButton.ZIndex = 2
    
    local dragging = false
    sliderButton.MouseButton1Down:Connect(function()
        dragging = true
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    sliderFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            local pos = input.Position.X - sliderFrame.AbsolutePosition.X
            local percent = math.clamp(pos / sliderFrame.AbsoluteSize.X, 0, 1)
            local val = math.floor(min + (max - min) * percent)
            fill.Size = UDim2.new(percent, 0, 1, 0)
            sliderButton.Position = UDim2.new(percent, -10, 0, 0)
            label.Text = text .. ": " .. val
            callback(val)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local pos = input.Position.X - sliderFrame.AbsolutePosition.X
            local percent = math.clamp(pos / sliderFrame.AbsoluteSize.X, 0, 1)
            local val = math.floor(min + (max - min) * percent)
            fill.Size = UDim2.new(percent, 0, 1, 0)
            sliderButton.Position = UDim2.new(percent, -10, 0, 0)
            label.Text = text .. ": " .. val
            callback(val)
        end
    end)
    
    callback(default)
end

-- =============================================
-- UI SECTIONS
-- =============================================

AddLabel("══════ AUTO FEATURES ══════")

local AutoGreenEnabled = false
local GreenWindow = 90
AddToggle("Auto Green Release", function(v) AutoGreenEnabled = v end)
AddSlider("Green Window (ms)", 30, 200, 90, function(v) GreenWindow = v end)

local AutoGuardEnabled = false
local GuardRange = 10
AddToggle("Auto Guard", function(v) AutoGuardEnabled = v end)
AddSlider("Guard Range", 3, 25, 10, function(v) GuardRange = v end)

local AutoBlockEnabled = false
local BlockRange = 6
AddToggle("Auto Block", function(v) AutoBlockEnabled = v end)
AddSlider("Block Range", 2, 15, 6, function(v) BlockRange = v end)

local AutoStealEnabled = false
local StealRange = 5
AddToggle("Auto Steal", function(v) AutoStealEnabled = v end)
AddSlider("Steal Range", 1, 12, 5, function(v) StealRange = v end)

local AutoReboundEnabled = false
local ReboundRange = 18
AddToggle("Auto Rebound", function(v) AutoReboundEnabled = v end)
AddSlider("Rebound Range", 5, 50, 18, function(v) ReboundRange = v end)

AddLabel("══════ MASCOTS ══════")

AddButton("UNLOCK ALL MASCOTS", function()
    local mascots = {"BennyTheBull","Bango","BernieBrewer","Blaze","Boomer","BrutusBuckeye","Burnie","Champ","Chance","Clutch","ClydeDrexler","Coyote","Crunch","Diesel","DunkingChamp","Franklin","GMan","Grizz","HarryTheHawk","Hooper","Hugo","JackNicholson","JazzBear","KCAWolf","Lucky","MavsMan","Moondog","PierreThePelican","Raptor","Rocky","Rumble","Slamson","Spike","SpursCoyote","Squatch","Stuff","SuperMascot","Thunder","Timberwolf","Turbo"}
    for _, name in ipairs(mascots) do
        FireAllRemotesWithKeywords({"mascot", "unlock"}, name)
        local inv = LocalPlayer:FindFirstChild("Mascots") or LocalPlayer:FindFirstChild("Inventory")
        if inv and not inv:FindFirstChild(name) then
            local val = Instance.new("StringValue"); val.Name = name; val.Value = "Unlocked"; val.Parent = inv
        end
        task.wait(0.01)
    end
end)

AddLabel("══════ STATS ══════")

local WinInput = Instance.new("TextBox")
WinInput.Size = UDim2.new(0.5, -25, 0, 30)
WinInput.Position = UDim2.new(0, 10, 0, 0)
WinInput.BackgroundColor3 = Color3.fromRGB(40,40,40)
WinInput.TextColor3 = Color3.fromRGB(255,255,255)
WinInput.PlaceholderText = "Wins"
WinInput.Text = ""
WinInput.Font = Enum.Font.SourceSans
WinInput.TextSize = 13
WinInput.Parent = ScrollingFrame

local LossInput = Instance.new("TextBox")
LossInput.Size = UDim2.new(0.5, -25, 0, 30)
LossInput.Position = UDim2.new(0, 10, 0, 0)
LossInput.BackgroundColor3 = Color3.fromRGB(40,40,40)
LossInput.TextColor3 = Color3.fromRGB(255,255,255)
LossInput.PlaceholderText = "Losses"
LossInput.Text = ""
LossInput.Font = Enum.Font.SourceSans
LossInput.TextSize = 13
LossInput.Parent = ScrollingFrame

local inputFrame = Instance.new("Frame")
inputFrame.Size = UDim2.new(1, -20, 0, 30)
inputFrame.BackgroundTransparency = 1
inputFrame.Parent = ScrollingFrame
WinInput.Parent = inputFrame
LossInput.Parent = inputFrame
WinInput.Position = UDim2.new(0, 0, 0, 0)
LossInput.Position = UDim2.new(0.52, 0, 0, 0)

AddButton("APPLY WINS/LOSSES", function()
    local w = tonumber(WinInput.Text)
    local l = tonumber(LossInput.Text)
    if w and l then
        FireAllRemotesWithKeywords({"stat", "win", "loss", "record"}, {Wins = w, Losses = l})
        FireAllRemotesWithKeywords({"stat", "win", "loss", "record"}, w, l)
        local ls = LocalPlayer:FindFirstChild("leaderstats")
        if ls then
            for _, v in ipairs(ls:GetChildren()) do
                if v:IsA("IntValue") and v.Name:lower():find("win") then v.Value = w end
                if v:IsA("IntValue") and v.Name:lower():find("loss") then v.Value = l end
            end
        end
    end
end)

AddLabel("══════ TELEPORTS ══════")

local tps = {
    ["Under Basket (Score)"] = CFrame.new(0, 4, -2),
    ["3PT Line Top"] = CFrame.new(0, 4, 22),
    ["3PT Left Wing"] = CFrame.new(-20, 4, 8),
    ["3PT Right Wing"] = CFrame.new(20, 4, 8),
    ["Half Court"] = CFrame.new(0, 4, 0),
    ["Free Throw Line"] = CFrame.new(0, 4, 12),
}
for name, cf in pairs(tps) do
    AddButton("TP: " .. name, function()
        local c = LocalPlayer.Character
        if c and c:FindFirstChild("HumanoidRootPart") then
            c.HumanoidRootPart.CFrame = cf
        end
    end)
end

AddLabel("══════ MOVEMENT ══════")

local SpeedEnabled = false
local SpeedVal = 30
AddToggle("Speed Boost", function(v)
    SpeedEnabled = v
    local c = LocalPlayer.Character
    if c then
        local h = c:FindFirstChild("Humanoid")
        if h then h.WalkSpeed = v and SpeedVal or 16 end
    end
end)
AddSlider("Speed Value", 16, 150, 30, function(v)
    SpeedVal = v
    if SpeedEnabled then
        local c = LocalPlayer.Character
        if c then local h = c:FindFirstChild("Humanoid"); if h then h.WalkSpeed = v end end
    end
end)

local FlyEnabled = false
local FlySpeedVal = 50
AddToggle("Fly", function(v) FlyEnabled = v end)
AddSlider("Fly Speed", 20, 200, 50, function(v) FlySpeedVal = v end)

local NoClipEnabled = false
AddToggle("NoClip", function(v)
    NoClipEnabled = v
    local c = LocalPlayer.Character
    if c then
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = not v end
        end
    end
end)

AddLabel("══════ WORLD ══════")

AddToggle("God Mode", function(v)
    GodModeEnabled = v
end)

AddToggle("Invisible", function(v)
    local c = LocalPlayer.Character
    if c then
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") and p.Transparency < 1 then
                p.Transparency = v and 1 or 0
            end
        end
    end
end)

AddLabel("══════ SETTINGS ══════")

AddButton("REJOIN SERVER", function()
    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)

AddButton("DESTROY UI", function()
    ScreenGui:Destroy()
end)

-- Update canvas size
local totalHeight = 0
for _, child in ipairs(ScrollingFrame:GetChildren()) do
    if child:IsA("Frame") or child:IsA("TextLabel") or child:IsA("TextButton") then
        totalHeight = totalHeight + child.AbsoluteSize.Y + 4
    end
end
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, totalHeight + 20)

-- =============================================
-- ALL GAME LOOPS
-- =============================================

-- Auto Green Release
spawn(function()
    while task.wait() do
        if not AutoGreenEnabled then task.wait(0.1); continue end
        local meter = LocalPlayer.PlayerGui:FindFirstChild("ShootingMeter", true) or
                      LocalPlayer.PlayerGui:FindFirstChild("ShotMeter", true) or
                      LocalPlayer.PlayerGui:FindFirstChild("Meter", true)
        if meter and meter.Visible then
            local bar = meter:FindFirstChild("Bar") or meter:FindFirstChild("Fill")
            local zone = meter:FindFirstChild("GreenZone") or meter:FindFirstChild("SweetSpot") or meter:FindFirstChild("Green")
            if bar and zone then
                local dist = math.abs(bar.AbsolutePosition.Y - zone.AbsolutePosition.Y)
                if dist <= (GreenWindow / 1000 * 300) then
                    FireAllRemotesWithKeywords({"shoot", "shot", "release", "fire"})
                end
            end
        end
        task.wait(0.016)
    end
end)

-- Auto Guard
spawn(function()
    while task.wait(0.15) do
        if not AutoGuardEnabled then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local or2 = p.Character:FindFirstChild("HumanoidRootPart")
                local ball = p.Character:FindFirstChild("Basketball") or p.Character:FindFirstChild("BallAttachment")
                if or2 and ball and (mr.Position - or2.Position).Magnitude <= GuardRange then
                    FireAllRemotesWithKeywords({"guard", "defend"}, true)
                    break
                end
            end
        end
    end
end)

-- Auto Block
spawn(function()
    while task.wait(0.12) do
        if not AutoBlockEnabled then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
        if ball and ball:IsA("BasePart") and ball.Velocity.Y > 5 then
            if (mr.Position - ball.Position).Magnitude <= BlockRange then
                FireAllRemotesWithKeywords({"block", "contest"})
            end
        end
    end
end)

-- Auto Steal
spawn(function()
    while task.wait(0.12) do
        if not AutoStealEnabled then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local or2 = p.Character:FindFirstChild("HumanoidRootPart")
                local ball = p.Character:FindFirstChild("Basketball") or p.Character:FindFirstChild("BallAttachment")
                if or2 and ball and (mr.Position - or2.Position).Magnitude <= StealRange then
                    FireAllRemotesWithKeywords({"steal", "reach", "swipe"})
                    break
                end
            end
        end
    end
end)

-- Auto Rebound
spawn(function()
    while task.wait(0.08) do
        if not AutoReboundEnabled then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
        if ball and ball:IsA("BasePart") and ball.Velocity.Y < -3 and ball.Position.Y > 3 then
            if (mr.Position - ball.Position).Magnitude <= ReboundRange then
                mr.CFrame = CFrame.new(ball.Position + Vector3.new(0, 2, 0))
                FireAllRemotesWithKeywords({"jump"})
            end
        end
    end
end)

-- God Mode loop
local GodModeEnabled = false
spawn(function()
    while task.wait(0.5) do
        if not GodModeEnabled then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local h = c:FindFirstChild("Humanoid"); if h then h.Health = h.MaxHealth end
    end
end)

-- Fly loop
spawn(function()
    local flyConn = nil
    local wasFly = false
    while task.wait(0.5) do
        if FlyEnabled and not wasFly then
            local c = LocalPlayer.Character; if not c then continue end
            local root = c:FindFirstChild("HumanoidRootPart"); local hum = c:FindFirstChild("Humanoid")
            if root and hum then
                local gyro = Instance.new("BodyGyro"); gyro.P = 9e4; gyro.maxTorque = Vector3.new(9e9,9e9,9e9); gyro.Parent = root
                local bv = Instance.new("BodyVelocity"); bv.MaxForce = Vector3.new(9e9,9e9,9e9); bv.Parent = root
                hum.PlatformStand = true
                if flyConn then flyConn:Disconnect() end
                flyConn = RunService.RenderStepped:Connect(function()
                    if not FlyEnabled or not root.Parent then
                        gyro:Destroy(); bv:Destroy()
                        if hum then hum.PlatformStand = false end
                        flyConn:Disconnect(); return
                    end
                    gyro.CFrame = Workspace.CurrentCamera.CFrame
                    local dir = Vector3.new()
                    local mv = hum.MoveDirection
                    if mv.Magnitude > 0 then
                        dir = Workspace.CurrentCamera.CFrame.LookVector * mv.Z + Workspace.CurrentCamera.CFrame.RightVector * mv.X
                    end
                    if hum.Jump then dir = dir + Vector3.new(0,1,0) end
                    bv.Velocity = dir.Magnitude > 0 and dir.Unit * FlySpeedVal or Vector3.new(0,0,0)
                end)
            end
        elseif not FlyEnabled and wasFly then
            if flyConn then flyConn:Disconnect(); flyConn = nil end
            local c = LocalPlayer.Character
            if c then
                local hum = c:FindFirstChild("Humanoid"); if hum then hum.PlatformStand = false end
                local root = c:FindFirstChild("HumanoidRootPart")
                if root then
                    for _, o in ipairs(root:GetChildren()) do
                        if o:IsA("BodyGyro") or o:IsA("BodyVelocity") then o:Destroy() end
                    end
                end
            end
        end
        wasFly = FlyEnabled
    end
end)

-- Character respawn handler
LocalPlayer.CharacterAdded:Connect(function(c)
    task.wait(0.3)
    local h = c:WaitForChild("Humanoid")
    if SpeedEnabled then h.WalkSpeed = SpeedVal end
    if NoClipEnabled then
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- Handle UI visibility for mobile
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    MainFrame.Size = UDim2.new(0, 300, 0, 450)
    MainFrame.Position = UDim2.new(0.02, 0, 0.1, 0)
end

-- Rayfield UI Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "NBA Champions | Mobile v3",
    Icon = "basketball",
    LoadingTitle = "NBA Champions Script",
    LoadingSubtitle = "by Gigglesaures15 | v3 Complete",
    Theme = "DarkBlue",
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = { Enabled = true, FolderName = "NBACHampsConfig", FileName = "NBASettings" },
    Discord = { Enabled = false, Invite = "", RememberJoins = true },
    KeySystem = false,
    KeySettings = { Title = "Key System", Subtitle = "Key Verification", Note = "No key required", FileName = "NBAKeys", SaveKey = false, GrabKeyFromSite = false, Key = {"free"} }
})

-- Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")

-- ==========================================
-- REMOTE SCANNER
-- ==========================================
local allRemotes = {}
local function scanAllRemotes()
    allRemotes = {}
    local containers = {
        ReplicatedStorage,
        ReplicatedStorage:FindFirstChild("Remotes"),
        ReplicatedStorage:FindFirstChild("Events"),
        ReplicatedStorage:FindFirstChild("RemoteEvents"),
        ReplicatedStorage:FindFirstChild("Network"),
        ReplicatedStorage:FindFirstChild("Packages"),
        Workspace
    }
    for _, container in ipairs(containers) do
        if container then
            for _, obj in ipairs(container:GetDescendants()) do
                if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") or obj:IsA("BindableEvent") or obj:IsA("BindableFunction") then
                    table.insert(allRemotes, {name = obj.Name, obj = obj})
                end
            end
        end
    end
end
scanAllRemotes()

local function fireAllMatching(keywords, ...)
    local args = {...}
    for _, r in ipairs(allRemotes) do
        for _, kw in ipairs(keywords) do
            if r.name:lower():find(kw:lower()) then
                pcall(function()
                    if #args > 0 then
                        r.obj:FireServer(unpack(args))
                    else
                        r.obj:FireServer()
                    end
                end)
                break
            end
        end
    end
end

-- ==========================================
-- GLOBALS
-- ==========================================
_G.AutoGreen = false
_G.AutoGuard = false
_G.AutoBlock = false
_G.AutoSteal = false
_G.AutoRebound = false
_G.AutoPass = false
_G.AutoDribble = false
_G.AutoScore = false
_G.SpeedEnabled = false
_G.InfJump = false
_G.FlyOn = false
_G.NoClipOn = false
_G.GreenMs = 90
_G.GuardDist = 10
_G.BlockDist = 6
_G.StealDist = 5
_G.ReboundDist = 18
_G.SpeedVal = 30
_G.JumpVal = 100
_G.FlyVal = 50
_G.GodMode = false
_G.Invisible = false
_G.BallTP = false
_G.AutoAlley = false
_G.FullBright = false
_G.NoFog = false

Rayfield:Notify({Title = "Scan Complete", Content = "Found " .. #allRemotes .. " remotes", Duration = 3, Image = "search"})

-- ==========================================
-- AUTO TAB
-- ==========================================
local AutoTab = Window:CreateTab("Auto", "crosshair")
AutoTab:CreateSection("Shooting")

AutoTab:CreateToggle({Name = "Auto Green Release", CurrentValue = false, Flag = "AutoGreen", Callback = function(V) _G.AutoGreen = V end})
AutoTab:CreateSlider({Name = "Green Window", Range = {30, 200}, Increment = 5, Suffix = "ms", CurrentValue = 90, Flag = "GreenWindow", Callback = function(V) _G.GreenMs = V end})
AutoTab:CreateToggle({Name = "Auto Score (Walk to Hoop)", CurrentValue = false, Flag = "AutoScore", Callback = function(V) _G.AutoScore = V end})

AutoTab:CreateSection("Defense")
AutoTab:CreateToggle({Name = "Auto Guard", CurrentValue = false, Flag = "AutoGuard", Callback = function(V) _G.AutoGuard = V end})
AutoTab:CreateSlider({Name = "Guard Range", Range = {3, 25}, Increment = 1, Suffix = " studs", CurrentValue = 10, Flag = "GuardRange", Callback = function(V) _G.GuardDist = V end})
AutoTab:CreateToggle({Name = "Auto Block", CurrentValue = false, Flag = "AutoBlock", Callback = function(V) _G.AutoBlock = V end})
AutoTab:CreateSlider({Name = "Block Range", Range = {2, 15}, Increment = 1, Suffix = " studs", CurrentValue = 6, Flag = "BlockRange", Callback = function(V) _G.BlockDist = V end})
AutoTab:CreateToggle({Name = "Auto Steal", CurrentValue = false, Flag = "AutoSteal", Callback = function(V) _G.AutoSteal = V end})
AutoTab:CreateSlider({Name = "Steal Range", Range = {1, 12}, Increment = 1, Suffix = " studs", CurrentValue = 5, Flag = "StealRange", Callback = function(V) _G.StealDist = V end})

AutoTab:CreateSection("Rebounds & Passes")
AutoTab:CreateToggle({Name = "Auto Rebound", CurrentValue = false, Flag = "AutoRebound", Callback = function(V) _G.AutoRebound = V end})
AutoTab:CreateSlider({Name = "Rebound Range", Range = {5, 50}, Increment = 1, Suffix = " studs", CurrentValue = 18, Flag = "ReboundRange", Callback = function(V) _G.ReboundDist = V end})
AutoTab:CreateToggle({Name = "Auto Pass to Teammate", CurrentValue = false, Flag = "AutoPass", Callback = function(V) _G.AutoPass = V end})
AutoTab:CreateToggle({Name = "Auto Alley-Oop Catch", CurrentValue = false, Flag = "AutoAlley", Callback = function(V) _G.AutoAlley = V end})

-- ==========================================
-- MASCOTS TAB
-- ==========================================
local MascotTab = Window:CreateTab("Mascots", "shirt")
MascotTab:CreateSection("Unlock All Mascots")

local mascotNames = {"BennyTheBull","Bango","BernieBrewer","Blaze","Boomer","BrutusBuckeye","Burnie","Champ","Chance","Clutch","ClydeDrexler","Coyote","Crunch","Diesel","DunkingChamp","Franklin","GMan","Grizz","HarryTheHawk","Hooper","Hugo","JackNicholson","JazzBear","KCAWolf","Lucky","MavsMan","Moondog","PierreThePelican","Raptor","Rocky","Rumble","Slamson","Spike","SpursCoyote","Squatch","Stuff","SuperMascot","Thunder","Timberwolf","Turbo"}

MascotTab:CreateButton({Name = "UNLOCK ALL MASCOTS", Callback = function()
    for _, name in ipairs(mascotNames) do
        fireAllMatching({"mascot", "unlock"}, name)
        local inv = LocalPlayer:FindFirstChild("Mascots") or LocalPlayer:FindFirstChild("Inventory") or LocalPlayer:FindFirstChild("OwnedMascots")
        if inv and not inv:FindFirstChild(name) then
            local v = Instance.new("StringValue"); v.Name = name; v.Value = "Unlocked"; v.Parent = inv
        end
        task.wait(0.01)
    end
    Rayfield:Notify({Title = "Done", Content = "Unlocked all mascots", Duration = 3, Image = "checkmark"})
end})

MascotTab:CreateDropdown({Name = "Equip Mascot", Options = mascotNames, CurrentOption = {"None"}, MultipleOptions = false, Flag = "EquipMascot", Callback = function(O) if O[1] ~= "None" then fireAllMatching({"mascot", "equip"}, O[1]); Rayfield:Notify({Title = "Equipped", Content = O[1], Duration = 2, Image = "checkmark"}) end end})

-- ==========================================
-- STATS TAB
-- ==========================================
local StatsTab = Window:CreateTab("Stats", "chart")
StatsTab:CreateSection("Win/Loss Modifier")

StatsTab:CreateInput({Name = "Wins", CurrentValue = "", PlaceholderText = "Enter wins", RemoveTextAfterFocusLost = false, Flag = "WinsInput", Callback = function(T) _G.DWins = tonumber(T) end})
StatsTab:CreateInput({Name = "Losses", CurrentValue = "", PlaceholderText = "Enter losses", RemoveTextAfterFocusLost = false, Flag = "LossesInput", Callback = function(T) _G.DLosses = tonumber(T) end})

StatsTab:CreateButton({Name = "APPLY STATS", Callback = function()
    local w, l = _G.DWins, _G.DLosses
    if not (w and l) then Rayfield:Notify({Title = "Error", Content = "Enter valid numbers", Duration = 3, Image = "xmark"}); return end
    fireAllMatching({"stat", "win", "loss", "record"}, {Wins = w, Losses = l})
    fireAllMatching({"stat", "win", "loss", "record"}, w, l)
    local ls = LocalPlayer:FindFirstChild("leaderstats")
    if ls then for _, v in ipairs(ls:GetChildren()) do if v:IsA("IntValue") and (v.Name:lower():find("win")) then v.Value = w elseif v:IsA("IntValue") and (v.Name:lower():find("loss")) then v.Value = l end end end
    local pd = LocalPlayer:FindFirstChild("PlayerData") or LocalPlayer:FindFirstChild("Stats") or LocalPlayer:FindFirstChild("Data")
    if pd then for _, v in ipairs(pd:GetDescendants()) do if v:IsA("IntValue") and (v.Name:lower():find("win")) then v.Value = w elseif v:IsA("IntValue") and (v.Name:lower():find("loss")) then v.Value = l end end end
    Rayfield:Notify({Title = "Stats Applied", Content = "Wins: "..w.." | Losses: "..l, Duration = 3, Image = "checkmark"})
end})

-- ==========================================
-- TELEPORTS TAB
-- ==========================================
local TeleportTab = Window:CreateTab("Teleports", "map")
TeleportTab:CreateSection("Court Positions")

local tps = {
    ["Under Basket (Score)"] = Vector3.new(0, 4, -2),
    ["3PT Top"] = Vector3.new(0, 4, 22),
    ["3PT Left Wing"] = Vector3.new(-20, 4, 8),
    ["3PT Right Wing"] = Vector3.new(20, 4, 8),
    ["3PT Left Corner"] = Vector3.new(-24, 4, -10),
    ["3PT Right Corner"] = Vector3.new(24, 4, -10),
    ["Free Throw Line"] = Vector3.new(0, 4, 12),
    ["Half Court"] = Vector3.new(0, 4, 0),
    ["Center Logo"] = Vector3.new(0, 4, 30),
    ["Opponent Basket"] = Vector3.new(0, 4, -50),
}
for name, pos in pairs(tps) do
    TeleportTab:CreateButton({Name = name, Callback = function() local c = LocalPlayer.Character; if c and c:FindFirstChild("HumanoidRootPart") then c.HumanoidRootPart.CFrame = CFrame.new(pos) end end})
end

-- ==========================================
-- BALL TAB
-- ==========================================
local BallTab = Window:CreateTab("Ball", "circle")
BallTab:CreateSection("Ball Control")

BallTab:CreateToggle({Name = "Teleport Ball to You", CurrentValue = false, Flag = "BallTP", Callback = function(V) _G.BallTP = V end})
BallTab:CreateToggle({Name = "Auto Dribble", CurrentValue = false, Flag = "AutoDribble", Callback = function(V) _G.AutoDribble = V end})

BallTab:CreateButton({Name = "Force Steal Ball (NOW)", Callback = function()
    fireAllMatching({"steal", "reach", "swipe"})
    local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
    if ball and ball:IsA("BasePart") then
        local c = LocalPlayer.Character
        if c then
            local hrp = c:FindFirstChild("HumanoidRootPart")
            if hrp then ball.CFrame = hrp.CFrame * CFrame.new(0, -2, 0) end
        end
    end
end})

BallTab:CreateButton({Name = "Force Make Basket", Callback = function()
    local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
    local hoop = Workspace:FindFirstChild("Hoop") or Workspace:FindFirstChild("Basket") or Workspace:FindFirstChild("Rim")
    if ball and hoop and ball:IsA("BasePart") then
        ball.CFrame = hoop.CFrame * CFrame.new(0, -3, 0)
        ball.Velocity = Vector3.new(0, -50, 0)
    end
end})

-- ==========================================
-- MOVEMENT TAB
-- ==========================================
local MoveTab = Window:CreateTab("Movement", "walking")
MoveTab:CreateSection("Speed & Jump")

MoveTab:CreateToggle({Name = "Speed Boost", CurrentValue = false, Flag = "SpeedBoost", Callback = function(V) _G.SpeedEnabled = V; local c = LocalPlayer.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h.WalkSpeed = V and _G.SpeedVal or 16 end end end})
MoveTab:CreateSlider({Name = "Walk Speed", Range = {16, 150}, Increment = 1, Suffix = "", CurrentValue = 30, Flag = "SpeedSlider", Callback = function(V) _G.SpeedVal = V; if _G.SpeedEnabled then local c = LocalPlayer.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h.WalkSpeed = V end end end end})
MoveTab:CreateToggle({Name = "Infinite Jump", CurrentValue = false, Flag = "InfJump", Callback = function(V) _G.InfJump = V end})
MoveTab:CreateSlider({Name = "Jump Power", Range = {50, 400}, Increment = 10, Suffix = "", CurrentValue = 100, Flag = "JumpPower", Callback = function(V) _G.JumpVal = V; local c = LocalPlayer.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h.JumpPower = V end end end})
MoveTab:CreateToggle({Name = "Fly", CurrentValue = false, Flag = "Fly", Callback = function(V) _G.FlyOn = V end})
MoveTab:CreateSlider({Name = "Fly Speed", Range = {20, 250}, Increment = 10, Suffix = "", CurrentValue = 50, Flag = "FlySpeed", Callback = function(V) _G.FlyVal = V end})
MoveTab:CreateToggle({Name = "NoClip", CurrentValue = false, Flag = "NoClip", Callback = function(V) _G.NoClipOn = V; local c = LocalPlayer.Character; if c then for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = not V end end end end})

-- ==========================================
-- WORLD TAB
-- ==========================================
local WorldTab = Window:CreateTab("World", "globe")
WorldTab:CreateSection("World Mods")

WorldTab:CreateToggle({Name = "God Mode (Anti-Kill)", CurrentValue = false, Flag = "GodMode", Callback = function(V) _G.GodMode = V end})
WorldTab:CreateToggle({Name = "Invisible", CurrentValue = false, Flag = "Invisible", Callback = function(V) _G.Invisible = V; local c = LocalPlayer.Character; if c then for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") and p.Transparency < 1 then p.Transparency = V and 1 or 0 end end end end})
WorldTab:CreateToggle({Name = "Full Bright", CurrentValue = false, Flag = "FullBright", Callback = function(V) _G.FullBright = V; if V then game.Lighting.Brightness = 3; game.Lighting.ClockTime = 14; game.Lighting.FogEnd = 9999 else game.Lighting.Brightness = 1; game.Lighting.ClockTime = 14; game.Lighting.FogEnd = 500 end end})
WorldTab:CreateToggle({Name = "No Fog", CurrentValue = false, Flag = "NoFog", Callback = function(V) _G.NoFog = V; game.Lighting.FogEnd = V and 99999 or 500 end})

-- ==========================================
-- SETTINGS TAB
-- ==========================================
local SettingsTab = Window:CreateTab("Settings", "settings")
SettingsTab:CreateSection("Server")

SettingsTab:CreateButton({Name = "Rejoin Server", Callback = function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end})
SettingsTab:CreateButton({Name = "Server Hop", Callback = function()
    pcall(function()
        local list = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
        local servers = {}
        for _, v in ipairs(list.data) do if v.playing < v.maxPlayers and v.id ~= game.JobId then table.insert(servers, v.id) end end
        if #servers > 0 then game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, servers[math.random(1,#servers)], LocalPlayer) end
    end)
end})
SettingsTab:CreateButton({Name = "Destroy UI", Callback = function() Rayfield:Destroy() end})
SettingsTab:CreateLabel({Name = "Gigglesaures15 | v3 Complete"})

-- ==========================================
-- ==========================================
-- === ALL CORE LOOPS BELOW ===
-- ==========================================
-- ==========================================

-- Auto Green Release
spawn(function()
    while task.wait() do
        if not _G.AutoGreen then task.wait(0.1); continue end
        local meter = LocalPlayer.PlayerGui:FindFirstChild("ShootingMeter", true) or LocalPlayer.PlayerGui:FindFirstChild("ShotMeter", true) or LocalPlayer.PlayerGui:FindFirstChild("Meter", true)
        if meter and meter.Visible then
            local bar = meter:FindFirstChild("Bar") or meter:FindFirstChild("Fill") or meter:FindFirstChild("Indicator")
            local zone = meter:FindFirstChild("GreenZone") or meter:FindFirstChild("SweetSpot") or meter:FindFirstChild("Green") or meter:FindFirstChild("Perfect")
            if bar and zone then
                local dist = math.abs(bar.AbsolutePosition.Y - zone.AbsolutePosition.Y)
                if dist <= (_G.GreenMs / 1000 * 300) then
                    fireAllMatching({"shoot", "shot", "release", "fire"})
                end
            end
        end
        task.wait(0.016)
    end
end)

-- Auto Guard
spawn(function()
    while task.wait(0.15) do
        if not _G.AutoGuard then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local or2 = p.Character:FindFirstChild("HumanoidRootPart")
                local ball = p.Character:FindFirstChild("Basketball") or p.Character:FindFirstChild("BallAttachment")
                if or2 and ball and (mr.Position - or2.Position).Magnitude < _G.GuardDist then
                    fireAllMatching({"guard", "defend"}, true)
                    break
                end
            end
        end
    end
end)

-- Auto Block
spawn(function()
    while task.wait(0.12) do
        if not _G.AutoBlock then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
        if not ball or not ball:IsA("BasePart") then continue end
        if ball.Velocity.Y > 5 and (mr.Position - ball.Position).Magnitude < _G.BlockDist then
            fireAllMatching({"block", "contest"})
        end
    end
end)

-- Auto Steal
spawn(function()
    while task.wait(0.12) do
        if not _G.AutoSteal then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local or2 = p.Character:FindFirstChild("HumanoidRootPart")
                local ball = p.Character:FindFirstChild("Basketball") or p.Character:FindFirstChild("BallAttachment")
                if or2 and ball and (mr.Position - or2.Position).Magnitude <= _G.StealDist then
                    fireAllMatching({"steal", "reach", "swipe"})
                    break
                end
            end
        end
    end
end)

-- Auto Rebound
spawn(function()
    while task.wait(0.08) do
        if not _G.AutoRebound then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
        if ball and ball:IsA("BasePart") and ball.Velocity.Y < -3 and ball.Position.Y > 3 then
            local dist = (mr.Position - ball.Position).Magnitude
            if dist < _G.ReboundDist then
                mr.CFrame = CFrame.new(ball.Position + Vector3.new(0, 2, 0))
                fireAllMatching({"jump", "hop"})
            end
        end
    end
end)

-- Auto Pass
spawn(function()
    while task.wait(0.3) do
        if not _G.AutoPass then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        if not (c:FindFirstChild("Basketball") or c:FindFirstChild("BallAttachment")) then continue end
        local nearest, nearDist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local tr = p.Character:FindFirstChild("HumanoidRootPart")
                if tr and not (p.Character:FindFirstChild("Basketball") or p.Character:FindFirstChild("BallAttachment")) then
                    local d = (mr.Position - tr.Position).Magnitude
                    if d < nearDist then nearDist = d; nearest = p end
                end
            end
        end
        if nearest and nearDist < 35 then fireAllMatching({"pass"}, nearest) end
    end
end)

-- Auto Score
spawn(function()
    while task.wait(0.5) do
        if not _G.AutoScore then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        if not (c:FindFirstChild("Basketball") or c:FindFirstChild("BallAttachment")) then continue end
        -- Find opponent hoop
        local hoop = Workspace:FindFirstChild("Hoop") or Workspace:FindFirstChild("Basket") or Workspace:FindFirstChild("Hoop1") or Workspace:FindFirstChild("OpponentHoop")
        if not hoop then
            for _, v in ipairs(Workspace:GetDescendants()) do if v:IsA("BasePart") and (v.Name:lower():find("hoop") or v.Name:lower():find("rim") or v.Name:lower():find("basket")) then hoop = v; break end end
        end
        if hoop then
            local target = hoop.Position
            if target.Z > 0 then target = Vector3.new(0, target.Y, -2) end
            mr.CFrame = CFrame.new(target + Vector3.new(0, -1, 0))
            fireAllMatching({"shoot", "shot", "dunk"})
            task.wait(0.5)
        end
    end
end)

-- Auto Alley-Oop
spawn(function()
    while task.wait(0.3) do
        if not _G.AutoAlley then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local mr = c:FindFirstChild("HumanoidRootPart"); if not mr then continue end
        local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
        if ball and ball:IsA("BasePart") and ball.Velocity.Y > 10 then
            local dist = (mr.Position - ball.Position).Magnitude
            if dist < 30 then
                mr.CFrame = CFrame.new(ball.Position + Vector3.new(0, 1, 0))
                fireAllMatching({"jump", "catch", "alley"})
            end
        end
    end
end)

-- Ball Teleport to You
spawn(function()
    while task.wait(0.2) do
        if not _G.BallTP then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local hrp = c:FindFirstChild("HumanoidRootPart"); if not hrp then continue end
        local ball = Workspace:FindFirstChild("Ball") or Workspace:FindFirstChild("Basketball")
        if ball and ball:IsA("BasePart") and not (c:FindFirstChild("Basketball") or c:FindFirstChild("BallAttachment")) then
            ball.CFrame = hrp.CFrame * CFrame.new(0, -2, 0)
        end
    end
end)

-- Auto Dribble
spawn(function()
    while task.wait(0.4) do
        if not _G.AutoDribble then continue end
        local c = LocalPlayer.Character; if not c then continue end
        if c:FindFirstChild("Basketball") or c:FindFirstChild("BallAttachment") then
            fireAllMatching({"dribble", "bounce"})
        end
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if _G.InfJump then
        local c = LocalPlayer.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end
    end
end)

-- God Mode
spawn(function()
    while task.wait(0.5) do
        if not _G.GodMode then continue end
        local c = LocalPlayer.Character; if not c then continue end
        local h = c:FindFirstChild("Humanoid"); if h then h.Health = h.MaxHealth end
    end
end)

-- Character Added
LocalPlayer.CharacterAdded:Connect(function(c)
    task.wait(0.3)
    local h = c:WaitForChild("Humanoid")
    if _G.SpeedEnabled then h.WalkSpeed = _G.SpeedVal end
    h.JumpPower = _G.JumpVal
    if _G.NoClipOn then for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end
    if _G.Invisible then for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.Transparency = 1 end end end
    if _G.GodMode then h.Health = h.MaxHealth end
end)

-- Fly System
spawn(function()
    local flyConn = nil
    local wasFly = false
    while task.wait(0.5) do
        if _G.FlyOn and not wasFly then
            local c = LocalPlayer.Character; if not c then continue end
            local root = c:FindFirstChild("HumanoidRootPart"); local hum = c:FindFirstChild("Humanoid")
            if root and hum then
                local gyro = Instance.new("BodyGyro"); gyro.P = 9e4; gyro.maxTorque = Vector3.new(9e9,9e9,9e9); gyro.Parent = root
                local bv = Instance.new("BodyVelocity"); bv.MaxForce = Vector3.new(9e9,9e9,9e9); bv.Parent = root
                hum.PlatformStand = true
                if flyConn then flyConn:Disconnect() end
                flyConn = RunService.RenderStepped:Connect(function()
                    if not _G.FlyOn or not root.Parent then gyro:Destroy(); bv:Destroy(); if hum then hum.PlatformStand = false end; flyConn:Disconnect(); return end
                    gyro.CFrame = Workspace.CurrentCamera.CFrame
                    local dir = Vector3.new()
                    local mv = hum.MoveDirection
                    if mv.Magnitude > 0 then dir = Workspace.CurrentCamera.CFrame.LookVector * mv.Z + Workspace.CurrentCamera.CFrame.RightVector * mv.X end
                    if hum.Jump then dir = dir + Vector3.new(0,1,0) end
                    bv.Velocity = dir.Magnitude > 0 and dir.Unit * _G.FlyVal or Vector3.new(0,0,0)
                end)
            end
        elseif not _G.FlyOn and wasFly then
            if flyConn then flyConn:Disconnect(); flyConn = nil end
            local c = LocalPlayer.Character
            if c then
                local hum = c:FindFirstChild("Humanoid"); if hum then hum.PlatformStand = false end
                local root = c:FindFirstChild("HumanoidRootPart")
                if root then for _, o in ipairs(root:GetChildren()) do if o:IsA("BodyGyro") or o:IsA("BodyVelocity") then o:Destroy() end end end
            end
        end
        wasFly = _G.FlyOn
    end
end)

-- Final notification
Rayfield:Notify({Title = "ALL FEATURES LOADED", Content = "Auto, Mascots, Stats, Teleports, Ball, Movement, World", Duration = 5, Image = "checkmark"})

-- Rayfield UI Library loaded from external source
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Window creation
local Window = Rayfield:CreateWindow({
    Name = "NBA Champions | Ultimate Exploit Hub",
    Icon = "basketball",
    LoadingTitle = "NBA Champions Script",
    LoadingSubtitle = "by Vrex Hub",
    Theme = "DarkBlue",
    
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "NBACHampsConfig",
        FileName = "NBASettings"
    },
    
    Discord = {
        Enabled = false,
        Invite = "",
        RememberJoins = true
    },
    
    KeySystem = false,
    KeySettings = {
        Title = "Key System",
        Subtitle = "Key Verification",
        Note = "No key required",
        FileName = "NBAKeys",
        SaveKey = false,
        GrabKeyFromSite = false,
        Key = {"free"}
    }
})

-- Main Tab
local MainTab = Window:CreateTab("Main", "swords")
local MainSection = MainTab:CreateSection("Core Features")

-- Auto Green Toggle
local AutoGreenToggle = MainTab:CreateToggle({
    Name = "Auto Green Release",
    CurrentValue = false,
    Flag = "AutoGreen",
    Callback = function(Value)
        _G.AutoGreenEnabled = Value
    end
})

-- Auto Guard Toggle
local AutoGuardToggle = MainTab:CreateToggle({
    Name = "Auto Guard",
    CurrentValue = false,
    Flag = "AutoGuard",
    Callback = function(Value)
        _G.AutoGuardEnabled = Value
    end
})

-- Auto Block Toggle
local AutoBlockToggle = MainTab:CreateToggle({
    Name = "Auto Block",
    CurrentValue = false,
    Flag = "AutoBlock",
    Callback = function(Value)
        _G.AutoBlockEnabled = Value
    end
})

-- Auto Steal Toggle (bonus)
local AutoStealToggle = MainTab:CreateToggle({
    Name = "Auto Steal",
    CurrentValue = false,
    Flag = "AutoSteal",
    Callback = function(Value)
        _G.AutoStealEnabled = Value
    end
})

-- Auto Rebound Toggle (bonus)
local AutoReboundToggle = MainTab:CreateToggle({
    Name = "Auto Rebound",
    CurrentValue = false,
    Flag = "AutoRebound",
    Callback = function(Value)
        _G.AutoReboundEnabled = Value
    end
})

-- Mascots Tab
local MascotTab = Window:CreateTab("Mascots", "shirt")
local MascotSection = MascotTab:CreateSection("Unlock Mascots")

local UnlockMascotsButton = MascotTab:CreateButton({
    Name = "Unlock All Mascots",
    Callback = function()
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local RemoteFolder = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:FindFirstChild("Events")
        local MascotRemote = RemoteFolder and (RemoteFolder:FindFirstChild("UnlockMascot") or RemoteFolder:FindFirstChild("MascotEvent"))
        
        local mascotList = {
            "BennyTheBull", "Bango", "BernieBrewer", "Blaze", "Boomer",
            "BrutusBuckeye", "Burnie", "Champ", "Chance", "Clutch",
            "ClydeDrexler", "Coyote", "Crunch", "Diesel", "DunkingChamp",
            "Franklin", "GMan", "Grizz", "HarryTheHawk", "Hooper",
            "Hugo", "JackNicholson", "JazzBear", "KCAWolf", "Lucky",
            "MavsMan", "Moondog", "PierreThePelican", "Raptor", "Rocky",
            "Rumble", "Slamson", "Spike", "SpursCoyote", "Squatch",
            "Stuff", "SuperMascot", "Thunder", "Timberwolf", "Turbo"
        }
        
        for _, mascotName in ipairs(mascotList) do
            if MascotRemote then
                MascotRemote:FireServer("Unlock", mascotName)
            end
            local MascotFolder = LocalPlayer:FindFirstChild("Mascots") or LocalPlayer:FindFirstChild("Inventory")
            if MascotFolder then
                local existing = MascotFolder:FindFirstChild(mascotName)
                if not existing then
                    local mascotEntry = Instance.new("StringValue")
                    mascotEntry.Name = mascotName
                    mascotEntry.Value = "Unlocked"
                    mascotEntry.Parent = MascotFolder
                end
            end
            task.wait(0.02)
        end
        
        Rayfield:Notify({
            Title = "Mascots Unlocked",
            Content = "All 40 mascots have been unlocked",
            Duration = 3,
            Image = "checkmark"
        })
    end
})

-- Stats Tab
local StatsTab = Window:CreateTab("Stats", "chart")
local StatsSection = StatsTab:CreateSection("Modify Wins/Losses")

local WinsInput = StatsTab:CreateInput({
    Name = "Wins Amount",
    CurrentValue = "",
    PlaceholderText = "Enter wins number",
    RemoveTextAfterFocusLost = false,
    Flag = "WinsInput",
    Callback = function(Text)
        _G.DesiredWins = tonumber(Text)
    end
})

local LossesInput = StatsTab:CreateInput({
    Name = "Losses Amount",
    CurrentValue = "",
    PlaceholderText = "Enter losses number",
    RemoveTextAfterFocusLost = false,
    Flag = "LossesInput",
    Callback = function(Text)
        _G.DesiredLosses = tonumber(Text)
    end
})

local ApplyStatsButton = StatsTab:CreateButton({
    Name = "Apply Stats",
    Callback = function()
        local wins = _G.DesiredWins
        local losses = _G.DesiredLosses
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local RemoteFolder = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:FindFirstChild("Events")
        local StatChangeRemote = RemoteFolder and (RemoteFolder:FindFirstChild("UpdateStats") or RemoteFolder:FindFirstChild("StatEvent"))
        
        if wins and losses then
            if StatChangeRemote then
                StatChangeRemote:FireServer({
                    Wins = wins,
                    Losses = losses,
                    WinStreak = wins,
                    TotalGames = wins + losses
                })
            end
            
            local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
            if leaderstats then
                local winsStat = leaderstats:FindFirstChild("Wins") or leaderstats:FindFirstChild("WinCount")
                local lossesStat = leaderstats:FindFirstChild("Losses") or leaderstats:FindFirstChild("LossCount")
                if winsStat and winsStat:IsA("IntValue") then
                    winsStat.Value = wins
                end
                if lossesStat and lossesStat:IsA("IntValue") then
                    lossesStat.Value = losses
                end
            end
            
            local PlayerData = LocalPlayer:FindFirstChild("PlayerData") or LocalPlayer:FindFirstChild("Stats")
            if PlayerData then
                local winsData = PlayerData:FindFirstChild("Wins") or PlayerData:FindFirstChild("TotalWins")
                local lossesData = PlayerData:FindFirstChild("Losses") or PlayerData:FindFirstChild("TotalLosses")
                if winsData then winsData.Value = wins end
                if lossesData then lossesData.Value = losses end
            end
            
            Rayfield:Notify({
                Title = "Stats Updated",
                Content = "Wins: " .. wins .. " | Losses: " .. losses,
                Duration = 3,
                Image = "checkmark"
            })
        else
            Rayfield:Notify({
                Title = "Error",
                Content = "Please enter valid numbers",
                Duration = 3,
                Image = "xmark"
            })
        end
    end
})

-- Teleports Tab
local TeleportTab = Window:CreateTab("Teleports", "map")
local TeleportSection = TeleportTab:CreateSection("Court Positions")

local teleportLocations = {
    ["Half Court"] = CFrame.new(0, 3, 0),
    ["Three Point Line Left"] = CFrame.new(-20, 3, 5),
    ["Three Point Line Right"] = CFrame.new(20, 3, 5),
    ["Three Point Line Top"] = CFrame.new(0, 3, 22),
    ["Under Basket"] = CFrame.new(0, 3, -5),
    ["Baseline Left"] = CFrame.new(-25, 3, -5),
    ["Baseline Right"] = CFrame.new(25, 3, -5),
    ["Free Throw Line"] = CFrame.new(0, 3, 10),
    ["Paint Area"] = CFrame.new(0, 3, 2),
    ["Corner Three Left"] = CFrame.new(-22, 3, -10),
    ["Corner Three Right"] = CFrame.new(22, 3, -10),
}

for locationName, cframe in pairs(teleportLocations) do
    TeleportTab:CreateButton({
        Name = locationName,
        Callback = function()
            local LocalPlayer = game:GetService("Players").LocalPlayer
            local character = LocalPlayer.Character
            if character and character:FindFirstChild("HumanoidRootPart") then
                character.HumanoidRootPart.CFrame = cframe
            end
        end
    })
end

-- Settings Tab
local SettingsTab = Window:CreateTab("Settings", "settings")
local SettingsSection = SettingsTab:CreateSection("Configuration")

SettingsTab:CreateButton({
    Name = "Destroy UI",
    Callback = function()
        Rayfield:Destroy()
    end
})

SettingsTab:CreateButton({
    Name = "Rejoin Server",
    Callback = function()
        local ts = game:GetService("TeleportService")
        local players = game:GetService("Players")
        ts:TeleportToPlaceInstance(game.PlaceId, game.JobId, players.LocalPlayer)
    end
})

SettingsTab:CreateLabel({
    Name = "Script by Vrex | Rayfield UI"
})

-- ==========================================
-- MAIN SCRIPT EXECUTION
-- ==========================================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Initialize globals
_G.AutoGreenEnabled = false
_G.AutoGuardEnabled = false
_G.AutoBlockEnabled = false
_G.AutoStealEnabled = false
_G.AutoReboundEnabled = false

-- Find remotes
local RemoteFolder = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:FindFirstChild("Events")
local GameActionRemote = RemoteFolder and (RemoteFolder:FindFirstChild("GameAction") or RemoteFolder:FindFirstChild("ServerEvent"))
local BlockRemote = RemoteFolder and (RemoteFolder:FindFirstChild("BlockEvent") or RemoteFolder:FindFirstChild("ActionEvent"))
local StealRemote = RemoteFolder and (RemoteFolder:FindFirstChild("StealEvent") or RemoteFolder:FindFirstChild("Steal"))

-- Auto Green Release System
RunService.RenderStepped:Connect(function(deltaTime)
    if not _G.AutoGreenEnabled then return end
    
    local ShootingMeter = LocalPlayer.PlayerGui:FindFirstChild("ShootingMeter", true) or
                          LocalPlayer.PlayerGui:FindFirstChild("ShotMeter", true)
    
    if ShootingMeter and ShootingMeter.Visible then
        local MeterBar = ShootingMeter:FindFirstChild("Bar") or ShootingMeter:FindFirstChild("Fill")
        local GreenZone = ShootingMeter:FindFirstChild("GreenZone") or ShootingMeter:FindFirstChild("SweetSpot")
        
        if MeterBar and GreenZone then
            local barPos = MeterBar.AbsolutePosition.Y
            local greenPos = GreenZone.AbsolutePosition.Y
            local distance = math.abs(barPos - greenPos)
            
            if distance <= 15 then
                if GameActionRemote then
                    GameActionRemote:FireServer("ShotRelease", true)
                end
                VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            end
        end
    end
end)

-- Auto Guard System
RunService.RenderStepped:Connect(function()
    if not _G.AutoGuardEnabled then return end
    local character = LocalPlayer.Character
    if not character then return end
    
    local nearestOpponent = nil
    local nearestDistance = 10
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local oppRoot = player.Character:FindFirstChild("HumanoidRootPart")
            local myRoot = character:FindFirstChild("HumanoidRootPart")
            if oppRoot and myRoot then
                local dist = (oppRoot.Position - myRoot.Position).Magnitude
                local hasBall = player.Character:FindFirstChild("Basketball") or player.Character:FindFirstChild("BallAttachment")
                if dist < nearestDistance and hasBall then
                    nearestDistance = dist
                    nearestOpponent = player.Character
                end
            end
        end
    end
    
    if nearestOpponent then
        if GameActionRemote then
            GameActionRemote:FireServer("GuardActivate", true)
        end
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game)
    else
        if GameActionRemote then
            GameActionRemote:FireServer("GuardActivate", false)
        end
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
    end
end)

-- Auto Block System
RunService.RenderStepped:Connect(function()
    if not _G.AutoBlockEnabled then return end
    local character = LocalPlayer.Character
    if not character then return end
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local oppChar = player.Character
            local ball = oppChar:FindFirstChild("Basketball") or workspace:FindFirstChild("Ball")
            if ball and ball:IsA("BasePart") then
                local velocity = ball.Velocity
                if velocity.Y > 10 then
                    local myRoot = character:FindFirstChild("HumanoidRootPart")
                    local ballPos = ball.Position
                    if myRoot and (myRoot.Position - ballPos).Magnitude <= 6 then
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
                        task.wait(0.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
                        if BlockRemote then
                            BlockRemote:FireServer()
                        end
                    end
                end
            end
        end
    end
end)

-- Auto Steal System
RunService.RenderStepped:Connect(function()
    if not _G.AutoStealEnabled then return end
    local character = LocalPlayer.Character
    if not character then return end
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local oppChar = player.Character
            local ball = oppChar:FindFirstChild("Basketball") or oppChar:FindFirstChild("BallAttachment")
            local myRoot = character:FindFirstChild("HumanoidRootPart")
            local oppRoot = oppChar:FindFirstChild("HumanoidRootPart")
            if ball and myRoot and oppRoot then
                local dist = (myRoot.Position - oppRoot.Position).Magnitude
                if dist <= 4 then
                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                    task.wait(0.1)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                    if StealRemote then
                        StealRemote:FireServer()
                    end
                end
            end
        end
    end
end)

-- Auto Rebound System
RunService.RenderStepped:Connect(function()
    if not _G.AutoReboundEnabled then return end
    local character = LocalPlayer.Character
    if not character then return end
    
    local ball = workspace:FindFirstChild("Ball") or workspace:FindFirstChild("Basketball")
    if ball and ball:IsA("BasePart") then
        local myRoot = character:FindFirstChild("HumanoidRootPart")
        if myRoot then
            local velocity = ball.Velocity
            local isDescending = velocity.Y < -5
            local dist = (myRoot.Position - ball.Position).Magnitude
            
            if isDescending and dist < 15 then
                myRoot.CFrame = CFrame.new(ball.Position + Vector3.new(0, 0, 0))
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                task.wait(0.05)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
            end
        end
    end
end)

-- Notify on load
Rayfield:Notify({
    Title = "Script Loaded",
    Content = "NBA Champions script is ready",
    Duration = 4,
    Image = "basketball"
})

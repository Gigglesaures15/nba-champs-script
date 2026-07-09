local p=game.Players.LocalPlayer
local u=game.ReplicatedStorage
local w=game.Workspace
local r={}
for _,v in ipairs(u:GetDescendants())do if v:IsA("RemoteEvent")then r[v.Name:lower()]=v end end

local g=Instance.new("ScreenGui",p.PlayerGui)
local m=Instance.new("Frame",g)
m.Size=UDim2.new(0,220,0,380)
m.Position=UDim2.new(0.01,0,0.1,0)
m.BackgroundColor3=Color3.fromRGB(20,20,20)
m.Draggable=true
m.Active=true

local t=Instance.new("TextLabel",m)
t.Size=UDim2.new(1,0,0,28)
t.BackgroundColor3=Color3.fromRGB(200,50,0)
t.Text="NBA"
t.TextColor3=Color3.new(1,1,1)
t.Font=Enum.Font.SourceSansBold
t.TextSize=14

local s=Instance.new("ScrollingFrame",m)
s.Size=UDim2.new(1,0,1,-28)
s.Position=UDim2.new(0,0,0,28)
s.CanvasSize=UDim2.new(0,0,0,800)
s.ScrollBarThickness=4
s.BackgroundTransparency=1

local l=Instance.new("UIListLayout",s)
l.Padding=UDim.new(0,2)

function T(n,f)
 local fr=Instance.new("Frame",s)
 fr.Size=UDim2.new(1,-10,0,28)
 fr.BackgroundColor3=Color3.fromRGB(30,30,30)
 local b=Instance.new("TextButton",fr)
 b.Size=UDim2.new(0,45,1,0)
 b.BackgroundColor3=Color3.fromRGB(150,0,0)
 b.Text="OFF"
 b.TextColor3=Color3.new(1,1,1)
 b.Font=Enum.Font.SourceSansBold
 b.TextSize=11
 local lb=Instance.new("TextLabel",fr)
 lb.Size=UDim2.new(1,-48,1,0)
 lb.Position=UDim2.new(0,48,0,0)
 lb.BackgroundTransparency=1
 lb.Text=n
 lb.TextColor3=Color3.new(1,1,1)
 lb.Font=Enum.Font.SourceSans
 lb.TextSize=11
 lb.TextXAlignment=Enum.TextXAlignment.Left
 local o=false
 b.MouseButton1Click:Connect(function()
  o=not o
  b.BackgroundColor3=o and Color3.fromRGB(0,140,0)or Color3.fromRGB(150,0,0)
  b.Text=o and"ON"or"OFF"
  f(o)
 end)
end

function B(n,f)
 local b=Instance.new("TextButton",s)
 b.Size=UDim2.new(1,-10,0,28)
 b.BackgroundColor3=Color3.fromRGB(50,50,50)
 b.Text=n
 b.TextColor3=Color3.new(1,1,1)
 b.Font=Enum.Font.SourceSansBold
 b.TextSize=11
 b.MouseButton1Click:Connect(f)
end

function F(k,...)
 for n,v in pairs(r)do if n:find(k:lower())then pcall(function()v:FireServer(...)end)end end
end

T("Auto Green",function(v)_G.AG=v end)
T("Auto Guard",function(v)_G.AD=v end)
T("Auto Block",function(v)_G.AB=v end)
T("Auto Steal",function(v)_G.AS=v end)
T("Auto Rebound",function(v)_G.AR=v end)

B("UNLOCK MASCOTS",function()
 for _,n in ipairs({"Benny","Bango","Blaze","Champ","Chance","Clutch","Crunch","Diesel","Franklin","Grizz","Hooper","Hugo","Lucky","Raptor","Rocky","Rumble","Slamson","Spike","Squatch","Stuff","Thunder","Turbo"})do
  F("mascot",n)F("unlock",n)task.wait()
 end
end)

B("TELEPORT BASKET",function()
 local c=p.Character;if c and c:FindFirstChild("HumanoidRootPart")then c.HumanoidRootPart.CFrame=CFrame.new(0,4,-2)end
end)
B("TELEPORT 3PT",function()
 local c=p.Character;if c and c:FindFirstChild("HumanoidRootPart")then c.HumanoidRootPart.CFrame=CFrame.new(0,4,22)end
end)

T("Speed",function(v)_G.SP=v;local c=p.Character;if c then c.Humanoid.WalkSpeed=v and 40 or 16 end end)
T("Fly",function(v)_G.FL=v end)
T("NoClip",function(v)local c=p.Character;if c then for _,x in ipairs(c:GetDescendants())do if x:IsA("BasePart")then x.CanCollide=not v end end end end)
T("God Mode",function(v)_G.GM=v end)

B("DESTROY UI",function()g:Destroy()end)

spawn(function()while task.wait(0.02)do if not _G.AG then task.wait(0.2)else local m=p.PlayerGui:FindFirstChild("ShootingMeter",true)or p.PlayerGui:FindFirstChild("ShotMeter",true)if m and m.Visible then local a=m:FindFirstChild("Bar")or m:FindFirstChild("Fill")local z=m:FindFirstChild("GreenZone")or m:FindFirstChild("Green")if a and z and math.abs(a.AbsolutePosition.Y-z.AbsolutePosition.Y)<25 then F("shoot")F("shot")end end end end end)
spawn(function()while task.wait(0.15)do if _G.AD then local c=p.Character;if c then local r=c:FindFirstChild("HumanoidRootPart")if r then for _,pl in ipairs(game.Players:GetPlayers())do if pl~=p and pl.Character then local r2=pl.Character:FindFirstChild("HumanoidRootPart")local b=pl.Character:FindFirstChild("Basketball")or pl.Character:FindFirstChild("Ball")if r2 and b and(r.Position-r2.Position).Magnitude<12 then F("guard",true)break end end end end end end end end)
spawn(function()while task.wait(0.15)do if _G.AB then local c=p.Character;if c then local r=c:FindFirstChild("HumanoidRootPart")if r then local b=w:FindFirstChild("Ball")or w:FindFirstChild("Basketball")if b and b:IsA("BasePart")and b.Velocity.Y>6 and(r.Position-b.Position).Magnitude<8 then F("block")end end end end end end)
spawn(function()while task.wait(0.15)do if _G.AS then local c=p.Character;if c then local r=c:FindFirstChild("HumanoidRootPart")if r then for _,pl in ipairs(game.Players:GetPlayers())do if pl~=p and pl.Character then local r2=pl.Character:FindFirstChild("HumanoidRootPart")local b=pl.Character:FindFirstChild("Basketball")or pl.Character:FindFirstChild("Ball")if r2 and b and(r.Position-r2.Position).Magnitude<6 then F("steal")break end end end end end end end end)
spawn(function()while task.wait(0.1)do if _G.AR then local c=p.Character;if c then local r=c:FindFirstChild("HumanoidRootPart")if r then local b=w:FindFirstChild("Ball")or w:FindFirstChild("Basketball")if b and b:IsA("BasePart")and b.Velocity.Y<-4 and b.Position.Y>3 and(r.Position-b.Position).Magnitude<20 then r.CFrame=CFrame.new(b.Position+Vector3.new(0,2,0))F("jump")end end end end end end)
spawn(function()while task.wait(0.3)do if _G.GM then local c=p.Character;if c then local h=c:FindFirstChild("Humanoid")if h then h.Health=h.MaxHealth end end end end end)
spawn(function()local cn;local wf=false;while task.wait(0.3)do if _G.FL and not wf then local c=p.Character;if c then local r=c:FindFirstChild("HumanoidRootPart")local h=c:FindFirstChild("Humanoid")if r and h then local g=Instance.new("BodyGyro",r)g.P=9e4;g.maxTorque=Vector3.new(9e9,9e9,9e9)local v=Instance.new("BodyVelocity",r)v.MaxForce=Vector3.new(9e9,9e9,9e9)h.PlatformStand=true if cn then cn:Disconnect()end cn=game.RunService.RenderStepped:Connect(function()if not _G.FL or not r.Parent then g:Destroy()v:Destroy()h.PlatformStand=false cn:Disconnect()return end g.CFrame=w.CurrentCamera.CFrame local d=Vector3.new()local mv=h.MoveDirection;if mv.Magnitude>0 then d=w.CurrentCamera.CFrame.LookVector*mv.Z+w.CurrentCamera.CFrame.RightVector*mv.X end;if h.Jump then d=d+Vector3.new(0,1,0)end;v.Velocity=d.Magnitude>0 and d.Unit*50 or Vector3.zero end)end end elseif not _G.FL and wf and cn then cn:Disconnect()cn=nil;local c=p.Character;if c then local h=c:FindFirstChild("Humanoid")if h then h.PlatformStand=false end;local r=c:FindFirstChild("HumanoidRootPart")if r then for _,o in ipairs(r:GetChildren())do if o:IsA("BodyGyro")or o:IsA("BodyVelocity")then o:Destroy()end end end end end wf=_G.FL end end)
p.CharacterAdded:Connect(function(c)task.wait(0.3)local h=c:WaitForChild("Humanoid")if _G.SP then h.WalkSpeed=40 end end)

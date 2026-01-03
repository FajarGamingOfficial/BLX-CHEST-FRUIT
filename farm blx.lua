local _O = "VastoraaGui"
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")

if _O ~= "VastoraaGui" then 
    player:Kick("Unauthorized Rename Detected!") 
    return 
end

local pN = player.DisplayName or player.Name
local aPB = false
local cF = nil
local nc = false

local _N = "\86\97\115\116\111\114\97\97\78\111\116\105\102\121"
local _G = "\86\97\115\116\111\114\97\97\71\117\105"
local _F = "\70\114\117\105\116"
local _P = "\80\117\115\104\66\111\120"
local _B = "\66\97\115\101\80\97\114\116"
local _H = "\72\97\110\100\108\101"

local function sN(m, c)
    local s = Instance.new("ScreenGui", player.PlayerGui)
    s.Name = _N
    local f = Instance.new("Frame", s)
    f.Size = UDim2.new(0, 230, 0, 55)
    f.Position = UDim2.new(1.5, 0, 0.85, 0)
    f.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    f.BackgroundTransparency = 0.1
    Instance.new("UICorner", f)
    
    local a = Instance.new("Frame", f)
    a.Size = UDim2.new(0, 4, 1, 0)
    a.BackgroundColor3 = c
    Instance.new("UICorner", a)
    
    local t = Instance.new("TextLabel", f)
    t.Size = UDim2.new(1, -15, 0.4, 0)
    t.Position = UDim2.new(0, 15, 0.1, 0)
    t.Text = "VA!STORAA | " .. pN:upper()
    t.TextColor3 = c
    t.Font = Enum.Font.GothamBold
    t.TextScaled = true
    t.BackgroundTransparency = 1
    t.TextXAlignment = Enum.TextXAlignment.Left
    
    local ct = Instance.new("TextLabel", f)
    ct.Size = UDim2.new(1, -15, 0.35, 0)
    ct.Position = UDim2.new(0, 15, 0.55, 0)
    ct.Text = m
    ct.TextColor3 = Color3.new(1, 1, 1)
    ct.Font = Enum.Font.Gotham
    ct.TextScaled = true
    ct.BackgroundTransparency = 1
    ct.TextXAlignment = Enum.TextXAlignment.Left
    
    TS:Create(f, TweenInfo.new(0.5, Enum.EasingStyle.Back), {Position = UDim2.new(1, -240, 0.85, 0)}):Play()
    task.wait(3)
    TS:Create(f, TweenInfo.new(0.5, Enum.EasingStyle.Quart), {Position = UDim2.new(1.5, 0, 0.85, 0)}):Play()
    game:GetService("Debris"):AddItem(s, 1)
end

RS.Stepped:Connect(function()
    if nc and character then
        for _, p in pairs(character:GetDescendants()) do
            if p:IsA(_B) then p.CanCollide = false end
        end
    end
end)

local g = Instance.new("ScreenGui", player.PlayerGui)
g.Name = _G
g.ResetOnSpawn = false

local mF = Instance.new("Frame", g)
mF.Size = UDim2.new(0, 240, 0, 180)
mF.Position = UDim2.new(0.5, -120, 0.5, -90)
mF.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Instance.new("UICorner", mF).CornerRadius = UDim.new(0, 15)
mF.Size = UDim2.new(0, 0, 0, 0)
TS:Create(mF, TweenInfo.new(0.6, Enum.EasingStyle.Back), {Size = UDim2.new(0, 240, 0, 180)}):Play()

local tL = Instance.new("TextLabel", mF)
tL.Size = UDim2.new(1, 0, 0.25, 0)
tL.Text = "CHEST & FRUIT"
tL.TextColor3 = Color3.fromRGB(255, 215, 0)
tL.BackgroundTransparency = 1
tL.Font = Enum.Font.GothamBold
tL.TextSize = 18

local bP = Instance.new("TextButton", mF)
bP.Size = UDim2.new(0.9, 0, 0.28, 0)
bP.Position = UDim2.new(0.05, 0, 0.32, 0)
bP.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
bP.Text = "FARM CHEST: OFF"
bP.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", bP)

local bF = Instance.new("TextButton", mF)
bF.Size = UDim2.new(0.9, 0, 0.28, 0)
bF.Position = UDim2.new(0.05, 0, 0.65, 0)
bF.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
bF.Text = "SCANNING FRUIT..."
bF.TextColor3 = Color3.fromRGB(200, 200, 200)
Instance.new("UICorner", bF)

local function dG(i)
    local d, dI, dS, sP
    i.InputBegan:Connect(function(n)
        if (n.UserInputType == Enum.UserInputType.MouseButton1 or n.UserInputType == Enum.UserInputType.Touch) then
            d = true; dS = n.Position; sP = i.Position
            n.Changed:Connect(function() if n.UserInputState == Enum.UserInputState.End then d = false end end)
        end
    end)
    UIS.InputChanged:Connect(function(n) if n == dI and d then
        local l = n.Position - dS
        i.Position = UDim2.new(sP.X.Scale, sP.X.Offset + l.X, sP.Y.Scale, sP.Y.Offset + l.Y)
    end end)
    i.InputChanged:Connect(function(n) if (n.UserInputType == Enum.UserInputType.MouseMovement or n.UserInputType == Enum.UserInputType.Touch) then dI = n end end)
end
dG(mF)

bP.MouseButton1Click:Connect(function()
    aPB = not aPB
    bP.Text = aPB and "FARM CHEST: ON" or "FARM CHEST: OFF"
    local cl = aPB and Color3.fromRGB(50, 255, 50) or Color3.fromRGB(45, 45, 45)
    TS:Create(bP, TweenInfo.new(0.3), {BackgroundColor3 = cl}):Play()
    sN("Chest Farm set to " .. tostring(aPB), cl)
end)

bF.MouseButton1Click:Connect(function()
    if cF and cF:FindFirstChild(_H) then
        sN("Teleporting to Fruit...", Color3.fromRGB(50, 255, 50))
        nc = true
        local o = character.HumanoidRootPart.CFrame
        character.HumanoidRootPart.CFrame = cF.Handle.CFrame
        task.wait(0.7)
        character.HumanoidRootPart.CFrame = o
        nc = false
        cF = nil
    end
end)

task.spawn(function()
    sN("Hello " .. pN .. ", Ready?", Color3.fromRGB(255, 215, 0))
    while true do
        local fD = nil
        for _, v in pairs(game.Workspace:GetChildren()) do
            if v:IsA("Tool") and v.Name:find(_F) then fD = v; break end
        end
        if fD then
            if cF ~= fD then sN("Fruit Detected!", Color3.fromRGB(50, 255, 50)) end
            cF = fD
            bF.Text = "TAKE: " .. fD.Name
            bF.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
            bF.TextColor3 = Color3.new(0, 0, 0)
        else
            cF = nil
            bF.Text = "SCANNING FRUIT..."
            bF.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
            bF.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        if aPB and not fD then
            for _, v in pairs(game.Workspace:GetDescendants()) do
                if v.Name == _P and v:IsA(_B) then
                    nc = true
                    local r = character.HumanoidRootPart
                    local d = (r.Position - v.Position).Magnitude
                    TS:Create(r, TweenInfo.new(d / 300, Enum.EasingStyle.Linear), {CFrame = v.CFrame}):Play()
                    task.wait(d/300 + 1.5)
                    nc = false
                    break
                end
            end
        end
        task.wait(1)
    end
end)

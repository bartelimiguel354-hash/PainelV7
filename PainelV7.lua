
-- PAINEL V7
-- Para usar no seu próprio jogo Roblox Studio
-- Coloque em StarterPlayerScripts como LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local walkSpeed = 32
local flying = false
local speedOn = false
local moonOn = false

local gui = Instance.new("ScreenGui")
gui.Name = "PainelV7"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function criar(class, parent, text, size, pos)
    local obj = Instance.new(class)
    obj.Size = size
    obj.Position = pos
    obj.BackgroundColor3 = Color3.fromRGB(35,35,60)
    obj.Parent = parent

    if text then
        obj.Text = text
        obj.TextColor3 = Color3.new(1,1,1)
        obj.TextSize = 16
    end

    Instance.new("UICorner",obj)
    return obj
end

local abrir = criar("TextButton",gui,"🌙",
    UDim2.fromOffset(50,50),
    UDim2.new(0,10,0.3,0))

local painel = criar("Frame",gui,nil,
    UDim2.fromOffset(220,250),
    UDim2.new(0.5,-110,0.5,-125))

painel.Visible = false

local titulo = criar("TextLabel",painel,"PAINEL V7",
    UDim2.fromOffset(220,40),
    UDim2.fromOffset(0,0))

titulo.BackgroundColor3 = Color3.fromRGB(70,50,120)

local function botao(text,y)
    return criar("TextButton",painel,text,
        UDim2.fromOffset(200,35),
        UDim2.fromOffset(10,y))
end

local fly = botao("Fly: OFF",50)
local speed = botao("Speed: OFF",95)
local menos = botao("Speed -",140)
local mais = botao("Speed +",180)
local moon = botao("Moon Jump: OFF",220)

local function humanoid()
    local char = player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

abrir.Activated:Connect(function()
    painel.Visible = not painel.Visible
end)

fly.Activated:Connect(function()
    flying = not flying
    fly.Text = flying and "Fly: ON" or "Fly: OFF"
end)

speed.Activated:Connect(function()
    speedOn = not speedOn
    local hum = humanoid()
    if hum then
        hum.WalkSpeed = speedOn and walkSpeed or 16
    end
    speed.Text = speedOn and "Speed: ON" or "Speed: OFF"
end)

menos.Activated:Connect(function()
    walkSpeed = math.max(16,walkSpeed-4)
    if speedOn and humanoid() then
        humanoid().WalkSpeed = walkSpeed
    end
end)

mais.Activated:Connect(function()
    walkSpeed = math.min(100,walkSpeed+4)
    if speedOn and humanoid() then
        humanoid().WalkSpeed = walkSpeed
    end
end)

moon.Activated:Connect(function()
    moonOn = not moonOn
    local hum = humanoid()
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = moonOn and 100 or 50
    end
    moon.Text = moonOn and "Moon Jump: ON" or "Moon Jump: OFF"
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    local hum = humanoid()
    if hum then
        hum.WalkSpeed = speedOn and walkSpeed or 16
        hum.JumpPower = moonOn and 100 or 50
    end
end)

        

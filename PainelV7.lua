
-- 🌙 PAINEL V10 - ROBLOX
-- LocalScript em StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local ROXO = Color3.fromRGB(115, 50, 180)
local FUNDO = Color3.fromRGB(35, 18, 55)
local BRANCO = Color3.new(1,1,1)

local velocidade = false
local pulo = false
local invisivel = false
local som = true
local travado = false
local mostrandoPosicao = false
local voando = false

local flyConnection
local animationTrack

local ANIMATION_ID = "0"

local gui = Instance.new("ScreenGui")
gui.Name = "PainelV10"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local painel = Instance.new("Frame")
painel.Size = UDim2.fromOffset(255, 500)
painel.Position = UDim2.new(0.5,-127,0.5,-250)
painel.BackgroundColor3 = FUNDO
painel.Parent = gui

Instance.new("UICorner", painel)

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1,0,0,42)
titulo.BackgroundColor3 = ROXO
titulo.Text = "🌙 PAINEL V10"
titulo.TextColor3 = BRANCO
titulo.TextSize = 20
titulo.Parent = painel

Instance.new("UICorner", titulo)

local lista = Instance.new("ScrollingFrame")
lista.Position = UDim2.new(0,5,0,48)
lista.Size = UDim2.new(1,-10,1,-55)
lista.BackgroundTransparency = 1
lista.BorderSizePixel = 0
lista.ScrollBarThickness = 5
lista.CanvasSize = UDim2.new(0,0,0,650)
lista.Parent = painel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,7)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = lista

local function botao(nome, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.94,0,0,38)
    b.BackgroundColor3 = ROXO
    b.TextColor3 = BRANCO
    b.TextSize = 15
    b.Text = nome
    b.Parent = lista
    Instance.new("UICorner",b)
    b.Activated:Connect(callback)
    return b
end

local function humanoid()
    local char = player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function aplicar()
    local hum = humanoid()
    if not hum then return end

    hum.WalkSpeed = velocidade and 32 or 16
    hum.UseJumpPower = true
    hum.JumpPower = pulo and 100 or 50

    local char = player.Character
    for _,obj in ipairs(char:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.LocalTransparencyModifier =
                invisivel and 1 or 0
        end
    end
end

-- VELOCIDADE
botao("🏃 Velocidade ON/OFF",function()
    velocidade = not velocidade
    aplicar()
end)

-- PULO
botao("🦘 Pulo alto ON/OFF",function()
    pulo = not pulo
    aplicar()
end)

-- INVISIBILIDADE LOCAL
botao("👻 Invisibilidade ON/OFF",function()
    invisivel = not invisivel
    aplicar()
end)

-- ANIMAÇÃO REAL
botao("💃 Reproduzir animação",function()
    local hum = humanoid()
    if not hum then return end

    if ANIMATION_ID == "0" then
        warn("Coloque um ID de animação válido!")
        return
    end

    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = hum
    end

    if animationTrack then
        animationTrack:Stop()
    end

    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://" .. ANIMATION_ID

    animationTrack = animator:LoadAnimation(anim)
    animationTrack:Play()
end)

botao("⏹️ Parar animação",function()
    if animationTrack then
        animationTrack:Stop()
        animationTrack = nil
    end
end)

-- SONS
botao("🔊 Sons ON/OFF",function()
    som = not som
    game:GetService("SoundService").Volume =
        som and 1 or 0
end)

-- POSIÇÃO
local posicaoLabel = Instance.new("TextLabel")
posicaoLabel.Size = UDim2.new(0.94,0,0,35)
posicaoLabel.BackgroundColor3 = FUNDO
posicaoLabel.TextColor3 = BRANCO
posicaoLabel.Text = "📍 Posição: --"
posicaoLabel.Parent = lista

botao("📍 Mostrar posição ON/OFF",function()
    mostrandoPosicao = not mostrandoPosicao
end)

RunService.RenderStepped:Connect(function()
    if mostrandoPosicao then
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            local p = root.Position
            posicaoLabel.Text = string.format(
                "📍 X: %.0f Y: %.0f Z: %.0f",
                p.X,p.Y,p.Z
            )
        end
    else
        posicaoLabel.Text = "📍 Posição: --"
    end
end)

-- TRAVAR PAINEL
botao("🔒 Travar painel ON/OFF",function()
    travado = not travado
    titulo.Text = travado and
        "🔒 PAINEL TRAVADO" or "🌙 PAINEL V10"
end)

-- CORES
botao("🎨 Mudar cor",function()
    ROXO = Color3.fromRGB(170,60,220)
    for _,obj in ipairs(lista:GetChildren()) do
        if obj:IsA("TextButton") then
            obj.BackgroundColor3 = ROXO
        end
    end
end)

-- RESTAURAR
botao("🔄 Restaurar configurações",function()
    velocidade = false
    pulo = false
    invisivel = false
    mostrandoPosicao = false

    aplicar()

    if animationTrack then
        animationTrack:Stop()
        animationTrack = nil
    end

    local hum = humanoid()
    if hum then
        hum.WalkSpeed = 16
        hum.JumpPower = 50
    end
end)

-- MINIMIZAR
local minimizar = botao("➖ Minimizar painel",function()
    lista.Visible = false
    titulo.Text = "🌙 PAINEL MINIMIZADO"
end)

-- BOTÃO LUA
local lua = Instance.new("TextButton")
lua.Size = UDim2.fromOffset(60,60)
lua.Position = UDim2.new(0.85,0,0.5,0)
lua.BackgroundColor3 = ROXO
lua.Text = "🌙"
lua.TextSize = 30
lua.Parent = gui
Instance.new("UICorner",lua)

lua.Activated:Connect(function()
    painel.Visible = not painel.Visible
    if painel.Visible then
        lista.Visible = true
        titulo.Text = "🌙 PAINEL V10"
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    aplicar()
    animationTrack = nil
end)

print("🌙 PAINEL V10 CARREGADO!")


-- PAINEL V9 - ROBLOX STUDIO
-- LocalScript em StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local ROXO = Color3.fromRGB(115, 50, 180)
local FUNDO = Color3.fromRGB(35, 18, 55)

local velocidade = false
local pulo = false
local invisivel = false
local voando = false

local flySpeed = 50
local flyConnection

local gui = Instance.new("ScreenGui")
gui.Name = "PainelV9"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function criar(classe, pai, texto, tamanho, posicao)
    local obj = Instance.new(classe)
    obj.Size = tamanho
    obj.Position = posicao
    obj.BackgroundColor3 = ROXO
    obj.Parent = pai

    if texto then
        obj.Text = texto
        obj.TextColor3 = Color3.new(1,1,1)
        obj.TextSize = 16
    end

    Instance.new("UICorner", obj)
    return obj
end

local painel = criar(
    "Frame", gui, nil,
    UDim2.fromOffset(240, 340),
    UDim2.new(0.5,-120,0.5,-170)
)
painel.BackgroundColor3 = FUNDO

local titulo = criar(
    "TextLabel", painel, "🌙 PAINEL V9",
    UDim2.new(1,0,0,42),
    UDim2.new(0,0,0,0)
)

local function botao(texto, y)
    return criar(
        "TextButton", painel, texto,
        UDim2.new(0.88,0,0,38),
        UDim2.new(0.06,0,0,y)
    )
end

local bFly = botao("✈️ Voar: OFF", 52)
local bSpeed = botao("🏃 Velocidade: OFF", 98)
local bJump = botao("🦘 Pulo alto: OFF", 144)
local bInvis = botao("👻 Invisibilidade: OFF", 190)
local bReset = botao("🔄 Restaurar", 236)
local bMin = botao("➖ Minimizar", 282)

local lua = criar(
    "TextButton", gui, "🌙",
    UDim2.fromOffset(65,65),
    UDim2.new(0.5,-32,0.5,-32)
)
lua.TextSize = 30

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

-- VOAR: controle local de movimento
local function pararVoar()
    voando = false
    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end

    local hum = humanoid()
    if hum then
        hum.PlatformStand = false
    end

    bFly.Text = "✈️ Voar: OFF"
end

local function iniciarVoar()
    local hum = humanoid()
    if not hum then return end

    local root = hum.RootPart
    if not root then return end

    voando = true
    hum.PlatformStand = false
    bFly.Text = "✈️ Voar: ON"

    flyConnection = RunService.RenderStepped:Connect(function()
        if not voando or not root.Parent then
            pararVoar()
            return
        end

        local camera = workspace.CurrentCamera
        local move = hum.MoveDirection
        local vertical = 0

        if UIS:IsKeyDown(Enum.KeyCode.Space) then
            vertical = 1
        elseif UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
            vertical = -1
        end

        local direction =
            camera.CFrame:VectorToWorldSpace(
                Vector3.new(
                    move:Dot(camera.CFrame.RightVector),
                    vertical,
                    -move:Dot(camera.CFrame.LookVector)
                )
            )

        root.AssemblyLinearVelocity = direction * flySpeed
    end)
end

bFly.Activated:Connect(function()
    if voando then
        pararVoar()
    else
        iniciarVoar()
    end
end)

bSpeed.Activated:Connect(function()
    velocidade = not velocidade
    bSpeed.Text = velocidade and
        "🏃 Velocidade: ON" or "🏃 Velocidade: OFF"
    aplicar()
end)

bJump.Activated:Connect(function()
    pulo = not pulo
    bJump.Text = pulo and
        "🦘 Pulo alto: ON" or "🦘 Pulo alto: OFF"
    aplicar()
end)

bInvis.Activated:Connect(function()
    invisivel = not invisivel
    bInvis.Text = invisivel and
        "👻 Invisibilidade: ON" or
        "👻 Invisibilidade: OFF"
    aplicar()
end)

bReset.Activated:Connect(function()
    velocidade = false
    pulo = false
    invisivel = false

    pararVoar()

    bSpeed.Text = "🏃 Velocidade: OFF"
    bJump.Text = "🦘 Pulo alto: OFF"
    bInvis.Text = "👻 Invisibilidade: OFF"

    aplicar()
end)

bMin.Activated:Connect(function()
    painel.Visible = false
end)

lua.Activated:Connect(function()
    painel.Visible = not painel.Visible
end)

-- Arrastar botão da lua no celular
local dragging = false
local dragStart
local startPosition

lua.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = lua.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart

        lua.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

player.CharacterAdded:Connect(function()
    pararVoar()
    task.wait(1)
    aplicar()
end)

print("Painel V9 carregado!")


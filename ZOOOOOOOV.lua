-- Touch Fling + Пощёчина | Мобильная версия (исправлено)
-- by wenweeeeeeex

local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- === НАСТРОЙКИ ===
local FLING_POWER = 35000
local MIN_POWER = 5000
local MAX_POWER = 120000
local ENABLED = true
local SLAP_ANIMATION_ID = "rbxassetid://7346783493"
-- =====================

-- Загрузка анимации
local humanoid = character:WaitForChild("Humanoid")
local animator = humanoid:WaitForChild("Animator")

local slapAnim = Instance.new("Animation")
slapAnim.AnimationId = SLAP_ANIMATION_ID
local slapTrack = animator:LoadAnimation(slapAnim)
slapTrack.Priority = Enum.AnimationPriority.Action4

local function flingTarget(targetChar)
    if not targetChar or targetChar == character then return end
    
    local root = targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("Torso")
    if not root then return end

    -- Делаем игрока владельцем для лучшего флинга
    if root:FindFirstChild("BodyVelocity") or root:FindFirstChild("BodyAngularVelocity") then return end

    local direction = (root.Position - character.HumanoidRootPart.Position).Unit * FLING_POWER

    local bv = Instance.new("BodyVelocity")
    bv.Name = "FlingBV"
    bv.MaxForce = Vector3.new(40000, 40000, 40000)
    bv.Velocity = direction + Vector3.new(0, 120, 0)
    bv.Parent = root

    local av = Instance.new("BodyAngularVelocity")
    av.Name = "FlingAV"
    av.MaxTorque = Vector3.new(40000, 40000, 40000)
    av.AngularVelocity = Vector3.new(math.random(-80,80), math.random(-80,80), math.random(-80,80))
    av.Parent = root

    Debris:AddItem(bv, 0.35)
    Debris:AddItem(av, 0.65)
end

local function onTouch(hit)
    if not ENABLED then return end
    if not hit or not hit.Parent then return end
    
    local targetChar = hit.Parent
    if targetChar == character then return end
    
    local targetHum = targetChar:FindFirstChild("Humanoid")
    if targetHum then
        if not slapTrack.IsPlaying then
            slapTrack:Play()
            task.delay(0.65, function()
                pcall(function() slapTrack:Stop() end)
            end)
        end
        flingTarget(targetChar)
    end
end

-- Надёжная настройка касаний
local function setupCharacter(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
    animator = humanoid:WaitForChild("Animator")

    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            -- Убираем старые коннекты чтобы не плодить
            for _, conn in pairs(getconnections(part.Touched)) do
                conn:Disconnect()
            end
            part.Touched:Connect(onTouch)
        end
    end
end

player.CharacterAdded:Connect(setupCharacter)
if player.Character then 
    setupCharacter(player.Character) 
end

-- ==================== МОБИЛЬНЫЙ GUI ====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0.9, 0, 0.6, 0)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 18)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 55)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
Title.Text = "🔥 Touch Fling"
Title.TextColor3 = Color3.fromRGB(255, 90, 90)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 24
Title.Parent = MainFrame
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 18)

local Credit = Instance.new("TextLabel")
Credit.Size = UDim2.new(1, 0, 0, 25)
Credit.Position = UDim2.new(0, 0, 0, 55)
Credit.BackgroundTransparency = 1
Credit.Text = "by wenweeeeeeex"
Credit.TextColor3 = Color3.fromRGB(170, 200, 255)
Credit.Font = Enum.Font.Gotham
Credit.TextSize = 16
Credit.Parent = MainFrame

-- Toggle
local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(0.9, 0, 0, 75)
Toggle.Position = UDim2.new(0.05, 0, 0.18, 0)
Toggle.BackgroundColor3 = Color3.fromRGB(0, 225, 0)
Toggle.Text = "✅ ВКЛЮЧЕНО"
Toggle.TextColor3 = Color3.new(1,1,1)
Toggle.Font = Enum.Font.GothamBold
Toggle.TextSize = 26
Toggle.Parent = MainFrame
Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 14)

-- Сила
local PowerLabel = Instance.new("TextLabel")
PowerLabel.Size = UDim2.new(0.9, 0, 0, 45)
PowerLabel.Position = UDim2.new(0.05, 0, 0.42, 0)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Text = "Сила: 35000"
PowerLabel.TextColor3 = Color3.new(1,1,1)
PowerLabel.Font = Enum.Font.GothamSemibold
PowerLabel.TextSize = 22
PowerLabel.Parent = MainFrame

-- Слайдер
local SliderBack = Instance.new("Frame")
SliderBack.Size = UDim2.new(0.9, 0, 0, 28)
SliderBack.Position = UDim2.new(0.05, 0, 0.58, 0)
SliderBack.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
SliderBack.Parent = MainFrame
Instance.new("UICorner", SliderBack).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0.6, 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
SliderFill.Parent = SliderBack
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local SliderKnob = Instance.new("Frame")
SliderKnob.Size = UDim2.new(0, 36, 0, 36)
SliderKnob.Position = UDim2.new(0.6, -18, 0.5, -18)
SliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderKnob.Parent = SliderBack
Instance.new("UICorner", SliderKnob).CornerRadius = UDim.new(1, 0)

-- Кнопки
local function makeBtn(text, xPos, delta)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.28, 0, 0, 55)
    btn.Position = UDim2.new(xPos, 0, 0.78, 0)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 20
    btn.Parent = MainFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)
    
    btn.MouseButton1Click:Connect(function()
        FLING_POWER = math.clamp(FLING_POWER + delta, MIN_POWER, MAX_POWER)
        updateSlider()
    end)
end

makeBtn("-15000", 0.05, -15000)
makeBtn("+15000", 0.37, 15000)
makeBtn("+40000", 0.69, 40000)

-- Слайдер логика
local dragging = false

local function updateSlider()
    local percent = (FLING_POWER - MIN_POWER) / (MAX_POWER - MIN_POWER)
    percent = math.clamp(percent, 0, 1)
    SliderFill.Size = UDim2.new(percent, 0, 1, 0)
    SliderKnob.Position = UDim2.new(percent, -18, 0.5, -18)
    PowerLabel.Text = "Сила: " .. math.floor(FLING_POWER)
end

SliderBack.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
    end
end)

SliderBack.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

RunService.RenderStepped:Connect(function()
    if dragging then
        local mouse = UserInputService:GetMouseLocation()
        local relX = mouse.X - SliderBack.AbsolutePosition.X
        local percent = math.clamp(relX / SliderBack.AbsoluteSize.X, 0, 1)
        FLING_POWER = math.floor(MIN_POWER + percent * (MAX_POWER - MIN_POWER))
        updateSlider()
    end
end)

Toggle.MouseButton1Click:Connect(function()
    ENABLED = not ENABLED
    Toggle.Text = ENABLED and "✅ ВКЛЮЧЕНО" or "❌ ВЫКЛЮЧЕНО"
    Toggle.BackgroundColor3 = ENABLED and Color3.fromRGB(0, 225, 0) or Color3.fromRGB(225, 40, 40)
end)

updateSlider()

print("✅ Мобильная версия Touch Fling загружена! by wenweeeeeeex")
print("Если не работает — попробуй перезайти в игру после вставки скрипта.")

--[[
    Cheat Shohruha | РЕАЛЬНО ПОЛНАЯ ВЕРСИЯ
    Функции: Скорость, Прыжок, Полёт, Noclip, АВТО-БОЙ, ESP, ТЕЛЕПОРТЫ
    Открытие меню: K
--]]

-- 1. Подключаем РАБОЧУЮ библиотеку Rayfield
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/J0se-j/My-Lua-Library/refs/heads/main/Booting-the-library.lua"))()

-- 2. Основные переменные
local player = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- 3. Окно меню
local Window = Rayfield:CreateWindow({
    Name = "Cheat Shohruha | Full",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "by Shohruha",
    KeySystem = false,
    ToggleUIKeybind = "K",
})

-- ========== ВКЛАДКА "БОЙ" ==========
local CombatTab = Window:CreateTab("⚔️ Бой")
CombatTab:CreateSection("Автоматизация")

-- Авто-атака
local autoAttack = false
CombatTab:CreateToggle({
    Name = "Авто-атака",
    CurrentValue = false,
    Flag = "AutoAttack",
    Callback = function(value)
        autoAttack = value
        while autoAttack do
            task.wait(0.1)
            local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then continue end
            
            local closestMonster = nil
            local minDist = 30
            -- Ищем монстра по имени (чаще всего они называются 'Monster' или 'Enemy')
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and (v.Name:lower():find("monster") or v.Name:lower():find("enemy")) and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                    local dist = (hrp.Position - v.HumanoidRootPart.Position).magnitude
                    if dist < minDist then
                        minDist = dist
                        closestMonster = v
                    end
                end
            end
            if closestMonster then
                -- Телепорт к монстру и удар
                hrp.CFrame = closestMonster.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
                closestMonster.Humanoid.Health = 0
            end
        end
    end,
})

-- Авто-ловля
CombatTab:CreateButton({
    Name = "Поймать ближайшего монстра",
    Callback = function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Model") and (v.Name:lower():find("monster") or v.Name:lower():find("enemy")) and v:FindFirstChild("Humanoid") then
                -- Пытаемся вызвать удалённое событие для ловли
                local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Catch")
                if remote then remote:FireServer(v) end
                break
            end
        end
    end,
})

-- ========== ВКЛАДКА "ВИЗУАЛ" ==========
local VisualTab = Window:CreateTab("👁️ Визуал")
VisualTab:CreateSection("ESP (Подсветка)")

-- ESP на монстров
local monsterEsp = false
VisualTab:CreateToggle({
    Name = "ESP на монстров",
    CurrentValue = false,
    Callback = function(value)
        monsterEsp = value
        while monsterEsp do
            task.wait(0.3)
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and (v.Name:lower():find("monster") or v.Name:lower():find("enemy")) and v:FindFirstChild("HumanoidRootPart") then
                    local espBox = Instance.new("BoxHandleAdornment")
                    espBox.Size = v:GetExtentsSize()
                    espBox.Adornee = v
                    espBox.Color3 = Color3.fromRGB(255,0,0)
                    espBox.Transparency = 0.5
                    espBox.AlwaysOnTop = true
                    espBox.ZIndex = 10
                    espBox.Parent = v.HumanoidRootPart
                    task.wait(0.3)
                    espBox:Destroy()
                end
            end
        end
    end,
})

-- ========== ВКЛАДКА "ТЕЛЕПОРТЫ" ==========
local TeleportTab = Window:CreateTab("🌍 Телепорты")
TeleportTab:CreateSection("Быстрое перемещение")

-- Телепорт к боссу
TeleportTab:CreateButton({
    Name = "К боссу",
    Callback = function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v.Name:lower():find("boss") and v:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,0,5)
                break
            end
        end
    end,
})

-- Телепорт к игроку (по нику)
TeleportTab:CreateInput({
    Name = "Ник игрока",
    PlaceholderText = "Введите ник",
    Callback = function(text)
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr.Name:lower() == text:lower() and plr.Character then
                player.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame
            end
        end
    end,
})

-- ========== ВКЛАДКА "НАСТРОЙКИ" ==========
local SettingsTab = Window:CreateTab("⚙️ Настройки")
SettingsTab:CreateSection("Скорость и прыжок")

-- Скорость
SettingsTab:CreateSlider({
    Name = "Скорость бега",
    Range = {16, 250},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(v)
        if player.Character then player.Character.Humanoid.WalkSpeed = v end
    end,
})

-- Прыжок
SettingsTab:CreateSlider({
    Name = "Сила прыжка",
    Range = {50, 500},
    Increment = 10,
    CurrentValue = 50,
    Callback = function(v)
        if player.Character then player.Character.Humanoid.JumpPower = v end
    end,
})

-- Лечение
SettingsTab:CreateButton({
    Name = "Вылечить",
    Callback = function()
        if player.Character then player.Character.Humanoid.Health = player.Character.Humanoid.MaxHealth end
    end,
})

-- Бесконечный прыжок
local infJump = false
SettingsTab:CreateButton({
    Name = "Бесконечный прыжок (ВЫКЛ)",
    Callback = function(btn)
        infJump = not infJump
        btn:Set(infJump and "Бесконечный прыжок (ВКЛ)" or "Бесконечный прыжок (ВЫКЛ)")
        while infJump do
            if player.Character then player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
            task.wait(0.1)
        end
    end,
})

-- Noclip
local noclip = false
SettingsTab:CreateToggle({
    Name = "Noclip (сквозь стены)",
    CurrentValue = false,
    Callback = function(value)
        noclip = value
        while noclip do
            if player.Character then
                for _, part in pairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
            task.wait(0.1)
        end
        if player.Character then
            for _, part in pairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end,
})

-- Anti-AFK
SettingsTab:CreateToggle({
    Name = "Anti-AFK",
    CurrentValue = false,
    Callback = function(value)
        if value then
            local vu = game:GetService("VirtualUser")
            player.Idled:Connect(function()
                vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            end)
        end
    end,
})

-- ========== ВКЛАДКА "ПОЛЁТ" ==========
local FlyTab = Window:CreateTab("✈️ Полёт")
local flying = false
local flySpeed = 1

FlyTab:CreateToggle({
    Name = "Включить полёт (WASD + Space/Ctrl)",
    CurrentValue = false,
    Callback = function(value)
        flying = value
        if flying then
            local char = player.Character
            if not char then return end
            local humanoid = char:FindFirstChild("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not humanoid or not hrp then return end
            
            local oldSpeed = humanoid.WalkSpeed
            humanoid.WalkSpeed = 0
            
            local bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(1,1,1)*100000
            bv.Parent = hrp
            
            local bg = Instance.new("BodyGyro")
            bg.MaxTorque = Vector3.new(1,1,1)*100000
            bg.Parent = hrp
            
            local con
            con = RunService.RenderStepped:Connect(function()
                if not flying or not char or not hrp then
                    if con then con:Disconnect() end
                    bv:Destroy() bg:Destroy()
                    humanoid.WalkSpeed = oldSpeed
                    return
                end
                local cam = workspace.CurrentCamera
                local moveDir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0,1,0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir - Vector3.new(0,1,0) end
                
                bv.Velocity = moveDir.Unit * flySpeed * 100
                bg.CFrame = cam.CFrame
            end)
        end
    end,
})

FlyTab:CreateSlider({
    Name = "Скорость полёта",
    Range = {1, 5},
    Increment = 0.5,
    CurrentValue = 1,
    Callback = function(v) flySpeed = v end,
})

print("✅ Cheat Shohruha ПОЛНАЯ ВЕРСИЯ загружена! Нажми K")

--[[
    Cheat Shohruha | GodMode Catch a Monster
    Версия: 3.0 (Полный фарм, ESP, Питомцы, Баланс)
    Активация меню: Кнопка [ K ] или [ E ] (смотри консоль)
--]]

-- 1. Подключаем БИБЛИОТЕКУ для интерфейса (без неё меню не откроется)
local Rayfield = loadstring(game:HttpGet('https://raw.githubusercontent.com/Luke-zhang-04/Rayfield/main/Init.lua'))()

-- 2. Основные настройки игрока (для быстрых изменений)
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- 3. СОЗДАЕМ ОКНО МЕНЮ
local Window = Rayfield:CreateWindow({
    Name = "Cheat Shohruha | GodMode",
    LoadingTitle = "Загрузка модулей...",
    LoadingSubtitle = "by Shohruha",
    KeySystem = false,            -- Ключ НЕ нужен (в отличие от многих скриптов [citation:9])
    ToggleUIKeybind = "K",        -- Меню по клавише K
})

-- =====================================================
-- 4. РАЗДЕЛ 1: БОЙ И ФАРМ (Auto Attack, Auto Heal и т.д.)
-- =====================================================
local CombatTab = Window:CreateTab("⚔️ Бой и Фарм")
CombatTab:CreateSection("Настройки боя")

-- Авто-атака
local autoAttack = false
local attackRange = 30
CombatTab:CreateToggle({
    Name = "⚔️ Авто-Атака",
    CurrentValue = false,
    Flag = "AutoAttack",
    Callback = function(value)
        autoAttack = value
        if autoAttack then
            spawn(function()
                while autoAttack do
                    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        -- Ищем ближайшего монстра (В реальности нужно подставить название папки с монстрами)
                        -- Это имитация поиска, ты заменишь на точный путь из игры.
                        local monsters = workspace:GetDescendants()
                        local closest = nil
                        local dist = attackRange
                        for _,v in pairs(monsters) do
                            if v.Name:lower():find("monster") and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                                local d = (hrp.Position - v.HumanoidRootPart.Position).magnitude
                                if d < dist then
                                    dist = d
                                    closest = v
                                end
                            end
                        end
                        if closest then
                            -- Teleport to monster or attack remote (Placeholder)
                            -- Здесь вставляется код атаки или телепорта
                        end
                    end
                    task.wait(0.3)
                end
            end)
        end
    end,
})

-- Радиус атаки
CombatTab:CreateSlider({
    Name = "📏 Радиус атаки",
    Range = {10, 100},
    Increment = 5,
    CurrentValue = 30,
    Flag = "AttackRange",
    Callback = function(value)
        attackRange = value
    end,
})

-- Авто-ловля (Поиск удаленного события)
CombatTab:CreateButton({
    Name = "🎣 Авто-ловля (Catch)",
    Callback = function()
        -- В консоль выведутся названия, чтобы ты мог найти нужный RemoteEvent
        print("Ищу Remote для ловли... Проверь ReplicatedStorage")
        local remote = game:GetService("ReplicatedStorage"):FindFirstChild("CatchMonster")
        if remote then
            remote:FireServer("MonsterNameHere")
        else
            print("Remote не найден. Нужно вручную найти 'Catch' в игре.")
        end
    end,
})

-- Авто-хил (Бег к платформе)
CombatTab:CreateToggle({
    Name = "💊 Авто-Хил (Heal Pad)",
    CurrentValue = false,
    Flag = "AutoHeal",
    Callback = function(value)
        if value then
            spawn(function()
                while value do
                    if player.Character and player.Character:FindFirstChild("Humanoid") then
                        if player.Character.Humanoid.Health < player.Character.Humanoid.MaxHealth * 0.4 then
                            local healPad = workspace:FindFirstChild("HealPad") or workspace:FindFirstChild("Healing")
                            if healPad and healPad:FindFirstChild("Position") then
                                player.Character.HumanoidRootPart.CFrame = healPad.Position.CFrame
                            end
                        end
                    end
                    task.wait(1)
                end
            end)
        end
    end,
})

-- =====================================================
-- 5. РАЗДЕЛ 2: ПИТОМЦЫ И ПРОКАЧКА (Auto Sell, Auto Hatch)
-- =====================================================
local PetsTab = Window:CreateTab("🐉 Питомцы")
PetsTab:CreateSection("Управление коллекцией")

-- Авто-продажа (При клике продает всех Common)
PetsTab:CreateButton({
    Name = "💰 Продать все Common",
    Callback = function()
        print("Ищу инвентарь... Нужно найти папку 'Pets' или 'Inventory'")
        -- Здесь пишется логика перебора инвентаря и продажи
    end,
})

-- Авто-открытие яиц
local autoHatch = false
PetsTab:CreateToggle({
    Name = "🥚 Авто-Хэтч (Eggs)",
    CurrentValue = false,
    Flag = "AutoHatch",
    Callback = function(value)
        autoHatch = value
        if autoHatch then
            spawn(function()
                while autoHatch do
                    -- Поиск кнопки Hatch в GUI игры или вызов Remote
                    task.wait(2) -- Задержка между открытиями
                end
            end)
        end
    end,
})

-- =====================================================
-- 6. РАЗДЕЛ 3: НАВИГАЦИЯ И МОБИЛЬНОСТЬ (Fly, Teleport, Jump)
-- =====================================================
local MovementTab = Window:CreateTab("🚀 Навигация")
MovementTab:CreateSection("Перемещение")

-- Режим полета (Рабочий код, который я тебе давал)
local flying = false
local flySpeed = 1
MovementTab:CreateToggle({
    Name = "✈️ Режим Полет (WASD + Space/Ctrl)",
    CurrentValue = false,
    Flag = "FlyMode",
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

-- Скорость полета
MovementTab:CreateSlider({
    Name = "✈️ Скорость полета",
    Range = {1, 5},
    Increment = 0.5,
    CurrentValue = 1,
    Flag = "FlySpeed",
    Callback = function(value)
        flySpeed = value
    end,
})

-- Телепорты на острова [citation:4]
MovementTab:CreateButton({
    Name = "🏝️ Телепорт в Пустыню",
    Callback = function()
        local target = workspace:FindFirstChild("DesertIsland")
        if target then
            player.Character.HumanoidRootPart.CFrame = target:FindFirstChild("SpawnLocation").CFrame
        end
    end,
})

MovementTab:CreateButton({
    Name = "🏔️ Телепорт к Боссу",
    Callback = function()
        -- Заглушка: Ищем босса
        print("Телепорт к боссу будет работать после указания точного имени модели босса")
    end,
})

-- =====================================================
-- 7. РАЗДЕЛ 4: ВИЗУАЛ (ESP, Light)
-- =====================================================
local VisualTab = Window:CreateTab("👁️ Визуал")
VisualTab:CreateSection("Эффекты и ESP")

-- Визуал игроков (ESP) [citation:1]
VisualTab:CreateToggle({
    Name = "👤 ESP Игроки",
    CurrentValue = false,
    Flag = "PlayerESP",
    Callback = function(value)
        if value then
            spawn(function()
                while value do
                    for _, plr in pairs(game.Players:GetPlayers()) do
                        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                            -- Создание Highlight или BillboardGui для подсветки
                        end
                    end
                    task.wait(0.5)
                end
            end)
        end
    end,
})

-- Махать стены прозрачными
VisualTab:CreateToggle({
    Name = "🪄 Wallhack (XRay)",
    CurrentValue = false,
    Flag = "Wallhack",
    Callback = function(value)
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Material ~= Enum.Material.Neon then
                v.LocalTransparencyModifier = value and 0.5 or 0
            end
        end
    end,
})

-- FullBright
VisualTab:CreateToggle({
    Name = "🔆 FullBright (Светло)",
    CurrentValue = false,
    Flag = "FullBright",
    Callback = function(value)
        game:GetService("Lighting").Brightness = value and 2 or 0.5
        game:GetService("Lighting").ClockTime = 14
    end,
})

-- =====================================================
-- 8. РАЗДЕЛ 5: УТИЛИТЫ (Anti-AFK, Rejoin, Speed)
-- =====================================================
local UtilityTab = Window:CreateTab("⚙️ Утилиты")
UtilityTab:CreateSection("Защита и настройки")

-- Скорость бега [citation:5]
UtilityTab:CreateSlider({
    Name = "🏃 Скорость Бега",
    Range = {16, 250},
    Increment = 1,
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(value)
        if player.Character then
            player.Character.Humanoid.WalkSpeed = value
        end
    end,
})

-- Сила прыжка
UtilityTab:CreateSlider({
    Name = "🦘 Сила Прыжка",
    Range = {50, 500},
    Increment = 10,
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(value)
        if player.Character then
            player.Character.Humanoid.JumpPower = value
        end
    end,
})

-- Anti-AFK [citation:1]
UtilityTab:CreateToggle({
    Name = "💤 Anti-AFK (Не кикнет)",
    CurrentValue = false,
    Flag = "AntiAFK",
    Callback = function(value)
        if value then
            local vu = game:GetService("VirtualUser")
            game:GetService("Players").LocalPlayer.Idled:Connect(function()
                vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            end)
        end
    end,
})

-- Авто-Режоин
UtilityTab:CreateButton({
    Name = "🔄 Переподключиться (Rejoin)",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId)
    end,
})

-- Вывод в консоль об успешной загрузке
print("✅ Скрипт Cheat Shohruha загружен! Нажми K или E для открытия меню.") 
print("⚠️ ВНИМАНИЕ: Некоторые функции требуют настройки под конкретные названия объектов в игре.")

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "PraidSC",
   LoadingTitle = "PraidSC Hub",
   LoadingSubtitle = "by Vaderey",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "PraidSC_Config",
      FileName = "ForgeConfig"
   },
   KeySystem = false
})

-- Переменные для удобства
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

-- Функция для безопасного телепорта
local function teleportTo(cframe)
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        character.HumanoidRootPart.CFrame = cframe
    end
end

-- ====================================================================
-- ВКЛАДКА: УКРАСТЬ
-- ====================================================================
local TabSteal = Window:CreateTab("Украсть", 4483362458) -- Иконка

TabSteal:CreateButton({
   Name = "Моментально забрать Брайанота и на базу",
   Callback = function()
       -- [ВАЖНО] Тут должна быть логика под твою игру. 
       -- Ниже приведен классический пример поиска объекта на карте, телепорта к нему и на базу.
       
       local bryanot = Workspace:FindFirstChild("Bryanot") or Workspace:FindFirstChild("Брайанот") -- Имя объекта в игре
       local myBase = Workspace:FindFirstChild("Bases") and Workspace.Bases:FindFirstChild(LocalPlayer.Name) -- Имя твоей базы
       
       if bryanot and bryanot:FindFirstChild("HumanoidRootPart") or bryanot:IsA("BasePart") then
           local targetCFrame = bryanot:IsA("BasePart") and bryanot.CFrame or bryanot.HumanoidRootPart.CFrame
           
           -- 1. Тэпаемся к Брайаноту
           teleportTo(targetCFrame)
           task.wait(0.2) -- Небольшая задержка, чтобы игра засчитала подбор
           
           -- 2. Тэпаемся на базу, если она найдена
           if myBase then
               teleportTo(myBase.CFrame + Vector3.new(0, 3, 0))
           else
               Rayfield:Notify({Name = "PraidSC", Content = "Твоя база не найдена! Настрой имя базы в коде.", Duration = 5})
           end
       else
           Rayfield:Notify({Name = "PraidSC", Content = "Брайанот не найден на карте!", Duration = 5})
       end
   end,
})

-- ====================================================================
-- ВКЛАДКА: ТЕЛЕПОРТ
-- ====================================================================
local TabTP = Window:CreateTab("Телепорт", 4483362458)

-- Функция динамического обновления списка игроков для телепорта на их базы
local playerBases = {}
for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer then
        table.insert(playerBases, plr.Name)
    end
end

TabTP:CreateDropdown({
   Name = "Телепорт на базу игрока",
   Options = playerBases,
   CurrentOption = "",
   MultipleOptions = false,
   Callback = function(SelectedOption)
       -- Ищем базу выбранного игрока. Обычно они лежат в папке вроде Workspace.Bases или называются по имени игрока
       local targetBase = Workspace:FindFirstChild("Bases") and Workspace.Bases:FindFirstChild(SelectedOption) 
                          or Workspace:FindFirstChild(SelectedOption .. "Base") 
                          or Workspace:FindFirstChild(SelectedOption) -- Как вариант, просто к самому игроку
       
       if targetBase then
           local cf = targetBase:IsA("Player") and targetBase.Character.HumanoidRootPart.CFrame or targetBase.CFrame
           teleportTo(cf + Vector3.new(0, 3, 0))
       else
           -- Если базу не нашли, просто телепортируемся к самому игроку
           local targetPlr = Players:FindFirstChild(SelectedOption)
           if targetPlr vectors and targetPlr.Character and targetPlr.Character:FindFirstChild("HumanoidRootPart") then
               teleportTo(targetPlr.Character.HumanoidRootPart.CFrame)
           else
               Rayfield:Notify({Name = "PraidSC", Content = "Не удалось найти базу или игрока!", Duration = 5})
           end
       end
   end,
})

-- ====================================================================
-- ВКЛАДКА: ПЕРСОНАЖ (БОНУС)
-- ====================================================================
local TabMisc = Window:CreateTab("Персонаж", 4483362458)

TabMisc:CreateSlider({
   Name = "Скорость бега (Speed)",
   Range = {16, 150},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(Value)
       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
           LocalPlayer.Character.Humanoid.WalkSpeed = Value
       end
   end,
})

TabMisc:CreateToggle({
   Name = "Бесконечный прыжок",
   CurrentValue = false,
   Callback = function(Value)
       _G.InfJump = Value
       game:GetService("UserInputService").JumpRequest:Connect(function()
           if _G.InfJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
               LocalPlayer.Character.Humanoid:ChangeState("Jumping")
           end
       end)
   end,
})

TabMisc:CreateButton({
   Name = "Подсветка (ESP) на Брайанотов",
   Callback = function()
       -- Подсвечивает цели сквозь стены
       for _, obj in ipairs(Workspace:GetChildren()) do
           if string.match(obj.Name:lower(), "bryan") or string.match(obj.Name:lower(), "брайн") then
               if not obj:FindFirstChild("PraidESP") then
                   local highlight = Instance.new("Highlight")
                   highlight.Name = "PraidESP"
                   highlight.FillColor = Color3.fromRGB(0, 255, 255)
                   highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                   highlight.Parent = obj
               end
           end
       end
   end,
})

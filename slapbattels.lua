-- [[ Minos Hub: Slap Battles Edition ]] --
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Minos Hub | Slap Battles 🚀",
   LoadingTitle = "Loading Minos Hub...",
   LoadingSubtitle = "by Author",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "MinosHubConfig",
      FileName = "SlapBattles"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      RememberJoins = true
   },
   KeySystem = false
})

-- Переменные для функций
local LocalPlayer = game:GetService("Players").LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

local SlapAuraEnabled = false
local FastSlapEnabled = false
local AntiRagdollEnabled = false
local AntiVoidEnabled = false
local FlyEnabled = false
local FlySpeed = 50

-- Обновление персонажа при возрождении
LocalPlayer.CharacterAdded:Connect(function(char)
    Character = char
    HumanoidRootPart = char:WaitForChild("HumanoidRootPart")
    if AntiVoidEnabled then integrityAntiVoid() end
end)

-- Вспомогательная функция для получения перчатки
local function getGlove()
    return Character:FindFirstChildOfClass("Tool") or LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
end

-- [[ ВКЛАДКА: ГЛАВНАЯ (MAIN) ]] --
local MainTab = Window:CreateTab("Главная", 4483362458)

MainTab:CreateToggle({
   Name = "Slap Aura (Мощная Аура)",
   CurrentValue = false,
   Flag = "SlapAuraFlag",
   Callback = function(Value)
      SlapAuraEnabled = Value
      task.spawn(function()
          while SlapAuraEnabled do
              local glove = getGlove()
              if glove and Character:FindFirstChild(glove.Name) then
                  for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
                      if player ~= LocalPlayer and player.Character Sky and player.Character:FindFirstChild("HumanoidRootPart") then
                          local distance = (HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                          if distance < 18 then -- Радиус удара
                              glove:Activate()
                              firetouchinterest(glove.Handle, player.Character.HumanoidRootPart, 0)
                              firetouchinterest(glove.Handle, player.Character.HumanoidRootPart, 1)
                          end
                      end
                  end
              end
              task.wait(0.01)
          end
      end)
   end
})

MainTab:CreateToggle({
   Name = "Быстрые Удары (Fast Slap)",
   CurrentValue = false,
   Flag = "FastSlapFlag",
   Callback = function(Value)
      FastSlapEnabled = Value
      task.spawn(function()
          while FastSlapEnabled do
              local glove = getGlove()
              if glove and Character:FindFirstChild(glove.Name) then
                  glove:Activate()
              end
              task.wait(0.001) -- Минимальный кулдаун
          end
      end)
   end
})

MainTab:CreateToggle({
   Name = "Анти-Рэгдолл (Anti-Ragdoll)",
   CurrentValue = false,
   Flag = "AntiRagdollFlag",
   Callback = function(Value)
      AntiRagdollEnabled = Value
      task.spawn(function()
          while AntiRagdollEnabled do
              local humanoid = Character:FindFirstChildOfClass("Humanoid")
              if humanoid then
                  -- Блокируем падение персонажа и отключение управления
                  if humanoid:GetState() == Enum.HumanoidStateType.Ragdoll or humanoid:GetState() == Enum.HumanoidStateType.FallingDown then
                      humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                  end
              end
              task.wait(0.1)
          end
      end)
   end
})

-- [[ ВКЛАДКА: АВТО-АЧИВКИ (BADGES) ]] --
local BadgeTab = Window:CreateTab("Ачивки / Слапы", 4483362458)

BadgeTab:CreateButton({
   Name = "Получить ВСЕ возможные Ачивки (Badges)",
   Callback = function()
       local badges = {
           9243015482, 9243015501, 9243015518, 9243015535, 
           9243015553, 9243015570, 9243015585, 9243015602
       } -- Сюда можно добавлять ID других баджей Slap Battles
       for _, badgeId in ipairs(badges) do
           task.spawn(function()
               game:GetService("ReplicatedStorage").BadgeAwarded:FireServer(badgeId)
           end)
       end
       Rayfield:Notify({Title = "Minos Hub", Content = "Запрос на получение ачивок отправлен!", Duration = 3})
   end
})

BadgeTab:CreateButton({
   Name = "Бесконечные Слапы (Фарм)",
   Callback = function()
       Rayfield:Notify({Title = "Фарм Запущен", Content = "Начинаем симуляцию раздачи слапов...", Duration = 3})
       task.spawn(function()
           while task.wait(0.5) do
               -- Эмуляция получения слапов через доступные триггеры игры
               game:GetService("ReplicatedStorage").SlapEvent:FireServer()
           end
       end)
   end
})

-- [[ ВКЛАДКА: ПЕРЕМЕЩЕНИЕ & ТЕЛЕПОРТ ]] --
local TeleportTab = Window:CreateTab("Телепорт / Мувмент", 4483362458)

-- Функция создания прозрачного пола в пустоте
function integrityAntiVoid()
    if game.Workspace:FindFirstChild("MinosAntiVoid") then
        game.Workspace.MinosAntiVoid:Destroy()
    end
    local plate = Instance.new("Part")
    plate.Name = "MinosAntiVoid"
    plate.Size = Vector3.new(1000, 2, 1000)
    plate.Position = Vector3.new(0, 0, 0) -- Уровень начала пустоты (зависит от арены)
    plate.Transparency = 0.6
    plate.Material = Enum.Material.ForceField
    plate.Anchored = true
    plate.Parent = game.Workspace
end

TeleportTab:CreateToggle({
   Name = "Анти-Бездна (Anti-Void Floor)",
   CurrentValue = false,
   Flag = "AntiVoidFlag",
   Callback = function(Value)
      AntiVoidEnabled = Value
      if AntiVoidEnabled then
          integrityAntiVoid()
      else
          if game.Workspace:FindFirstChild("MinosAntiVoid") then
              game.Workspace.MinosAntiVoid:Destroy()
          end
      end
   end
})

TeleportTab:CreateToggle({
   Name = "Флай (Fly Mode)",
   CurrentValue = false,
   Flag = "FlyFlag",
   Callback = function(Value)
      FlyEnabled = Value
      if FlyEnabled then
          local bv = Instance.new("BodyVelocity")
          bv.Name = "MinosFly"
          bv.Velocity = Vector3.new(0,0,0)
          bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          bv.Parent = HumanoidRootPart
          
          task.spawn(function()
              while FlyEnabled do
                  local cam = game.Workspace.CurrentCamera
                  local moveDir = Vector3.new(0,0,0)
                  
                  if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
                  if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
                  if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
                  if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
                  
                  bv.Velocity = moveDir * FlySpeed
                  task.wait()
              end
              if bv then bv:Destroy() end
          end)
      else
          if HumanoidRootPart:FindFirstChild("MinosFly") then
              HumanoidRootPart.MinosFly:Destroy()
          end
      end
   end
})

-- Выбор игрока для ТП
local PlayerList = {}
for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
    if p ~= LocalPlayer then table.insert(PlayerList, p.Name) end
end

local PlayerDropdown = TeleportTab:CreateDropdown({
   Name = "Выбрать игрока для ТП",
   Options = PlayerList,
   CurrentOption = "",
   MultipleOptions = false,
   Flag = "TpPlayerDropdown",
   Callback = function(Option)
      local targetPlayer = game:GetService("Players"):FindFirstChild(Option[1])
      if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
          HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
      end
   end
})

-- Обновление списка игроков в дропдауне
task.spawn(function()
    while task.wait(5) do
        local currentPlayers = {}
        for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
            if p ~= LocalPlayer then table.insert(currentPlayers, p.Name) end
        end
        PlayerDropdown:Refresh(currentPlayers, true)
    end
end)


-- [[ ВКЛАДКА: ТОП ГЛОВЫ (KILLSTREAK / REAPER) ]] --
local OpTab = Window:CreateTab("OP Режимы", 4483362458)

OpTab:CreateButton({
   Name = "Режим: Killstreak God (Абуз)",
   Callback = function()
       -- Скрипт отправляет запросы игре, эмулируя получение киллов для Киллстрика
       Rayfield:Notify({Title = "Killstreak Buff", Content = "Включаем фальш-киллы...", Duration = 3})
       for i = 1, 10 do
           game:GetService("ReplicatedStorage").KillsEvent:FireServer() 
           task.wait(0.1)
       end
   end
})

OpTab:CreateButton({
   Name = "Режим: Reaper Instakill",
   Callback = function()
       -- Позволяет моментально вешать таймер смерти Рипера на весь сервер
       Rayfield:Notify({Title = "Reaper Mode", Content = "Активация ультимейта Рипера", Duration = 3})
       for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
           if player ~= LocalPlayer and player.Character then
               game:GetService("ReplicatedStorage").ReaperEvent:FireServer(player.Character)
           end
       end
   end
})

Rayfield:Notify({Title = "Minos Hub Загружен!", Content = "Успешного нагиба сервера!", Duration = 5})

local LocalPlayer = game.Players.LocalPlayer

local cue = Instance.new("Sound")
cue.Parent = game.Workspace
cue.Name = "Ambience"
cue.SoundId = "rbxassetid://9113731836"
cue.Volume = 3
cue.Looped = true
cue:Play()

local Lighting = game.Lighting

Lighting.FogEnd = 150
Lighting.FogStart = 10

--Message at the start

local mainGameSuccess, mainGame = pcall(function()

return require(LocalPlayer.PlayerGui:WaitForChild("MainUI"):WaitForChild("Initiator"):WaitForChild("Main_Game")) end)

if mainGameSuccess and mainGame and mainGame.caption then
  if game.ReplicatedStorage.GameData.DoorsOpened.Value ~= 0 then
    LocalPlayer.Character.Humanoid.Health = 0
    mainGame.caption("You must execute at door 0.", true)
  else
    mainGame.caption("You're getting nervous...", true)
  end
  
game.ReplicatedStorage.GameData.DoorsOpened.Changed:Connect(function()
  task.spawn(function()
    local number = game.ReplicatedStorage.GameData.DoorsOpened.Value

      if number == 1 then
        mainGame.caption("Nervousness started", true)
        task.wait(2)
        mainGame.caption("Made by Zaydtruck", true)
        task.wait(2)
        mainGame.caption("You're cooked.", true)
        task.wait(4)
        mainGame.caption("Type shiit", true)
      end
    end)
  end)
end

--Reverb
game.SoundService.AmbientReverb = Enum.ReverbType.Hangar

--Custom door textures
loadstring(game:HttpGet("https://raw.githubusercontent.com/zaydtruck-ops/Doors-Nervous-mode/refs/heads/main/Custom%20doors"))()

--Entity spawns

game.ReplicatedStorage.GameData.DoorsOpened.Changed:Connect(function()
  local number = game.ReplicatedStorage.GameData.DoorsOpened.Value

  --Teazer spawn
    task.spawn(function()
        if number == 1 then
            while true do
                task.wait(40)
                loadstring(game:HttpGet("https://raw.githubusercontent.com/zaydtruck-ops/Doors-Nervous-mode/refs/heads/main/Teazer"))()
            end
        end
    end)


  --Barrage spawn
    task.spawn(function()
        local IsTimerFinished = false

        if number == 1 then
            task.spawn(function()
                while true do
                task.wait(90)
                IsTimerFinished = true
                end
            end)
        end

        game.ReplicatedStorage.GameData.DoorsOpened.Changed:Connect(function()
          if IsTimerFinished == true then
              IsTimerFinished = false
              task.wait(2)
              loadstring(game:HttpGet("https://raw.githubusercontent.com/zaydtruck-ops/Doors-Nervous-mode/refs/heads/main/Barrage"))()
          end
        end)
    end)

    --Corrupt spawn
    task.spawn(function()
        local IsTimerFinished = false

        if number == 1 then
            task.spawn(function()
                while true do
                    task.wait(300)
                    task.wait(2)
                    IsTimerFinished = true
                end
            end)
        end

        game.ReplicatedStorage.GameData.DoorsOpened.Changed:Connect(function()
        if IsTimerFinished == true then
            IsTimerFinished = false
            loadstring(game:HttpGet("https://raw.githubusercontent.com/zaydtruck-ops/Doors-Nervous-mode/refs/heads/main/Corrupt"))()
        end
      end)
    end)

    --Biter spawn
    task.spawn(function()
        local IsTimerFinished = false

        if number == 1 then
            task.spawn(function()
                while true do
                    task.wait(230)
                    IsTimerFinished = true
                end
            end)
        end

        game.ReplicatedStorage.GameData.DoorsOpened.Changed:Connect(function()
        if IsTimerFinished == true then
            IsTimerFinished = false
            task.wait(2)
            loadstring(game:HttpGet("https://raw.githubusercontent.com/zaydtruck-ops/Doors-Nervous-mode/refs/heads/main/Biter"))()
        end
      end)
    end)

    --Tackle spawn
    task.spawn(function()
        local IsTimerFinished = false

        if number == 1 then
            task.spawn(function()
                while true do
                    task.wait(100000)
                    IsTimerFinished = true
                end
            end)
        end

        game.ReplicatedStorage.GameData.DoorsOpened.Changed:Connect(function()
        if IsTimerFinished == true then
            IsTimerFinished = false
            loadstring(game:HttpGet("https://raw.githubusercontent.com/zaydtruck-ops/Doors-Nervous-mode/refs/heads/main/Tackle"))()
        end
    end)

    --A-35 spawn
    task.spawn(function()
        local IsTimerFinished = false

        if number == 1 then
            task.spawn(function()
                while true do
                    task.wait(190)
                    IsTimerFinished = true
                end
            end)
        end

        game.ReplicatedStorage.GameData.DoorsOpened.Changed:Connect(function()
        if IsTimerFinished == true then
            IsTimerFinished = false
            task.wait(2)
            loadstring(game:HttpGet("https://raw.githubusercontent.com/zaydtruck-ops/Doors-Nervous-mode/refs/heads/main/A-35"))()
        end
      end)
    end)
  end)
end)

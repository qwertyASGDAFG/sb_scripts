local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")
local player = Players.LocalPlayer

-- Configuration
local targetPosition = Vector3.new(-1110, 330, 5) 
local teleportDelay = 1 
local resetDelay = 1    
_G.AutoFarm = false 

-- UI Creation
local ScreenGui = Instance.new("ScreenGui")
local ToggleButton = Instance.new("TextButton")
local UIStroke = Instance.new("UIStroke")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "Delta_AutoFarm_V2"

ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleButton.Position = UDim2.new(0.5, -75, 0.2, 0)
ToggleButton.Size = UDim2.new(0, 150, 0, 50)
ToggleButton.Text = "Auto-Farm: OFF"
ToggleButton.TextColor3 = Color3.new(1, 1, 1)
ToggleButton.Draggable = true

UIStroke.Parent = ToggleButton
UIStroke.Thickness = 2

-- ANTI-AFK LOGIC
-- This triggers whenever the game thinks you are idle and prevents the kick.
player.Idled:Connect(function()
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
    task.wait(0.1)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    print("Anti-AFK: Prevented kick!")
end)

-- AUTO-FARM LOGIC
local function startFarming()
    while _G.AutoFarm do
        local character = player.Character
        local humanoid = character and character:FindFirstChild("Humanoid")
        
        if character and humanoid and humanoid.Health > 0 then
            -- 1. Teleport
            character:PivotTo(CFrame.new(targetPosition))

            -- 2. Press 'E'
            task.wait(0.1)
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
            task.wait(0.1) 
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
            task.wait(0.1)
            -- 3. Reset
            humanoid.Health = 0
            
            -- 4. Wait for Respawn
            player.CharacterAdded:Wait()
            task.wait(0.5) 
        else
            task.wait(1) 
        end
    end
end

-- Toggle Button Logic
ToggleButton.MouseButton1Click:Connect(function()
    _G.AutoFarm = not _G.AutoFarm
    
    if _G.AutoFarm then
        ToggleButton.Text = "Auto-Farm: ON"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        task.spawn(startFarming)
    else
        ToggleButton.Text = "Auto-Farm: OFF"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    end
end)

print("Script Loaded: Anti-AFK is Active.")

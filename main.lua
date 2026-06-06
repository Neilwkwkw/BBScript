local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")

local Player = Players.LocalPlayer
local Balls = workspace:WaitForChild("Balls")

local function IsTarget()
    return (Player.Character and Player.Character:FindFirstChild("Highlight"))
end

local function Parry()
    VirtualInputManager:SendKeyEvent(true, "F", false, game)
    task.wait(0.05)
    VirtualInputManager:SendKeyEvent(false, "F", false, game)
end

Balls.ChildAdded:Connect(function(Ball)
    if Ball:GetAttribute("realBall") ~= true then return end
    
    print("Ball spawned, waiting for parry moment...")
    
    Ball:GetPropertyChangedSignal("Position"):Connect(function()
        if IsTarget() and Ball.Parent then
            local Distance = (Ball.Position - workspace.CurrentCamera.Focus.Position).Magnitude
            
            if Distance < 30 then
                Parry()
                print("PARRIED! Distance:", Distance)
            end
        end
    end)
end)

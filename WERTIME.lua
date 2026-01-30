local LP = game:GetService("Players").LocalPlayer
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local PG = LP:WaitForChild("PlayerGui")

if PG:FindFirstChild("Wertime_V56") then PG.Wertime_V56:Destroy() end

local SG = Instance.new("ScreenGui", PG); SG.Name = "Wertime_V56"; SG.ResetOnSpawn = false
SG.DisplayOrder = 999999

local Main = Instance.new("TextLabel", SG)
Main.Size = UDim2.new(0, 100, 0, 40)
Main.Position = UDim2.new(0.5, -50, 0.5, 0)
Main.BackgroundColor3 = Color3.new(0,0,0)
Main.BorderSizePixel = 2
Main.BorderColor3 = Color3.new(0.6, 0, 1)
Main.Text = "JUMP: OFF"
Main.TextColor3 = Color3.new(1, 1, 1)
Main.Font = "SourceSansBold"
Main.TextSize = 14
Main.Active = true

local Dragging, DragInput, DragStart, StartPos, LastClick = false, nil, nil, nil, 0

Main.InputBegan:Connect(function(input)
    if not Dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        Dragging = true; DragInput = input; DragStart = input.Position; StartPos = Main.Position; LastClick = tick()
    end
end)

UIS.InputChanged:Connect(function(input)
    if Dragging and input == DragInput then
        local Delta = input.Position - DragStart
        if Delta.Magnitude > 5 then
            Main.Position = UDim2.new(StartPos.X.Scale, StartPos.X.Offset + Delta.X, StartPos.Y.Scale, StartPos.Y.Offset + Delta.Y)
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input == DragInput then
        if tick() - LastClick < 0.3 and (input.Position - DragStart).Magnitude < 5 then
            _G.J56 = not _G.J56
            Main.Text = _G.J56 and "JUMP: ON" or "JUMP: OFF"
            Main.BackgroundColor3 = _G.J56 and Color3.fromRGB(150, 0, 255) or Color3.new(0,0,0)
        end
        Dragging = false; DragInput = nil
    end
end)

RS.Heartbeat:Connect(function()
    if not _G.J56 then return end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end

    local rParams = RaycastParams.new()
    rParams.FilterDescendantsInstances = {char}
    local result = workspace:Raycast(hrp.Position, Vector3.new(0, -5, 0), rParams)

    if result and (hrp.Position.Y - result.Position.Y) < 4.05 then 
        hrp.CFrame = hrp.CFrame * CFrame.new(0, 1.05, 0)
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
        
        local f = hum.JumpPower - 1.05
        hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, f, hrp.AssemblyLinearVelocity.Z)
        
        task.defer(function()
            if hrp and hrp.Parent then
                hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, f, hrp.AssemblyLinearVelocity.Z)
            end
        end)
    end
end)

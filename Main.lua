-- Executor-friendly massive text prank

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Function to display massive text
local function showMassiveText(message)
    -- Remove old GUI if exists
    if player.PlayerGui:FindFirstChild("MassiveTextGui") then
        player.PlayerGui.MassiveTextGui:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "MassiveTextGui"
    screenGui.Parent = player.PlayerGui

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = message
    label.TextColor3 = Color3.fromRGB(255, 0, 0)
    label.TextScaled = true
    label.Font = Enum.Font.Antique
    label.TextStrokeTransparency = 0
    label.Parent = screenGui
end

-- Broadcast to all local clients in your executor (you only control your client)
for _, plr in pairs(Players:GetPlayers()) do
    if plr == player then
        showMassiveText("HI EVERYONE!") -- You see it on your screen
    else
        -- Cannot directly affect other clients in executor
        print("Found player:", plr.Name)
    end
end

-- Optional: run a custom message
showMassiveText("PRANK TIME!")

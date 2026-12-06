local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local remoteName = "SkyboxSync"
local remote = ReplicatedStorage:FindFirstChild(remoteName)
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = remoteName
    remote.Parent = ReplicatedStorage
end

local function applySkyboxClient(data)
    local SkyC = Lighting:FindFirstChildOfClass("Sky")
    if not SkyC then
        SkyC = Instance.new("Sky")
        SkyC.Parent = Lighting
    end
    SkyC.SkyboxBk = data.Bk or ""
    SkyC.SkyboxDn = data.Dn or ""
    SkyC.SkyboxFt = data.Ft or ""
    SkyC.SkyboxLf = data.Lf or ""
    SkyC.SkyboxRt = data.Rt or ""
    SkyC.SkyboxUp = data.Up or ""
    if data.Clock then
        Lighting.ClockTime = data.Clock
    end
    if data.Atmo then
        local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
        if not atmo then
            atmo = Instance.new("Atmosphere")
            atmo.Parent = Lighting
        end
        atmo.Density = data.Atmo.Density
        atmo.Haze = data.Atmo.Haze
        atmo.Glare = data.Atmo.Glare
        atmo.Color = data.Atmo.Color
        atmo.Decay = data.Atmo.Decay
    end
end

remote.OnClientEvent:Connect(applySkyboxClient)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SkyboxControlGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 420)
mainFrame.Position = UDim2.new(0, 20, 0, 100)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
title.Text = "Skybox Control Panel"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = mainFrame
local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = title

local function createInput(yPos, labelText, placeholder)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, 18)
    label.Position = UDim2.new(0, 10, 0, yPos)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = mainFrame

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -20, 0, 28)
    box.Position = UDim2.new(0, 10, 0, yPos + 18)
    box.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = placeholder
    box.PlaceholderColor3 = Color3.fromRGB(130, 130, 150)
    box.Font = Enum.Font.Gotham
    box.TextSize = 13
    box.Text = ""
    box.ClearTextOnFocus = false
    box.Parent = mainFrame
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = box
    return box
end

local placeIdBox = createInput(45, "Place ID", "contoh: 1818")
local jobIdBox = createInput(105, "Job ID", "contoh: abc-123-def")
local skyBkBox = createInput(165, "Skybox Back (Bk)", "rbxassetid://...")
local skyFtBox = createInput(225, "Skybox Front (Ft)", "rbxassetid://...")
local skyUpBox = createInput(285, "Skybox Up", "rbxassetid://...")

local applyBtn = Instance.new("TextButton")
applyBtn.Size = UDim2.new(0.45, 0, 0, 34)
applyBtn.Position = UDim2.new(0.03, 0, 1, -45)
applyBtn.BackgroundColor3 = Color3.fromRGB(80, 180, 120)
applyBtn.Text = "Apply Skybox"
applyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
applyBtn.Font = Enum.Font.GothamBold
applyBtn.TextSize = 13
applyBtn.Parent = mainFrame
local ac = Instance.new("UICorner")
ac.CornerRadius = UDim.new(0, 6)
ac.Parent = applyBtn

local randomBtn = Instance.new("TextButton")
randomBtn.Size = UDim2.new(0.45, 0, 0, 34)
randomBtn.Position = UDim2.new(0.52, 0, 1, -45)
randomBtn.BackgroundColor3 = Color3.fromRGB(180, 100, 60)
randomBtn.Text = "Random Sky"
randomBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
randomBtn.Font = Enum.Font.GothamBold
randomBtn.TextSize = 13
randomBtn.Parent = mainFrame
local rc = Instance.new("UICorner")
rc.CornerRadius = UDim.new(0, 6)
rc.Parent = randomBtn

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -20, 0, 30)
infoLabel.Position = UDim2.new(0, 10, 1, -85)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "PlaceId: " .. tostring(game.PlaceId) .. " | JobId: " .. tostring(game.JobId)
infoLabel.TextColor3 = Color3.fromRGB(150, 200, 255)
infoLabel.Font = Enum.Font.Gotham
infoLabel.TextSize = 10
infoLabel.TextWrapped = true
infoLabel.Parent = mainFrame

applyBtn.MouseButton1Click:Connect(function()
    local data = {
        Bk = skyBkBox.Text,
        Ft = skyFtBox.Text,
        Up = skyUpBox.Text,
        Dn = skyBkBox.Text,
        Lf = skyBkBox.Text,
        Rt = skyBkBox.Text,
        Clock = math.random(0, 24),
        Atmo = {
            Density = math.random(1, 100) / 100,
            Haze = math.random(1, 100) / 50,
            Glare = math.random(1, 100) / 20,
            Color = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255)),
            Decay = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255))
        }
    }
    remote:FireServer(data, placeIdBox.Text, jobIdBox.Text)
end)

randomBtn.MouseButton1Click:Connect(function()
    local data = {
        Bk = "rbxassetid://" .. tostring(math.random(100000, 999999999)),
        Dn = "rbxassetid://" .. tostring(math.random(100000, 999999999)),
        Ft = "rbxassetid://" .. tostring(math.random(100000, 999999999)),
        Lf = "rbxassetid://" .. tostring(math.random(100000, 999999999)),
        Rt = "rbxassetid://" .. tostring(math.random(100000, 999999999)),
        Up = "rbxassetid://" .. tostring(math.random(100000, 999999999)),
        Clock = math.random(0, 24),
        Atmo = {
            Density = math.random(1, 100) / 100,
            Haze = math.random(1, 100) / 50,
            Glare = math.random(1, 100) / 20,
            Color = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255)),
            Decay = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255))
        }
    }
    remote:FireServer(data, placeIdBox.Text, jobIdBox.Text)
end)

if game:GetService("RunService"):IsServer() then
    remote.OnServerEvent:Connect(function(plr, data, placeId, jobId)
        print("Request from: " .. plr.Name .. " | PlaceId: " .. tostring(placeId) .. " | JobId: " .. tostring(jobId))
        remote:FireAllClients(data)
    end)
end

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 50, 0, 50)
toggleBtn.Position = UDim2.new(1, -70, 0, 20)
toggleBtn.BackgroundColor3 = Color3.fromRGB(80, 120, 200)
toggleBtn.Text = "GUI"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 14
toggleBtn.Parent = screenGui
local tc = Instance.new("UICorner")
tc.CornerRadius = UDim.new(0, 25)
tc.Parent = toggleBtn

toggleBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

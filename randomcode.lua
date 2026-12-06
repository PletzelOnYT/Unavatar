-- Clemon Morph UI Wrapper
-- Fetches the script, exposes internal functions globally, and creates a draggable UI.

local url = "https://raw.githubusercontent.com/blazejake224-code/Clemonlangsroclothesfixed/refs/heads/main/Update%200.2"
local source = game:HttpGet(url)

-- 1. Patch the script to expose the Function table and currentMorph globally
source = source:gsub("local Function = %{\}", "_G.MorphFunc = {}\nlocal Function = _G.MorphFunc")
source = source:gsub("local currentMorph = 1", "_G.currentMorph = 1")
source = source:gsub("currentMorph%+=1", "_G.currentMorph = _G.currentMorph + 1")
source = source:gsub("if currentMorph > #keys then currentMorph = 1 end", "if _G.currentMorph > #keys then _G.currentMorph = 1 end")
source = source:gsub("keys%[currentMorph%]", "keys[_G.currentMorph]")

-- 2. Execute the modified script
local success, err = pcall(function()
    loadstring(source)()
end)

if not success then
    warn("Failed to load Clemon Morph script: " .. tostring(err))
    return
end

-- 3. Create the UI
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local localPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ClemonMorphUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 220, 0, 320)
Frame.Position = UDim2.new(0.5, -110, 0.5, -160)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Text = "Clemon Morph UI"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.Parent = Frame

local function createButton(text, yPos, action)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 32)
    Button.Position = UDim2.new(0, 5, 0, yPos)
    Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Text = text
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 14
    Button.Parent = Frame

    Button.MouseButton1Click:Connect(function()
        local btnSuccess, btnErr = pcall(action)
        if not btnSuccess then
            warn("Button action failed: " .. tostring(btnErr))
        end
    end)

    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    end)
    Button.MouseLeave:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end)
end

-- Button: Toggle UV (Original Keybind: C)
createButton("Toggle UV", 40, function()
    if PlayerData and PlayerData[localPlayer.Name] then
        PlayerData[localPlayer.Name].UVToggle = not PlayerData[localPlayer.Name].UVToggle
        _G.MorphFunc.CharacterExecute(localPlayer.Character, localPlayer.Name)
    end
end)

-- Button: Scale Up (Original Keybind: Right Bracket)
createButton("Scale Up (+0.1)", 77, function()
    if PlayerData and PlayerData[localPlayer.Name] then
        local data = PlayerData[localPlayer.Name]
        data.BreastsScale = (data.BreastsScale or 1) + 0.1
        data.ButtsScale = (data.ButtsScale or 1) + 0.1
        _G.MorphFunc.CharacterExecute(localPlayer.Character, localPlayer.Name)
    end
end)

-- Button: Scale Down (Original Keybind: Left Bracket)
createButton("Scale Down (-0.1)", 114, function()
    if PlayerData and PlayerData[localPlayer.Name] then
        local data = PlayerData[localPlayer.Name]
        data.BreastsScale = (data.BreastsScale or 1) - 0.1
        data.ButtsScale = (data.ButtsScale or 1) - 0.1
        _G.MorphFunc.CharacterExecute(localPlayer.Character, localPlayer.Name)
    end
end)

-- Button: Execute All (Original Keybind: B)
createButton("Execute All Players", 151, function()
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            _G.MorphFunc.CharacterExecute(player.Character, player.Name)
        end
    end
end)

-- Button: Next Morph (Original Keybind: P)
createButton("Next Morph", 188, function()
    local partList = _G.MorphFunc.PartListDefault()
    local keys = {}
    for k in pairs(partList) do
        table.insert(keys, k)
    end
    _G.currentMorph = (_G.currentMorph or 1) + 1
    if _G.currentMorph > #keys then _G.currentMorph = 1 end
    
    local morph = keys[_G.currentMorph]
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character and PlayerData[player.Name] then
            PlayerData[player.Name]["SelectedMorph"] = _G.MorphFunc.PartListDefault()[morph]
            _G.MorphFunc.CharacterExecute(player.Character, player.Name)
        end
    end
end)

-- Button: Click-to-Execute Mode (Original Keybind: =)
createButton("Click-to-Execute Mode", 225, function()
    local playerMouse = localPlayer:GetMouse()
    local highlight = Instance.new("Highlight")
    local lastModel = nil 

    local function updateHighlight()
        local target = playerMouse.Target
        local model = target and target:FindFirstAncestorOfClass("Model")
        if model ~= lastModel then
            lastModel = model
            highlight.Parent = nil 
            if model and model:FindFirstChildOfClass("Humanoid") then
                highlight.Parent = model
            end
        end
    end

    local updateConn = RunService.RenderStepped:Connect(updateHighlight)
    local clickConn = nil
    clickConn = playerMouse.Button1Down:Connect(function()
        local selectedCharacter = highlight.Parent 
        if selectedCharacter then
            _G.MorphFunc.CharacterExecute(selectedCharacter, selectedCharacter.Name)
        end
        updateConn:Disconnect() 
        clickConn:Disconnect()
        highlight:Destroy() 
    end)
end)

-- Make UI Draggable
local dragging = false
local dragInput, mousePos, framePos
Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        mousePos = input.Position
        framePos = Frame.Position
    end
end)
Title.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - mousePos
        Frame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
    end
end)

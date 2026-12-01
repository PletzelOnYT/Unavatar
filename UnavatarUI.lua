-- 1. Load the Unavatar repository script
loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/main/ClemonRC.lua"))()

-- 2. UI Setup
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Clean up any existing UI to prevent duplicates
if playerGui:FindFirstChild("UnavatarUI") then
    playerGui.UnavatarUI:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "UnavatarUI"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

-- Main Draggable Button (Toggle)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 60, 0, 60)
mainFrame.Position = UDim2.new(0.9, 0, 0.8, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Thickness = 3
stroke.Color = Color3.fromRGB(80, 180, 255)
stroke.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "U"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = mainFrame

-- Expandable Menu Frame
local menuFrame = Instance.new("Frame")
menuFrame.Name = "MenuFrame"
menuFrame.Size = UDim2.new(0, 160, 0, 0)
menuFrame.Position = UDim2.new(0, 0, 1, 8)
menuFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menuFrame.BorderSizePixel = 0
menuFrame.Visible = false
menuFrame.Parent = mainFrame

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 12)
menuCorner.Parent = menuFrame

local menuStroke = Instance.new("UIStroke")
menuStroke.Thickness = 2
menuStroke.Color = Color3.fromRGB(80, 180, 255)
menuStroke.Parent = menuFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 6)
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = menuFrame

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 6)
padding.PaddingBottom = UDim.new(0, 6)
padding.Parent = menuFrame

-- Function to create styled menu buttons
local function createMenuButton(text, keyCode, layoutOrder)
    local btn = Instance.new("TextButton")
    btn.Name = text .. "Btn"
    btn.Size = UDim2.new(1, -12, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamMedium
    btn.BorderSizePixel = 0
    btn.LayoutOrder = layoutOrder
    btn.Parent = menuFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    -- Hover effects
    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end)
    
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end)
    
    -- Click action (simulates the keybind the Unavatar script listens for)
    btn.MouseButton1Click:Connect(function()
        local VirtualInputManager = game:GetService("VirtualInputManager")
        VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.05)
        VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
        
        -- Visual click feedback
        btn.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
        btn.TextColor3 = Color3.fromRGB(25, 25, 25)
        task.wait(0.15)
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    
    return btn
end

-- 3. Create Buttons mapped to Unavatar's features
createMenuButton("👕 Toggle Clothes", Enum.KeyCode.C, 1)          -- Toggles UV / Clothing state
createMenuButton("🔄 Next Morph (All)", Enum.KeyCode.P, 2)        -- Cycles morph for EVERYONE
createMenuButton("👤 Morph Only Me", Enum.KeyCode.M, 3)           -- NEW: Cycles morph for LOCAL PLAYER ONLY
createMenuButton("👥 Apply to All", Enum.KeyCode.B, 4)            -- Applies current morph to all players
createMenuButton("➕ Scale Up", Enum.KeyCode.RightBracket, 5)     -- Increases breast/butt scale
createMenuButton("➖ Scale Down", Enum.KeyCode.LeftBracket, 6)    -- Decreases breast/butt scale
createMenuButton("🍈 Breast Bounce +", Enum.KeyCode.Semicolon, 7)
createMenuButton("🍈 Breast Bounce -", Enum.KeyCode.Quote, 8)
createMenuButton("🍑 Butt Bounce +", Enum.KeyCode.Period, 9)
createMenuButton("🍑 Butt Bounce -", Enum.KeyCode.Slash, 10)

-- Auto-resize menu frame to fit all buttons perfectly
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    menuFrame.Size = UDim2.new(0, 160, 0, listLayout.AbsoluteContentSize.Y + 12)
end)

-- Toggle menu visibility on main button click
local isMenuOpen = false
mainFrame.MouseButton1Click:Connect(function()
    isMenuOpen = not isMenuOpen
    menuFrame.Visible = isMenuOpen
    if isMenuOpen then
        titleLabel.Text = "✕"
        mainFrame.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
        titleLabel.TextColor3 = Color3.fromRGB(25, 25, 25)
    else
        titleLabel.Text = "U"
        mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end)

-- 4. Draggable Logic
local UserInputService = game:GetService("UserInputService")
local dragging = false
local dragStart, startPos

mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("✅ Unavatar UI loaded successfully! Click the 'U' button to open the control panel.")

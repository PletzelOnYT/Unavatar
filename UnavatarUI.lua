-- 1. Load the Unavatar repository script
loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/feature/manual-chat-morph-poc/ClemonRC.lua"))()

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
local mainFrame = Instance.new("TextButton")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 60, 0, 60)
mainFrame.Position = UDim2.new(0.9, 0, 0.8, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.AutoButtonColor = false
mainFrame.Text = ""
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
local controls = playerGui:WaitForChild("UnavatarLocalControls", 20)
if not controls then error("Unavatar core did not create its local controls folder.") end

local actionByLabel = {
    ["👕 Toggle Clothes"] = "ToggleClothes",
    ["🔄 Next Morph (All)"] = "NextMorphAll",
    ["👤 Morph Only Me"] = "NextMorphLocal",
    ["👥 Apply to All"] = "ApplyToAll",
    ["➕ Scale Up"] = "ScaleUp",
    ["➖ Scale Down"] = "ScaleDown",
    ["🍈 Breast Bounce +"] = "BreastBounceUp",
    ["🍈 Breast Bounce -"] = "BreastBounceDown",
    ["🍑 Butt Bounce +"] = "ButtBounceUp",
    ["🍑 Butt Bounce -"] = "ButtBounceDown",
}

local function createMenuButton(text, actionName, layoutOrder)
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
    
    btn.Activated:Connect(function()
        local event = controls:FindFirstChild(actionName)
        if event and event:IsA("BindableEvent") then
            event:Fire()
        else
            warn("Unavatar UI: missing action " .. actionName)
        end
        btn.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
        btn.TextColor3 = Color3.fromRGB(25, 25, 25)
        task.delay(0.15, function()
            if btn.Parent then
                btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            end
        end)
    end)
    
    return btn
end

-- 3. Create Buttons mapped to Unavatar's features
createMenuButton("👕 Toggle Clothes", actionByLabel["👕 Toggle Clothes"], 1)
createMenuButton("🔄 Next Morph (All)", actionByLabel["🔄 Next Morph (All)"], 2)
createMenuButton("👤 Morph Only Me", actionByLabel["👤 Morph Only Me"], 3)
createMenuButton("👥 Apply to All", actionByLabel["👥 Apply to All"], 4)
createMenuButton("➕ Scale Up", actionByLabel["➕ Scale Up"], 5)
createMenuButton("➖ Scale Down", actionByLabel["➖ Scale Down"], 6)
createMenuButton("🍈 Breast Bounce +", actionByLabel["🍈 Breast Bounce +"], 7)
createMenuButton("🍈 Breast Bounce -", actionByLabel["🍈 Breast Bounce -"], 8)
createMenuButton("🍑 Butt Bounce +", actionByLabel["🍑 Butt Bounce +"], 9)
createMenuButton("🍑 Butt Bounce -", actionByLabel["🍑 Butt Bounce -"], 10)
createMenuButton("📤 Share Current Morph", "ShareCurrentMorph", 11)

-- Chat share panel: copy the generated payload and manually paste each line into chat.
local sharePanel = Instance.new("Frame")
sharePanel.Name = "ChatMorphSharePanel"
sharePanel.Size = UDim2.new(0, 360, 0, 270)
sharePanel.Position = UDim2.new(0.5, -180, 0.5, -135)
sharePanel.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
sharePanel.BorderSizePixel = 0
sharePanel.Visible = false
sharePanel.ZIndex = 20
sharePanel.Parent = screenGui
local shareCorner = Instance.new("UICorner")
shareCorner.CornerRadius = UDim.new(0, 10)
shareCorner.Parent = sharePanel
local shareStroke = Instance.new("UIStroke")
shareStroke.Color = Color3.fromRGB(80, 180, 255)
shareStroke.Thickness = 2
shareStroke.Parent = sharePanel
local shareTitle = Instance.new("TextLabel")
shareTitle.Size = UDim2.new(1, -44, 0, 34)
shareTitle.Position = UDim2.new(0, 10, 0, 4)
shareTitle.BackgroundTransparency = 1
shareTitle.Text = "Manual Morph Share"
shareTitle.TextColor3 = Color3.new(1, 1, 1)
shareTitle.Font = Enum.Font.GothamBold
shareTitle.TextSize = 16
shareTitle.TextXAlignment = Enum.TextXAlignment.Left
shareTitle.ZIndex = 21
shareTitle.Parent = sharePanel
local closeShare = Instance.new("TextButton")
closeShare.Size = UDim2.new(0, 30, 0, 28)
closeShare.Position = UDim2.new(1, -36, 0, 5)
closeShare.Text = "X"
closeShare.TextColor3 = Color3.new(1, 1, 1)
closeShare.BackgroundColor3 = Color3.fromRGB(65, 65, 65)
closeShare.ZIndex = 21
closeShare.Parent = sharePanel
closeShare.Activated:Connect(function() sharePanel.Visible = false end)
local shareCode = Instance.new("TextLabel")
shareCode.Size = UDim2.new(1, -20, 0, 24)
shareCode.Position = UDim2.new(0, 10, 0, 40)
shareCode.BackgroundTransparency = 1
shareCode.Text = "Click Share Current Morph to generate a code."
shareCode.TextColor3 = Color3.fromRGB(130, 200, 255)
shareCode.Font = Enum.Font.GothamMedium
shareCode.TextSize = 13
shareCode.TextXAlignment = Enum.TextXAlignment.Left
shareCode.ZIndex = 21
shareCode.Parent = sharePanel
local shareText = Instance.new("TextBox")
shareText.Size = UDim2.new(1, -20, 0, 150)
shareText.Position = UDim2.new(0, 10, 0, 68)
shareText.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
shareText.TextColor3 = Color3.new(1, 1, 1)
shareText.PlaceholderText = "Generated chat messages will appear here."
shareText.Text = ""
shareText.ClearTextOnFocus = false
shareText.MultiLine = true
shareText.TextWrapped = true
shareText.TextXAlignment = Enum.TextXAlignment.Left
shareText.TextYAlignment = Enum.TextYAlignment.Top
shareText.Font = Enum.Font.Code
shareText.TextSize = 12
shareText.ZIndex = 21
shareText.Parent = sharePanel
local copyShare = Instance.new("TextButton")
copyShare.Size = UDim2.new(0, 150, 0, 30)
copyShare.Position = UDim2.new(0, 10, 1, -40)
copyShare.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
copyShare.TextColor3 = Color3.fromRGB(20, 20, 20)
copyShare.Font = Enum.Font.GothamBold
copyShare.TextSize = 12
copyShare.Text = "Copy All Messages"
copyShare.ZIndex = 21
copyShare.Parent = sharePanel
local shareStatus
local shareMessages = {}
local shareMessageIndex = 1
copyShare.Text = "Copy Next Line"
copyShare.Activated:Connect(function()
    local currentLine = shareMessages[shareMessageIndex]
    if not currentLine then
        copyShare.Text = "All Lines Copied"
        return
    end
    if type(setclipboard) == "function" then
        local ok = pcall(setclipboard, currentLine)
        if not ok then
            shareText.Text = currentLine
            shareText:CaptureFocus()
            shareMessageIndex += 1
            shareStatus.Text = "Copy the displayed line manually, send it, then click Next Line."
            copyShare.Text = shareMessages[shareMessageIndex] and "Next Line" or "Last Line Shown"
            return
        end
    else
        shareText.Text = currentLine
        shareText:CaptureFocus()
        shareMessageIndex += 1
        shareStatus.Text = "Copy the displayed line manually, send it, then click Next Line."
        copyShare.Text = shareMessages[shareMessageIndex] and "Next Line" or "Last Line Shown"
        return
    end
    shareMessageIndex += 1
    if shareMessages[shareMessageIndex] then
        shareText.Text = shareMessages[shareMessageIndex]
        shareStatus.Text = "Paste and send the copied line, then copy the next."
        copyShare.Text = "Copy Next Line"
    else
        shareText.Text = currentLine
        shareStatus.Text = "All lines copied. Send the last copied line in chat."
        copyShare.Text = "All Lines Copied"
    end
end)
shareStatus = Instance.new("TextLabel")
shareStatus.Size = UDim2.new(1, -170, 0, 30)
shareStatus.Position = UDim2.new(0, 168, 1, -40)
shareStatus.BackgroundTransparency = 1
shareStatus.Text = "Receiver starts automatically."
shareStatus.TextColor3 = Color3.fromRGB(190, 190, 190)
shareStatus.Font = Enum.Font.Gotham
shareStatus.TextSize = 10
shareStatus.TextWrapped = true
shareStatus.ZIndex = 21
shareStatus.Parent = sharePanel

local shareReady = controls:WaitForChild("ChatMorphShareReady", 10)
local chatStatus = controls:WaitForChild("ChatMorphStatus", 10)
if shareReady then
    shareReady.Event:Connect(function(codeName, messages)
        shareMessages = messages
        shareMessageIndex = 1
        shareCode.Text = "Code name: " .. tostring(codeName) .. "  •  " .. tostring(#messages) .. " chat lines"
        shareText.Text = messages[1] or ""
        shareStatus.Text = "Copy a line, paste it in chat, send it, then copy the next."
        copyShare.Text = "Copy Next Line"
        sharePanel.Visible = true
    end)
end
if chatStatus then
    chatStatus.Event:Connect(function(message)
        shareStatus.Text = tostring(message)
    end)
end

-- Auto-resize menu frame to fit all buttons perfectly
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    menuFrame.Size = UDim2.new(0, 160, 0, listLayout.AbsoluteContentSize.Y + 12)
end)

-- Toggle menu visibility on main button click
local isMenuOpen = false
local suppressToggleAfterDrag = false
mainFrame.Activated:Connect(function()
    if suppressToggleAfterDrag then
        suppressToggleAfterDrag = false
        return
    end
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
        if delta.Magnitude > 5 then
            suppressToggleAfterDrag = true
        end
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("✅ Unavatar UI loaded successfully! Click the 'U' button to open the control panel.")

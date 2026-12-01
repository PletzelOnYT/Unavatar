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
menuFrame.Size = UDim2.new(0, 440, 0, 282)
menuFrame.AnchorPoint = Vector2.new(0.5, 0.5)
menuFrame.Position = UDim2.fromScale(0.5, 0.5)
menuFrame.BackgroundColor3 = Color3.fromRGB(0, 45, 235)
menuFrame.BorderSizePixel = 0
menuFrame.Visible = false
menuFrame.Parent = screenGui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 12)
menuCorner.Parent = menuFrame

local menuStroke = Instance.new("UIStroke")
menuStroke.Thickness = 2
menuStroke.Color = Color3.fromRGB(10, 20, 90)
menuStroke.Parent = menuFrame

local menuHeader = Instance.new("Frame")
menuHeader.Name = "Header"
menuHeader.Size = UDim2.new(1, 0, 0, 28)
menuHeader.BackgroundColor3 = Color3.fromRGB(0, 20, 190)
menuHeader.BorderSizePixel = 0
menuHeader.ZIndex = 5
menuHeader.Parent = menuFrame

local menuHeaderTitle = Instance.new("TextLabel")
menuHeaderTitle.Size = UDim2.new(1, -58, 1, 0)
menuHeaderTitle.Position = UDim2.new(0, 8, 0, 0)
menuHeaderTitle.BackgroundTransparency = 1
menuHeaderTitle.Text = "UNAVATAR"
menuHeaderTitle.TextColor3 = Color3.new(1, 1, 1)
menuHeaderTitle.Font = Enum.Font.GothamBold
menuHeaderTitle.TextSize = 12
menuHeaderTitle.TextXAlignment = Enum.TextXAlignment.Center
menuHeaderTitle.ZIndex = 6
menuHeaderTitle.Parent = menuHeader

local closeMenu = Instance.new("TextButton")
closeMenu.Size = UDim2.new(0, 24, 0, 22)
closeMenu.Position = UDim2.new(1, -27, 0, 3)
closeMenu.BackgroundColor3 = Color3.fromRGB(175, 35, 35)
closeMenu.Text = "X"
closeMenu.TextColor3 = Color3.new(1, 1, 1)
closeMenu.Font = Enum.Font.GothamBold
closeMenu.TextSize = 12
closeMenu.BorderSizePixel = 0
closeMenu.ZIndex = 7
closeMenu.Parent = menuHeader

local menuContent = Instance.new("Frame")
menuContent.Name = "MenuContent"
menuContent.Position = UDim2.new(0, 8, 0, 36)
menuContent.Size = UDim2.new(0, 268, 1, -44)
menuContent.BackgroundTransparency = 1
menuContent.Parent = menuFrame

local listLayout = Instance.new("UIGridLayout")
listLayout.CellSize = UDim2.new(0, 130, 0, 32)
listLayout.CellPadding = UDim2.new(0, 6, 0, 6)
listLayout.FillDirectionMaxCells = 2
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = menuContent

local infoPanel = Instance.new("Frame")
infoPanel.Name = "InfoPanel"
infoPanel.Position = UDim2.new(0, 284, 0, 38)
infoPanel.Size = UDim2.new(1, -292, 1, -46)
infoPanel.BackgroundColor3 = Color3.fromRGB(0, 35, 190)
infoPanel.BorderSizePixel = 0
infoPanel.Parent = menuFrame

local infoText = Instance.new("TextLabel")
infoText.Size = UDim2.new(1, -12, 0, 52)
infoText.Position = UDim2.new(0, 6, 0, 8)
infoText.BackgroundTransparency = 1
infoText.Text = "Morph tools\nCommunity presets\nManual sharing"
infoText.TextColor3 = Color3.new(1, 1, 1)
infoText.Font = Enum.Font.GothamMedium
infoText.TextSize = 12
infoText.TextWrapped = true
infoText.Parent = infoPanel

local infoPlaceholder = Instance.new("TextLabel")
infoPlaceholder.Size = UDim2.new(1, -12, 0, 70)
infoPlaceholder.Position = UDim2.new(0, 6, 0, 70)
infoPlaceholder.BackgroundTransparency = 1
infoPlaceholder.Text = "Discord\nlink coming soon"
infoPlaceholder.TextColor3 = Color3.fromRGB(220, 230, 255)
infoPlaceholder.Font = Enum.Font.GothamBold
infoPlaceholder.TextSize = 13
infoPlaceholder.TextWrapped = true
infoPlaceholder.Parent = infoPanel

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
    btn.Size = UDim2.new(0, 130, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(48, 48, 58)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamMedium
    btn.BorderSizePixel = 0
    btn.LayoutOrder = layoutOrder
    btn.Parent = menuContent
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 2)
    btnCorner.Parent = btn
    
    -- Hover effects
    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(75, 85, 115)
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
        btn.BackgroundColor3 = Color3.fromRGB(0, 105, 55)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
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
createMenuButton("🌐 Community Avatars", "OpenCommunityAvatars", 12)

-- Chat share panel: copy the generated payload and manually paste each line into chat.
local sharePanel = Instance.new("Frame")
sharePanel.Name = "ChatMorphSharePanel"
sharePanel.Size = UDim2.new(0, 360, 0, 270)
sharePanel.AnchorPoint = Vector2.new(0.5, 0.5)
sharePanel.Position = UDim2.fromScale(0.5, 0.5)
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
local communityStatus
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
        if communityStatus then communityStatus.Text = tostring(message) end
    end)
end

-- Approved community presets are read from the public GitHub folder on main.
local HttpService = game:GetService("HttpService")
local communityFolderApi = "https://api.github.com/repos/PletzelOnYT/Unavatar/contents/CommunityAvatars?ref=main"
local communityRawBase = "https://raw.githubusercontent.com/PletzelOnYT/Unavatar/main/CommunityAvatars/"
local communityPresets = {}

local communityPanel = Instance.new("Frame")
communityPanel.Name = "CommunityAvatarsPanel"
communityPanel.Size = UDim2.new(0, 390, 0, 410)
communityPanel.AnchorPoint = Vector2.new(0.5, 0.5)
communityPanel.Position = UDim2.fromScale(0.5, 0.5)
communityPanel.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
communityPanel.BorderSizePixel = 0
communityPanel.Visible = false
communityPanel.ZIndex = 30
communityPanel.Parent = screenGui
local communityCorner = Instance.new("UICorner")
communityCorner.CornerRadius = UDim.new(0, 10)
communityCorner.Parent = communityPanel
local communityStroke = Instance.new("UIStroke")
communityStroke.Color = Color3.fromRGB(80, 180, 255)
communityStroke.Thickness = 2
communityStroke.Parent = communityPanel

local communityTitle = Instance.new("TextLabel")
communityTitle.Size = UDim2.new(1, -50, 0, 34)
communityTitle.Position = UDim2.new(0, 12, 0, 5)
communityTitle.BackgroundTransparency = 1
communityTitle.Text = "Community Avatars"
communityTitle.TextColor3 = Color3.new(1, 1, 1)
communityTitle.Font = Enum.Font.GothamBold
communityTitle.TextSize = 17
communityTitle.TextXAlignment = Enum.TextXAlignment.Left
communityTitle.ZIndex = 31
communityTitle.Parent = communityPanel

local closeCommunity = Instance.new("TextButton")
closeCommunity.Size = UDim2.new(0, 30, 0, 28)
closeCommunity.Position = UDim2.new(1, -38, 0, 6)
closeCommunity.Text = "X"
closeCommunity.TextColor3 = Color3.new(1, 1, 1)
closeCommunity.BackgroundColor3 = Color3.fromRGB(65, 65, 65)
closeCommunity.ZIndex = 31
closeCommunity.Parent = communityPanel
closeCommunity.Activated:Connect(function() communityPanel.Visible = false end)

local communitySearch = Instance.new("TextBox")
communitySearch.Size = UDim2.new(1, -112, 0, 30)
communitySearch.Position = UDim2.new(0, 10, 0, 43)
communitySearch.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
communitySearch.TextColor3 = Color3.new(1, 1, 1)
communitySearch.PlaceholderText = "Search name or preset code..."
communitySearch.Text = ""
communitySearch.ClearTextOnFocus = false
communitySearch.Font = Enum.Font.Gotham
communitySearch.TextSize = 12
communitySearch.ZIndex = 31
communitySearch.Parent = communityPanel

local communityRefresh = Instance.new("TextButton")
communityRefresh.Size = UDim2.new(0, 88, 0, 30)
communityRefresh.Position = UDim2.new(1, -98, 0, 43)
communityRefresh.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
communityRefresh.TextColor3 = Color3.fromRGB(20, 20, 20)
communityRefresh.Font = Enum.Font.GothamBold
communityRefresh.TextSize = 12
communityRefresh.Text = "Refresh"
communityRefresh.ZIndex = 31
communityRefresh.Parent = communityPanel

communityStatus = Instance.new("TextLabel")
communityStatus.Size = UDim2.new(1, -20, 0, 24)
communityStatus.Position = UDim2.new(0, 10, 0, 78)
communityStatus.BackgroundTransparency = 1
communityStatus.Text = "Press Refresh to load approved presets."
communityStatus.TextColor3 = Color3.fromRGB(185, 185, 185)
communityStatus.Font = Enum.Font.Gotham
communityStatus.TextSize = 11
communityStatus.TextXAlignment = Enum.TextXAlignment.Left
communityStatus.ZIndex = 31
communityStatus.Parent = communityPanel

local communityScroll = Instance.new("ScrollingFrame")
communityScroll.Size = UDim2.new(1, -20, 1, -140)
communityScroll.Position = UDim2.new(0, 10, 0, 105)
communityScroll.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
communityScroll.BorderSizePixel = 0
communityScroll.ScrollBarThickness = 5
communityScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
communityScroll.ZIndex = 31
communityScroll.Parent = communityPanel
local communityList = Instance.new("UIListLayout")
communityList.Padding = UDim.new(0, 5)
communityList.SortOrder = Enum.SortOrder.LayoutOrder
communityList.Parent = communityScroll
local communityListPadding = Instance.new("UIPadding")
communityListPadding.PaddingTop = UDim.new(0, 6)
communityListPadding.PaddingLeft = UDim.new(0, 6)
communityListPadding.PaddingRight = UDim.new(0, 6)
communityListPadding.Parent = communityScroll

local communityCodeBox = Instance.new("TextBox")
communityCodeBox.Size = UDim2.new(0, 120, 0, 26)
communityCodeBox.Position = UDim2.new(0, 10, 1, -29)
communityCodeBox.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
communityCodeBox.TextColor3 = Color3.new(1, 1, 1)
communityCodeBox.PlaceholderText = "Preset code"
communityCodeBox.Text = ""
communityCodeBox.ClearTextOnFocus = false
communityCodeBox.Font = Enum.Font.Code
communityCodeBox.TextSize = 12
communityCodeBox.ZIndex = 31
communityCodeBox.Parent = communityPanel

local communityLoadCode = Instance.new("TextButton")
communityLoadCode.Size = UDim2.new(0, 100, 0, 26)
communityLoadCode.Position = UDim2.new(0, 138, 1, -29)
communityLoadCode.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
communityLoadCode.TextColor3 = Color3.fromRGB(20, 20, 20)
communityLoadCode.Font = Enum.Font.GothamBold
communityLoadCode.TextSize = 11
communityLoadCode.Text = "Load Code"
communityLoadCode.ZIndex = 31
communityLoadCode.Parent = communityPanel

local communityDiscordHint = Instance.new("TextLabel")
communityDiscordHint.Size = UDim2.new(1, -250, 0, 28)
communityDiscordHint.Position = UDim2.new(0, 246, 1, -30)
communityDiscordHint.BackgroundTransparency = 1
communityDiscordHint.Text = "Submit morphs on Discord for review."
communityDiscordHint.TextColor3 = Color3.fromRGB(180, 180, 180)
communityDiscordHint.Font = Enum.Font.Gotham
communityDiscordHint.TextSize = 9
communityDiscordHint.TextWrapped = true
communityDiscordHint.ZIndex = 31
communityDiscordHint.Parent = communityPanel

local communityExportButton = Instance.new("TextButton")
communityExportButton.Size = UDim2.new(0, 124, 0, 26)
communityExportButton.Position = UDim2.new(1, -134, 1, -29)
communityExportButton.BackgroundColor3 = Color3.fromRGB(65, 160, 105)
communityExportButton.TextColor3 = Color3.new(1, 1, 1)
communityExportButton.Font = Enum.Font.GothamBold
communityExportButton.TextSize = 10
communityExportButton.Text = "Export Current JSON"
communityExportButton.ZIndex = 31
communityExportButton.Parent = communityPanel

local communityExportPanel = Instance.new("Frame")
communityExportPanel.Name = "CommunityMorphExportPanel"
communityExportPanel.Size = UDim2.new(0, 360, 0, 300)
communityExportPanel.AnchorPoint = Vector2.new(0.5, 0.5)
communityExportPanel.Position = UDim2.fromScale(0.5, 0.5)
communityExportPanel.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
communityExportPanel.BorderSizePixel = 0
communityExportPanel.Visible = false
communityExportPanel.ZIndex = 40
communityExportPanel.Parent = screenGui
local exportPanelCorner = Instance.new("UICorner")
exportPanelCorner.CornerRadius = UDim.new(0, 10)
exportPanelCorner.Parent = communityExportPanel
local exportPanelStroke = Instance.new("UIStroke")
exportPanelStroke.Color = Color3.fromRGB(80, 180, 255)
exportPanelStroke.Thickness = 2
exportPanelStroke.Parent = communityExportPanel

local exportTitle = Instance.new("TextLabel")
exportTitle.Size = UDim2.new(1, -20, 0, 28)
exportTitle.Position = UDim2.new(0, 10, 0, 5)
exportTitle.BackgroundTransparency = 1
exportTitle.Text = "Export Morph JSON"
exportTitle.TextColor3 = Color3.new(1, 1, 1)
exportTitle.Font = Enum.Font.GothamBold
exportTitle.TextSize = 15
exportTitle.TextXAlignment = Enum.TextXAlignment.Left
exportTitle.ZIndex = 41
exportTitle.Parent = communityExportPanel

local exportJsonBox = Instance.new("TextBox")
exportJsonBox.Size = UDim2.new(1, -20, 1, -82)
exportJsonBox.Position = UDim2.new(0, 10, 0, 38)
exportJsonBox.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
exportJsonBox.TextColor3 = Color3.new(1, 1, 1)
exportJsonBox.PlaceholderText = "Your current morph JSON will appear here."
exportJsonBox.Text = ""
exportJsonBox.ClearTextOnFocus = false
exportJsonBox.MultiLine = true
exportJsonBox.TextWrapped = true
exportJsonBox.TextXAlignment = Enum.TextXAlignment.Left
exportJsonBox.TextYAlignment = Enum.TextYAlignment.Top
exportJsonBox.Font = Enum.Font.Code
exportJsonBox.TextSize = 11
exportJsonBox.ZIndex = 41
exportJsonBox.Parent = communityExportPanel

local exportCopyButton = Instance.new("TextButton")
exportCopyButton.Size = UDim2.new(0, 145, 0, 30)
exportCopyButton.Position = UDim2.new(0, 10, 1, -36)
exportCopyButton.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
exportCopyButton.TextColor3 = Color3.fromRGB(20, 20, 20)
exportCopyButton.Font = Enum.Font.GothamBold
exportCopyButton.TextSize = 11
exportCopyButton.Text = "Copy JSON"
exportCopyButton.ZIndex = 41
exportCopyButton.Parent = communityExportPanel

local exportCloseButton = Instance.new("TextButton")
exportCloseButton.Size = UDim2.new(0, 80, 0, 30)
exportCloseButton.Position = UDim2.new(1, -90, 1, -36)
exportCloseButton.BackgroundColor3 = Color3.fromRGB(65, 65, 65)
exportCloseButton.TextColor3 = Color3.new(1, 1, 1)
exportCloseButton.Font = Enum.Font.GothamBold
exportCloseButton.TextSize = 11
exportCloseButton.Text = "Close"
exportCloseButton.ZIndex = 41
exportCloseButton.Parent = communityExportPanel
exportCloseButton.Activated:Connect(function() communityExportPanel.Visible = false end)

communityExportButton.Activated:Connect(function()
    local exportEvent = controls:FindFirstChild("ExportCommunityMorph")
    if exportEvent and exportEvent:IsA("BindableEvent") then
        communityStatus.Text = "Preparing current morph JSON..."
        exportEvent:Fire()
    else
        communityStatus.Text = "Unavatar core is missing the JSON export handler."
    end
end)

exportCopyButton.Activated:Connect(function()
    if exportJsonBox.Text == "" then return end
    if type(setclipboard) == "function" then
        local ok = pcall(setclipboard, exportJsonBox.Text)
        if ok then
            exportCopyButton.Text = "Copied!"
            return
        end
    end
    exportJsonBox:CaptureFocus()
    exportJsonBox.CursorPosition = #exportJsonBox.Text + 1
    exportCopyButton.Text = "Select and copy"
end)

local exportReady = controls:WaitForChild("CommunityMorphExportReady", 10)
if exportReady then
    exportReady.Event:Connect(function(json)
        exportJsonBox.Text = tostring(json)
        exportCopyButton.Text = "Copy JSON"
        communityExportPanel.Visible = true
        communityStatus.Text = "JSON ready. Copy it and submit it for review on Discord."
    end)
end


-- Build a non-rotating ViewportFrame preview from the actual approved JSON.
-- The player's current avatar is the rig base; JSON mesh/part entries are layered onto it.
local AssetService = game:GetService("InsertService")
local function previewEnum(value)
    if type(value) == "table" and value.__unavatarEnum == true then
        local enumType = Enum[value.enumType]
        return enumType and enumType[value.name] or nil
    end
    return value
end

local function previewVector(value, fallback)
    if type(value) ~= "table" then return fallback end
    return Vector3.new(tonumber(value.x) or fallback.X, tonumber(value.y) or fallback.Y, tonumber(value.z) or fallback.Z)
end

local function previewCFrame(value)
    if type(value) ~= "table" then return CFrame.new() end
    local p, r = value.Position or {}, value.Rotation or {}
    return CFrame.new(tonumber(p.x) or 0, tonumber(p.y) or 0, tonumber(p.z) or 0)
        * CFrame.fromEulerAnglesYXZ(math.rad(tonumber(r.x) or 0), math.rad(tonumber(r.y) or 0), math.rad(tonumber(r.z) or 0))
end

local function buildPresetViewport(viewport, morph)
    local character = player.Character
    if not character then return false, "Character not loaded" end
    local camera = Instance.new("Camera")
    camera.Parent = viewport
    viewport.CurrentCamera = camera
    local world = Instance.new("WorldModel")
    world.Parent = viewport
    local cloneOk, rig = pcall(function() return character:Clone() end)
    if not cloneOk or not rig then return false, "Avatar clone failed" end
    for _, item in ipairs(rig:GetDescendants()) do
        if item:IsA("Script") or item:IsA("LocalScript") then item:Destroy() end
    end
    rig.Parent = world
    local root = rig:FindFirstChild("HumanoidRootPart") or rig:FindFirstChild("Torso") or rig:FindFirstChildWhichIsA("BasePart")
    if not root then rig:Destroy(); return false, "Avatar has no preview root" end
    local morphFolder = Instance.new("Folder")
    morphFolder.Name = "PreviewMorph"
    morphFolder.Parent = rig

    local made, failed = 0, 0
    local previewConfigs = {}
    for _, sectionName in ipairs({"Limbs", "Main"}) do
        local section = morph[sectionName]
        if type(section) == "table" then
            for _, config in pairs(section) do
                if type(config) == "table" then table.insert(previewConfigs, config) end
            end
        end
    end
    for _, config in ipairs(previewConfigs) do
        if type(config) == "table" then
            local bodyName = type(config.Parent) == "table" and config.Parent[1] or "Torso"
            local bodyPart = rig:FindFirstChild(tostring(bodyName), true) or rig:FindFirstChild("Torso") or root
            local object
            if config.Instance == "Mesh" and type(config.MeshId) == "string" and config.MeshId ~= "" then
                local ok, result = pcall(function()
                    return AssetService:CreateMeshPartAsync(config.MeshId, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Performance)
                end)
                if ok then object = result end
            elseif config.Instance == "Part" then
                object = Instance.new("Part")
                object.Size = previewVector(config.Size, Vector3.new(1,1,1))
                local shape = previewEnum(config.Shape)
                if typeof(shape) == "EnumItem" then pcall(function() object.Shape = shape end) end
                local mesh = config.Mesh
                if type(mesh) == "table" then
                    local special = Instance.new("SpecialMesh")
                    special.MeshId = tostring(mesh.MeshId or "")
                    special.TextureId = tostring(mesh.TextureId or "")
                    special.Scale = previewVector(mesh.Scale, Vector3.new(1,1,1))
                    local meshType = previewEnum(mesh.MeshType)
                    if typeof(meshType) == "EnumItem" then pcall(function() special.MeshType = meshType end) end
                    special.Parent = object
                end
            end
            if object and bodyPart and bodyPart:IsA("BasePart") then
                object.Name = tostring(config.Name or "MorphPart")
                object.Anchored = false
                object.CanCollide = false
                object.CanTouch = false
                object.CanQuery = false
                object.Massless = true
                object.Transparency = math.clamp(tonumber(config.Transparency) or 0, 0, 1)
                local material = previewEnum(config.Material)
                if typeof(material) == "EnumItem" then pcall(function() object.Material = material end) end
                local color = config.Color
                if type(color) == "string" then
                    local rr, gg, bb = color:match("(%d+),%s*(%d+),%s*(%d+)")
                    if rr then object.Color = Color3.fromRGB(tonumber(rr), tonumber(gg), tonumber(bb)) end
                elseif type(color) == "table" then
                    object.Color = Color3.new(tonumber(color.r) or 1, tonumber(color.g) or 1, tonumber(color.b) or 1)
                end
                object.CFrame = bodyPart.CFrame * previewCFrame(config.Joint and config.Joint.CFrame)
                object.Parent = morphFolder
                local weld = Instance.new("Weld")
                weld.Part0 = bodyPart
                weld.Part1 = object
                weld.C0 = previewCFrame(config.Joint and config.Joint.CFrame)
                weld.C1 = previewCFrame(config.Joint and config.Joint.CFrame1)
                weld.Parent = object
                made += 1
            else
                failed += 1
                if object then object:Destroy() end
            end
        end
    end

    -- Frame the full avatar, with the same slight fixed three-quarter angle on every card.
    local boxCFrame, boxSize = rig:GetBoundingBox()
    local maxDimension = math.max(boxSize.X, boxSize.Y, boxSize.Z, 3)
    local focus = boxCFrame.Position + Vector3.new(0, boxSize.Y * 0.05, 0)
    camera.CFrame = CFrame.lookAt(focus + Vector3.new(maxDimension * 0.9, maxDimension * 0.12, maxDimension * 2.8), focus)
    camera.FieldOfView = 35
    return true, tostring(made) .. " mesh/part(s)" .. (failed > 0 and (" • " .. failed .. " unavailable") or "")
end

local function clearCommunityRows()
    for _, child in ipairs(communityScroll:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
end


local function loadCommunityPreset(preset, loadButton)
    if loadButton then loadButton.Text = "Loading..." end
    task.spawn(function()
        local ok, rawJson = pcall(function()
            return game:HttpGet(communityRawBase .. preset.filename)
        end)
        if not ok or type(rawJson) ~= "string" then
            communityStatus.Text = "Download failed: " .. preset.filename
            if loadButton then loadButton.Text = "Load" end
            return
        end
        local importEvent = controls:FindFirstChild("ImportCommunityMorph")
        if not importEvent or not importEvent:IsA("BindableEvent") then
            communityStatus.Text = "Unavatar core is missing the community import handler."
            if loadButton then loadButton.Text = "Load" end
            return
        end
        importEvent:Fire(rawJson, preset.code, preset.name)
        communityStatus.Text = "Validating " .. preset.name .. "..."
        if loadButton then loadButton.Text = "Load" end
    end)
end

local function renderCommunityRows(filterText)
    clearCommunityRows()
    local filter = string.lower(filterText or "")
    local shown = 0
    for _, preset in ipairs(communityPresets) do
        if filter == "" or string.find(string.lower(preset.name), filter, 1, true)
            or string.find(string.lower(preset.code), filter, 1, true) then
            shown += 1
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -4, 0, 112)
            row.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
            row.BorderSizePixel = 0
            row.LayoutOrder = shown
            row.ZIndex = 32
            row.Parent = communityScroll
            local rowCorner = Instance.new("UICorner")
            rowCorner.CornerRadius = UDim.new(0, 6)
            rowCorner.Parent = row

            local preview = Instance.new("ViewportFrame")
            preview.Name = "MorphPreview"
            preview.Size = UDim2.new(0, 88, 0, 100)
            preview.Position = UDim2.new(0, 5, 0, 6)
            preview.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
            preview.BorderSizePixel = 0
            preview.ZIndex = 33
            preview.Parent = row
            local previewCorner = Instance.new("UICorner")
            previewCorner.CornerRadius = UDim.new(0, 5)
            previewCorner.Parent = preview

            local nameLabel = Instance.new("TextLabel")
            nameLabel.Size = UDim2.new(1, -205, 0, 23)
            nameLabel.Position = UDim2.new(0, 101, 0, 12)
            nameLabel.BackgroundTransparency = 1
            nameLabel.Text = preset.name
            nameLabel.TextColor3 = Color3.new(1, 1, 1)
            nameLabel.Font = Enum.Font.GothamBold
            nameLabel.TextSize = 12
            nameLabel.TextXAlignment = Enum.TextXAlignment.Left
            nameLabel.ZIndex = 33
            nameLabel.Parent = row

            local codeLabel = Instance.new("TextLabel")
            codeLabel.Size = UDim2.new(1, -205, 0, 18)
            codeLabel.Position = UDim2.new(0, 101, 0, 38)
            codeLabel.BackgroundTransparency = 1
            codeLabel.Text = "Code: " .. preset.code
            codeLabel.TextColor3 = Color3.fromRGB(150, 195, 230)
            codeLabel.Font = Enum.Font.Code
            codeLabel.TextSize = 10
            codeLabel.TextXAlignment = Enum.TextXAlignment.Left
            codeLabel.ZIndex = 33
            codeLabel.Parent = row

            local loadButton = Instance.new("TextButton")
            loadButton.Size = UDim2.new(0, 84, 0, 30)
            loadButton.Position = UDim2.new(1, -92, 1, -40)
            loadButton.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
            loadButton.TextColor3 = Color3.fromRGB(20, 20, 20)
            loadButton.Font = Enum.Font.GothamBold
            loadButton.TextSize = 11
            loadButton.Text = "Load"
            loadButton.ZIndex = 33
            loadButton.Parent = row
            task.spawn(function()
                local ok, raw = pcall(function()
                    return game:HttpGet(communityRawBase .. preset.filename)
                end)
                if not ok then
                    local note = Instance.new("TextLabel")
                    note.Size = UDim2.fromScale(1, 1)
                    note.BackgroundTransparency = 1
                    note.Text = "Preview\nunavailable"
                    note.TextColor3 = Color3.fromRGB(190, 195, 210)
                    note.TextSize = 10
                    note.ZIndex = 34
                    note.Parent = preview
                    return
                end
                local decodedOk, encoded = pcall(function() return HttpService:JSONDecode(raw) end)
                if not decodedOk or type(encoded) ~= "table" or type(encoded.Limbs) ~= "table" then return end
                -- Restore the serializer's tagged enums and mixed-key tables for preview properties.
                local function restore(value, depth)
                    if depth > 24 or type(value) ~= "table" then return value end
                    if value.__unavatarEnum == true then
                        local enumType = Enum[value.enumType]
                        return enumType and enumType[value.name] or nil
                    end
                    if value.__unavatarMixedTable == true and type(value.entries) == "table" then
                        local result = {}
                        for _, entry in ipairs(value.entries) do
                            result[entry.key] = restore(entry.value, depth + 1)
                        end
                        return result
                    end
                    local result = {}
                    for key, child in pairs(value) do result[key] = restore(child, depth + 1) end
                    return result
                end
                local restoredOk, morph = pcall(function() return restore(encoded, 1) end)
                if not restoredOk then return end
                local previewOk, details = buildPresetViewport(preview, morph)
                if previewOk then
                    local hint = Instance.new("TextLabel")
                    hint.Size = UDim2.new(1, 0, 0, 14)
                    hint.Position = UDim2.new(0, 0, 1, -14)
                    hint.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    hint.BackgroundTransparency = 0.3
                    hint.Text = details
                    hint.TextColor3 = Color3.new(1, 1, 1)
                    hint.TextSize = 8
                    hint.ZIndex = 35
                    hint.Parent = preview
                end
            end)
            loadButton.Activated:Connect(function()
                loadCommunityPreset(preset, loadButton)
            end)
        end
    end
    communityScroll.CanvasSize = UDim2.new(0, 0, 0, communityList.AbsoluteContentSize.Y + 14)
    if shown == 0 then
        communityStatus.Text = filter == "" and "No approved community avatars found." or "No matching presets."
    else
        communityStatus.Text = tostring(shown) .. " approved preset(s)."
    end
end

local function refreshCommunityPresets()
    communityStatus.Text = "Loading approved presets from GitHub..."
    communityRefresh.Text = "..."
    task.spawn(function()
        local ok, response = pcall(function()
            return game:HttpGet(communityFolderApi)
        end)
        if not ok then
            communityStatus.Text = "GitHub request failed. Check executor HTTP access."
            communityRefresh.Text = "Refresh"
            return
        end
        local decodedOk, entries = pcall(function() return HttpService:JSONDecode(response) end)
        if not decodedOk or type(entries) ~= "table" then
            communityStatus.Text = "Could not read the GitHub preset folder."
            communityRefresh.Text = "Refresh"
            return
        end
        local nextPresets = {}
        for _, entry in ipairs(entries) do
            if type(entry) == "table" and type(entry.name) == "string" then
                local characterName, presetCode = string.match(entry.name, "^([%w_-]+)___([%w_-]+)%.json$")
                if characterName and presetCode and entry.type == "file" then
                    characterName = string.gsub(characterName, "_", " ")
                    table.insert(nextPresets, {
                        name = characterName,
                        code = presetCode,
                        filename = entry.name,
                    })
                end
            end
        end
        table.sort(nextPresets, function(a, b) return string.lower(a.name) < string.lower(b.name) end)
        communityPresets = nextPresets
        renderCommunityRows(communitySearch.Text)
        communityRefresh.Text = "Refresh"
    end)
end

communityRefresh.Activated:Connect(refreshCommunityPresets)
communitySearch:GetPropertyChangedSignal("Text"):Connect(function()
    renderCommunityRows(communitySearch.Text)
end)
communityLoadCode.Activated:Connect(function()
    local requested = string.lower(string.gsub(communityCodeBox.Text, "^%s*(.-)%s*$", "%1"))
    for _, preset in ipairs(communityPresets) do
        if string.lower(preset.code) == requested then
            communityPanel.Visible = true
            communitySearch.Text = preset.code
            loadCommunityPreset(preset)
            return
        end
    end
    communityStatus.Text = requested == "" and "Enter a preset code first." or "Preset code not found. Refresh the list."
end)


-- Auto-resize menu frame to fit all buttons perfectly
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    -- The centered panel uses a fixed two-column grid.
end)

-- Community section is opened by its dedicated menu button.
local originalCreateMenuButton = createMenuButton
-- Open the panel when the community button is pressed (without changing core controls).
for _, candidate in ipairs(menuContent:GetChildren()) do
    if candidate:IsA("TextButton") and string.find(candidate.Text, "Community Avatars", 1, true) then
        candidate.Activated:Connect(function()
            communityPanel.Visible = not communityPanel.Visible
            if communityPanel.Visible and #communityPresets == 0 then refreshCommunityPresets() end
        end)
    end
end

-- Toggle menu visibility on main button click
local isMenuOpen = false
local suppressToggleAfterDrag = false

closeMenu.Activated:Connect(function()
    menuFrame.Visible = false
    isMenuOpen = false
    mainFrame.Visible = true
end)

mainFrame.Activated:Connect(function()
    if suppressToggleAfterDrag then
        suppressToggleAfterDrag = false
        return
    end
    isMenuOpen = not isMenuOpen
    menuFrame.Visible = isMenuOpen
    mainFrame.Visible = not isMenuOpen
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


-- TEST.LUA LOADER + MOBILE MENU
-- Keeps Roblox default mobile movement and jump controls untouched.
-- Floating menu button uses ≡ instead of C.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--------------------------------------------------
-- LOAD TEST.LUA
--------------------------------------------------

local success, err = pcall(function()
    loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/PletzelOnYT/Unavatar/refs/heads/main/TEST.lua"
    ))()
end)

if not success then
    warn("TEST.lua failed to load:", err)
end

--------------------------------------------------
-- CLEAN UP PREVIOUS GUI
--------------------------------------------------

local old = playerGui:FindFirstChild("ClemonMobileControls")
if old then
    old:Destroy()
end

--------------------------------------------------
-- GUI
--------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "ClemonMobileControls"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 10000
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(1, radius or 0)
    c.Parent = object
end

local function stroke(object, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.new(1, 1, 1)
    s.Thickness = thickness or 2
    s.Transparency = transparency or 0
    s.Parent = object
end

--------------------------------------------------
-- MENU BUTTON (REPLACES FLOATING C BUTTON)
--------------------------------------------------

local menuButton = Instance.new("TextButton")
menuButton.Name = "MenuButton"
menuButton.Size = UDim2.fromOffset(55, 55)
menuButton.Position = UDim2.new(0.87, 0, 0.55, 0)
menuButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menuButton.Text = "≡"
menuButton.TextColor3 = Color3.new(1, 1, 1)
menuButton.TextScaled = true
menuButton.Font = Enum.Font.GothamBold
menuButton.BorderSizePixel = 0
menuButton.Active = true
menuButton.ZIndex = 40
menuButton.Parent = gui

corner(menuButton, 12)
stroke(menuButton, Color3.fromRGB(65, 155, 255), 2)

--------------------------------------------------
-- DRAGGING
--------------------------------------------------

local function makeDraggable(object, handle)
    handle = handle or object

    local dragging = false
    local activeInput
    local dragStart
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then

            dragging = true
            activeInput = input
            dragStart = input.Position
            startPosition = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

            if activeInput.UserInputType == Enum.UserInputType.Touch
            and input ~= activeInput then
                return
            end

            local delta = input.Position - dragStart

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input == activeInput then
            dragging = false
            activeInput = nil
        end
    end)
end

makeDraggable(menuButton)

--------------------------------------------------
-- KEYBIND PANEL
--------------------------------------------------

local panel = Instance.new("Frame")
panel.Name = "KeybindPanel"
panel.Size = UDim2.fromOffset(245, 300)
panel.Position = UDim2.new(0.5, -122, 0.3, 0)
panel.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 50
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
stroke(panel, Color3.fromRGB(65, 155, 255), 2)

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 43)
header.BackgroundColor3 = Color3.fromRGB(38, 43, 55)
header.Text = "TEST CONTROLS"
header.TextColor3 = Color3.new(1, 1, 1)
header.Font = Enum.Font.GothamBold
header.TextSize = 14
header.ZIndex = 51
header.Parent = panel

Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)
makeDraggable(panel, header)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -36, 0, 6)
close.BackgroundColor3 = Color3.fromRGB(170, 55, 55)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.TextSize = 14
close.ZIndex = 52
close.Parent = panel

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

close.Activated:Connect(function()
    panel.Visible = false
end)

local binds = {
    "C - Toggle UV",
    "= - Morph Target",
    "B - Morph Every Player",
    "[ - Decrease Scale",
    "] - Increase Scale"
}

local list = Instance.new("Frame")
list.Size = UDim2.new(1, -16, 1, -55)
list.Position = UDim2.fromOffset(8, 50)
list.BackgroundTransparency = 1
list.ZIndex = 51
list.Parent = panel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

for index, bindName in ipairs(binds) do
    local button = Instance.new("TextButton")
    button.Name = "Bind_" .. index
    button.Size = UDim2.new(1, 0, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(43, 50, 65)
    button.Text = bindName
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.ZIndex = 52
    button.Parent = list

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    button.Activated:Connect(function()
        warn(
            "This shortcut needs its original TEST.lua function connected:",
            bindName
        )
    end)
end

--------------------------------------------------
-- SHOW / HIDE PANEL
--------------------------------------------------

menuButton.Activated:Connect(function()
    panel.Visible = not panel.Visible
end)

print("Mobile menu loaded. Roblox default movement and jump controls were left untouched.")

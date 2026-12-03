
-- CLEMONRC + CUSTOM ROBLOX-STYLE MOBILE CONTROLS
-- Custom joystick and jump button
-- No VirtualInputManager or simulated keyboard input

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--------------------------------------------------
-- LOAD CLEMONRC
--------------------------------------------------

local success, err = pcall(function()
    loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/clemonlang/clemon_roclothes/refs/heads/main/ClemonRC.lua"
    ))()
end)

if not success then
    warn("ClemonRC failed to load:", err)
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
-- CHARACTER HELPERS
--------------------------------------------------

local character
local humanoid

local function updateCharacter()
    character = player.Character or player.CharacterAdded:Wait()
    humanoid = character:WaitForChild("Humanoid")
end

updateCharacter()

player.CharacterAdded:Connect(function()
    task.wait(0.5)
    updateCharacter()
end)

--------------------------------------------------
-- CUSTOM JOYSTICK
--------------------------------------------------

local joystickBase = Instance.new("Frame")
joystickBase.Name = "CustomJoystick"
joystickBase.Size = UDim2.fromOffset(120, 120)
joystickBase.AnchorPoint = Vector2.new(0.5, 0.5)
joystickBase.Position = UDim2.new(0, 105, 1, -145)
joystickBase.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
joystickBase.BackgroundTransparency = 0.45
joystickBase.BorderSizePixel = 0
joystickBase.Active = true
joystickBase.ZIndex = 20
joystickBase.Parent = gui

corner(joystickBase)
stroke(joystickBase, Color3.fromRGB(220, 220, 220), 2, 0.55)

local joystickInner = Instance.new("Frame")
joystickInner.Name = "Thumbstick"
joystickInner.Size = UDim2.fromOffset(54, 54)
joystickInner.AnchorPoint = Vector2.new(0.5, 0.5)
joystickInner.Position = UDim2.fromScale(0.5, 0.5)
joystickInner.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
joystickInner.BackgroundTransparency = 0.2
joystickInner.BorderSizePixel = 0
joystickInner.ZIndex = 21
joystickInner.Parent = joystickBase

corner(joystickInner)
stroke(joystickInner, Color3.fromRGB(255, 255, 255), 1, 0.4)

local joystickRadius = 42
local joystickTouch = nil
local moveDirection = Vector2.zero

local function resetJoystick()
    joystickTouch = nil
    moveDirection = Vector2.zero

    joystickInner.Position = UDim2.fromScale(0.5, 0.5)

    if humanoid then
        humanoid:Move(Vector3.zero, true)
    end
end

local function updateJoystick(screenPosition)
    local center = joystickBase.AbsolutePosition
        + joystickBase.AbsoluteSize / 2

    local delta = screenPosition - center

    if delta.Magnitude > joystickRadius then
        delta = delta.Unit * joystickRadius
    end

    joystickInner.Position = UDim2.new(
        0.5, delta.X,
        0.5, delta.Y
    )

    moveDirection = Vector2.new(
        delta.X / joystickRadius,
        delta.Y / joystickRadius
    )
end

joystickBase.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        if joystickTouch then
            return
        end

        joystickTouch = input
        updateJoystick(input.Position)
    end
end)

UIS.TouchMoved:Connect(function(input)
    if input == joystickTouch then
        updateJoystick(input.Position)
    end
end)

UIS.TouchEnded:Connect(function(input)
    if input == joystickTouch then
        resetJoystick()
    end
end)

--------------------------------------------------
-- APPLY MOVEMENT
--------------------------------------------------

-- Apply movement late each frame so the custom joystick
-- can control the character even if default controls conflict.

pcall(function()
    RunService:UnbindFromRenderStep("ClemonCustomMovement")
end)

RunService:BindToRenderStep(
    "ClemonCustomMovement",
    Enum.RenderPriority.Last.Value + 1,
    function()
        if not humanoid or humanoid.Health <= 0 then
            return
        end

        if moveDirection.Magnitude > 0.05 then
            humanoid:Move(
                Vector3.new(
                    moveDirection.X,
                    0,
                    moveDirection.Y
                ),
                true
            )
        else
            humanoid:Move(Vector3.zero, true)
        end
    end
)

--------------------------------------------------
-- CUSTOM JUMP BUTTON
--------------------------------------------------

local jumpButton = Instance.new("TextButton")
jumpButton.Name = "CustomJump"
jumpButton.Size = UDim2.fromOffset(76, 76)
jumpButton.AnchorPoint = Vector2.new(0.5, 0.5)
jumpButton.Position = UDim2.new(1, -85, 1, -150)
jumpButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
jumpButton.BackgroundTransparency = 0.35
jumpButton.BorderSizePixel = 0
jumpButton.Text = "↑"
jumpButton.TextColor3 = Color3.new(1, 1, 1)
jumpButton.TextScaled = true
jumpButton.Font = Enum.Font.GothamBold
jumpButton.ZIndex = 25
jumpButton.Parent = gui

corner(jumpButton)
stroke(jumpButton, Color3.fromRGB(255, 255, 255), 2, 0.35)

jumpButton.Activated:Connect(function()
    if humanoid and humanoid.Health > 0 then
        humanoid.Jump = true
    end
end)

--------------------------------------------------
-- C BUTTON
--------------------------------------------------

local cButton = Instance.new("TextButton")
cButton.Name = "CButton"
cButton.Size = UDim2.fromOffset(55, 55)
cButton.Position = UDim2.new(0.87, 0, 0.55, 0)
cButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
cButton.Text = "C"
cButton.TextColor3 = Color3.new(1, 1, 1)
cButton.TextScaled = true
cButton.Font = Enum.Font.GothamBold
cButton.BorderSizePixel = 0
cButton.Active = true
cButton.ZIndex = 40
cButton.Parent = gui

corner(cButton, 12)
stroke(cButton, Color3.fromRGB(65, 155, 255), 2)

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

makeDraggable(cButton)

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
header.Text = "CLEMONRC CONTROLS"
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

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.Activated:Connect(function()
        warn(
            "This shortcut needs its original ClemonRC function connected:",
            bindName
        )
    end)
end

--------------------------------------------------
-- SHOW / HIDE PANEL
--------------------------------------------------

cButton.Activated:Connect(function()
    panel.Visible = not panel.Visible
end)

print("Custom mobile controls loaded!")
print("Joystick and jump button are ready.")

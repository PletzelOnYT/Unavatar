-- Advanced Neko Script V.2 - Fully Working 2-Column UI
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching script...")
local source = game:HttpGet(url)

-- Step 1: Modify the script to expose variables and functions to _G.Neko
-- Expose state variables
source = source:gsub("local agresive = false", "_G.Neko = _G.Neko or {}; _G.Neko.agresive = false")
source = source:gsub("if not agresive then", "if not _G.Neko.agresive then")
source = source:gsub("elseif agresive then", "elseif _G.Neko.agresive then")
source = source:gsub("agresive = not agresive", "_G.Neko.agresive = not _G.Neko.agresive")

source = source:gsub("local laying = false", "_G.Neko.laying = false")
source = source:gsub("if laying and not attack then", "if _G.Neko.laying and not _G.Neko.attack then")
source = source:gsub("laying = not laying", "_G.Neko.laying = not _G.Neko.laying")

source = source:gsub("local attack = false", "_G.Neko.attack = false")
source = source:gsub("if attack or laying then", "if _G.Neko.attack or _G.Neko.laying then")
source = source:gsub("attack = true", "_G.Neko.attack = true")
source = source:gsub("attack = false", "_G.Neko.attack = false")

source = source:gsub("local playsong = true", "_G.Neko.playsong = true")
source = source:gsub("playsong = not playsong", "_G.Neko.playsong = not _G.Neko.playsong")
source = source:gsub("if playsong then", "if _G.Neko.playsong then")

source = source:gsub("local CurId = 1", "_G.Neko.CurId = 1")
source = source:gsub("CurId = CurId %% 5 + 1", "_G.Neko.CurId = _G.Neko.CurId % 5 + 1")
source = source:gsub("songs%[CurId%]", "songs[_G.Neko.CurId]")

source = source:gsub("local isNaked = false", "_G.Neko.isNaked = false")
source = source:gsub("if isNaked then", "if _G.Neko.isNaked then")
source = source:gsub("isNaked = false", "_G.Neko.isNaked = false")
source = source:gsub("isNaked = true", "_G.Neko.isNaked = true")

-- Expose functions
source = source:gsub("local function stopRoClothes%(%)", "_G.Neko.stopRoClothes = function()")
source = source:gsub("local function startRoClothes%(%)", "_G.Neko.startRoClothes = function()")
source = source:gsub("local function restoreOurClothes%(%)", "_G.Neko.restoreOurClothes = function()")
source = source:gsub("local function ClickCombo%(%)", "_G.Neko.ClickCombo = function()")
source = source:gsub("local function so%(id, par, vol, pit%)", "_G.Neko.so = function(id, par, vol, pit)")
source = source:gsub("local function chatfunc%(msg%)", "_G.Neko.chatfunc = function(msg)")
source = source:gsub("local function SetTween%(obj, goal, style, dir, time%)", "_G.Neko.SetTween = function(obj, goal, style, dir, time)")
source = source:gsub("local function Swait%(n%)", "_G.Neko.Swait = function(n)")

-- Expose variables
source = source:gsub("local allClaws = %{", "_G.Neko.allClaws = {")
source = source:gsub("local s2 = Instance%.new%(\"Sound\", Character%)", "_G.Neko.s2 = Instance.new(\"Sound\", Character)")
source = source:gsub("local lastid = \"rbxassetid://876316256\"", "_G.Neko.lastid = \"rbxassetid://876316256\"")
source = source:gsub("local HoldAttack = false", "_G.Neko.HoldAttack = false")

-- Expose animation variables
source = source:gsub("local RJW = ", "_G.Neko.RJW = ")
source = source:gsub("local NeckW = ", "_G.Neko.NeckW = ")
source = source:gsub("local RW = ", "_G.Neko.RW = ")
source = source:gsub("local LW = ", "_G.Neko.LW = ")
source = source:gsub("local RH = ", "_G.Neko.RH = ")
source = source:gsub("local LH = ", "_G.Neko.LH = ")
source = source:gsub("local RootCF = ", "_G.Neko.RootCF = ")
source = source:gsub("local NeckCF = ", "_G.Neko.NeckCF = ")
source = source:gsub("local angles = CFrame%.Angles", "_G.Neko.angles = CFrame.Angles")

-- Step 2: Remove the original UI creation
local startMarker = "-- ===================== MOBILE UI ====================="
local endMarker = "createUI()\nchatfunc(\"nya! Im here!~\")"

local startPos = source:find(startMarker, 1, true)
local endPos = source:find(endMarker, 1, true)

if startPos and endPos then
    source = source:sub(1, startPos - 1) .. "-- UI REMOVED\n" .. source:sub(endPos + #endMarker)
    print("[Neko Loader] Original UI removed.")
end

-- Step 3: Execute the modified script
print("[Neko Loader] Executing modified script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if not success then
    warn("[Neko Loader] Script execution failed: " .. tostring(err))
    return
end

print("[Neko Loader] Script loaded. Creating UI...")

-- Step 4: Wait for script to initialize
task.wait(2)

-- Step 5: Create our perfect 2-column UI
local player = game.Players.LocalPlayer
local playerGui = player:FindFirstChild("PlayerGui")

if not playerGui then
    warn("[Neko Loader] PlayerGui not found!")
    return
end

-- Destroy any existing UI
if playerGui:FindFirstChild("NekoGridUI") then
    playerGui.NekoGridUI:Destroy()
end

local screen = Instance.new("ScreenGui")
screen.Name = "NekoGridUI"
screen.ResetOnSpawn = false
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = playerGui

-- Container: 2 columns, positioned left of jump button
local container = Instance.new("Frame")
container.Name = "ButtonContainer"
container.Size = UDim2.new(0, 130, 0, 200)
container.Position = UDim2.new(1, -220, 1, -220)
container.BackgroundTransparency = 1
container.Parent = screen

-- Helper function to create themed button
local function createButton(text, icon, x, y, color, callback, hasFlowers)
    local btn = Instance.new("TextButton")
    btn.Name = text
    btn.Size = UDim2.new(0, 60, 0, 60)
    btn.Position = UDim2.new(0, x, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    btn.BackgroundTransparency = 0.2
    btn.Text = icon .. "\n" .. text
    btn.TextColor3 = color
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.AutoButtonColor = true
    btn.Parent = container

    -- Circle shape
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = btn

    -- White outline
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 2
    stroke.Transparency = 0.3
    stroke.Parent = btn

    -- Flower decoration for NUDE button
    if hasFlowers then
        local flowerContainer = Instance.new("Frame")
        flowerContainer.Size = UDim2.new(1, 0, 0.25, 0)
        flowerContainer.Position = UDim2.new(0, 0, 0, 0)
        flowerContainer.BackgroundTransparency = 1
        flowerContainer.ClipsDescendants = true
        flowerContainer.Parent = btn

        -- Add 5 flowers with vines
        for i = 1, 5 do
            local xPos = (i - 1) * 0.2 + 0.1
            
            -- Vine
            local vine = Instance.new("Frame")
            vine.Size = UDim2.new(0, 2, 0.6, 0)
            vine.Position = UDim2.new(xPos, 0, 0, 0)
            vine.BackgroundColor3 = Color3.fromRGB(100, 180, 100)
            vine.BorderSizePixel = 0
            vine.Parent = flowerContainer

            -- Flower
            local flower = Instance.new("TextLabel")
            flower.Size = UDim2.new(0, 14, 0, 14)
            flower.Position = UDim2.new(xPos, -7, 0.5, -7)
            flower.BackgroundTransparency = 1
            flower.Text = "🌸"
            flower.TextColor3 = Color3.fromRGB(255, 180, 200)
            flower.TextSize = 12
            flower.Font = Enum.Font.GothamBold
            flower.Parent = flowerContainer
        end
    end

    -- Click feedback
    btn.MouseButton1Down:Connect(function()
        btn.BackgroundTransparency = 0
        stroke.Transparency = 0
    end)
    btn.MouseButton1Up:Connect(function()
        btn.BackgroundTransparency = 0.2
        stroke.Transparency = 0.3
    end)

    -- Button action
    btn.MouseButton1Click:Connect(function()
        if callback then
            local ok, err = pcall(callback)
            if not ok then
                warn("[Neko UI] Button " .. text .. " failed: " .. tostring(err))
            end
        end
    end)

    return btn
end

-- Create buttons in 2-column grid
-- Column 1: x=5, Column 2: x=70
-- Row spacing: 65px

-- Row 1: ATK and CLAWS
local atkBtn = createButton("ATK", "⚔️", 5, 5, Color3.fromRGB(255, 100, 150), function()
    _G.Neko.HoldAttack = true
    coroutine.wrap(function()
        while _G.Neko.HoldAttack do
            if not _G.Neko.attack and not _G.Neko.laying then
                if _G.Neko.ClickCombo then _G.Neko.ClickCombo() end
            end
            task.wait(0.1)
        end
    end)()
end, false)

atkBtn.MouseButton1Up:Connect(function() _G.Neko.HoldAttack = false end)
atkBtn.InputEnded:Connect(function() _G.Neko.HoldAttack = false end)

local clawsBtn = createButton("CLAWS", "🐾", 70, 5, Color3.fromRGB(200, 100, 255), function()
    if _G.Neko.attack or _G.Neko.laying then return end
    
    if not _G.Neko.agresive then
        _G.Neko.agresive = true
        if _G.Neko.allClaws then
            for _, c in ipairs(_G.Neko.allClaws) do c.Transparency = 0 end
        end
        if _G.Neko.so then
            _G.Neko.so(3051417649, player.Character:FindFirstChild("Right Arm"), 1.5, 0.8)
            _G.Neko.so(3051417649, player.Character:FindFirstChild("Left Arm"), 1.5, 0.8)
        end
        if _G.Neko.chatfunc then _G.Neko.chatfunc("im feeling mean~") end
        clawsBtn.TextColor3 = Color3.fromRGB(255, 50, 100)
    else
        _G.Neko.agresive = false
        if _G.Neko.allClaws then
            for _, c in ipairs(_G.Neko.allClaws) do c.Transparency = 1 end
        end
        if _G.Neko.so then
            _G.Neko.so(3051417791, player.Character:FindFirstChild("Right Arm"), 1.5, 0.8)
            _G.Neko.so(3051417791, player.Character:FindFirstChild("Left Arm"), 1.5, 0.8)
        end
        if _G.Neko.chatfunc then _G.Neko.chatfunc("i should calm down...") end
        clawsBtn.TextColor3 = Color3.fromRGB(200, 100, 255)
    end
end, false)

-- Row 2: LAY and NUDE
local layBtn = createButton("LAY", "🛏️", 5, 70, Color3.fromRGB(100, 180, 255), function()
    if _G.Neko.attack and not _G.Neko.laying then return end
    
    if _G.Neko.laying then
        _G.Neko.laying = false
        layBtn.TextColor3 = Color3.fromRGB(100, 180, 255)
    else
        _G.Neko.laying = true
        layBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
    end
end, false)

local nudeBtn = createButton("NUDE", "🌸", 70, 70, Color3.fromRGB(255, 150, 180), function()
    if _G.Neko.isNaked then
        if _G.Neko.stopRoClothes then _G.Neko.stopRoClothes() end
        if _G.Neko.restoreOurClothes then _G.Neko.restoreOurClothes() end
        _G.Neko.isNaked = false
        nudeBtn.TextColor3 = Color3.fromRGB(255, 150, 180)
        if _G.Neko.chatfunc then _G.Neko.chatfunc("Clothes on") end
    else
        if _G.Neko.startRoClothes then _G.Neko.startRoClothes() end
        _G.Neko.isNaked = true
        nudeBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
    end
end, true) -- Has flowers!

-- Row 3: TAUNT and MUSIC
local tauntBtn = createButton("TAUNT", "😊", 5, 135, Color3.fromRGB(255, 200, 100), function()
    if _G.Neko.attack or _G.Neko.laying then return end
    
    _G.Neko.attack = true
    
    local char = player.Character
    if not char then return end
    
    if _G.Neko.SetTween and _G.Neko.RJW and _G.Neko.RootCF then
        _G.Neko.SetTween(_G.Neko.RJW, {C0 = _G.Neko.RootCF * _G.Neko.angles(0, 0, math.rad(30))}, "Back", "Out", 0.3)
    end
    if _G.Neko.SetTween and _G.Neko.NeckW and _G.Neko.NeckCF then
        _G.Neko.SetTween(_G.Neko.NeckW, {C0 = _G.Neko.NeckCF * _G.Neko.angles(0, 0, math.rad(-30))}, "Back", "Out", 0.3)
    end
    if _G.Neko.SetTween and _G.Neko.RW then
        _G.Neko.SetTween(_G.Neko.RW, {C0 = CFrame.new(1.3, 0.5, 0) * _G.Neko.angles(math.rad(120), 0, math.rad(-40))}, "Back", "Out", 0.3)
    end
    if _G.Neko.SetTween and _G.Neko.LW then
        _G.Neko.SetTween(_G.Neko.LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Back", "Out", 0.3)
    end
    if _G.Neko.SetTween and _G.Neko.RH then
        _G.Neko.SetTween(_G.Neko.RH, {C0 = CFrame.new(0.5, -1, 0)}, "Back", "Out", 0.3)
    end
    if _G.Neko.SetTween and _G.Neko.LH then
        _G.Neko.SetTween(_G.Neko.LH, {C0 = CFrame.new(-0.5, -1, 0)}, "Back", "Out", 0.3)
    end
    
    task.wait(0.3)
    if _G.Neko.chatfunc then _G.Neko.chatfunc("hehe!~ ^w^") end
    if _G.Neko.so then _G.Neko.so(3051419970, char, 4, 0.9) end
    task.wait(1.2)
    _G.Neko.attack = false
end, false)

local musicBtn = createButton("MUSIC", "♪", 70, 135, Color3.fromRGB(100, 220, 180), function()
    _G.Neko.playsong = not _G.Neko.playsong
    
    if _G.Neko.playsong then
        if _G.Neko.s2 then _G.Neko.s2:Play() end
        musicBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
    else
        if _G.Neko.s2 then _G.Neko.s2:Stop() end
        musicBtn.TextColor3 = Color3.fromRGB(100, 220, 180)
    end
end, false)

-- Row 4: NEXT (centered)
createButton("NEXT", "⏭", 35, 200, Color3.fromRGB(180, 120, 255), function()
    _G.Neko.CurId = _G.Neko.CurId % 5 + 1
    
    if _G.Neko.chatfunc then _G.Neko.chatfunc("Song " .. _G.Neko.CurId) end
    
    local songs = {
        "rbxassetid://876316256",
        "rbxassetid://148453883",
        "rbxassetid://2899621215",
        "rbxassetid://256006025",
        "rbxassetid://396979089"
    }
    
    _G.Neko.lastid = songs[_G.Neko.CurId]
    
    if _G.Neko.s2 then
        _G.Neko.s2.SoundId = _G.Neko.lastid
        _G.Neko.s2.TimePosition = 0
        if _G.Neko.playsong then _G.Neko.s2:Play() end
    end
end, false)

print("[Neko Loader] UI created successfully! All buttons should work.")

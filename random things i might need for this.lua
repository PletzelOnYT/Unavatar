-- Advanced Neko Script V.2 - Perfect Circular UI Wrapper
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching original script...")
local source = game:HttpGet(url)

-- Execute the original script first (it will create its own UI)
print("[Neko Loader] Executing original script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if not success then
    warn("[Neko Loader] Original script failed: " .. tostring(err))
    return
end

print("[Neko Loader] Original script loaded. Now creating perfect circular UI...")

-- Wait for the script to fully initialize
task.wait(2)

-- Destroy the original UI
local player = game.Players.LocalPlayer
local playerGui = player:FindFirstChild("PlayerGui")
if playerGui then
    local oldUI = playerGui:FindFirstChild("NekoMobileUI")
    if oldUI then
        oldUI:Destroy()
        print("[Neko Loader] Original UI destroyed.")
    end
end

-- Create our perfect circular UI
local screen = Instance.new("ScreenGui")
screen.Name = "NekoPerfectUI"
screen.ResetOnSpawn = false
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = playerGui

-- Helper to create Roblox Jump-Button style circles
local function makeCircleBtn(text, yPos, color, callback)
    local btn = Instance.new("TextButton")
    btn.Name = text
    btn.Size = UDim2.new(0, 60, 0, 60)
    btn.Position = UDim2.new(1, -80, 0, yPos) -- Absolute Y position from top
    btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    btn.BackgroundTransparency = 0.3
    btn.Text = text
    btn.TextColor3 = color
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.TextScaled = true
    btn.AutoButtonColor = true
    btn.Parent = screen

    -- Perfect circle shape
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = btn

    -- White outline like the jump button
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 2
    stroke.Transparency = 0.4
    stroke.Parent = btn

    -- Touch/Click feedback
    btn.MouseButton1Down:Connect(function()
        btn.BackgroundTransparency = 0.1
        stroke.Transparency = 0
    end)
    btn.MouseButton1Up:Connect(function()
        btn.BackgroundTransparency = 0.3
        stroke.Transparency = 0.4
    end)
    btn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            btn.BackgroundTransparency = 0.3
            stroke.Transparency = 0.4
        end
    end)

    btn.MouseButton1Click:Connect(function()
        if callback then pcall(callback) end
    end)

    return btn
end

-- Get screen size to calculate positions from bottom
local viewportSize = workspace.CurrentCamera.ViewportSize
local bottomY = viewportSize.Y - 20 -- 20 pixels from bottom

-- Create buttons from bottom to top (ATK at bottom, NEXT at top)
-- Each button is 60px tall with 15px gap = 75px spacing

-- 1. ATTACK (Bottom most, closest to jump button)
local attackBtn = makeCircleBtn("ATK", bottomY - 60, Color3.fromRGB(255, 100, 150), nil)
attackBtn.MouseButton1Down:Connect(function()
    if _G.HoldAttack ~= nil then _G.HoldAttack = true end
    coroutine.wrap(function()
        while _G.HoldAttack do
            if _G.attack == false and _G.laying == false then 
                pcall(function() 
                    if _G.ClickCombo then _G.ClickCombo() end
                end)
            end
            task.wait(0.1)
        end
    end)()
end)
attackBtn.MouseButton1Up:Connect(function() 
    if _G.HoldAttack ~= nil then _G.HoldAttack = false end
end)
attackBtn.InputEnded:Connect(function() 
    if _G.HoldAttack ~= nil then _G.HoldAttack = false end
end)

-- 2. CLAWS
local clawsBtn = makeCircleBtn("CLAWS", bottomY - 135, Color3.fromRGB(200, 100, 255), function()
    if _G.attack or _G.laying then return end
    if _G.agresive == false then
        _G.agresive = true
        if _G.allClaws then
            for _, c in ipairs(_G.allClaws) do c.Transparency = 0 end
        end
        pcall(function() if _G.so then _G.so(3051417649, _G.RightArm, 1.5, 0.8) end end)
        pcall(function() if _G.so then _G.so(3051417649, _G.LeftArm, 1.5, 0.8) end end)
        if _G.chatfunc then _G.chatfunc("im feeling mean~") end
        clawsBtn.TextColor3 = Color3.fromRGB(255, 50, 100)
        clawsBtn.Text = "ON"
    else
        _G.agresive = false
        if _G.allClaws then
            for _, c in ipairs(_G.allClaws) do c.Transparency = 1 end
        end
        pcall(function() if _G.so then _G.so(3051417791, _G.RightArm, 1.5, 0.8) end end)
        pcall(function() if _G.so then _G.so(3051417791, _G.LeftArm, 1.5, 0.8) end end)
        if _G.chatfunc then _G.chatfunc("i should calm down...") end
        clawsBtn.TextColor3 = Color3.fromRGB(200, 100, 255)
        clawsBtn.Text = "CLAWS"
    end
end)

-- 3. LAY
local layBtn = makeCircleBtn("LAY", bottomY - 210, Color3.fromRGB(100, 180, 255), function()
    if _G.attack and not _G.laying then return end
    if _G.laying then
        _G.laying = false
        layBtn.Text = "LAY"
        layBtn.TextColor3 = Color3.fromRGB(100, 180, 255)
    else
        _G.laying = true
        layBtn.Text = "GET UP"
        layBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
    end
end)

-- 4. NUDE
local nakedBtn = makeCircleBtn("NUDE", bottomY - 285, Color3.fromRGB(255, 150, 180), function()
    if _G.isNaked then
        pcall(function() if _G.stopRoClothes then _G.stopRoClothes() end end)
        pcall(function() if _G.restoreOurClothes then _G.restoreOurClothes() end end)
        _G.isNaked = false
        nakedBtn.Text = "NUDE"
        nakedBtn.TextColor3 = Color3.fromRGB(255, 150, 180)
        if _G.chatfunc then _G.chatfunc("Clothes on") end
    else
        pcall(function() if _G.startRoClothes then _G.startRoClothes() end end)
        _G.isNaked = true
        nakedBtn.Text = "CLOTH"
        nakedBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
    end
end)

-- 5. TAUNT
makeCircleBtn("TAUNT", bottomY - 360, Color3.fromRGB(255, 200, 100), function()
    if _G.attack or _G.laying then return end
    _G.attack = true
    pcall(function() if _G.SetTween and _G.RJW and _G.RootCF then _G.SetTween(_G.RJW, {C0 = _G.RootCF * _G.angles(0, 0, math.rad(30))}, "Back", "Out", 0.3) end end)
    pcall(function() if _G.SetTween and _G.NeckW and _G.NeckCF then _G.SetTween(_G.NeckW, {C0 = _G.NeckCF * _G.angles(0, 0, math.rad(-30))}, "Back", "Out", 0.3) end end)
    pcall(function() if _G.SetTween and _G.RW then _G.SetTween(_G.RW, {C0 = CFrame.new(1.3, 0.5, 0) * _G.angles(math.rad(120), 0, math.rad(-40))}, "Back", "Out", 0.3) end end)
    pcall(function() if _G.SetTween and _G.LW then _G.SetTween(_G.LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Back", "Out", 0.3) end end)
    pcall(function() if _G.SetTween and _G.RH then _G.SetTween(_G.RH, {C0 = CFrame.new(0.5, -1, 0)}, "Back", "Out", 0.3) end end)
    pcall(function() if _G.SetTween and _G.LH then _G.SetTween(_G.LH, {C0 = CFrame.new(-0.5, -1, 0)}, "Back", "Out", 0.3) end end)
    task.wait(0.3)
    if _G.chatfunc then _G.chatfunc("hehe!~ ^w^") end
    pcall(function() if _G.so then _G.so(3051419970, _G.Character, 4, 0.9) end end)
    task.wait(1.2)
    _G.attack = false
end)

-- 6. MUSIC
local musicBtn = makeCircleBtn("MUSIC", bottomY - 435, Color3.fromRGB(100, 220, 180), function()
    _G.playsong = not _G.playsong
    if _G.playsong then
        pcall(function() if _G.s2 then _G.s2:Play() end end)
        musicBtn.Text = "ON"
        musicBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
    else
        pcall(function() if _G.s2 then _G.s2:Stop() end end)
        musicBtn.Text = "OFF"
        musicBtn.TextColor3 = Color3.fromRGB(100, 220, 180)
    end
end)

-- 7. NEXT SONG (Top most)
makeCircleBtn("NEXT", bottomY - 510, Color3.fromRGB(180, 120, 255), function()
    _G.CurId = _G.CurId % 5 + 1
    if _G.chatfunc then _G.chatfunc("Song " .. _G.CurId) end
    local songs = {
        "rbxassetid://876316256", "rbxassetid://148453883", "rbxassetid://2899621215",
        "rbxassetid://256006025", "rbxassetid://396979089"
    }
    _G.lastid = songs[_G.CurId]
    if _G.s2 then
        _G.s2.SoundId = _G.lastid
        _G.s2.TimePosition = 0
        if _G.playsong then pcall(function() _G.s2:Play() end) end
    end
end)

-- Expose all necessary variables to _G so buttons can access them
task.delay(0.5, function()
    -- This runs in the same environment as the original script
    -- We need to hook into its variables
    local env = getfenv(2)
    
    _G.agresive = env.agresive or false
    _G.attack = env.attack or false
    _G.laying = env.laying or false
    _G.playsong = env.playsong or true
    _G.CurId = env.CurId or 1
    _G.isNaked = false
    _G.HoldAttack = false
    
    _G.allClaws = env.allClaws
    _G.so = env.so
    _G.chatfunc = env.chatfunc
    _G.RightArm = env.RightArm
    _G.LeftArm = env.LeftArm
    _G.Character = env.Character
    
    _G.stopRoClothes = env.stopRoClothes
    _G.restoreOurClothes = env.restoreOurClothes
    _G.startRoClothes = env.startRoClothes
    
    _G.SetTween = env.SetTween
    _G.RJW = env.RJW
    _G.RootCF = env.RootCF
    _G.NeckW = env.NeckW
    _G.NeckCF = env.NeckCF
    _G.RW = env.RW
    _G.LW = env.LW
    _G.RH = env.RH
    _G.LH = env.LH
    _G.angles = env.angles
    
    _G.s2 = env.s2
    _G.lastid = env.lastid
    
    _G.ClickCombo = env.ClickCombo
    
    print("[Neko Loader] All 7 buttons created successfully!")
end)

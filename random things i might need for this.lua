-- Advanced Neko Script V.2 - Perfect 2-Column Grid UI with Themed Buttons
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching original script...")
local source = game:HttpGet(url)

-- Execute the original script first
print("[Neko Loader] Executing original script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if not success then
    warn("[Neko Loader] Original script failed: " .. tostring(err))
    return
end

task.wait(2)

-- Destroy the original UI
local player = game.Players.LocalPlayer
local playerGui = player:FindFirstChild("PlayerGui")
if playerGui then
    local oldUI = playerGui:FindFirstChild("NekoMobileUI")
    if oldUI then oldUI:Destroy() end
end

print("[Neko Loader] Creating 2-column grid UI with themed buttons...")

-- Create our perfect UI
local screen = Instance.new("ScreenGui")
screen.Name = "NekoGridUI"
screen.ResetOnSpawn = false
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = playerGui

-- Container positioned left of jump button
local container = Instance.new("Frame")
container.Name = "ButtonGrid"
container.Size = UDim2.new(0, 140, 0, 220) -- 2 columns x 4 rows (with spacing)
container.Position = UDim2.new(1, -240, 1, -240) -- Left of jump button, above bottom
container.BackgroundTransparency = 1
container.Parent = screen

-- Helper to create themed circular button
local function makeThemedBtn(text, icon, xPos, yPos, color, callback, specialDecor)
    local btn = Instance.new("TextButton")
    btn.Name = text
    btn.Size = UDim2.new(0, 60, 0, 60)
    btn.Position = UDim2.new(0, xPos, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    btn.BackgroundTransparency = 0.3
    btn.Text = icon .. "\n" .. text
    btn.TextColor3 = color
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextScaled = false
    btn.AutoButtonColor = true
    btn.Parent = container

    -- Perfect circle
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = btn

    -- White outline
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 2
    stroke.Transparency = 0.4
    stroke.Parent = btn

    -- Special decoration (flowers for NUDE button)
    if specialDecor == "flowers" then
        local flowerFrame = Instance.new("Frame")
        flowerFrame.Size = UDim2.new(1, 0, 0.25, 0) -- Top 1/4 of button
        flowerFrame.Position = UDim2.new(0, 0, 0, 0)
        flowerFrame.BackgroundTransparency = 1
        flowerFrame.ClipsDescendants = true
        flowerFrame.Parent = btn

        -- Create hanging flowers
        for i = 1, 5 do
            local flower = Instance.new("TextLabel")
            flower.Size = UDim2.new(0, 12, 0, 12)
            flower.Position = UDim2.new((i-1)/5 + 0.05, 0, 0.5, -6)
            flower.BackgroundTransparency = 1
            flower.Text = "🌸"
            flower.TextColor3 = Color3.fromRGB(255, 180, 200)
            flower.TextSize = 14
            flower.Font = Enum.Font.GothamBold
            flower.Parent = flowerFrame

            -- Hanging vine
            local vine = Instance.new("Frame")
            vine.Size = UDim2.new(0, 1, 0, 8)
            vine.Position = UDim2.new((i-1)/5 + 0.08, 0, 0, 0)
            vine.BackgroundColor3 = Color3.fromRGB(100, 180, 100)
            vine.BorderSizePixel = 0
            vine.Parent = flowerFrame
        end
    end

    -- Touch feedback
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

-- Get variables from original script environment
task.delay(0.5, function()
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

    -- Create 2-column grid (4 rows x 2 columns)
    -- Column 1: x=5, Column 2: x=70
    -- Row spacing: 70px (60px button + 10px gap)
    
    -- Row 1
    local attackBtn = makeThemedBtn("ATK", "⚔️", 5, 5, Color3.fromRGB(255, 100, 150), nil, nil)
    attackBtn.MouseButton1Down:Connect(function()
        _G.HoldAttack = true
        coroutine.wrap(function()
            while _G.HoldAttack do
                if not _G.attack and not _G.laying then 
                    pcall(function() if _G.ClickCombo then _G.ClickCombo() end end)
                end
                task.wait(0.1)
            end
        end)()
    end)
    attackBtn.MouseButton1Up:Connect(function() _G.HoldAttack = false end)
    attackBtn.InputEnded:Connect(function() _G.HoldAttack = false end)

    local clawsBtn = makeThemedBtn("CLAWS", "🐾", 70, 5, Color3.fromRGB(200, 100, 255), function()
        if _G.attack or _G.laying then return end
        if not _G.agresive then
            _G.agresive = true
            if _G.allClaws then for _, c in ipairs(_G.allClaws) do c.Transparency = 0 end end
            pcall(function() if _G.so then _G.so(3051417649, _G.RightArm, 1.5, 0.8) end end)
            pcall(function() if _G.so then _G.so(3051417649, _G.LeftArm, 1.5, 0.8) end end)
            if _G.chatfunc then _G.chatfunc("im feeling mean~") end
            clawsBtn.TextColor3 = Color3.fromRGB(255, 50, 100)
        else
            _G.agresive = false
            if _G.allClaws then for _, c in ipairs(_G.allClaws) do c.Transparency = 1 end end
            pcall(function() if _G.so then _G.so(3051417791, _G.RightArm, 1.5, 0.8) end end)
            pcall(function() if _G.so then _G.so(3051417791, _G.LeftArm, 1.5, 0.8) end end)
            if _G.chatfunc then _G.chatfunc("i should calm down...") end
            clawsBtn.TextColor3 = Color3.fromRGB(200, 100, 255)
        end
    end, nil)

    -- Row 2
    local layBtn = makeThemedBtn("LAY", "🛏️", 5, 75, Color3.fromRGB(100, 180, 255), function()
        if _G.attack and not _G.laying then return end
        if _G.laying then
            _G.laying = false
            layBtn.TextColor3 = Color3.fromRGB(100, 180, 255)
        else
            _G.laying = true
            layBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end, nil)

    local nakedBtn = makeThemedBtn("NUDE", "🌸", 70, 75, Color3.fromRGB(255, 150, 180), function()
        if _G.isNaked then
            pcall(function() if _G.stopRoClothes then _G.stopRoClothes() end end)
            pcall(function() if _G.restoreOurClothes then _G.restoreOurClothes() end end)
            _G.isNaked = false
            nakedBtn.TextColor3 = Color3.fromRGB(255, 150, 180)
            if _G.chatfunc then _G.chatfunc("Clothes on") end
        else
            pcall(function() if _G.startRoClothes then _G.startRoClothes() end end)
            _G.isNaked = true
            nakedBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end, "flowers") -- Special flower decoration!

    -- Row 3
    makeThemedBtn("TAUNT", "😊", 5, 145, Color3.fromRGB(255, 200, 100), function()
        if _G.attack or _G.laying then return end
        _G.attack = true
        pcall(function() if _G.SetTween and _G.RJW then _G.SetTween(_G.RJW, {C0 = _G.RootCF * _G.angles(0, 0, math.rad(30))}, "Back", "Out", 0.3) end end)
        pcall(function() if _G.SetTween and _G.NeckW then _G.SetTween(_G.NeckW, {C0 = _G.NeckCF * _G.angles(0, 0, math.rad(-30))}, "Back", "Out", 0.3) end end)
        pcall(function() if _G.SetTween and _G.RW then _G.SetTween(_G.RW, {C0 = CFrame.new(1.3, 0.5, 0) * _G.angles(math.rad(120), 0, math.rad(-40))}, "Back", "Out", 0.3) end end)
        pcall(function() if _G.SetTween and _G.LW then _G.SetTween(_G.LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Back", "Out", 0.3) end end)
        pcall(function() if _G.SetTween and _G.RH then _G.SetTween(_G.RH, {C0 = CFrame.new(0.5, -1, 0)}, "Back", "Out", 0.3) end end)
        pcall(function() if _G.SetTween and _G.LH then _G.SetTween(_G.LH, {C0 = CFrame.new(-0.5, -1, 0)}, "Back", "Out", 0.3) end end)
        task.wait(0.3)
        if _G.chatfunc then _G.chatfunc("hehe!~ ^w^") end
        pcall(function() if _G.so then _G.so(3051419970, _G.Character, 4, 0.9) end end)
        task.wait(1.2)
        _G.attack = false
    end, nil)

    local musicBtn = makeThemedBtn("MUSIC", "♪", 70, 145, Color3.fromRGB(100, 220, 180), function()
        _G.playsong = not _G.playsong
        if _G.playsong then
            pcall(function() if _G.s2 then _G.s2:Play() end end)
            musicBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        else
            pcall(function() if _G.s2 then _G.s2:Stop() end end)
            musicBtn.TextColor3 = Color3.fromRGB(100, 220, 180)
        end
    end, nil)

    -- Row 4 (only 1 button centered)
    makeThemedBtn("NEXT", "⏭", 37, 215, Color3.fromRGB(180, 120, 255), function()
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
    end, nil)

    print("[Neko Loader] All 7 themed buttons created in 2-column grid!")
end)

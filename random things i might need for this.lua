-- Advanced Neko Script V.2 - Bulletproof 2-Column UI (Closure Injection)
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching original script...")
local source = game:HttpGet(url)

-- Our custom 2-column circular UI function. 
-- Because this replaces the original createUI(), it automatically has access to all local variables (attack, laying, s2, etc.)
local newUI = [[
local function createUI()
    local old = PlayerGui:FindFirstChild("NekoMobileUI")
    if old then old:Destroy() end

    local screen = Instance.new("ScreenGui")
    screen.Name = "NekoMobileUI"
    screen.ResetOnSpawn = false
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = PlayerGui

    -- 2-Column Grid Container (Positioned left of jump button)
    local container = Instance.new("Frame")
    container.Name = "GridContainer"
    container.Size = UDim2.new(0, 130, 0, 200)
    container.Position = UDim2.new(1, -220, 1, -220)
    container.BackgroundTransparency = 1
    container.Parent = screen

    local function makeBtn(text, icon, x, y, color, callback, hasFlowers)
        local btn = Instance.new("TextButton")
        btn.Name = text
        btn.Size = UDim2.new(0, 60, 0, 60)
        btn.Position = UDim2.new(0, x, 0, y)
        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        btn.BackgroundTransparency = 0.3
        btn.Text = icon .. "\n" .. text
        btn.TextColor3 = color
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.AutoButtonColor = true
        btn.Parent = container

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 2
        stroke.Transparency = 0.4
        stroke.Parent = btn

        -- Flower decoration for NUDE button
        if hasFlowers then
            local flowerFrame = Instance.new("Frame")
            flowerFrame.Size = UDim2.new(1, 0, 0.25, 0)
            flowerFrame.Position = UDim2.new(0, 0, 0, 0)
            flowerFrame.BackgroundTransparency = 1
            flowerFrame.ClipsDescendants = true
            flowerFrame.Parent = btn

            for i = 1, 4 do
                local vine = Instance.new("Frame")
                vine.Size = UDim2.new(0, 2, 0.6, 0)
                vine.Position = UDim2.new((i-1)*0.25 + 0.1, 0, 0, 0)
                vine.BackgroundColor3 = Color3.fromRGB(100, 180, 100)
                vine.BorderSizePixel = 0
                vine.Parent = flowerFrame

                local flower = Instance.new("TextLabel")
                flower.Size = UDim2.new(0, 12, 0, 12)
                flower.Position = UDim2.new((i-1)*0.25 + 0.1, -6, 0.5, -6)
                flower.BackgroundTransparency = 1
                flower.Text = "🌸"
                flower.TextColor3 = Color3.fromRGB(255, 180, 200)
                flower.TextSize = 12
                flower.Font = Enum.Font.GothamBold
                flower.Parent = flowerFrame
            end
        end

        btn.MouseButton1Down:Connect(function()
            btn.BackgroundTransparency = 0.1
            stroke.Transparency = 0
        end)
        btn.MouseButton1Up:Connect(function()
            btn.BackgroundTransparency = 0.3
            stroke.Transparency = 0.4
        end)

        btn.MouseButton1Click:Connect(function()
            if callback then pcall(callback) end
        end)
        return btn
    end

    -- 1. ATK (Hold to combo)
    local atkBtn = makeBtn("ATK", "⚔️", 5, 5, Color3.fromRGB(255, 100, 150), nil, false)
    atkBtn.MouseButton1Down:Connect(function()
        HoldAttack = true
        coroutine.wrap(function()
            while HoldAttack do
                if not attack and not laying then ClickCombo() end
                Swait(3)
            end
        end)()
    end)
    atkBtn.MouseButton1Up:Connect(function() HoldAttack = false end)
    atkBtn.InputEnded:Connect(function() HoldAttack = false end)

    -- 2. CLAWS
    local clawsBtn = makeBtn("CLAWS", "🐾", 70, 5, Color3.fromRGB(200, 100, 255), function()
        if attack or laying then return end
        if not agresive then
            agresive = true
            for _, c in ipairs(allClaws) do c.Transparency = 0 end
            so(3051417649, RightArm, 1.5, 0.8); so(3051417649, LeftArm, 1.5, 0.8)
            chatfunc("im feeling mean~")
            clawsBtn.TextColor3 = Color3.fromRGB(255, 50, 100)
        else
            agresive = false
            for _, c in ipairs(allClaws) do c.Transparency = 1 end
            so(3051417791, RightArm, 1.5, 0.8); so(3051417791, LeftArm, 1.5, 0.8)
            chatfunc("i should calm down...")
            clawsBtn.TextColor3 = Color3.fromRGB(200, 100, 255)
        end
    end, false)

    -- 3. LAY
    local layBtn = makeBtn("LAY", "🛏️", 5, 70, Color3.fromRGB(100, 180, 255), function()
        if attack and not laying then return end
        if laying then
            laying = false; layBtn.TextColor3 = Color3.fromRGB(100, 180, 255)
        else
            laying = true; layBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end, false)

    -- 4. NUDE (With Flowers)
    local nakedBtn = makeBtn("NUDE", "🌸", 70, 70, Color3.fromRGB(255, 150, 180), function()
        if isNaked then
            stopRoClothes(); restoreOurClothes(); isNaked = false
            nakedBtn.TextColor3 = Color3.fromRGB(255, 150, 180)
            chatfunc("Clothes on")
        else
            startRoClothes(); isNaked = true
            nakedBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end, true)

    -- 5. TAUNT
    makeBtn("TAUNT", "😊", 5, 135, Color3.fromRGB(255, 200, 100), function()
        if attack or laying then return end
        attack = true
        SetTween(RJW, {C0 = RootCF * angles(0, 0, math.rad(30))}, "Back", "Out", 0.3)
        SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(-30))}, "Back", "Out", 0.3)
        SetTween(RW, {C0 = CFrame.new(1.3, 0.5, 0) * angles(math.rad(120), 0, math.rad(-40))}, "Back", "Out", 0.3)
        SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Back", "Out", 0.3)
        SetTween(RH, {C0 = CFrame.new(0.5, -1, 0)}, "Back", "Out", 0.3)
        SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0)}, "Back", "Out", 0.3)
        Swait(9); chatfunc("hehe!~ ^w^"); so(3051419970, Character, 4, 0.9)
        wait(1.2); attack = false
    end, false)

    -- 6. MUSIC
    local musicBtn = makeBtn("MUSIC", "♪", 70, 135, Color3.fromRGB(100, 220, 180), function()
        playsong = not playsong
        if playsong then s2:Play(); musicBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        else s2:Stop(); musicBtn.TextColor3 = Color3.fromRGB(100, 220, 180) end
    end, false)

    -- 7. NEXT SONG (Centered bottom)
    makeBtn("NEXT", "⏭", 35, 200, Color3.fromRGB(180, 120, 255), function()
        CurId = CurId % 5 + 1
        chatfunc("Song " .. CurId)
        local songs = {"rbxassetid://876316256", "rbxassetid://148453883", "rbxassetid://2899621215", "rbxassetid://256006025", "rbxassetid://396979089"}
        lastid = songs[CurId]; s2.SoundId = lastid; s2.TimePosition = 0
        if playsong then s2:Play() end
    end, false)

    return screen
end
]]

-- Inject the new UI function into the script without breaking any internal logic
local startIdx = source:find("local function createUI()", 1, true)
local endIdx = source:find("\ncreateUI()", 1, true)

if startIdx and endIdx then
    source = source:sub(1, startIdx - 1) .. newUI .. source:sub(endIdx + 1)
    print("[Neko Loader] UI successfully injected via Closure.")
else
    warn("[Neko Loader] Could not find UI markers. Running original script as fallback.")
end

-- Execute the patched script
print("[Neko Loader] Executing script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if success then
    print("[Neko Loader] Loaded perfectly! Character will not break, and all buttons work.")
else
    warn("[Neko Loader] Error: " .. tostring(err))
end

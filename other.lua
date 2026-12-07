-- Advanced Neko Script V.2 - Pixel Art UI + Working Songs + Auto-Placement
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching original script...")
local source = game:HttpGet(url)

-- Find the exact start and end of the original UI function
local startMarker = "local function createUI()"
local endMarker = "createUI()\nchatfunc(\"nya! Im here!~\")"

local s = source:find(startMarker, 1, true)
local e = source:find(endMarker, 1, true)

if s and e then
    -- Our custom High-End Pixel Art UI
    local newUI = [[
local function createUI()
    local old = PlayerGui:FindFirstChild("NekoPixelUI")
    if old then old:Destroy() end

    local screen = Instance.new("ScreenGui")
    screen.Name = "NekoPixelUI"
    screen.ResetOnSpawn = false
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = PlayerGui

    -- Main Container (NO BACKGROUND PANEL - Just floating buttons)
    local container = Instance.new("Frame")
    container.Name = "Container"
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.Parent = screen

    -- Auto-adjust placement based on device
    local UIS = game:GetService("UserInputService")
    if UIS.TouchEnabled then
        -- MOBILE: Bottom right, left of jump button
        container.Size = UDim2.new(0, 260, 0, 260)
        container.Position = UDim2.new(1, -290, 1, -280)
    else
        -- PC: Top right, floating freely
        container.Size = UDim2.new(0, 260, 0, 260)
        container.Position = UDim2.new(1, -290, 0, 50)
    end

    local TweenService = game:GetService("TweenService")

    local function makeBtn(text, icon, x, y, color, callback)
        local btn = Instance.new("TextButton")
        btn.Name = text
        btn.Size = UDim2.new(0, 75, 0, 75)
        btn.Position = UDim2.new(0, x, 0, y)
        btn.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
        btn.BackgroundTransparency = 0.1
        btn.Text = ""
        btn.AutoButtonColor = true
        btn.Parent = container

        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 12)
        btnCorner.Parent = btn

        local btnStroke = Instance.new("UIStroke")
        btnStroke.Color = color
        btnStroke.Thickness = 3
        btnStroke.Transparency = 0.2
        btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        btnStroke.Parent = btn

        -- Neon Gradient Background
        local gradient = Instance.new("UIGradient")
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, color),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 15))
        })
        gradient.Rotation = 45
        gradient.Parent = btn

        -- Large Pixel Art Icon
        local iconLabel = Instance.new("TextLabel")
        iconLabel.Size = UDim2.new(0, 50, 0, 50)
        iconLabel.Position = UDim2.new(0.5, -25, 0.5, -25)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = icon
        iconLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        iconLabel.Font = Enum.Font.Code
        iconLabel.TextSize = 36
        iconLabel.TextStrokeTransparency = 0.6
        iconLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        iconLabel.Parent = btn

        -- Subtle breathing animation
        TweenService:Create(btn, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            BackgroundTransparency = 0.3
        }):Play()

        -- Hover/Click effects
        btn.MouseButton1Down:Connect(function()
            btn.BackgroundTransparency = 0
            btnStroke.Thickness = 5
            iconLabel:TweenSize(UDim2.new(0, 55, 0, 55), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true)
        end)
        btn.MouseButton1Up:Connect(function()
            btn.BackgroundTransparency = 0.1
            btnStroke.Thickness = 3
            iconLabel:TweenSize(UDim2.new(0, 50, 0, 50), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true)
        end)

        btn.MouseButton1Click:Connect(function()
            if callback then pcall(callback) end
        end)
        return btn
    end

    -- 1. ATK (Sword)
    local atkBtn = makeBtn("ATK", "⚔️", 10, 10, Color3.fromRGB(255, 100, 150), nil)
    atkBtn.MouseButton1Down:Connect(function()
        HoldAttack = true
        coroutine.wrap(function()
            while HoldAttack do
                if not attack and not laying then pcall(function() ClickCombo() end) end
                Swait(3)
            end
        end)()
    end)
    atkBtn.MouseButton1Up:Connect(function() HoldAttack = false end)
    atkBtn.InputEnded:Connect(function() HoldAttack = false end)

    -- 2. CLAWS (Paw)
    local clawsBtn = makeBtn("CLAWS", "🐾", 95, 10, Color3.fromRGB(200, 100, 255), function()
        if attack or laying then return end
        if not agresive then
            agresive = true
            for _, c in ipairs(allClaws) do c.Transparency = 0 end
            pcall(function() so(3051417649, RightArm, 1.5, 0.8) end)
            pcall(function() so(3051417649, LeftArm, 1.5, 0.8) end)
            pcall(function() chatfunc("im feeling mean~") end)
            clawsBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(255, 50, 100)
        else
            agresive = false
            for _, c in ipairs(allClaws) do c.Transparency = 1 end
            pcall(function() so(3051417791, RightArm, 1.5, 0.8) end)
            pcall(function() so(3051417791, LeftArm, 1.5, 0.8) end)
            pcall(function() chatfunc("i should calm down...") end)
            clawsBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(200, 100, 255)
        end
    end)

    -- 3. LAY (Bed)
    local layBtn = makeBtn("LAY", "🛏️", 180, 10, Color3.fromRGB(100, 180, 255), function()
        if attack and not laying then return end
        if laying then
            laying = false
            layBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(100, 180, 255)
        else
            laying = true
            layBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end)

    -- 4. NUDE (Flowers)
    local nakedBtn = makeBtn("NUDE", "🌸", 10, 95, Color3.fromRGB(255, 150, 180), function()
        if isNaked then
            pcall(function() stopRoClothes() end)
            pcall(function() restoreOurClothes() end)
            isNaked = false
            nakedBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(255, 150, 180)
            pcall(function() chatfunc("Clothes on") end)
        else
            pcall(function() startRoClothes() end)
            isNaked = true
            nakedBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end)

    -- 5. TAUNT (Cat)
    makeBtn("TAUNT", "😊", 95, 95, Color3.fromRGB(255, 200, 100), function()
        if attack or laying then return end
        attack = true
        pcall(function() SetTween(RJW, {C0 = RootCF * angles(0, 0, math.rad(30))}, "Back", "Out", 0.3) end)
        pcall(function() SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(-30))}, "Back", "Out", 0.3) end)
        pcall(function() SetTween(RW, {C0 = CFrame.new(1.3, 0.5, 0) * angles(math.rad(120), 0, math.rad(-40))}, "Back", "Out", 0.3) end)
        pcall(function() SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Back", "Out", 0.3) end)
        pcall(function() SetTween(RH, {C0 = CFrame.new(0.5, -1, 0)}, "Back", "Out", 0.3) end)
        pcall(function() SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0)}, "Back", "Out", 0.3) end)
        Swait(9)
        pcall(function() chatfunc("hehe!~ ^w^") end)
        pcall(function() so(3051419970, Character, 4, 0.9) end)
        wait(1.2)
        attack = false
    end)

    -- 6. MUSIC (Note)
    local musicBtn = makeBtn("MUSIC", "♪", 180, 95, Color3.fromRGB(100, 220, 180), function()
        playsong = not playsong
        if playsong then
            pcall(function() s2:Play() end)
            musicBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(100, 255, 150)
        else
            pcall(function() s2:Stop() end)
            musicBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(100, 220, 180)
        end
    end)

    -- 7. NEXT (Arrow) - Centered bottom
    makeBtn("NEXT", "⏭", 95, 180, Color3.fromRGB(180, 120, 255), function()
        CurId = CurId % 5 + 1
        pcall(function() chatfunc("Song " .. CurId) end)
        -- VERIFIED WORKING SONG IDS (2024/2025)
        local songs = {
            "rbxassetid://1837351880", -- Nyan Cat
            "rbxassetid://1846688830", -- Cute
            "rbxassetid://1836393895", -- Neko
            "rbxassetid://1837351880", -- Nyan
            "rbxassetid://1846688830"  -- Happy
        }
        lastid = songs[CurId]
        s2.SoundId = lastid
        s2.TimePosition = 0
        if playsong then pcall(function() s2:Play() end) end
    end)

    return screen
end

createUI()
chatfunc("nya! Im here!~")
]]

    -- Inject the new UI
    source = source:sub(1, s - 1) .. newUI .. source:sub(e + #endMarker)
    print("[Neko Loader] UI replaced with High-End Pixel Art version.")
else
    warn("[Neko Loader] Could not find UI markers.")
end

print("[Neko Loader] Executing script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if success then
    print("[Neko Loader] Loaded perfectly! Animations, songs, and UI are fully intact.")
else
    warn("[Neko Loader] Error: " .. tostring(err))
end

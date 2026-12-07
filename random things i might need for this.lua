-- Advanced Neko Script V.2 - JAILBROKEN & CUSTOM UI
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Jailbreak] Fetching script...")
local source = game:HttpGet(url)

-- 1. JAILBREAK: Globalize all internal variables and functions so our custom UI can access them
local varsToGlobal = {
    "agresive", "attack", "Combo", "Anim", "sine", "change", "playsong", "CurId", 
    "lastid", "HoldAttack", "forWFB", "forWRL", "WalkAnimMove", "laying", 
    "allClaws", "s2", "s2c", "ArtificialHB", "hbcon", "frame", "tf",
    "Character", "Humanoid", "RootPart", "Torso", "Head", "RightArm", "LeftArm", 
    "RightLeg", "LeftLeg", "Player", "PlayerGui", 
    "RJW", "NeckW", "RW", "LW", "RH", "LH", "RootCF", "NeckCF", "angles", "cf", "cn", "CF"
}

for _, var in ipairs(varsToGlobal) do
    source = source:gsub("local " .. var .. " =", var .. " =")
end

local funcsToGlobal = {
    "so", "chatfunc", "SetTween", "Swait", "ClickCombo", 
    "stopRoClothes", "startRoClothes", "restoreOurClothes"
}

for _, func in ipairs(funcsToGlobal) do
    source = source:gsub("local function " .. func .. "%(", "function " .. func .. "(")
end

-- 2. STRIP ORIGINAL UI: Delete the entire original createUI function
local uiStart = source:find("-- ===================== MOBILE UI =====================", 1, true)
local uiEnd = source:find("createUI()%s*\nchatfunc%(\"nya! Im here!~\"%)", 1, true)

if uiStart and uiEnd then
    source = source:sub(1, uiStart - 1) .. "-- ORIGINAL UI STRIPPED BY JAILBREAK\n" .. source:sub(uiEnd + #"createUI()\nchatfunc(\"nya! Im here!~\")")
    print("[Jailbreak] Original UI stripped.")
else
    warn("[Jailbreak] Could not find UI markers. Proceeding with caution.")
end

-- 3. INJECT CUSTOM UI: Build our perfect 2-column circular UI from scratch
local customUI = [[
-- ===================== CUSTOM JAILBROKEN UI =====================
local function createCustomUI()
    local old = PlayerGui:FindFirstChild("NekoJailbreakUI")
    if old then old:Destroy() end

    local screen = Instance.new("ScreenGui")
    screen.Name = "NekoJailbreakUI"
    screen.ResetOnSpawn = false
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = PlayerGui

    -- 2-Column Grid Container (Left of jump button)
    local container = Instance.new("Frame")
    container.Name = "Grid"
    container.Size = UDim2.new(0, 130, 0, 210)
    container.Position = UDim2.new(1, -230, 1, -230)
    container.BackgroundTransparency = 1
    container.Parent = screen

    local function makeBtn(text, icon, x, y, color, callback, hasFlowers)
        local btn = Instance.new("TextButton")
        btn.Name = text
        btn.Size = UDim2.new(0, 60, 0, 60)
        btn.Position = UDim2.new(0, x, 0, y)
        btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
        btn.BackgroundTransparency = 0.3
        btn.Text = icon .. "\n" .. text
        btn.TextColor3 = color
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.AutoButtonColor = true
        btn.Parent = container

        -- Perfect Circle (Jump Button Style)
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = btn

        -- White Outline
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 2
        stroke.Transparency = 0.4
        stroke.Parent = btn

        -- Hanging Flowers for NUDE button (Top 1/4)
        if hasFlowers then
            local flowerFrame = Instance.new("Frame")
            flowerFrame.Size = UDim2.new(1, 0, 0.25, 0)
            flowerFrame.Position = UDim2.new(0, 0, 0, 0)
            flowerFrame.BackgroundTransparency = 1
            flowerFrame.ClipsDescendants = true
            flowerFrame.Parent = btn

            for i = 1, 4 do
                local vine = Instance.new("Frame")
                vine.Size = UDim2.new(0, 2, 0.7, 0)
                vine.Position = UDim2.new((i-1)*0.25 + 0.1, 0, 0, 0)
                vine.BackgroundColor3 = Color3.fromRGB(100, 180, 100)
                vine.BorderSizePixel = 0
                vine.Parent = flowerFrame

                local flower = Instance.new("TextLabel")
                flower.Size = UDim2.new(0, 14, 0, 14)
                flower.Position = UDim2.new((i-1)*0.25 + 0.1, -7, 0.6, -7)
                flower.BackgroundTransparency = 1
                flower.Text = "🌸"
                flower.TextColor3 = Color3.fromRGB(255, 180, 200)
                flower.TextSize = 14
                flower.Font = Enum.Font.GothamBold
                flower.Parent = flowerFrame
            end
        end

        -- Touch Feedback
        btn.MouseButton1Down:Connect(function()
            btn.BackgroundTransparency = 0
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

    -- 1. ATK (Hold)
    local atkBtn = makeBtn("ATK", "⚔️", 5, 5, Color3.fromRGB(255, 100, 150), nil, false)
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

    -- 2. CLAWS
    local clawsBtn = makeBtn("CLAWS", "🐾", 70, 5, Color3.fromRGB(200, 100, 255), function()
        if attack or laying then return end
        if not agresive then
            agresive = true
            for _, c in ipairs(allClaws) do c.Transparency = 0 end
            pcall(function() so(3051417649, RightArm, 1.5, 0.8) end)
            pcall(function() so(3051417649, LeftArm, 1.5, 0.8) end)
            pcall(function() chatfunc("im feeling mean~") end)
            clawsBtn.TextColor3 = Color3.fromRGB(255, 50, 100)
        else
            agresive = false
            for _, c in ipairs(allClaws) do c.Transparency = 1 end
            pcall(function() so(3051417791, RightArm, 1.5, 0.8) end)
            pcall(function() so(3051417791, LeftArm, 1.5, 0.8) end)
            pcall(function() chatfunc("i should calm down...") end)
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
            pcall(function() stopRoClothes() end)
            pcall(function() restoreOurClothes() end)
            isNaked = false
            nakedBtn.TextColor3 = Color3.fromRGB(255, 150, 180)
            pcall(function() chatfunc("Clothes on") end)
        else
            pcall(function() startRoClothes() end)
            isNaked = true
            nakedBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end, true)

    -- 5. TAUNT
    makeBtn("TAUNT", "😊", 5, 135, Color3.fromRGB(255, 200, 100), function()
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
    end, false)

    -- 6. MUSIC
    local musicBtn = makeBtn("MUSIC", "♪", 70, 135, Color3.fromRGB(100, 220, 180), function()
        playsong = not playsong
        if playsong then 
            pcall(function() s2:Play() end)
            musicBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        else 
            pcall(function() s2:Stop() end)
            musicBtn.TextColor3 = Color3.fromRGB(100, 220, 180)
        end
    end, false)

    -- 7. NEXT SONG (Centered bottom)
    makeBtn("NEXT", "⏭", 35, 200, Color3.fromRGB(180, 120, 255), function()
        CurId = CurId % 5 + 1
        pcall(function() chatfunc("Song " .. CurId) end)
        local songs = {"rbxassetid://876316256", "rbxassetid://148453883", "rbxassetid://2899621215", "rbxassetid://256006025", "rbxassetid://396979089"}
        lastid = songs[CurId]
        s2.SoundId = lastid
        s2.TimePosition = 0
        if playsong then pcall(function() s2:Play() end) end
    end, false)

    return screen
end
createCustomUI()
pcall(function() chatfunc("nya! Im here!~") end)
]]

-- Append the custom UI to the end of the script
source = source .. "\n\n" .. customUI

-- 4. EXECUTE
print("[Jailbreak] Executing jailbroken script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if success then
    print("[Jailbreak] Success! Custom UI loaded. Character and animations are intact.")
else
    warn("[Jailbreak] Error: " .. tostring(err))
end

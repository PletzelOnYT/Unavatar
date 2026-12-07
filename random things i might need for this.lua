-- Advanced Neko Script V.2 - Perfect Mobile UI & Fixed Functions
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching script...")
local source = game:HttpGet(url)

-- 1. Replace the original massive UI with our perfect circular Jump-Button style UI
local startMarker = "-- ===================== MOBILE UI ====================="
local endMarker = "createUI()\nchatfunc(\"nya! Im here!~\")"

local startPos = source:find(startMarker, 1, true)
local endPos = source:find(endMarker, 1, true)

if not startPos or not endPos then
    warn("[Neko Loader] Could not find UI markers. UI might not load correctly.")
else
    local newUI = [==[
-- ===================== PERFECT CIRCULAR UI =====================
local function createUI()
    local old = PlayerGui:FindFirstChild("NekoMobileUI")
    if old then old:Destroy() end

    local screen = Instance.new("ScreenGui")
    screen.Name = "NekoMobileUI"
    screen.ResetOnSpawn = false
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = PlayerGui

    -- Container positioned to the left of the Roblox Jump button
    local container = Instance.new("Frame")
    container.Name = "ButtonContainer"
    container.Size = UDim2.new(0, 70, 0, 480)
    container.Position = UDim2.new(1, -160, 1, -40) 
    container.BackgroundTransparency = 1
    container.Parent = screen

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 12)
    layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = container

    -- Helper to create Roblox Jump-Button style circles
    local function makeCircleBtn(text, order, color, callback)
        local btn = Instance.new("TextButton")
        btn.Name = text
        btn.LayoutOrder = order
        btn.Size = UDim2.new(0, 60, 0, 60)
        btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
        btn.BackgroundTransparency = 0.3
        btn.Text = text
        btn.TextColor3 = color
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 14
        btn.TextScaled = true
        btn.AutoButtonColor = true
        btn.Parent = container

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

    -- 1. ATTACK (Hold to combo)
    local attackBtn = makeCircleBtn("ATK", 1, Color3.fromRGB(255, 100, 150), nil)
    attackBtn.MouseButton1Down:Connect(function()
        HoldAttack = true
        coroutine.wrap(function()
            while HoldAttack do
                if not attack and not laying then ClickCombo() end
                Swait(3)
            end
        end)()
    end)
    attackBtn.MouseButton1Up:Connect(function() HoldAttack = false end)
    attackBtn.InputEnded:Connect(function() HoldAttack = false end)

    -- 2. CLAWS (Aggressive mode)
    local clawsBtn = makeCircleBtn("CLAWS", 2, Color3.fromRGB(200, 100, 255), function()
        if attack or laying then return end
        if not agresive then
            agresive = true
            for _, c in ipairs(allClaws) do c.Transparency = 0 end
            so(3051417649, RightArm, 1.5, 0.8); so(3051417649, LeftArm, 1.5, 0.8)
            chatfunc("im feeling mean~")
            clawsBtn.TextColor3 = Color3.fromRGB(255, 50, 100); clawsBtn.Text = "ON"
        else
            agresive = false
            for _, c in ipairs(allClaws) do c.Transparency = 1 end
            so(3051417791, RightArm, 1.5, 0.8); so(3051417791, LeftArm, 1.5, 0.8)
            chatfunc("i should calm down...")
            clawsBtn.TextColor3 = Color3.fromRGB(200, 100, 255); clawsBtn.Text = "CLAWS"
        end
    end)

    -- 3. LAY (Laying pose)
    local layBtn = makeCircleBtn("LAY", 3, Color3.fromRGB(100, 180, 255), function()
        if attack and not laying then return end
        if laying then
            laying = false; layBtn.Text = "LAY"; layBtn.TextColor3 = Color3.fromRGB(100, 180, 255)
        else
            laying = true; layBtn.Text = "GET UP"; layBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end)

    -- 4. NUDE (Undress / RoClothes)
    local nakedBtn = makeCircleBtn("NUDE", 4, Color3.fromRGB(255, 150, 180), function()
        if isNaked then
            stopRoClothes(); restoreOurClothes(); isNaked = false
            nakedBtn.Text = "NUDE"; nakedBtn.TextColor3 = Color3.fromRGB(255, 150, 180)
            chatfunc("Clothes on")
        else
            startRoClothes(); isNaked = true
            nakedBtn.Text = "CLOTH"; nakedBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        end
    end)

    -- 5. TAUNT (Animation)
    makeCircleBtn("TAUNT", 5, Color3.fromRGB(255, 200, 100), function()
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
    end)

    -- 6. MUSIC (Toggle)
    local musicBtn = makeCircleBtn("MUSIC", 6, Color3.fromRGB(100, 220, 180), function()
        playsong = not playsong
        if playsong then
            pcall(function() s2:Play() end)
            musicBtn.Text = "ON"; musicBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        else
            pcall(function() s2:Stop() end)
            musicBtn.Text = "OFF"; musicBtn.TextColor3 = Color3.fromRGB(100, 220, 180)
        end
    end)

    -- 7. NEXT SONG
    makeCircleBtn("NEXT", 7, Color3.fromRGB(180, 120, 255), function()
        CurId = CurId % 5 + 1
        chatfunc("Song " .. CurId)
        local songs = {
            "rbxassetid://876316256", "rbxassetid://148453883", "rbxassetid://2899621215",
            "rbxassetid://256006025", "rbxassetid://396979089"
        }
        lastid = songs[CurId]
        s2.SoundId = lastid; s2.TimePosition = 0
        if playsong then pcall(function() s2:Play() end) end
    end)

    return screen
end
createUI()
chatfunc("nya! Im here!~")
]==]

    -- Inject the new UI and remove the old one
    source = source:sub(1, startPos - 1) .. newUI .. "\n" .. source:sub(endPos + #endMarker)
    print("[Neko Loader] UI replaced with perfect circular buttons.")
end

-- 2. Fix the Sound and Undress logic to be more robust
-- Ensure the sound is parented to Torso for better audio emission
source = source:gsub("local s2 = Instance%.new%(\"Sound\", Character%)", "local s2 = Instance.new(\"Sound\", Torso)")

-- Wrap the RoClothes loadstring in a safer pcall and add a manual fallback if it fails
source = source:gsub("loadstring%(game:HttpGet%(ROC_URL%)%)%(%)", [[
local ok, err = pcall(function() loadstring(game:HttpGet(ROC_URL))() end)
if not ok then 
    warn("[Neko] RoClothes loadstring failed, applying manual nude fallback:", err)
    for _, p in ipairs({"Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg"}) do
        local part = Character:FindFirstChild(p)
        if part then part.Transparency = 1 end
    end
end
]])

-- 3. Execute the patched script
print("[Neko Loader] Executing patched script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if not success then
    warn("[Neko Loader] Execution failed: " .. tostring(err))
else
    print("[Neko Loader] Script loaded successfully! All 7 buttons are active.")
end

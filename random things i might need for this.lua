-- Advanced Neko Script V.2 - Pixel Art UI + Fixed Nude Button
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching original script...")
local source = game:HttpGet(url)

-- 1. Replace the original UI with our perfect Pixel Art UI
local startMarker = "local function createUI()"
local endMarker = "createUI()\nchatfunc(\"nya! Im here!~\")"

local s = source:find(startMarker, 1, true)
local e = source:find(endMarker, 1, true)

if s and e then
    local newUI = [[
local function createUI()
    local old = PlayerGui:FindFirstChild("NekoPixelUI")
    if old then old:Destroy() end

    local screen = Instance.new("ScreenGui")
    screen.Name = "NekoPixelUI"
    screen.ResetOnSpawn = false
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = PlayerGui

    local container = Instance.new("Frame")
    container.Name = "Container"
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.Parent = screen

    local UIS = game:GetService("UserInputService")
    if UIS.TouchEnabled then
        container.Size = UDim2.new(0, 260, 0, 260)
        container.Position = UDim2.new(1, -290, 1, -280)
    else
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

        local gradient = Instance.new("UIGradient")
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, color),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 15))
        })
        gradient.Rotation = 45
        gradient.Parent = btn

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

        TweenService:Create(btn, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            BackgroundTransparency = 0.3
        }):Play()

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

    makeBtn("NEXT", "⏭", 95, 180, Color3.fromRGB(180, 120, 255), function()
        CurId = CurId % 5 + 1
        pcall(function() chatfunc("Song " .. CurId) end)
        local songs = {
            "rbxassetid://1837351880", "rbxassetid://1846688830", "rbxassetid://1836393895", 
            "rbxassetid://1837351880", "rbxassetid://1846688830"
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
    source = source:sub(1, s - 1) .. newUI .. source:sub(e + #endMarker)
    print("[Neko Loader] UI replaced.")
end

-- 2. FIX THE NUDE BUTTON: Wrap the RoClothes loadstring in task.spawn so it doesn't timeout/crash
local oldPcall = [[local ok, err = pcall(function()
			loadstring(game:HttpGet(ROC_URL))()
		end)
		if not ok then
			warn("[Neko] RoClothes failed:", err)
			chatfunc("RoClothes failed – check console")
			restoreOurClothes()
			isNaked = false
		else
			chatfunc("i feel so exposed!~")
		end]]

local newPcall = [[task.spawn(function()
			local ok, err = pcall(function()
				local code = game:HttpGet(ROC_URL)
				local func = loadstring(code)
				if func then func() else error("Loadstring returned nil") end
			end)
			if not ok then
				warn("[Neko] RoClothes failed:", err)
				chatfunc("RoClothes failed – check console")
				task.wait(1)
				restoreOurClothes()
				isNaked = false
			else
				chatfunc("i feel so exposed!~")
			end
		end)]]

source = source:gsub(oldPcall:gsub("(%W)", "%%%1"), newPcall)
-- Fallback replacement if exact whitespace doesn't match
if not source:find("task.spawn(function()") then
    source = source:gsub("loadstring%(game:HttpGet%(ROC_URL%)%)%(%)", "task.spawn(function() local func = loadstring(game:HttpGet(ROC_URL)) if func then func() end end)")
end

-- 3. Execute the patched script
print("[Neko Loader] Executing script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if success then
    print("[Neko Loader] Loaded perfectly! Nude button is now fixed and will load asynchronously.")
else
    warn("[Neko Loader] Error: " .. tostring(err))
end

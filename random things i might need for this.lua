-- Advanced Neko Script V.2 - Final Polish (Fixed Music + Editable UI + Strip Animation)
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"
local ROC_URL = "https://gist.githubusercontent.com/bakeman333/bbd47d17d375471e55968c278725eabd/raw/3c97ab7a926405a18c4a00beef3b562a670680ce/gistfile1.txt"

-- 1. Patch RoClothes so the Nude button actually works on Delta
print("[Neko] Patching RoClothes for executor compatibility...")
local rc = game:HttpGet(ROC_URL)
rc = rc:gsub("local origEnv = getfenv.-\n", "local origEnv = (getfenv and getfenv(ls)) or _G\n")
rc = rc:gsub("getfenv%(ls%)%.script = name", "origEnv.script = name")
rc = rc:gsub("getfenv%(ls%)%.require = function%(input%)", "origEnv.require = function(input)")
rc = rc:gsub("Spring = requireStuff.-\n", 'local _sp = {pcall(requireStuff,"https://raw.githubusercontent.com/Quenty/NevermoreEngine/refs/heads/main/src/spring/src/Shared/Spring.lua","Spring")}; Spring = _sp[1] and _sp[2]\n')
rc = rc:gsub("local SelectPlayer = Player%.Name", 'if type(Spring)~="table" or not Spring.TimeSkip then Spring={TimeSkip=function() end,Impulse=function() end,Velocity=Vector3.zero,Position=Vector3.zero} end\n\tlocal SelectPlayer = Player.Name')
_G.PatchedRoClothes = rc

-- 2. The UI Styling Function (Edit this to change how buttons look!)
_G.restyleNekoUI = function()
    local Players = game:GetService("Players")
    local pg = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local gui = pg and pg:FindFirstChild("NekoMobileUI")
    local panel = gui and gui:FindFirstChild("Panel")
    local grid = panel and panel:FindFirstChildOfClass("Frame")
    if not grid then return end
    
    grid.Parent = gui
    local showBtn = gui:FindFirstChild("ShowUI"); if showBtn then showBtn:Destroy() end
    if panel then panel:Destroy() end
    local lay = grid:FindFirstChildOfClass("UIGridLayout"); if lay then lay:Destroy() end
    grid.BackgroundTransparency = 1; grid.BorderSizePixel = 0
    
    local UIS = game:GetService("UserInputService")
    grid.Size = UDim2.new(0, 210, 0, 210)
    
    -- [EDIT POSITION HERE]
    if UIS.TouchEnabled then
        grid.Position = UDim2.new(1, -245, 1, -245) -- Mobile position
    else
        grid.Position = UDim2.new(1, -245, 0, 40)   -- PC position
    end

    -- [EDIT COLORS & LAYOUT HERE]
    local cfg = {
        ["ATTACK"]   = {icon="⚔", c=Color3.fromRGB(255,90,140),  x=10,  y=10},
        ["CLAWS"]    = {icon="🐾", c=Color3.fromRGB(190,90,255),  x=80,  y=10},
        ["LAY"]      = {icon="🛏", c=Color3.fromRGB(90,160,255),   x=150, y=10},
        ["NAKED"]    = {icon="🌸", c=Color3.fromRGB(255,150,180), x=10,  y=80},
        ["TAUNT"]    = {icon="😺", c=Color3.fromRGB(255,190,90),  x=80,  y=80},
        ["MUSIC"]    = {icon="♪",  c=Color3.fromRGB(90,210,170),  x=150, y=80},
        ["NEXT SONG"]= {icon="⏭", c=Color3.fromRGB(160,110,255), x=80,  y=150},
    }

    for _, btn in ipairs(grid:GetChildren()) do
        if btn:IsA("TextButton") and cfg[btn.Name] then
            local k = cfg[btn.Name]
            
            -- [EDIT SIZE HERE]
            btn.Size = UDim2.new(0, 62, 0, 62) 
            btn.Position = UDim2.new(0, k.x, 0, k.y)
            btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
            btn.BackgroundTransparency = 0.2
            btn.Text = k.icon
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.Code
            btn.TextSize = 30
            btn.TextScaled = false
            btn.AutoButtonColor = true
            
            for _, d in ipairs(btn:GetChildren()) do
                if d:IsA("UICorner") or d:IsA("UIStroke") or d:IsA("UIGradient") then d:Destroy() end
            end
            
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(1, 0); c.Parent = btn
            local st = Instance.new("UIStroke"); st.Color = k.c; st.Thickness = 3; st.Transparency = 0.25; st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; st.Parent = btn
            local g = Instance.new("UIGradient"); g.Rotation = 90
            g.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, k.c), ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 18))})
            g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0.2)})
            g.Parent = btn
        end
    end
end

-- 3. Fetch and patch the main script
print("[Neko] Fetching main script...")
local source = game:HttpGet(url)

-- Point nude loader to patched RoClothes
source = source:gsub("loadstring%(game:HttpGet%(ROC_URL%)%)%(%)", "loadstring(_G.PatchedRoClothes)()")

-- [MUSIC FIX] Replace dead audio IDs with verified working ones
source = source:gsub('"rbxassetid://876316256"', '"rbxassetid://9038855051"')
source = source:gsub('"rbxassetid://148453883"', '"rbxassetid://130330952"')
source = source:gsub('"rbxassetid://2899621215"', '"rbxassetid://1845000870"')
source = source:gsub('"rbxassetid://256006025"', '"rbxassetid://145020393"')
source = source:gsub('"rbxassetid://396979089"', '"rbxassetid://1836393895"')

-- [MUSIC FIX] Force sound to stop before playing next track to prevent glitching
source = source:gsub('s2.SoundId = lastid%s*s2.TimePosition = 0%s*if playsong then s2:Play() end', 's2:Stop(); s2.SoundId = lastid; s2.TimePosition = 0; task.wait(0.1); if playsong then pcall(function() s2:Play() end) end')

-- [STRIP ANIMATION] Inject the custom stripping animation logic into the script
local stripAnimCode = [[
local function animateStrip()
    if attack or laying then return end
    attack = true -- Lock other animations
    
    -- 1. Get shirt texture
    local shirtObj = Character:FindFirstChildOfClass("Shirt")
    local shirtTex = shirtObj and shirtObj.ShirtTemplate or "rbxassetid://0"
    
    -- 2. Create temporary shirt part
    local tempShirt = Instance.new("Part")
    tempShirt.Name = "TempShirt"
    tempShirt.Size = Vector3.new(1.2, 1.2, 0.6)
    tempShirt.Transparency = 1 -- Make part invisible, only decal shows
    tempShirt.CanCollide = false
    tempShirt.Massless = true
    tempShirt.Parent = Character
    
    local decal = Instance.new("Decal")
    decal.Texture = shirtTex
    decal.Face = Enum.NormalId.Front
    decal.Parent = tempShirt
    
    -- Weld to torso initially
    local w0 = Instance.new("Weld")
    w0.Part0 = Torso
    w0.Part1 = tempShirt
    w0.C0 = CFrame.new(0, 0.2, 0)
    w0.Parent = tempShirt
    
    -- 3. Animate Hands to Chest
    SetTween(RW, {C0 = CFrame.new(0.2, 0.5, 0.5) * angles(math.rad(90), 0, math.rad(15))}, "Quad", "Out", 0.4)
    SetTween(LW, {C0 = CFrame.new(-0.2, 0.5, 0.5) * angles(math.rad(90), 0, math.rad(-15))}, "Quad", "Out", 0.4)
    Swait(20) -- Wait for hands to reach chest
    
    -- 4. Animate Hands pulling shirt up
    SetTween(RW, {C0 = CFrame.new(0.5, 1.2, 0) * angles(math.rad(160), 0, math.rad(30))}, "Quad", "Out", 0.6)
    SetTween(LW, {C0 = CFrame.new(-0.5, 1.2, 0) * angles(math.rad(160), 0, math.rad(-30))}, "Quad", "Out", 0.6)
    
    -- Move temp shirt up with hands
    task.spawn(function()
        for i = 1, 30 do
            if w0 then
                w0.C0 = CFrame.new(0, 0.2 + (i/30)*1.5, 0) -- Move up
            end
            Swait(1)
        end
        tempShirt:Destroy()
    end)
    
    Swait(35) -- Wait for pull to finish
    
    -- 5. Trigger actual morph
    startRoClothes()
    isNaked = true
    nakedBtn:FindFirstChildOfClass("TextLabel").TextColor3 = Color3.fromRGB(100, 255, 150)
    chatfunc("i feel so exposed!~")
    
    -- 6. Reset arms to idle
    attack = false
end
]]

-- Inject the animation function and update the NAKED button to use it
source = source:gsub("local function createUI%(%)", stripAnimCode .. "\nlocal function createUI()")
source = source:gsub('pcall%(function%(%)\s*startRoClothes%(%)\s*end%)', 'animateStrip()')

-- Inject the UI restyler after the original UI builds
source = source:gsub("createUI%(%)\nchatfunc", "createUI()\nif _G.restyleNekoUI then pcall(_G.restyleNekoUI) end\nchatfunc")

-- 4. Execute
print("[Neko] Executing...")
local ok, err = pcall(function() loadstring(source)() end)
print(ok and "[Neko] Done! Music, Nude button, and Strip Animation fixed." or ("[Neko] ERR: " .. tostring(err)))

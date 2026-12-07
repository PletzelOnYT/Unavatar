-- Advanced Neko Script V.2 - Real Fix (patched RoClothes + native-style circular UI)
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"
local ROC_URL = "https://gist.githubusercontent.com/bakeman333/bbd47d17d375471e55968c278725eabd/raw/3c97ab7a926405a18c4a00beef3b562a670680ce/gistfile1.txt"

print("[Neko] Fetching RoClothes and patching getfenv/Spring crash...")
local rc = game:HttpGet(ROC_URL)
-- 1) make getfenv nil-safe (Delta returns nil -> was crashing the load)
rc = rc:gsub("local origEnv = getfenv.-\n", "local origEnv = (getfenv and getfenv(ls)) or _G\n")
rc = rc:gsub("getfenv%(ls%)%.script = name", "origEnv.script = name")
rc = rc:gsub("getfenv%(ls%)%.require = function%(input%)", "origEnv.require = function(input)")
-- 2) wrap the Spring require in pcall so a blocked Quenty fetch can't kill the morph
rc = rc:gsub("Spring = requireStuff.-\n", 'local _sp = {pcall(requireStuff,"https://raw.githubusercontent.com/Quenty/NevermoreEngine/refs/heads/main/src/spring/src/Shared/Spring.lua","Spring")}; Spring = _sp[1] and _sp[2]\n')
-- 3) inject a no-op Spring fallback so physics loop never errors
rc = rc:gsub("local SelectPlayer = Player%.Name", 'if type(Spring)~="table" or not Spring.TimeSkip then Spring={TimeSkip=function() end,Impulse=function() end,Velocity=Vector3.zero,Position=Vector3.zero} end\n\tlocal SelectPlayer = Player.Name')
_G.PatchedRoClothes = rc

-- 4) restyle the EXISTING buttons (keeps all original callbacks -> nude/attack/etc actually fire)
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
    if UIS.TouchEnabled then
        grid.Position = UDim2.new(1, -245, 1, -245)        -- mobile: left of jump button
    else
        grid.Position = UDim2.new(1, -245, 0, 40)          -- PC: top-right, free-floating
    end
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
            btn.Size = UDim2.new(0,62,0,62)
            btn.Position = UDim2.new(0,k.x,0,k.y)
            btn.BackgroundColor3 = Color3.fromRGB(18,18,26)
            btn.BackgroundTransparency = 0.2
            btn.Text = k.icon
            btn.TextColor3 = Color3.fromRGB(255,255,255)
            btn.Font = Enum.Font.Code
            btn.TextSize = 30
            btn.TextScaled = false
            btn.AutoButtonColor = true
            for _, d in ipairs(btn:GetChildren()) do
                if d:IsA("UICorner") or d:IsA("UIStroke") or d:IsA("UIGradient") then d:Destroy() end
            end
            local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(1,0); c.Parent = btn
            local st = Instance.new("UIStroke"); st.Color = k.c; st.Thickness = 3; st.Transparency = 0.25; st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; st.Parent = btn
            local g = Instance.new("UIGradient"); g.Rotation = 90
            g.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,k.c), ColorSequenceKeypoint.new(1,Color3.fromRGB(12,12,18))})
            g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.7), NumberSequenceKeypoint.new(1,0.2)})
            g.Parent = btn
        end
    end
end

print("[Neko] Fetching main script...")
local source = game:HttpGet(url)
-- point the nude loader at our patched code
source = source:gsub("loadstring%(game:HttpGet%(ROC_URL%)%)%(%%)", "loadstring(_G.PatchedRoClothes)()")
-- restyle right after the original UI builds (callbacks preserved)
source = source:gsub("createUI%(%)\nchatfunc", "createUI()\nif _G.restyleNekoUI then pcall(_G.restyleNekoUI) end\nchatfunc")

print("[Neko] Executing...")
local ok, err = pcall(function() loadstring(source)() end)
print(ok and "[Neko] Done. Nude now loads patched RoClothes; buttons are native circular." or ("[Neko] ERR: "..tostring(err)))

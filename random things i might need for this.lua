-- Advanced Neko V.2 — Keep original logic, restyle existing buttons (re-parent preserves callbacks)
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko] Fetching ORIGINAL script (untouched)...")
local source = game:HttpGet(url)

-- Clean up leftovers from previous broken attempts
local player = game.Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui", 10) or player
for _, n in ipairs({"NekoMobileUI","NekoPerfectUI","NekoGridUI","RoClothesModUI","ClemonMorphUI"}) do
    if pg:FindFirstChild(n) then pg[n]:Destroy() end
end

print("[Neko] Running original script so ALL callbacks stay intact...")
local ok, err = pcall(function() loadstring(source)() end)
if not ok then warn("[Neko] Original script error: "..tostring(err)) end

-- Wait for the original UI to actually exist
local function waitForUI()
    for _ = 1, 60 do
        local ui = pg:FindFirstChild("NekoMobileUI")
        if ui then
            local panel = ui:FindFirstChild("Panel")
            if panel then
                local grid = panel:FindFirstChild("grid") or panel:FindFirstChild("ButtonGrid")
                if grid and #grid:GetChildren() > 0 then return ui, panel, grid end
            end
        end
        task.wait(0.1)
    end
    return nil
end

local ui, panel, grid = waitForUI()
if not ui then warn("[Neko] Could not find original UI to restyle.") return end

-- Collect the real working buttons (by their original names)
local wanted = {"ATTACK","CLAWS","LAY","NAKED","TAUNT","MUSIC","NEXT SONG"}
local btns = {}
for _, name in ipairs(wanted) do
    local b = grid:FindFirstChild(name)
    if b then btns[name] = b end
end
if not next(btns) then warn("[Neko] No buttons found to restyle.") return end

-- Destroy the big panel + old show/hide buttons; keep ONLY the working TextButtons
local screen = Instance.new("ScreenGui")
screen.Name = "NekoRestyled"
screen.ResetOnSpawn = false
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = pg

-- Re-parent buttons to new screen (their MouseButton1Click closures survive this!)
for _, b in pairs(btns) do b.Parent = screen end

-- Remove old grid/panel layout influence
if panel then panel:Destroy() end
local oldShow = ui:FindFirstChild("ShowUI")
if oldShow then oldShow:Destroy() end
ui:Destroy()

-- Layout: 2 columns, circular, left of jump button
local S, G = 54, 12
local cols = {0, S + G}
local rows = {0, S + G, (S + G) * 2, (S + G) * 3}
local map = {
    ATTACK = {0,0}, CLAWS = {1,0},
    LAY = {0,1}, NAKED = {1,1},
    TAUNT = {0,2}, MUSIC = {1,2},
    ["NEXT SONG"] = {0,3},
}

local function style(b)
    b.BackgroundColor3 = Color3.fromRGB(18,18,22)
    b.BackgroundTransparency = 0.25
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Font = Enum.Font.GothamBold
    b.TextScaled = false
    b.TextSize = 11
    b.AutoButtonColor = true
    b.Size = UDim2.new(0,S,0,S)
    for _,c in ipairs(b:GetChildren()) do
        if c:IsA("UICorner") or c:IsA("UIStroke") then c:Destroy() end
    end
    local co = Instance.new("UICorner"); co.CornerRadius = UDim.new(1,0); co.Parent = b
    local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(255,255,255); st.Thickness = 2; st.Transparency = 0.45; st.Parent = b
end

local icons = {ATTACK="⚔️",CLAWS="🐾",LAY="🛏️",NAKED="🌸",TAUNT="😊",MUSIC="♪",["NEXT SONG"]="⏭"}
local colors = {
    ATTACK=Color3.fromRGB(255,110,150), CLAWS=Color3.fromRGB(200,110,255),
    LAY=Color3.fromRGB(110,180,255), NAKED=Color3.fromRGB(255,150,180),
    TAUNT=Color3.fromRGB(255,200,110), MUSIC=Color3.fromRGB(110,220,180),
    ["NEXT SONG"]=Color3.fromRGB(180,120,255),
}

local function place(b, name)
    style(b)
    local c = map[name]
    b.Position = UDim2.new(0, cols[c[1]+1], 0, rows[c[2]+1])
    b.TextColor3 = colors[name]
    b.Text = icons[name].."\n"..name
    -- touch feedback
    b.MouseButton1Down:Connect(function() b.BackgroundTransparency = 0.05 end)
    b.MouseButton1Up:Connect(function() b.BackgroundTransparency = 0.25 end)
end

for name, b in pairs(btns) do place(b, name) end

-- Flowers hanging on top 1/4 of NAKED
local nb = btns.NAKED
if nb then
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1,0,0.25,0); f.Position = UDim2.new(0,0,0,0)
    f.BackgroundTransparency = 1; f.ClipsDescendants = true; f.ZIndex = 5; f.Parent = nb
    for i = 1, 4 do
        local x = (i-1)*0.25 + 0.12
        local v = Instance.new("Frame"); v.Size = UDim2.new(0,2,0.7,0)
        v.Position = UDim2.new(x,0,0,0); v.BackgroundColor3 = Color3.fromRGB(110,180,110)
        v.BorderSizePixel = 0; v.ZIndex = 5; v.Parent = f
        local fl = Instance.new("TextLabel"); fl.Size = UDim2.new(0,14,0,14)
        fl.Position = UDim2.new(x,-7,0.55,-7); fl.BackgroundTransparency = 1
        fl.Text = "🌸"; fl.TextColor3 = Color3.fromRGB(255,180,200); fl.TextSize = 13
        fl.Font = Enum.Font.GothamBold; fl.ZIndex = 6; fl.Parent = f
    end
end

-- Position whole cluster left of jump button (jump ~ x=screenW-100)
local clusterW = (S+G)*2 - G
local clusterH = (S+G)*4 - G
local function anchor()
    for _,b in pairs(btns) do
        local base = b.Position
        b.Position = UDim2.new(1, -clusterW - 90 + base.X.Offset, 1, -clusterH - 40 + base.Y.Offset)
    end
end
anchor()

-- Small ▼/▲ toggle so it can be hidden (does NOT touch button callbacks)
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0,40,0,40)
toggle.Position = UDim2.new(1,-clusterW-90+clusterW+8, 1, -clusterH-40+8)
toggle.BackgroundColor3 = Color3.fromRGB(18,18,22); toggle.BackgroundTransparency = 0.25
toggle.Text = "▼"; toggle.TextColor3 = Color3.fromRGB(255,180,210)
toggle.Font = Enum.Font.GothamBold; toggle.TextSize = 16; toggle.AutoButtonColor = true
toggle.Parent = screen
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(1,0); tc.Parent = toggle
local ts = Instance.new("UIStroke"); ts.Color = Color3.fromRGB(255,255,255); ts.Thickness = 2; ts.Transparency = 0.45; ts.Parent = ts and toggle
local shown = true
toggle.MouseButton1Click:Connect(function()
    shown = not shown
    toggle.Text = shown and "▼" or "▲"
    for _,b in pairs(btns) do b.Visible = shown end
end)

print("[Neko] Done. Original logic untouched; buttons re-parented (callbacks preserved). 2-col circular grid, flowers on NAKED, toggle top-right.")

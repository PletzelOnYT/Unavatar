end)

print("[Ears/Tail] physics ready")

end)
]=======]
local Players = game:GetService("Players")
local pg = Players.LocalPlayer:WaitForChild("PlayerGui")
local previous = pg:FindFirstChild("LocalCatalogLauncher")
if previous then previous:Destroy() end
local gui = Instance.new("ScreenGui")
gui.Name = "LocalCatalogLauncher"
gui.ResetOnSpawn = false
gui.DisplayOrder = 500
-- Keep the launch controls in the device's safe region.
gui.IgnoreGuiInset = false
gui.Parent = pg
local function rounded(obj)
    local c = Instance.new("UICorner", obj)
    c.CornerRadius = UDim.new(0, 12)
end
local function button(parent, text, size, pos)
    local b = Instance.new("TextButton")
    b.Size, b.Position = size, pos
    b.BackgroundColor3 = Color3.fromRGB(65, 45, 75)
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 15
    b.Text = text
    b.Parent = parent
    rounded(b)
    return b
end
local open = button(gui,"Catalogs",UDim2.fromOffset(100,48),UDim2.new(1,-110,0,10))
local panel = Instance.new("Frame")
panel.AnchorPoint = Vector2.new(0.5,0.5)
panel.Position = UDim2.fromScale(0.5,0.5)
panel.Size = UDim2.fromOffset(320,276)
panel.BackgroundColor3 = Color3.fromRGB(25,20,34)
panel.Parent = gui
rounded(panel)
local fit = Instance.new("UIScale",panel)
local function resize()
    local v=gui.AbsoluteSize
    if v.X > 0 and v.Y > 0 then fit.Scale=math.min(1,(v.X-16)/320,(v.Y-16)/276) end
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
resize()
local title = Instance.new("TextLabel",panel)
title.BackgroundTransparency=1
title.Position=UDim2.fromOffset(10,5)
title.Size=UDim2.fromOffset(248,38)
title.Font=Enum.Font.GothamBold
title.TextColor3=Color3.new(1,1,1)
title.TextSize=18
title.Text="Local catalog launcher"
local close=button(panel,"X",UDim2.fromOffset(44,44),UDim2.new(1,-49,0,4))
local saku=button(panel,"Open Saku Catalog (mobile)",UDim2.new(1,-24,0,48),UDim2.fromOffset(12,52))
local ro=button(panel,"Open local RoClothes",UDim2.new(1,-24,0,48),UDim2.fromOffset(12,108))
local status=Instance.new("TextLabel",panel)
status.BackgroundTransparency=1
status.Position=UDim2.fromOffset(12,165)
status.Size=UDim2.new(1,-24,1,-174)
status.TextWrapped=true
status.TextColor3=Color3.fromRGB(230,211,232)
status.Font=Enum.Font.Gotham
status.TextSize=13
status.Text="Saku is bundled. RoClothes is unverified and can run remote code. No script starts automatically."
local busy=false
local armedUntil=0
local function runSource(source,label)
    if busy then return end
    if type(loadstring) ~= "function" then status.Text="This environment does not provide loadstring."; return end
    busy=true
    status.Text="Starting "..label.."..."
    task.spawn(function()
        local ok,err=pcall(function()
            local fn,compileError=loadstring(source)
            if not fn then error(compileError or "Compilation failed") end
            fn()
        end)
        busy=false
        if ok then status.Text=label.." returned without a synchronous error."
        else status.Text=label..": "..tostring(err):sub(1,240); panel.Visible=true end
    end)
    panel.Visible=false
end
open.Activated:Connect(function() panel.Visible=not panel.Visible end)
close.Activated:Connect(function() panel.Visible=false end)
saku.Activated:Connect(function() runSource(SAKU_SOURCE,"Saku Catalog") end)
ro.Activated:Connect(function()
    if busy then return end
    if os.clock()>armedUntil then
        armedUntil=os.clock()+12
        status.Text="WARNING: RoClothes can execute unverified remote code. Tap again within 12 seconds only if you accept the risk."
        return
    end
    armedUntil=0
    if type(readfile)~="function" then status.Text="Local file reading is unavailable in this environment."; return end
    local source
    for _,name in ipairs({"RoClothes.lua","Pasted markdown(20261207-022841).md"}) do
        local ok,data=pcall(readfile,name)
        if ok and type(data)=="string" and #data>0 then source=data; break end
    end
    if not source then status.Text="Original file not found. Place your supplied file in the local script workspace as RoClothes.lua or its original .md filename.";return end
    -- Accept the original Markdown code fence as well as raw Lua.
    source=source:gsub("^%s*```[^\n]*\n", "",1):gsub("\n```%s*$","",1)
    runSource(source,"RoClothes (original, unmodified)")
end)

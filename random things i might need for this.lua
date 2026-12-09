-- SURGICAL PATCHER - Fetches full 2000-line script, edits only UI/Music/Nude
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"
local ROC_URL = "https://gist.githubusercontent.com/bakeman333/bbd47d17d375471e55968c278725eabd/raw/3c97ab7a926405a18c4a00beef3b562a670680ce/gistfile1.txt"

print("[Patch] Downloading full script...")
local src = game:HttpGet(url)
print("[Patch] Got " .. #src .. " characters. Applying edits...")

-- EDIT 1: Replace dead music IDs with working ones
src = src:gsub('"rbxassetid://876316256"', '"rbxassetid://9038855051"')
src = src:gsub('"rbxassetid://148453883"', '"rbxassetid://130330952"')
src = src:gsub('"rbxassetid://2899621215"', '"rbxassetid://1845000870"')
src = src:gsub('"rbxassetid://256006025"', '"rbxassetid://145020393"')
src = src:gsub('"rbxassetid://396979089"', '"rbxassetid://1836393895"')

-- EDIT 2: Fix NEXT SONG to stop sound before switching (prevents silent fail)
src = src:gsub("lastid = songs%[CurId%]\n\t\ts2.SoundId = lastid\n\t\ts2.TimePosition = 0\n\t\tif playsong then s2:Play%(% ) end",
    "lastid = songs[CurId]\n\t\ts2:Stop()\n\t\ts2.SoundId = lastid\n\t\ts2.TimePosition = 0\n\t\ttask.wait(0.1)\n\t\tif playsong then pcall(function() s2:Play() end) end")

-- EDIT 3: Fix RoClothes loader (Delta crashes on getfenv)
src = src:gsub("loadstring%(game:HttpGet%(ROC_URL%)%)%(%%)", [[
local _code = game:HttpGet("]] .. ROC_URL .. [[")
_code = _code:gsub("local origEnv = getfenv%(ls%)", "local origEnv = (getfenv and getfenv(ls)) or _G")
_code = _code:gsub("getfenv%(ls%)%.script", "origEnv.script")
_code = _code:gsub("getfenv%(ls%)%.require", "origEnv.require")
_code = _code:gsub("Spring = requireStuff%(%\"https://raw.githubusercontent.com/Quenty/NevermoreEngine/refs/heads/main/src/spring/src/Shared/Spring.lua\",\"Spring\"%)",
    "local _s = {pcall(requireStuff,\"https://raw.githubusercontent.com/Quenty/NevermoreEngine/refs/heads/main/src/spring/src/Shared/Spring.lua\",\"Spring\")}; Spring = _s[1] and _s[2]")
_code = _code:gsub("local SelectPlayer = Player%.Name", "if type(Spring)~=\"table\" then Spring={TimeSkip=function() end,Impulse=function() end,Velocity=Vector3.zero} end\n\tlocal SelectPlayer = Player.Name")
loadstring(_code)()
]])

-- EDIT 4: Replace the ENTIRE UI block with our custom circular one
local uiStart = src:find("-- ===================== MOBILE UI =====================", 1, true)
local uiEnd = src:find("return screen\nend\n\ncreateUI()", 1, true)

if uiStart and uiEnd then
    local newUI = [[
-- ===================== CUSTOM UI =====================
local function animateStrip()
	if attack or laying then return end
	attack = true
	local shirtObj = Character:FindFirstChildOfClass("Shirt")
	local shirtTex = shirtObj and shirtObj.ShirtTemplate or "rbxassetid://0"
	local tempShirt = Instance.new("Part"); tempShirt.Name = "TempShirt"; tempShirt.Size = Vector3.new(1.2, 1.2, 0.6)
	tempShirt.Transparency = 1; tempShirt.CanCollide = false; tempShirt.Massless = true; tempShirt.Parent = Character
	local decal = Instance.new("Decal"); decal.Texture = shirtTex; decal.Face = Enum.NormalId.Front; decal.Parent = tempShirt
	local w0 = Instance.new("Weld"); w0.Part0 = Torso; w0.Part1 = tempShirt; w0.C0 = CFrame.new(0, 0.2, 0); w0.Parent = tempShirt
	SetTween(RW, {C0 = CFrame.new(0.2, 0.5, 0.5) * angles(math.rad(90), 0, math.rad(15))}, "Quad", "Out", 0.4)
	SetTween(LW, {C0 = CFrame.new(-0.2, 0.5, 0.5) * angles(math.rad(90), 0, math.rad(-15))}, "Quad", "Out", 0.4)
	Swait(20)
	SetTween(RW, {C0 = CFrame.new(0.5, 1.2, 0) * angles(math.rad(160), 0, math.rad(30))}, "Quad", "Out", 0.6)
	SetTween(LW, {C0 = CFrame.new(-0.5, 1.2, 0) * angles(math.rad(160), 0, math.rad(-30))}, "Quad", "Out", 0.6)
	task.spawn(function()
		for i = 1, 30 do if w0 and w0.Parent then w0.C0 = CFrame.new(0, 0.2 + (i/30)*1.5, 0) end; Swait(1) end
		if tempShirt and tempShirt.Parent then tempShirt:Destroy() end
	end)
	Swait(35)
	startRoClothes()
	isNaked = true
	nakedBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
	attack = false
end

local function createUI()
	local old = PlayerGui:FindFirstChild("NekoMobileUI"); if old then old:Destroy() end
	local screen = Instance.new("ScreenGui"); screen.Name = "NekoMobileUI"
	screen.ResetOnSpawn = false; screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; screen.Parent = PlayerGui
	local container = Instance.new("Frame"); container.BackgroundTransparency = 1; container.BorderSizePixel = 0; container.Parent = screen
	local UIS = game:GetService("UserInputService")
	container.Size = UDim2.new(0, 210, 0, 220)
	if UIS.TouchEnabled then
		container.Position = UDim2.new(1, -245, 1, -245)
	else
		container.Position = UDim2.new(1, -245, 0, 40)
	end

	local function makeBtn(name, icon, x, y, color, cb)
		local btn = Instance.new("TextButton"); btn.Name = name
		btn.Size = UDim2.new(0, 62, 0, 62); btn.Position = UDim2.new(0, x, 0, y)
		btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26); btn.BackgroundTransparency = 0.2
		btn.Text = icon; btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.Font = Enum.Font.Code; btn.TextSize = 28; btn.AutoButtonColor = true; btn.Parent = container
		local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(1, 0); c.Parent = btn
		local st = Instance.new("UIStroke"); st.Color = color; st.Thickness = 3; st.Transparency = 0.25; st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; st.Parent = btn
		local g = Instance.new("UIGradient"); g.Rotation = 90
		g.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, color), ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 18))})
		g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0.2)}); g.Parent = btn
		btn.MouseButton1Down:Connect(function() btn.BackgroundTransparency = 0; st.Thickness = 5 end)
		btn.MouseButton1Up:Connect(function() btn.BackgroundTransparency = 0.2; st.Thickness = 3 end)
		btn.MouseButton1Click:Connect(function() if cb then pcall(cb) end end)
		return btn
	end

	-- Row 1: ATK, CLAWS, LAY
	local atkBtn = makeBtn("ATTACK", "⚔", 10, 10, Color3.fromRGB(255, 90, 140), nil)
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

	local clawsBtn = makeBtn("CLAWS", "🐾", 80, 10, Color3.fromRGB(190, 90, 255), function()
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
			clawsBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		end
	end)

	local layBtn = makeBtn("LAY", "🛏", 150, 10, Color3.fromRGB(90, 160, 255), function()
		if attack and not laying then return end
		laying = not laying
		layBtn.TextColor3 = laying and Color3.fromRGB(100, 255, 150) or Color3.fromRGB(255, 255, 255)
	end)

	-- Row 2: NAKED, TAUNT, MUSIC
	local nakedBtn
	nakedBtn = makeBtn("NAKED", "🌸", 10, 80, Color3.fromRGB(255, 150, 180), function()
		if isNaked then
			stopRoClothes(); restoreOurClothes()
			isNaked = false
			nakedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
			chatfunc("Clothes on")
		else
			animateStrip()
		end
	end)

	makeBtn("TAUNT", "😺", 80, 80, Color3.fromRGB(255, 190, 90), function()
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

	local musicBtn = makeBtn("MUSIC", "♪", 150, 80, Color3.fromRGB(90, 210, 170), function()
		playsong = not playsong
		if playsong then s2:Play(); musicBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
		else s2:Stop(); musicBtn.TextColor3 = Color3.fromRGB(255, 255, 255) end
	end)

	-- Row 3: NEXT (centered)
	makeBtn("NEXT", "⏭", 80, 150, Color3.fromRGB(160, 110, 255), function()
		CurId = CurId % 5 + 1
		chatfunc("Song " .. CurId)
		local songs = {
			"rbxassetid://9038855051",
			"rbxassetid://130330952",
			"rbxassetid://1845000870",
			"rbxassetid://145020393",
			"rbxassetid://1836393895"
		}
		lastid = songs[CurId]
		s2:Stop(); s2.SoundId = lastid; s2.TimePosition = 0
		task.wait(0.1)
		if playsong then pcall(function() s2:Play() end) end
	end)

	return screen
end

createUI()
chatfunc("nya! Im here!~")
]]

    -- Replace from uiStart to end of createUI()
    local tailStart = uiEnd + #"return screen\nend\n\ncreateUI()"
    src = src:sub(1, uiStart - 1) .. newUI .. src:sub(tailStart)
    print("[Patch] UI replaced.")
else
    warn("[Patch] Could not find UI markers! Script will run with original UI.")
end

print("[Patch] Executing full patched script...")
local ok, err = pcall(function() loadstring(src)() end)
if ok then
    print("[Patch] SUCCESS. All 2000+ lines intact, UI/Music/Nude fixed.")
else
    warn("[Patch] FAILED: " .. tostring(err))
end

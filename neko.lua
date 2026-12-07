--[[
	Advanced Neko Script V.2 - MOBILE UI VERSION
	- Avatar stripped + pink cat morph (ears, back tail, claws)
	- Large on-screen buttons only (no keybinds)
	- Mobile friendly
]]

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")
local Torso = Character:WaitForChild("Torso")
local Head = Character:WaitForChild("Head")
local RightArm = Character:WaitForChild("Right Arm")
local LeftArm = Character:WaitForChild("Left Arm")
local RightLeg = Character:WaitForChild("Right Leg")
local LeftLeg = Character:WaitForChild("Left Leg")
local PlayerGui = Player:WaitForChild("PlayerGui")

-- ===================== STRIP AVATAR =====================
for _, v in ipairs(Character:GetChildren()) do
	if v:IsA("Accessory") or v:IsA("Hat") or v:IsA("Shirt") or v:IsA("Pants")
		or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") then
		v:Destroy()
	end
end
for _, v in ipairs(Character:GetDescendants()) do
	if v:IsA("Accessory") or v:IsA("Hat") or v:IsA("CharacterMesh") then
		v:Destroy()
	end
end
for _, part in ipairs(Character:GetDescendants()) do
	if part:IsA("BasePart") then part.Anchored = false end
end
RootPart.Anchored = false
if Character:FindFirstChild("Animate") then Character.Animate:Destroy() end

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local cf = CFrame.new
local angles = CFrame.Angles
local cn = CFrame.new
local CF = CFrame.new

-- ===================== MORPH =====================
local MORPH_COLOR = Color3.fromRGB(255, 170, 200)
local ACCENT_COLOR = Color3.fromRGB(255, 100, 150)
local CLAW_COLOR = Color3.fromRGB(255, 255, 255)

local function recolor(part, color)
	if part and part:IsA("BasePart") then
		part.Color = color
		part.Material = Enum.Material.SmoothPlastic
	end
end
-- Soft skin tone
local SKIN = Color3.fromRGB(195, 145, 115) -- darker natural skin (matches nude morph)
local HAIR_COLOR = Color3.fromRGB(255, 140, 180)

recolor(Head, SKIN)
recolor(Torso, SKIN)
recolor(RightArm, SKIN)
recolor(LeftArm, SKIN)
recolor(RightLeg, SKIN)
recolor(LeftLeg, SKIN)

-- ===== Classic BLOCKY Roblox Girl torso =====
-- CharacterMesh ONLY (no SpecialMesh on the part – FileMesh blocks Shirt textures)
pcall(function()
	-- Clear SpecialMeshes on torso so clothing UVs work
	for _, c in ipairs(Torso:GetChildren()) do
		if c:IsA("DataModelMesh") or c:IsA("SpecialMesh") or c:IsA("BlockMesh") or c:IsA("CylinderMesh") then
			c:Destroy()
		end
	end
	for _, c in ipairs(Character:GetChildren()) do
		if c:IsA("CharacterMesh") and c.BodyPart == Enum.BodyPart.Torso then
			c:Destroy()
		end
	end

	local cm = Instance.new("CharacterMesh")
	cm.Name = "RobloxGirlTorso"
	cm.BodyPart = Enum.BodyPart.Torso
	cm.MeshId = 48112070 -- classic R6 girl blocky torso (supports shirts)
	cm.Parent = Character
end)

-- Keep limbs default blocky (clear any previous girl package meshes)
pcall(function()
	for _, part in ipairs({RightArm, LeftArm, RightLeg, LeftLeg}) do
		for _, c in ipairs(part:GetChildren()) do
			if c:IsA("SpecialMesh") and (c.Name == "GirlMesh" or c.Name == "RobloxGirlTorsoMesh") then
				c:Destroy()
			end
		end
	end
end)

-- ===== Classic R6 head (Dynamic Heads break R6 shape) =====
-- Bundle head 121466347769140 is R15-only; keep blocky head + try face texture
pcall(function()
	-- Clear any bad FileMesh from previous attempts
	for _, c in ipairs(Head:GetChildren()) do
		if c:IsA("SpecialMesh") or c:IsA("DataModelMesh") then
			c:Destroy()
		end
	end
	local headMesh = Instance.new("SpecialMesh")
	headMesh.Name = "HeadMesh"
	headMesh.MeshType = Enum.MeshType.Head
	headMesh.Scale = Vector3.new(1.25, 1.25, 1.25)
	headMesh.Parent = Head
	Head.Color = SKIN
end)

-- Try to pull a face texture from the cat head asset without replacing head mesh
pcall(function()
	local ok, result = pcall(function()
		return game:GetObjects("rbxassetid://121466347769140")
	end)
	if not ok or not result or not result[1] then
		print("[Neko] Cat head asset unavailable for face texture")
		return
	end
	local texId = nil
	local function grabTex(obj)
		if not obj then return end
		if obj:IsA("MeshPart") and obj.TextureID and obj.TextureID ~= "" then
			texId = obj.TextureID
		elseif (obj:IsA("SpecialMesh") or obj:IsA("FileMesh")) and obj.TextureId and obj.TextureId ~= "" then
			texId = obj.TextureId
		elseif obj:IsA("Decal") and obj.Texture and obj.Texture ~= "" then
			texId = obj.Texture
		end
	end
	grabTex(result[1])
	for _, d in ipairs(result[1]:GetDescendants()) do
		if texId then break end
		grabTex(d)
	end
	if texId then
		_G.NekoSavedFaceTexture = texId
		for _, d in ipairs(Head:GetChildren()) do
			if d:IsA("Decal") then d:Destroy() end
		end
		local face = Instance.new("Decal")
		face.Name = "face"
		face.Face = Enum.NormalId.Front
		face.Texture = texId
		face.Parent = Head
		print("[Neko] Applied face texture from cat head asset")
	else
		-- save existing face if any
		for _, d in ipairs(Head:GetChildren()) do
			if d:IsA("Decal") and (d.Name == "face" or d.Face == Enum.NormalId.Front) and d.Texture ~= "" then
				_G.NekoSavedFaceTexture = d.Texture
				break
			end
		end
		print("[Neko] No face texture found on cat head asset – keeping default face")
	end
end)

-- ===== Proper accessory attach (manual weld – works when AddAccessory is silent) =====
local function weldAccessoryTo(acc, bodyPart)
	if not acc or not bodyPart then return false end
	-- Unwrap Model containers
	if acc:IsA("Model") and not acc:IsA("Accessory") then
		local inner = acc:FindFirstChildOfClass("Accessory") or acc:FindFirstChildOfClass("Hat")
		if inner then
			inner.Parent = Character
			acc:Destroy()
			acc = inner
		else
			acc.Parent = Character
		end
	else
		acc.Parent = Character
	end

	local handle = acc:FindFirstChild("Handle")
	if not handle then
		-- some assets use a different part name
		handle = acc:FindFirstChildOfClass("BasePart")
	end
	if not handle then return false end

	handle.CanCollide = false
	handle.Massless = true
	handle.Anchored = false
	handle.Transparency = 0
	pcall(function()
		for _, d in ipairs(handle:GetDescendants()) do
			if d:IsA("BasePart") then
				d.CanCollide = false
				d.Massless = true
				d.Transparency = 0
			end
		end
	end)

	-- Remove broken welds that point nowhere
	for _, w in ipairs(handle:GetChildren()) do
		if w:IsA("Weld") or w:IsA("WeldConstraint") or w:IsA("Motor6D") then
			w:Destroy()
		end
	end

	local weld = Instance.new("Weld")
	weld.Name = "AccessoryWeld"
	weld.Part0 = handle
	weld.Part1 = bodyPart

	-- Use attachment offsets if present (HairAttachment / HatAttachment)
	local att = handle:FindFirstChildOfClass("Attachment")
	local bodyAtt = bodyPart:FindFirstChild(att and att.Name or "HatAttachment")
		or bodyPart:FindFirstChild("HairAttachment")
		or bodyPart:FindFirstChild("HatAttachment")

	if att and bodyAtt then
		weld.C0 = att.CFrame
		weld.C1 = bodyAtt.CFrame
	else
		-- Sensible default for hair/hat on head
		weld.C0 = CFrame.new(0, 0, 0)
		weld.C1 = CFrame.new(0, 0.5, 0)
	end
	weld.Parent = handle
	return true
end

local function loadAccessory(assetId, bodyPart)
	bodyPart = bodyPart or Head
	local ok, result = pcall(function()
		return game:GetObjects("rbxassetid://" .. tostring(assetId))
	end)
	if not ok or not result or not result[1] then
		return false
	end
	local success = false
	pcall(function()
		success = weldAccessoryTo(result[1], bodyPart)
	end)
	return success
end

-- Hair (cat-ear hairstyles already include ears – prefer these first)
local hairIds = {
	14474082570, -- Cute Cat Ears Hairstyle (Pink) – includes ears
	15256916366, -- Cute hair with Cat Ears
	7283974251,  -- Pink Cat Girl Hair
	5197391072,  -- Pink Cat Hair
}
local hairOk = false
local hairIdUsed = nil
for _, id in ipairs(hairIds) do
	if loadAccessory(id, Head) then
		hairOk = true
		hairIdUsed = id
		print("[Neko] Hair attached:", id)
		break
	end
end
if not hairOk then print("[Neko] No hair could be attached") end

-- Cat ears ONLY if hair did not already include ears
local hairHasEars = hairIdUsed == 14474082570 or hairIdUsed == 15256916366
if not hairHasEars then
	local earIds = {16356175968, 13966759214, 15741826540}
	local earOk = false
	for _, id in ipairs(earIds) do
		if loadAccessory(id, Head) then
			earOk = true
			print("[Neko] Ears attached:", id)
			break -- only ONE pair
		end
	end
	if not earOk then print("[Neko] No ears could be attached") end
else
	print("[Neko] Skipping extra ears (hair already has them)")
end

-- ===== Catalog clothes (user-provided) =====
-- Shirt: 81072881842393 (Black-pink bodysuit cute paw cat kitty neko)
-- Pants: 5945381447 (Neko)
local function loadClothing(assetId, className)
	local ok, result = pcall(function()
		return game:GetObjects("rbxassetid://" .. tostring(assetId))
	end)
	if not ok or not result or not result[1] then
		print("[Neko] Failed to GetObjects clothing", assetId, ok)
		return false
	end
	local root = result[1]
	local obj = root
	if not root:IsA(className) then
		obj = root:FindFirstChildOfClass(className)
	end
	if not obj then
		-- sometimes nested deeper
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA(className) then
				obj = d
				break
			end
		end
	end
	if not obj then
		print("[Neko] No", className, "inside asset", assetId, "type was", root.ClassName)
		return false
	end
	pcall(function()
		local old = Character:FindFirstChildOfClass(className)
		if old then old:Destroy() end
		obj.Name = "Neko" .. className
		obj.Parent = Character
	end)
	print("[Neko]", className, "applied from", assetId)
	return true
end

local shirtOk = loadClothing(81072881842393, "Shirt")
local pantsOk = loadClothing(5945381447, "Pants")

-- Fallback: if GetObjects returned a Model with ShirtTemplate property somehow missing,
-- try applying as template id directly (works only if the id IS a template)
if not shirtOk then
	pcall(function()
		local old = Character:FindFirstChildOfClass("Shirt")
		if old then old:Destroy() end
		local s = Instance.new("Shirt")
		s.Name = "NekoShirt"
		s.ShirtTemplate = "rbxassetid://81072881842393"
		s.Parent = Character
		print("[Neko] Shirt template fallback applied")
	end)
end
if not pantsOk then
	pcall(function()
		local old = Character:FindFirstChildOfClass("Pants")
		if old then old:Destroy() end
		local p = Instance.new("Pants")
		p.Name = "NekoPants"
		p.PantsTemplate = "rbxassetid://5945381447"
		p.Parent = Character
		print("[Neko] Pants template fallback applied")
	end)
end

-- ===== Chest curve =====
-- Opaque SKIN base + cloth overlay. Cloth uses SurfaceAppearance alpha when possible
-- so transparent shirt pixels show the skin base (not black, not world).
pcall(function()
	local CHEST_MESH = "rbxassetid://7606070501"
	local BASE_CF = CFrame.new(0, 0.35, -0.5) * CFrame.Angles(0, math.rad(-90), 0)
	local CLOTH_CF = CFrame.new(0, 0.35, -0.51) * CFrame.Angles(0, math.rad(-90), 0)

	local shirt = Character:FindFirstChild("NekoShirt") or Character:FindFirstChildOfClass("Shirt")
	local shirtTex = (shirt and shirt:IsA("Shirt") and shirt.ShirtTemplate) or ""

	-- Opaque skin base
	local skin = Instance.new("Part")
	skin.Name = "NekoChestSkin"
	skin.Size = Vector3.new(1.2, 0.7, 0.6)
	skin.Color = SKIN
	skin.Material = Enum.Material.SmoothPlastic
	skin.CanCollide = false
	skin.Massless = true
	skin.Anchored = false
	skin.CastShadow = false
	skin.Parent = Character
	local skinMesh = Instance.new("SpecialMesh")
	skinMesh.MeshType = Enum.MeshType.FileMesh
	skinMesh.MeshId = CHEST_MESH
	skinMesh.Scale = Vector3.new(1, 1, 1)
	skinMesh.Parent = skin
	local sw = Instance.new("Weld")
	sw.Part0 = Torso
	sw.Part1 = skin
	sw.C0 = BASE_CF
	sw.Parent = Torso

	-- Cloth layer
	local cloth = nil
	local clothMesh = nil
	local usedSA = false

	local okMP, mp = pcall(function()
		local AssetService = game:GetService("AssetService")
		if AssetService.CreateMeshPartAsync then
			return AssetService:CreateMeshPartAsync(Content.fromUri(CHEST_MESH))
		end
		return nil
	end)

	if okMP and mp then
		cloth = mp
		cloth.Name = "NekoChest"
		cloth.Color = Color3.new(1, 1, 1)
		cloth.CanCollide = false
		cloth.Massless = true
		cloth.Anchored = false
		cloth.CastShadow = false
		cloth.Parent = Character
		if shirtTex ~= "" then
			local sa = Instance.new("SurfaceAppearance")
			sa.Name = "ChestCloth"
			sa.ColorMap = shirtTex
			pcall(function() sa.AlphaMode = Enum.AlphaMode.Transparency end)
			sa.Parent = cloth
			usedSA = true
		end
		print("[Neko] Chest cloth MeshPart+SurfaceAppearance")
	else
		cloth = Instance.new("Part")
		cloth.Name = "NekoChest"
		cloth.Size = Vector3.new(1.2, 0.7, 0.6)
		cloth.Color = Color3.new(1, 1, 1)
		cloth.Material = Enum.Material.SmoothPlastic
		cloth.CanCollide = false
		cloth.Massless = true
		cloth.Anchored = false
		cloth.CastShadow = false
		cloth.Parent = Character
		clothMesh = Instance.new("SpecialMesh")
		clothMesh.MeshType = Enum.MeshType.FileMesh
		clothMesh.MeshId = CHEST_MESH
		clothMesh.Scale = Vector3.new(1.02, 1.02, 1.02)
		if shirtTex ~= "" then
			clothMesh.TextureId = shirtTex
		end
		clothMesh.Parent = cloth
		print("[Neko] Chest cloth SpecialMesh (alpha may still blacken)")
	end

	local cw = Instance.new("Weld")
	cw.Part0 = Torso
	cw.Part1 = cloth
	cw.C0 = CLOTH_CF
	cw.Parent = Torso

	-- Black lower cover
	local cover = Instance.new("Part")
	cover.Name = "NekoChestLowerCover"
	cover.Size = Vector3.new(1.15, 0.4, 0.55)
	cover.Color = Color3.fromRGB(15, 15, 15)
	cover.Material = Enum.Material.SmoothPlastic
	cover.CanCollide = false
	cover.Massless = true
	cover.Anchored = false
	cover.CastShadow = false
	cover.Parent = Character
	local coverMesh = Instance.new("SpecialMesh")
	coverMesh.MeshType = Enum.MeshType.FileMesh
	coverMesh.MeshId = CHEST_MESH
	coverMesh.Scale = Vector3.new(0.95, 0.5, 0.85)
	coverMesh.Parent = cover
	local cvw = Instance.new("Weld")
	cvw.Part0 = Torso
	cvw.Part1 = cover
	cvw.C0 = CFrame.new(0, 0.06, -0.26) * CFrame.Angles(math.rad(-15), math.rad(-90), 0)
	cvw.Parent = Torso

	Character.ChildAdded:Connect(function(child)
		if not child:IsA("Shirt") then return end
		task.defer(function()
			local tex = child.ShirtTemplate
			if not tex or tex == "" then return end
			if usedSA and cloth then
				local sa = cloth:FindFirstChild("ChestCloth")
				if not sa then
					sa = Instance.new("SurfaceAppearance")
					sa.Name = "ChestCloth"
					pcall(function() sa.AlphaMode = Enum.AlphaMode.Transparency end)
					sa.Parent = cloth
				end
				sa.ColorMap = tex
			elseif clothMesh then
				clothMesh.TextureId = tex
				cloth.Color = Color3.new(1, 1, 1)
			end
		end)
	end)

	print("[Neko] Chest layers ready")
end)

-- ===== Black Cat Tail With White Bow + physics (only this tail) =====
-- Catalog: https://www.roblox.com/catalog/129650747864391/Black-Cat-Tail-With-White-Bow
local TAIL_ASSET_ID = 129650747864391
local tailSegments = {} -- unused; kept so older refs don't error
local tailAccessoryWeld = nil
local tailAccessoryBaseC0 = CFrame.new()
local tailHandlePart = nil
local tailAccessoryInstance = nil

local function attachTailAccessory(assetId)
	local ok, result = pcall(function()
		return game:GetObjects("rbxassetid://" .. tostring(assetId))
	end)
	if not ok or not result or not result[1] then
		return false
	end
	local acc = result[1]
	if acc:IsA("Model") and not acc:IsA("Accessory") then
		local inner = acc:FindFirstChildOfClass("Accessory") or acc:FindFirstChildOfClass("Hat")
		if inner then
			inner.Parent = Character
			acc:Destroy()
			acc = inner
		else
			acc.Parent = Character
		end
	else
		acc.Parent = Character
	end

	-- Ensure name contains "tail" for physics matcher
	pcall(function()
		acc.Name = "BlackCatTailWithWhiteBow"
	end)

	local handle = acc:FindFirstChild("Handle") or acc:FindFirstChildOfClass("BasePart")
	if not handle then return false end

	handle.CanCollide = false
	handle.Massless = true
	handle.Anchored = false
	handle.Transparency = 0
	for _, d in ipairs(handle:GetDescendants()) do
		if d:IsA("BasePart") then
			d.CanCollide = false
			d.Massless = true
		end
	end
	for _, w in ipairs(handle:GetChildren()) do
		if w:IsA("Weld") or w:IsA("WeldConstraint") or w:IsA("Motor6D") then
			w:Destroy()
		end
	end

	local weld = Instance.new("Weld")
	weld.Name = "AccessoryWeld" -- required by tail physics
	weld.Part0 = handle
	weld.Part1 = Torso

	local att = handle:FindFirstChildOfClass("Attachment")
	local bodyAtt = Torso:FindFirstChild("WaistBackAttachment")
		or Torso:FindFirstChild("BodyBackAttachment")
		or Torso:FindFirstChild("WaistCenterAttachment")
		or Torso:FindFirstChild("WaistRigAttachment")

	if att and bodyAtt then
		weld.C0 = att.CFrame
		weld.C1 = bodyAtt.CFrame
	else
		weld.C0 = CFrame.new()
		weld.C1 = CFrame.new(0, -0.85, 0.55)
	end
	weld.Parent = handle

	tailAccessoryWeld = weld
	tailAccessoryBaseC0 = weld.C0
	tailHandlePart = handle
	tailAccessoryInstance = acc
	print("[Neko] Black Cat Tail With White Bow attached:", assetId)
	return true
end

local tailOk = attachTailAccessory(TAIL_ASSET_ID)
if not tailOk then
	print("[Neko] Tail 129650747864391 blocked – no tail")
end

-- ===== Tail physics (from bakermation v4.2) – only for our attached tail =====
if tailOk and tailAccessoryWeld and tailHandlePart then
	local config = {
		stiffness = 96,
		damping = 9,
		linearamp = Vector3.new(6.4, 2.5333333, 6.4),
		angularamp = Vector3.new(0, 18, 0),
		wagenabled = true,
		wagdrop = 0.2,
		wagsway = 0.4,
		wagroll = 0.5,
		wagblendin = 0.008,
		wagblendout = 0.02,
		wagspeed = 1,
		timescale = 1,
		windenabled = false,
		gravityenabled = false,
		customwind = Vector3.zero,
		customforce = Vector3.zero,
		maxdistance = 900,
		maxtails = 5,
		movethreshold = 15,
	}

	local run = game:GetService("RunService")
	local cam = workspace.CurrentCamera
	local sin, cos, min, max = math.sin, math.cos, math.min, math.max
	local timestep, invtimestep = 1 / 120, 120
	local physicsTails = {}
	local wagtime, windtime, accum = 0, 0, 0
	local winddir, windalpha, windalpha04, windalpha006, haswind = Vector3.zero, 0, 0, 0, false
	local gravforce, linearforce, haslinear = Vector3.zero, Vector3.zero, false

	local function springcalc(pos, vel, stiff, damp)
		local accel = stiff * pos + damp * vel
		local newvel = vel - accel * timestep
		return pos + newvel * timestep, newvel
	end
	local function vectoangles(v)
		return CFrame.fromEulerAngles(v.X, v.Y, v.Z)
	end
	local function lerp(a, b, t)
		return a + (b - a) * t
	end
	local function updatewind()
		local windforce = config.windenabled and (workspace.GlobalWind + config.customwind) or config.customwind
		winddir = windforce.Magnitude > 0 and windforce.Unit or Vector3.zero
		windalpha = windforce.Magnitude * 0.5
		windalpha04 = windalpha * 0.4
		windalpha006 = windalpha * windalpha * 0.06
		haswind = windalpha > 0
	end
	local function updatelinear()
		linearforce = config.gravityenabled and (gravforce + config.customforce) or config.customforce
		haslinear = linearforce.Magnitude > 0
	end
	local function updategravity()
		gravforce = Vector3.new(0, max((196.2 - workspace.Gravity) * 0.004, -1))
		updatelinear()
	end
	updatewind()
	updategravity()
	workspace:GetPropertyChangedSignal("GlobalWind"):Connect(updatewind)
	workspace:GetPropertyChangedSignal("Gravity"):Connect(updategravity)

	local function getwagoffset(tail)
		local blend = tail.wagblend
		if tail.angvel.Magnitude > 0.3 then
			blend = blend < 0.01 and 0 or blend * (1 - config.wagblendout)
		else
			blend = blend > 0.99 and 1 or lerp(blend, 1, config.wagblendin)
		end
		tail.wagblend = blend
		if blend <= 0 then return Vector3.zero end
		local wt = wagtime + tail.seed
		local ft = wt + sin(wt) * sin(wt * 0.22727272727272727) * 0.9
		return Vector3.new(
			(sin(ft * 2) + 0.8) * config.wagdrop * blend,
			cos(ft) * config.wagsway * blend,
			sin(ft) * -config.wagroll * blend
		)
	end

	local function updateinterp(tail, alpha)
		local scale = tail.invscale * tail.char:GetScale()
		local cf = tail.prevweld:Lerp(tail.curweld, alpha)
		if config.wagenabled then
			cf = cf * (cf:ToObjectSpace(tail.pivot * vectoangles(getwagoffset(tail)) * tail.invpivot)):Inverse()
		end
		tail.weld.C0 = cf.Rotation + cf.Position * scale
	end
	local function resettail(tail)
		tail.prevroot = tail.root.CFrame
		tail.prevdelta = CFrame.identity
		tail.prevweld = tail.origcf
		tail.curweld = tail.origcf
		tail.angle = Vector3.zero
		tail.angvel = Vector3.zero
		tail.wagblend = 0
		tail.rendering = true
	end
	local function restoretail(tail)
		tail.rendering = false
		local scale = tail.invscale * tail.char:GetScale()
		tail.weld.C0 = tail.origcf.Rotation + tail.origcf.Position * scale
	end
	local function updatetail(tail, doweld, alpha)
		local rootcf = tail.root.CFrame
		local delta = tail.prevroot:ToObjectSpace(rootcf)
		if delta.Position.Magnitude > config.movethreshold then
			delta = delta.Rotation
		end
		local accel = tail.prevdelta:ToObjectSpace(delta)
		local force = accel.Position * config.linearamp
		if haswind then
			local s4 = sin(windtime * 4)
			local unstable = sin(windtime * 2 * s4) * windalpha04
			local stable = sin(windtime * 2) * s4
			local windforce = winddir * windalpha006 * (1 + (stable + unstable) * 0.4)
			force -= rootcf:VectorToObjectSpace(windforce)
		end
		if haslinear then
			force -= rootcf:VectorToObjectSpace(linearforce)
		end
		local pivot = tail.pivot
		local disp = pivot.Position - tail.prevweld.Position
		local torque = disp:Cross(force)
		local x, y, z = accel:ToEulerAnglesXYZ()
		local angaccel = Vector3.new(x, y, z) * config.angularamp
		local newangle, newangvel = springcalc(tail.angle, tail.angvel, config.stiffness, config.damping)
		tail.angle = newangle
		local scale = tail.invscale * tail.char:GetScale()
		tail.angvel = newangvel + torque / scale - angaccel
		local newcur = pivot * vectoangles(newangle) * tail.invpivot
		local newprev = tail.curweld
		if doweld then
			local cf = newprev:Lerp(newcur, alpha)
			if config.wagenabled then
				cf = cf * (cf:ToObjectSpace(pivot * vectoangles(getwagoffset(tail)) * tail.invpivot)):Inverse()
			end
			tail.weld.C0 = cf.Rotation + cf.Position * scale
		end
		tail.prevroot = rootcf
		tail.prevdelta = delta
		tail.prevweld = newprev
		tail.curweld = newcur
	end

	local function getpivot(root)
		local waistrig = root:FindFirstChild("WaistRigAttachment")
		if waistrig and waistrig:IsA("Attachment") then
			return waistrig.CFrame * CFrame.new(0, 0, root.Size.Z * 0.5)
		end
		local waistback = root:FindFirstChild("WaistBackAttachment")
		if waistback and waistback:IsA("Attachment") then
			return waistback.CFrame * CFrame.new(0, 0.3, 0)
		end
		return CFrame.new(0, -0.85, 0.55)
	end

	-- Register ONLY our black cat tail
	do
		local weld = tailAccessoryWeld
		local tailpart = tailHandlePart
		local root = weld.Part1 -- Torso
		local flipped = false
		if weld.Part0 == tailpart then
			root = weld.Part1
			flipped = true
		else
			root = weld.Part0
			-- our weld is Part0=handle, Part1=Torso → flipped style
			if root == tailpart then
				root = weld.Part1
				flipped = true
			end
		end
		-- Normalize: Part0 = root (torso), Part1 = tail handle
		if weld.Part0 == tailpart then
			local origcf = weld.C1 * weld.C0:Inverse()
			weld.Part0, weld.Part1 = root, tailpart
			weld.C0 = origcf
			weld.C1 = CFrame.identity
		else
			-- Part0 is handle, Part1 is torso
			local origcf = weld.C0 * weld.C1:Inverse()
			weld.Part0, weld.Part1 = weld.Part1, weld.Part0
			weld.C0 = origcf
			weld.C1 = CFrame.identity
		end

		local pivot = getpivot(weld.Part0)
		local origcf = weld.C0
		local localpivot = origcf:ToObjectSpace(CFrame.new(pivot.Position))
		local seed = 0
		for i = 1, #Character.Name do
			seed += string.byte(Character.Name, i) ^ 2
		end
		seed += Player.UserId

		local entry = {
			root = weld.Part0,
			prevroot = weld.Part0.CFrame,
			prevdelta = CFrame.identity,
			weld = weld,
			origcf = origcf,
			prevweld = origcf,
			curweld = origcf,
			angle = Vector3.zero,
			angvel = Vector3.zero,
			wagblend = 0,
			seed = seed,
			pivot = origcf * localpivot,
			invpivot = localpivot:Inverse(),
			char = Character,
			invscale = 1 / Character:GetScale(),
			dist = 0,
			rendering = false,
		}
		table.insert(physicsTails, entry)
		print("[Neko] Tail physics registered for Black Cat Tail With White Bow")
		weld.AncestryChanged:Connect(function()
			if not weld.Parent then
				for i, t in ipairs(physicsTails) do
					if t == entry then table.remove(physicsTails, i) break end
				end
			end
		end)
	end

	run.PreRender:Connect(function(dt)
		dt = min(dt, 0.1) * config.timescale
		wagtime += dt * config.wagspeed
		windtime += dt
		accum += dt
		local steps = 0
		while accum >= timestep do
			accum -= timestep
			steps += 1
		end
		local campos = cam.CFrame.Position
		local rendering = {}
		for _, tail in ipairs(physicsTails) do
			local dist = (tail.root.CFrame.Position - campos).Magnitude
			if dist <= config.maxdistance then
				tail.dist = dist
				table.insert(rendering, tail)
			elseif tail.rendering then
				restoretail(tail)
			end
		end
		table.sort(rendering, function(a, b) return a.dist < b.dist end)
		local interp = steps == 0
		local alpha = accum * invtimestep
		local updated = 0
		for _, tail in ipairs(rendering) do
			if updated >= config.maxtails then
				if tail.rendering then restoretail(tail) end
			else
				if interp then
					if tail.rendering then updateinterp(tail, alpha) end
				else
					if not tail.rendering then resettail(tail) end
					for i = 1, steps do
						updatetail(tail, i == steps, alpha)
					end
				end
				updated += 1
			end
		end
	end)
end

-- ===== Claws =====
local function makeClaw(arm, offsetX)
	local claw = Instance.new("Part")
	claw.Size = Vector3.new(0.12, 0.5, 0.12)
	claw.Color = CLAW_COLOR
	claw.Material = Enum.Material.Neon
	claw.CanCollide = false
	claw.Massless = true
	claw.Transparency = 1
	claw.Parent = Character
	local w = Instance.new("Weld")
	w.Part0 = arm
	w.Part1 = claw
	w.C0 = CFrame.new(offsetX, -1.15, -0.12)
	w.Parent = arm
	return claw
end
local allClaws = {
	makeClaw(RightArm, 0), makeClaw(RightArm, 0.18), makeClaw(RightArm, -0.18),
	makeClaw(LeftArm, 0), makeClaw(LeftArm, 0.18), makeClaw(LeftArm, -0.18),
}

print("[Neko] Accessories welded + clothes applied")

-- ===================== STATE =====================
local agresive = false
local attack = false
local Combo = 0
local Anim = "Idle"
local sine = 0
local change = 1
local playsong = true
local CurId = 1
local lastid = "rbxassetid://876316256"
local HoldAttack = false
local forWFB = 0
local forWRL = 0
local WalkAnimMove = 0.05
local laying = false

local s2 = Instance.new("Sound", Character)
s2.Name = "BGMusic"
s2.SoundId = lastid
s2.Volume = 1.5
s2.Looped = true
s2.EmitterSize = 30
s2:Play()
local s2c = s2:Clone()

local ArtificialHB = Instance.new("BindableEvent")
local frame = 1/30
local tf = 0
local hbcon = RunService.Heartbeat:Connect(function(s)
	tf = tf + s
	if tf >= frame then
		for i = 1, math.floor(tf / frame) do ArtificialHB:Fire() end
		tf = tf - frame * math.floor(tf / frame)
	end
end)
Humanoid.Died:Connect(function() hbcon:Disconnect() end)

function Swait(n)
	if not n or n == 0 then ArtificialHB.Event:Wait()
	else for i = 1, n do ArtificialHB.Event:Wait() end end
end

local function so(id, par, vol, pit)
	coroutine.wrap(function()
		local S = Instance.new("Sound")
		S.SoundId = "rbxassetid://" .. tostring(id)
		S.Volume = vol or 1
		S.Pitch = pit or 1
		S.Parent = par or workspace
		S:Play()
		game:GetService("Debris"):AddItem(S, 6)
	end)()
end

function SetTween(obj, props, style, dir, time)
	local info = TweenInfo.new(time or 0.1, Enum.EasingStyle[style or "Quad"], Enum.EasingDirection[dir or "Out"])
	TweenService:Create(obj, info, props):Play()
end

local RJ = RootPart:FindFirstChild("RootJoint") or RootPart:FindFirstChildOfClass("Motor6D")
local Neck = Torso:FindFirstChild("Neck")
local function getLimbJoint(torso, limb, name)
	local j = torso:FindFirstChild(name)
	if j and (j:IsA("Motor6D") or j:IsA("Weld")) then return j end
	local w = Instance.new("Weld")
	w.Name = name
	w.Part0 = torso
	w.Part1 = limb
	w.Parent = torso
	return w
end
local RJW = RJ or getLimbJoint(RootPart, Torso, "RootJoint")
local NeckW = Neck or getLimbJoint(Torso, Head, "Neck")
local RW = getLimbJoint(Torso, RightArm, "Right Shoulder")
local LW = getLimbJoint(Torso, LeftArm, "Left Shoulder")
local RH = getLimbJoint(Torso, RightLeg, "Right Hip")
local LH = getLimbJoint(Torso, LeftLeg, "Left Hip")
pcall(function()
	RW.C1 = CFrame.new(0, 0.5, 0)
	LW.C1 = CFrame.new(0, 0.5, 0)
	RH.C1 = CFrame.new(0, 1, 0)
	LH.C1 = CFrame.new(0, 1, 0)
end)

local RootCF = CFrame.fromEulerAnglesXYZ(-1.57, 0, 3.14)
local NeckCF = CFrame.new(0, 1, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0)

local function ShowDamage(Pos, Text)
	local p = Instance.new("Part")
	p.Anchored = true
	p.CanCollide = false
	p.Transparency = 1
	p.Size = Vector3.new(0.1, 0.1, 0.1)
	p.CFrame = CFrame.new(Pos)
	p.Parent = workspace
	local bg = Instance.new("BillboardGui", p)
	bg.Size = UDim2.new(2, 0, 2, 0)
	bg.Adornee = p
	local tl = Instance.new("TextLabel", bg)
	tl.Size = UDim2.new(1, 0, 1, 0)
	tl.BackgroundTransparency = 1
	tl.Text = tostring(Text)
	tl.TextColor3 = Color3.new(1, 0.3, 0.5)
	tl.TextScaled = true
	tl.Font = Enum.Font.SourceSansBold
	game:GetService("Debris"):AddItem(p, 1.5)
end

local function MagniDamage(Part, magni, mindam, maxdam)
	for _, c in pairs(workspace:GetChildren()) do
		local hum = c:FindFirstChildOfClass("Humanoid")
		local head = c:FindFirstChild("Head")
		if hum and head and c ~= Character then
			if (head.Position - Part.Position).Magnitude <= magni then
				ShowDamage(head.Position + Vector3.new(0, 2, 0), -math.random(mindam, maxdam))
			end
		end
	end
end

local function CFMagniDamage(cframe, magni, mindam, maxdam)
	local p = Instance.new("Part")
	p.Anchored = true
	p.CanCollide = false
	p.Transparency = 1
	p.Size = Vector3.new(0.1, 0.1, 0.1)
	p.CFrame = cframe
	p.Parent = Character
	MagniDamage(p, magni, mindam, maxdam)
	game:GetService("Debris"):AddItem(p, 0.05)
end

-- Attacks
function AT1()
	attack = true
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, 0, 0) * angles(math.rad(20), 0, math.rad(-40))}, "Quad", "InOut", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(40))}, "Quad", "InOut", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(math.rad(30), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(math.rad(30), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -0.6, -0.4) * angles(math.rad(-20), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(20), 0, math.rad(20))}, "Quad", "InOut", 0.2)
	wait(0.2)
	CFMagniDamage(RootPart.CFrame * CF(0, -1, -1), 7, 10, 20)
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1, 0) * angles(math.rad(-40), 0, math.rad(40))}, "Back", "Out", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(-40))}, "Back", "Out", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(math.rad(-30), 0, 0)}, "Back", "Out", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(math.rad(-30), 0, 0)}, "Back", "Out", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(120), 0, 0)}, "Back", "Out", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(-60), 0, math.rad(-20))}, "Back", "Out", 0.2)
	wait(0.2)
	attack = false
end

function AT2()
	attack = true
	SetTween(RJW, {C0 = RootCF * angles(math.rad(-20), 0, math.rad(60))}, "Quad", "InOut", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(-60))}, "Quad", "InOut", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0)}, "Quad", "InOut", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(math.rad(90), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -0.5, -0.4) * angles(math.rad(-20), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(-20), 0, 0)}, "Quad", "InOut", 0.2)
	CFMagniDamage(RootPart.CFrame * CF(0, 0, -1), 9, 10, 15)
	wait(0.2)
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1, 0) * angles(0, 0, math.rad(-70))}, "Back", "Out", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(70))}, "Back", "Out", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(0, math.rad(-20), math.rad(-90))}, "Back", "Out", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(20), 0, 0)}, "Back", "Out", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(-20), 0, 0)}, "Back", "Out", 0.2)
	wait(0.2)
	attack = false
end

function AT3()
	attack = true
	SetTween(RJW, {C0 = RootCF * angles(math.rad(-20), 0, math.rad(120))}, "Quad", "In", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(-80))}, "Quad", "InOut", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(math.rad(90), 0, math.rad(20))}, "Quad", "InOut", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(math.rad(20), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(-20), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -0.8, 0) * angles(math.rad(20), 0, 0)}, "Quad", "InOut", 0.2)
	wait(0.2)
	CFMagniDamage(RootPart.CFrame * CF(-2, -0.25, -1), 9, 20, 30)
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1, 0) * angles(math.rad(20), 0, 0)}, "Back", "Out", 0.2)
	SetTween(NeckW, {C0 = NeckCF}, "Back", "Out", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(0, 0, math.rad(90))}, "Back", "Out", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(-40), 0, 0)}, "Back", "Out", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0)}, "Back", "Out", 0.2)
	wait(0.2)
	attack = false
end

function AT4()
	attack = true
	SetTween(RJW, {C0 = RootCF * angles(math.rad(-20), 0, math.rad(-80))}, "Quad", "InOut", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(math.rad(20), 0, math.rad(80))}, "Quad", "InOut", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0)}, "Quad", "InOut", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(math.rad(-20), math.rad(-70), math.rad(-90))}, "Quad", "InOut", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(20), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -0.5, -0.4) * angles(math.rad(20), 0, 0)}, "Quad", "InOut", 0.2)
	CFMagniDamage(RootPart.CFrame * CF(0, 0, -1), 9, 30, 45)
	so(3051417237, LeftArm, 3, math.random(100, 155) / 100)
	wait(0.2)
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1, 0) * angles(math.rad(20), 0, math.rad(45))}, "Back", "Out", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(math.rad(-20), 0, math.rad(-45))}, "Back", "Out", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(0, 0, math.rad(-90))}, "Back", "Out", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(20), 0, 0)}, "Back", "Out", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(-10), 0, 0)}, "Back", "Out", 0.2)
	wait(0.2)
	attack = false
end

function AT5()
	attack = true
	SetTween(RJW, {C0 = RootCF * angles(math.rad(-20), 0, math.rad(80))}, "Quad", "InOut", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(math.rad(20), 0, math.rad(-80))}, "Quad", "InOut", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(math.rad(-20), math.rad(70), math.rad(90))}, "Quad", "InOut", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(0, 0, math.rad(-90))}, "Quad", "InOut", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -0.5, -0.4) * angles(math.rad(20), 0, 0)}, "Quad", "InOut", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(20), 0, 0)}, "Quad", "InOut", 0.2)
	CFMagniDamage(RootPart.CFrame * CF(0, 0, -1), 9, 30, 45)
	so(3051417237, RightArm, 3, math.random(100, 155) / 80)
	wait(0.2)
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1, 0) * angles(math.rad(20), 0, math.rad(-45))}, "Back", "Out", 0.2)
	SetTween(NeckW, {C0 = NeckCF * angles(math.rad(-20), 0, math.rad(45))}, "Back", "Out", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(0, 0, math.rad(90))}, "Back", "Out", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Back", "Out", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(-10), 0, 0)}, "Back", "Out", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(20), 0, 0)}, "Back", "Out", 0.2)
	wait(0.2)
	attack = false
end

function AT6()
	attack = true
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1, -0.3) * angles(math.rad(45), 0, 0)}, "Quad", "Out", 0.3)
	SetTween(NeckW, {C0 = NeckCF * angles(math.rad(-20), 0, 0)}, "Quad", "Out", 0.3)
	SetTween(RW, {C0 = CFrame.new(1.1, 0.5, -0.3) * angles(math.rad(20), math.rad(115), math.rad(90))}, "Quad", "In", 0.15)
	SetTween(LW, {C0 = CFrame.new(-1.1, 0.5, -0.3) * angles(math.rad(20), math.rad(-115), math.rad(-90))}, "Quad", "In", 0.15)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(-60), 0, 0)}, "Quad", "Out", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(60), 0, 0)}, "Quad", "Out", 0.3)
	so(3051417237, Torso, 3, math.random(140, 185) / 80)
	CFMagniDamage(RootPart.CFrame * CF(-1.4, 0, -1), 9, 40, 55)
	CFMagniDamage(RootPart.CFrame * CF(1.4, 0, -1), 9, 40, 55)
	wait(0.18)
	SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1.7, -0.4) * angles(math.rad(45), 0, 0)}, "Back", "Out", 0.2)
	SetTween(NeckW, {C0 = NeckCF}, "Back", "Out", 0.2)
	SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(0, 0, math.rad(90))}, "Back", "Out", 0.2)
	SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(0, 0, math.rad(-90))}, "Back", "Out", 0.2)
	SetTween(RH, {C0 = CFrame.new(0.5, -1, 0)}, "Back", "Out", 0.2)
	SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(65), 0, 0)}, "Back", "Out", 0.2)
	wait(0.2)
	attack = false
end

function AT7()
	attack = true
	so(3051417237, Torso, 3, 0.8)
	for i = 1, 10 do
		SetTween(RJW, {C0 = RootCF * CFrame.new(0, -1.7 + 0.17 * i, -0.4) * angles(math.rad(25 - 5 * i), 0, math.rad(36 * i))}, "Quad", "Out", 0.1)
		SetTween(NeckW, {C0 = NeckCF}, "Quad", "Out", 0.2)
		SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0) * angles(math.rad(180), 0, math.rad(90))}, "Quad", "Out", 0.2)
		SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0) * angles(0, 0, math.rad(-90))}, "Quad", "Out", 0.2)
		SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(-25), 0, 0)}, "Quad", "Out", 0.2)
		SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(25), 0, 0)}, "Quad", "Out", 0.2)
		CFMagniDamage(RootPart.CFrame * CF(1.4, 0, -1 + 0.17 * i), 9, 10, 15)
		Swait()
	end
	attack = false
end

function ClickCombo()
	if Anim == "Fall" or Anim == "Jump" or laying then return end
	if not agresive then
		if Combo == 0 then AT1() Combo = 1
		elseif Combo == 1 then AT2() Combo = 2
		elseif Combo == 2 then AT3() Combo = 0 end
	else
		if Combo == 0 then AT4() Combo = 1
		elseif Combo == 1 then AT5() Combo = 2
		elseif Combo == 2 then AT6() Combo = 3
		elseif Combo == 3 then AT7() Combo = 0 end
	end
end

local function chatfunc(text)
	coroutine.wrap(function()
		if Character:FindFirstChild("ChatGUI") then Character.ChatGUI:Destroy() end
		local bg = Instance.new("BillboardGui", Character)
		bg.Name = "ChatGUI"
		bg.Size = UDim2.new(0, 140, 0, 40)
		bg.StudsOffset = Vector3.new(0, 3, 0)
		bg.Adornee = Head
		local tl = Instance.new("TextLabel", bg)
		tl.Size = UDim2.new(1, 0, 1, 0)
		tl.BackgroundTransparency = 1
		tl.TextColor3 = Color3.fromRGB(255, 150, 200)
		tl.TextStrokeTransparency = 0
		tl.Font = Enum.Font.GothamBold
		tl.TextScaled = true
		tl.Text = ""
		for i = 1, #text do
			delay(i / 25, function()
				tl.Text = text:sub(1, i)
				so(131238032, Head, 3, math.random(20, 32) / 35)
			end)
		end
		delay((#text / 25) + 2.5, function()
			for i = 1, 15 do
				Swait()
				tl.TextTransparency = i / 15
				tl.TextStrokeTransparency = i / 15
			end
			bg:Destroy()
		end)
	end)()
end

-- ===================== MOBILE UI =====================
local function createUI()
	-- Remove old UI if any
	local old = PlayerGui:FindFirstChild("NekoMobileUI")
	if old then old:Destroy() end

	local screen = Instance.new("ScreenGui")
	screen.Name = "NekoMobileUI"
	screen.ResetOnSpawn = false
	screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screen.Parent = PlayerGui

	-- Main panel (bottom, semi-transparent)
	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.new(0.95, 0, 0, 175)
	panel.Position = UDim2.new(0.025, 0, 1, -190)
	panel.BackgroundColor3 = Color3.fromRGB(30, 20, 30)
	panel.BackgroundTransparency = 0.25
	panel.BorderSizePixel = 0
	panel.Parent = screen

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 16)
	corner.Parent = panel

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(255, 150, 200)
	stroke.Thickness = 2
	stroke.Transparency = 0.4
	stroke.Parent = panel

	local TweenService = game:GetService("TweenService")
	local panelShown = true
	local shownPos = UDim2.new(0.025, 0, 1, -190)
	local hiddenPos = UDim2.new(0.025, 0, 1, 20) -- fully below screen

	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 22)
	title.Position = UDim2.new(0, 0, 0, 4)
	title.BackgroundTransparency = 1
	title.Text = "NEKO  ^v^"
	title.TextColor3 = Color3.fromRGB(255, 170, 200)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 16
	title.Parent = panel

	-- Down arrow: sits on TOP of panel, poking out above it (centered)
	local hideBtn = Instance.new("TextButton")
	hideBtn.Name = "HideUI"
	hideBtn.Size = UDim2.new(0, 44, 0, 22)
	hideBtn.Position = UDim2.new(1, -52, 0, -18) -- top-right of panel, near jump
	hideBtn.BackgroundColor3 = Color3.fromRGB(50, 35, 50)
	hideBtn.BackgroundTransparency = 0.15
	hideBtn.Text = "▼"
	hideBtn.TextColor3 = Color3.fromRGB(255, 180, 210)
	hideBtn.Font = Enum.Font.GothamBold
	hideBtn.TextSize = 14
	hideBtn.ZIndex = 5
	hideBtn.Parent = panel
	local hideCorner = Instance.new("UICorner")
	hideCorner.CornerRadius = UDim.new(0, 8)
	hideCorner.Parent = hideBtn
	local hideStroke = Instance.new("UIStroke")
	hideStroke.Color = Color3.fromRGB(255, 150, 200)
	hideStroke.Thickness = 1.5
	hideStroke.Transparency = 0.4
	hideStroke.Parent = hideBtn

	-- Up arrow: same X as down arrow, against bottom of screen when panel hidden
	local showBtn = Instance.new("TextButton")
	showBtn.Name = "ShowUI"
	showBtn.Size = UDim2.new(0, 44, 0, 22)
	-- bottom-right, near jump button so tools don't cover it
	showBtn.Position = UDim2.new(1, -72, 1, -24)
	showBtn.BackgroundColor3 = Color3.fromRGB(50, 35, 50)
	showBtn.BackgroundTransparency = 0.15
	showBtn.Text = "▲"
	showBtn.TextColor3 = Color3.fromRGB(255, 180, 210)
	showBtn.Font = Enum.Font.GothamBold
	showBtn.TextSize = 14
	showBtn.Visible = false
	showBtn.ZIndex = 5
	showBtn.Parent = screen
	local showCorner = Instance.new("UICorner")
	showCorner.CornerRadius = UDim.new(0, 8)
	showCorner.Parent = showBtn
	local showStroke = Instance.new("UIStroke")
	showStroke.Color = Color3.fromRGB(255, 150, 200)
	showStroke.Thickness = 1.5
	showStroke.Transparency = 0.4
	showStroke.Parent = showBtn

	local function slidePanel(show)
		panelShown = show
		local goal = show and shownPos or hiddenPos
		local tw = TweenService:Create(panel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Position = goal
		})
		tw:Play()
		if show then
			showBtn.Visible = false
			hideBtn.Visible = true
		else
			hideBtn.Visible = false
			task.delay(0.35, function()
				if not panelShown then
					showBtn.Visible = true
				end
			end)
		end
	end

	hideBtn.MouseButton1Click:Connect(function()
		slidePanel(false)
	end)
	showBtn.MouseButton1Click:Connect(function()
		slidePanel(true)
	end)

	-- Button grid
	local grid = Instance.new("Frame")
	grid.Size = UDim2.new(1, -16, 0, 135)
	grid.Position = UDim2.new(0, 8, 0, 28)
	grid.BackgroundTransparency = 1
	grid.Parent = panel

	local layout = Instance.new("UIGridLayout")
	layout.CellSize = UDim2.new(0.32, -4, 0, 40)
	layout.CellPadding = UDim2.new(0.02, 0, 0, 6)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = grid

	local function makeBtn(text, order, color, callback)
		local btn = Instance.new("TextButton")
		btn.Name = text
		btn.LayoutOrder = order
		btn.BackgroundColor3 = color or Color3.fromRGB(255, 120, 170)
		btn.Text = text
		btn.TextColor3 = Color3.new(1, 1, 1)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 14
		btn.TextScaled = true
		btn.AutoButtonColor = true
		btn.Parent = grid

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 10)
		c.Parent = btn

		local s = Instance.new("UIStroke")
		s.Color = Color3.fromRGB(255, 255, 255)
		s.Thickness = 1
		s.Transparency = 0.6
		s.Parent = btn

		-- Bigger touch feedback
		btn.MouseButton1Down:Connect(function()
			btn.BackgroundTransparency = 0.3
		end)
		btn.MouseButton1Up:Connect(function()
			btn.BackgroundTransparency = 0
		end)
		btn.MouseButton1Click:Connect(function()
			if callback then callback() end
		end)

		return btn
	end

	-- ATTACK (hold to repeat combo)
	local attackBtn = makeBtn("ATTACK", 1, Color3.fromRGB(220, 60, 100), nil)
	attackBtn.MouseButton1Down:Connect(function()
		HoldAttack = true
		coroutine.wrap(function()
			while HoldAttack do
				if not attack and not laying then
					ClickCombo()
				end
				Swait(3)
			end
		end)()
	end)
	attackBtn.MouseButton1Up:Connect(function()
		HoldAttack = false
	end)
	-- Also support TouchEnded for mobile
	attackBtn.TouchLongPress:Connect(function() end) -- prevent default
	attackBtn.InputEnded:Connect(function()
		HoldAttack = false
	end)

	-- CLAWS
	local clawsBtn = makeBtn("CLAWS", 2, Color3.fromRGB(180, 80, 200), function()
		if attack or laying then return end
		if not agresive then
			agresive = true
			for _, c in ipairs(allClaws) do c.Transparency = 0 end
			so(3051417649, RightArm, 1.5, 0.8)
			so(3051417649, LeftArm, 1.5, 0.8)
			chatfunc("im feeling mean~")
			clawsBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 150)
			clawsBtn.Text = "CLAWS ON"
		else
			agresive = false
			for _, c in ipairs(allClaws) do c.Transparency = 1 end
			so(3051417791, RightArm, 1.5, 0.8)
			so(3051417791, LeftArm, 1.5, 0.8)
			chatfunc("i should calm down...")
			clawsBtn.BackgroundColor3 = Color3.fromRGB(180, 80, 200)
			clawsBtn.Text = "CLAWS"
		end
	end)

	-- LAY – only toggles flag; pose is handled in the main animation loop
	local layBtn = makeBtn("LAY", 3, Color3.fromRGB(100, 140, 220), function()
		if attack and not laying then return end

		if laying then
			laying = false
			layBtn.Text = "LAY"
			layBtn.BackgroundColor3 = Color3.fromRGB(100, 140, 220)
			return
		end

		laying = true
		layBtn.Text = "GET UP"
		layBtn.BackgroundColor3 = Color3.fromRGB(80, 180, 120)
	end)

	-- NAKED – runs / stops RoClothes
	local isNaked = false
	local SHIRT_ID = 81072881842393
	local PANTS_ID = 5945381447
	local ROC_URL = "https://gist.githubusercontent.com/bakeman333/bbd47d17d375471e55968c278725eabd/raw/3c97ab7a926405a18c4a00beef3b562a670680ce/gistfile1.txt"
	local LIMB_NAMES = {"Torso", "Head", "Right Arm", "Right Leg", "Left Arm", "Left Leg", "HumanoidRootPart"}

	local function isKeepPart(obj)
		if not obj:IsA("BasePart") then return true end
		local n = obj.Name
		if table.find(LIMB_NAMES, n) then return true end
		if n:find("Neko") or n:find("Claw") or n:find("Tail") or n:find("tail") then return true end
		if obj.Parent and obj.Parent:IsA("Accessory") then return true end
		if obj.Parent and obj.Parent.Name:find("Neko") then return true end
		return false
	end

	local function nukeMorphDebris()
		-- Destroy Morph model
		for _, obj in ipairs(Character:GetChildren()) do
			if obj.Name == "Morph" or obj.Name:find("RoClothes") then
				for _, d in ipairs(obj:GetDescendants()) do
					if d:IsA("BasePart") then
						d.Transparency = 1
						d.LocalTransparencyModifier = 1
						d.CanCollide = false
						d.Size = Vector3.new(0.05, 0.05, 0.05)
					end
				end
				obj:Destroy()
			end
		end
		-- Any leftover non-limb debris on character
		for _, obj in ipairs(Character:GetDescendants()) do
			if obj:IsA("BasePart") and not isKeepPart(obj) then
				local n = obj.Name
				if n:find("Breast") or n:find("Butt") or n:find("Nipple") or n:find("Vagina")
					or n:find("Vulva") or n:find("Clitor") or n:find("Majora") or n:find("Areola")
					or n == "Closed" or n == "BreastsRoot" or n == "BreastTexture"
					or n:find("UV") or n:find("Skin") or n == "Torso" and obj.Parent ~= Character then
					obj.Transparency = 1
					obj.LocalTransparencyModifier = 1
					obj.CanCollide = false
					pcall(function() obj:Destroy() end)
				end
			end
		end
		-- Force-hide any Part named Torso that is NOT the real character Torso
		for _, obj in ipairs(Character:GetDescendants()) do
			if obj:IsA("BasePart") and obj.Name == "Torso" and obj ~= Torso then
				obj.Transparency = 1
				obj.LocalTransparencyModifier = 1
				obj.CanCollide = false
				obj.Size = Vector3.new(0.05, 0.05, 0.05)
				pcall(function() obj:Destroy() end)
			end
		end
	end

	local function restoreLimbVisuals()
		for _, name in ipairs(LIMB_NAMES) do
			local part = Character:FindFirstChild(name)
			if part and part:IsA("BasePart") then
				part.Transparency = (name == "HumanoidRootPart") and 1 or 0
				part.LocalTransparencyModifier = 0
				if name ~= "HumanoidRootPart" then
					part.Color = SKIN
				end
			end
		end
		-- Pull clothing off HRP if RoClothes parked it there
		local hrp = Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart
		if hrp then
			for _, c in ipairs(hrp:GetChildren()) do
				if c:IsA("Clothing") or c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") then
					c:Destroy() -- we'll recreate fresh below
				end
			end
		end
		nukeMorphDebris()
		-- Head mesh
		pcall(function()
			local head = Character:FindFirstChild("Head")
			if head and not head:FindFirstChildOfClass("SpecialMesh") then
				local sm = Instance.new("SpecialMesh")
				sm.MeshType = Enum.MeshType.Head
				sm.Scale = Vector3.new(1.25, 1.25, 1.25)
				sm.Parent = head
			end
		end)
		-- Girl torso mesh
		pcall(function()
			local hasTorsoMesh = false
			for _, cm in ipairs(Character:GetChildren()) do
				if cm:IsA("CharacterMesh") and cm.BodyPart == Enum.BodyPart.Torso then
					hasTorsoMesh = true
					break
				end
			end
			if not hasTorsoMesh then
				local cm = Instance.new("CharacterMesh")
				cm.BodyPart = Enum.BodyPart.Torso
				cm.MeshId = 48112070
				cm.Parent = Character
			end
		end)
	end

	local function removeOurChestOnly()
		for _, name in ipairs({"NekoChest", "NekoChestSkin", "NekoChestCloth", "NekoChestLowerCover", "NekoChestFill"}) do
			local p = Character:FindFirstChild(name)
			if p then p:Destroy() end
		end
	end

	local function restoreOurClothes()
		restoreLimbVisuals()
		removeOurChestOnly()
		task.wait()
		nukeMorphDebris() -- second pass after a frame

		-- Destroy ALL existing clothing then recreate via GetObjects (same as initial load)
		for _, obj in ipairs(Character:GetChildren()) do
			if obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("Clothing") then
				obj:Destroy()
			end
		end
		local hrp = Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			for _, obj in ipairs(hrp:GetChildren()) do
				if obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("Clothing") then
					obj:Destroy()
				end
			end
		end

		local function reloadClothing(assetId, className)
			local ok, result = pcall(function()
				return game:GetObjects("rbxassetid://" .. tostring(assetId))
			end)
			if ok and result and result[1] then
				local root = result[1]
				local obj = root:IsA(className) and root or root:FindFirstChildOfClass(className)
				if not obj then
					for _, d in ipairs(root:GetDescendants()) do
						if d:IsA(className) then obj = d break end
					end
				end
				if obj then
					obj.Name = "Neko" .. className
					obj.Parent = Character
					print("[Neko] Restored", className, "via GetObjects")
					return true
				end
			end
			-- fallback template
			local inst = Instance.new(className)
			inst.Name = "Neko" .. className
			if className == "Shirt" then
				inst.ShirtTemplate = "rbxassetid://" .. tostring(assetId)
			else
				inst.PantsTemplate = "rbxassetid://" .. tostring(assetId)
			end
			inst.Parent = Character
			print("[Neko] Restored", className, "via template fallback")
			return false
		end
		reloadClothing(SHIRT_ID, "Shirt")
		reloadClothing(PANTS_ID, "Pants")

		-- Clothed chest: skin base + shirt cloth (MeshPart alpha when possible)
		local CHEST_MESH_ID = "rbxassetid://7606070501"
		local BASE_CF = CFrame.new(0, 0.35, -0.5) * CFrame.Angles(0, math.rad(-90), 0)
		local shirtObj = Character:FindFirstChild("NekoShirt") or Character:FindFirstChildOfClass("Shirt")
		local tex = (shirtObj and shirtObj:IsA("Shirt") and shirtObj.ShirtTemplate ~= "" and shirtObj.ShirtTemplate)
			or ("rbxassetid://" .. tostring(SHIRT_ID))

		-- Skin base (exact same pose, no texture)
		local skin = Instance.new("Part")
		skin.Name = "NekoChestSkin"
		skin.Size = Vector3.new(1.2, 0.7, 0.6)
		skin.Color = SKIN
		skin.Material = Enum.Material.SmoothPlastic
		skin.CanCollide = false
		skin.Massless = true
		skin.CastShadow = false
		skin.Parent = Character
		local skinMesh = Instance.new("SpecialMesh")
		skinMesh.MeshType = Enum.MeshType.FileMesh
		skinMesh.MeshId = CHEST_MESH_ID
		skinMesh.Scale = Vector3.new(1, 1, 1)
		skinMesh.Parent = skin
		local sw = Instance.new("Weld")
		sw.Part0 = Torso
		sw.Part1 = skin
		sw.C0 = BASE_CF
		sw.Parent = Torso

		-- Cloth layer: try MeshPart+SurfaceAppearance for real alpha
		local cloth = nil
		local usedSA = false
		local okMP, mp = pcall(function()
			local AssetService = game:GetService("AssetService")
			if AssetService.CreateMeshPartAsync then
				return AssetService:CreateMeshPartAsync(Content.fromUri(CHEST_MESH_ID))
			end
			return nil
		end)
		if okMP and mp then
			cloth = mp
			cloth.Name = "NekoChest"
			cloth.Color = Color3.new(1, 1, 1)
			cloth.CanCollide = false
			cloth.Massless = true
			cloth.Anchored = false
			cloth.CastShadow = false
			cloth.Parent = Character
			local sa = Instance.new("SurfaceAppearance")
			sa.ColorMap = tex
			pcall(function() sa.AlphaMode = Enum.AlphaMode.Transparency end)
			sa.Parent = cloth
			usedSA = true
			print("[Neko] Chest cloth MeshPart+SurfaceAppearance")
		else
			cloth = Instance.new("Part")
			cloth.Name = "NekoChest"
			cloth.Size = Vector3.new(1.2, 0.7, 0.6)
			-- Tint part with skin so black transparent texels multiply toward skin-ish
			cloth.Color = SKIN
			cloth.Material = Enum.Material.SmoothPlastic
			cloth.CanCollide = false
			cloth.Massless = true
			cloth.CastShadow = false
			cloth.Parent = Character
			local clothMesh = Instance.new("SpecialMesh")
			clothMesh.MeshType = Enum.MeshType.FileMesh
			clothMesh.MeshId = CHEST_MESH_ID
			clothMesh.Scale = Vector3.new(1.01, 1.01, 1.01)
			clothMesh.TextureId = tex
			clothMesh.Parent = cloth
			print("[Neko] Chest cloth SpecialMesh with SKIN tint (alpha fallback)")
		end
		local cw = Instance.new("Weld")
		cw.Part0 = Torso
		cw.Part1 = cloth
		cw.C0 = CFrame.new(0, 0.35, -0.51) * CFrame.Angles(0, math.rad(-90), 0)
		cw.Parent = Torso

		local cover = Instance.new("Part")
		cover.Name = "NekoChestLowerCover"
		cover.Size = Vector3.new(1.15, 0.4, 0.55)
		cover.Color = Color3.fromRGB(15, 15, 15)
		cover.Material = Enum.Material.SmoothPlastic
		cover.CanCollide = false
		cover.Massless = true
		cover.CastShadow = false
		cover.Parent = Character
		local coverMesh = Instance.new("SpecialMesh")
		coverMesh.MeshType = Enum.MeshType.FileMesh
		coverMesh.MeshId = CHEST_MESH_ID
		coverMesh.Scale = Vector3.new(0.95, 0.5, 0.85)
		coverMesh.Parent = cover
		local cvw = Instance.new("Weld")
		cvw.Part0 = Torso
		cvw.Part1 = cover
		cvw.C0 = CFrame.new(0, 0.06, -0.26) * CFrame.Angles(math.rad(-15), math.rad(-90), 0)
		cvw.Parent = Torso

		print("[Neko] Clothes + chest restored")
	end

	local function stopRoClothes()
		pcall(function()
			local pg = Player:FindFirstChild("PlayerGui")
			if pg then
				local gui = pg:FindFirstChild("RoClothesGui")
				if gui then gui:Destroy() end
			end
		end)
		-- Remove nude-morph face accessory
		for _, a in ipairs(Character:GetChildren()) do
			if a:IsA("Accessory") then
				local n = a.Name:lower()
				if a.Name == "NekoFaceAccessory" or n:find("flustered") or n:find("heart") then
					a:Destroy()
				end
			end
		end
		local faceAcc = Character:FindFirstChild("NekoFaceAccessory")
		if faceAcc then faceAcc:Destroy() end
		-- Also clear any face mesh parts left on head from the accessory
		local head = Character:FindFirstChild("Head")
		if head then
			for _, d in ipairs(head:GetChildren()) do
				if d:IsA("Decal") and (d.Name == "face" or d.Name == "Face" or d.Face == Enum.NormalId.Front) then
					d:Destroy()
				end
			end
			-- Restore original neko face texture
			local tex = _G.NekoSavedFaceTexture
			if tex and tex ~= "" then
				local face = Instance.new("Decal")
				face.Name = "face"
				face.Face = Enum.NormalId.Front
				face.Texture = tex
				face.Parent = head
				print("[Neko] Restored original face texture")
			else
				-- re-fetch from cat head asset
				pcall(function()
					local ok, result = pcall(function()
						return game:GetObjects("rbxassetid://121466347769140")
					end)
					if ok and result and result[1] then
						local texId = nil
						local function grab(obj)
							if obj:IsA("Decal") and obj.Texture ~= "" then texId = obj.Texture
							elseif obj:IsA("MeshPart") and obj.TextureID ~= "" then texId = obj.TextureID
							elseif (obj:IsA("SpecialMesh") or obj:IsA("FileMesh")) and obj.TextureId ~= "" then texId = obj.TextureId
							end
						end
						grab(result[1])
						for _, d in ipairs(result[1]:GetDescendants()) do
							if texId then break end
							grab(d)
						end
						if texId then
							_G.NekoSavedFaceTexture = texId
							local face = Instance.new("Decal")
							face.Name = "face"
							face.Face = Enum.NormalId.Front
							face.Texture = texId
							face.Parent = head
							print("[Neko] Re-applied face from cat head asset")
						end
					end
				end)
			end
		end
		nukeMorphDebris()
		restoreLimbVisuals()
		task.wait(0.1)
		nukeMorphDebris()
	end

	local function startRoClothes()
		removeOurChestOnly()
		-- Keep / ensure clothes for RoClothes UV sampling
		if not Character:FindFirstChildOfClass("Shirt") then
			local s = Instance.new("Shirt")
			s.Name = "NekoShirt"
			s.ShirtTemplate = "http://www.roblox.com/asset/?id=" .. tostring(SHIRT_ID)
			s.Parent = Character
		end
		if not Character:FindFirstChildOfClass("Pants") then
			local p = Instance.new("Pants")
			p.Name = "NekoPants"
			p.PantsTemplate = "http://www.roblox.com/asset/?id=" .. tostring(PANTS_ID)
			p.Parent = Character
		end
		nukeMorphDebris()
		local ok, err = pcall(function()
			loadstring(game:HttpGet(ROC_URL))()
		end)
		if not ok then
			warn("[Neko] RoClothes failed:", err)
			chatfunc("RoClothes failed – check console")
			restoreOurClothes()
			isNaked = false
		else
			chatfunc("i feel so exposed!~")
		end
	end

	local nakedBtn = makeBtn("NAKED", 4, Color3.fromRGB(255, 100, 140), function()
		if isNaked then
			stopRoClothes()
			restoreOurClothes()
			isNaked = false
			nakedBtn.Text = "NAKED"
			nakedBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 140)
			chatfunc("Clothes on")
		else
			startRoClothes()
			isNaked = true
			nakedBtn.Text = "CLOTHED"
			nakedBtn.BackgroundColor3 = Color3.fromRGB(100, 200, 140)
		end
	end)

	-- TAUNT
	makeBtn("TAUNT", 5, Color3.fromRGB(255, 160, 80), function()
		if attack or laying then return end
		attack = true
		SetTween(RJW, {C0 = RootCF * angles(0, 0, math.rad(30))}, "Back", "Out", 0.3)
		SetTween(NeckW, {C0 = NeckCF * angles(0, 0, math.rad(-30))}, "Back", "Out", 0.3)
		SetTween(RW, {C0 = CFrame.new(1.3, 0.5, 0) * angles(math.rad(120), 0, math.rad(-40))}, "Back", "Out", 0.3)
		SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Back", "Out", 0.3)
		SetTween(RH, {C0 = CFrame.new(0.5, -1, 0)}, "Back", "Out", 0.3)
		SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0)}, "Back", "Out", 0.3)
		Swait(9)
		chatfunc("hehe!~ ^w^")
		so(3051419970, Character, 4, 0.9)
		wait(1.2)
		attack = false
	end)

	-- MUSIC
	local musicBtn = makeBtn("MUSIC", 6, Color3.fromRGB(80, 180, 160), function()
		playsong = not playsong
		if playsong then
			s2:Play()
			musicBtn.Text = "MUSIC ON"
			musicBtn.BackgroundColor3 = Color3.fromRGB(60, 200, 140)
		else
			s2:Stop()
			musicBtn.Text = "MUSIC OFF"
			musicBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 120)
		end
	end)
	musicBtn.Text = "MUSIC ON"

	-- NEXT SONG
	makeBtn("NEXT SONG", 7, Color3.fromRGB(140, 100, 220), function()
		CurId = CurId % 5 + 1
		chatfunc("Song " .. CurId)
		local songs = {
			"rbxassetid://876316256",
			"rbxassetid://148453883",
			"rbxassetid://2899621215",
			"rbxassetid://256006025",
			"rbxassetid://396979089"
		}
		lastid = songs[CurId]
		s2.SoundId = lastid
		s2.TimePosition = 0
		if playsong then s2:Play() end
	end)

	-- Small tip label
	local tip = Instance.new("TextLabel")
	tip.Size = UDim2.new(1, 0, 0, 16)
	tip.Position = UDim2.new(0, 0, 1, -18)
	tip.BackgroundTransparency = 1
	tip.Text = "by Bakermation •  Buttons only"
	tip.TextColor3 = Color3.fromRGB(200, 180, 200)
	tip.Font = Enum.Font.Gotham
	tip.TextSize = 11
	tip.Parent = panel

	return screen
end

createUI()
chatfunc("nya! Im here!~")

-- ===================== ANIMATION LOOP =====================
local function rayCast(pos, dir, max, ignore)
	return workspace:FindPartOnRay(Ray.new(pos, dir.Unit * (max or 4)), ignore)
end

coroutine.wrap(function()
	while Character and Character.Parent and Humanoid.Health > 0 do
		sine = sine + change
		local hitfloor = rayCast(RootPart.Position, Vector3.new(0, -1, 0), 4, Character)
		local torvel = (Humanoid.MoveDirection * Vector3.new(1, 0, 1)).Magnitude

		if RootPart.Velocity.Y > 1 and not hitfloor then Anim = "Jump"
		elseif RootPart.Velocity.Y < -1 and not hitfloor then Anim = "Fall"
		elseif Humanoid.Sit then Anim = "Sit"
		elseif torvel < 0.5 and hitfloor then Anim = "Idle"
		elseif torvel >= 0.5 and hitfloor then Anim = "Walk"
		else Anim = "Idle" end

		local Ccf = RootPart.CFrame
		forWFB = (Humanoid.MoveDirection * Ccf.LookVector).X + (Humanoid.MoveDirection * Ccf.LookVector).Z
		forWRL = (Humanoid.MoveDirection * Ccf.RightVector).X + (Humanoid.MoveDirection * Ccf.RightVector).Z

		if not s2.Parent then
			s2 = s2c:Clone()
			s2.Parent = Torso
			s2.SoundId = lastid
			if playsong then s2:Play() end
		end



		if laying and not attack then
			-- Lay pose – legs spread with soft independent sway
			change = 1
			Humanoid.WalkSpeed = 0
			SetTween(RJW, {C0 = RootCF * CFrame.new(0, 0, -2.0) * angles(math.rad(75), math.rad(4 * math.cos(sine / 10)), math.rad(4 * math.sin(sine / 12)))}, "Quad", "InOut", 0.15)
			SetTween(NeckW, {C0 = NeckCF * angles(math.rad(-50), math.rad(10 * math.sin(sine / 10)), 0)}, "Quad", "InOut", 0.15)
			SetTween(RW, {C0 = CFrame.new(1.15, 1.0, -0.65) * angles(math.rad(210 + 6 * math.sin(sine / 9)), 0, math.rad(-22))}, "Quad", "Out", 0.15)
			SetTween(LW, {C0 = CFrame.new(-1.15, 1.0, -0.65) * angles(math.rad(210 + 6 * math.cos(sine / 9)), 0, math.rad(22))}, "Quad", "Out", 0.15)
			-- Legs apart + opposite-phase bend so they don't stick together
			SetTween(RH, {C0 = CFrame.new(0.75, -0.85, -0.2) * angles(math.rad(-30 + 10 * math.sin(sine / 11)), math.rad(14), math.rad(22))}, "Quad", "InOut", 0.15)
			SetTween(LH, {C0 = CFrame.new(-0.75, -0.85, -0.2) * angles(math.rad(-30 + 10 * math.cos(sine / 11)), math.rad(-14), math.rad(-22))}, "Quad", "InOut", 0.15)
		elseif not attack then
			if Anim == "Idle" then
				change = 1.05
				Humanoid.WalkSpeed = 16
				Humanoid.JumpPower = 50
				if not agresive then
					SetTween(RJW, {C0 = RootCF * cn(0, 0, -0.1 + 0.04 * math.cos(sine / 8)) * angles(math.rad(1.5 - math.cos(sine / 8)), 0, math.rad(-20))}, "Quad", "InOut", 0.1)
					SetTween(NeckW, {C0 = NeckCF * angles(math.rad(6 - 3 * math.sin(sine / 8)), math.rad(2 - 5 * math.cos(sine / 16)), math.rad(20))}, "Quad", "InOut", 0.1)
					SetTween(RW, {C0 = cf(1, 0.5 + 0.05 * math.cos(sine / 8), 0.5) * angles(math.rad(3 * math.sin(sine / 8)), math.rad(-5), math.rad(-15 + 4 * math.cos(sine / 8)))}, "Quad", "Out", 0.2)
					SetTween(LW, {C0 = cf(-1, 0.5 + 0.05 * math.cos(sine / 8), 0.5) * angles(math.rad(3 * math.sin(sine / 8)), math.rad(5), math.rad(15 - 4 * math.cos(sine / 8)))}, "Quad", "Out", 0.2)
					SetTween(RH, {C0 = CFrame.new(0.5, -0.95 - 0.04 * math.cos(sine / 8), 0) * angles(math.rad(-math.cos(sine / 8)), 0, math.rad(-9))}, "Quad", "InOut", 0.1)
					SetTween(LH, {C0 = CFrame.new(-0.5, -0.95 - 0.04 * math.cos(sine / 8), 0) * angles(math.rad(-math.cos(sine / 8)), math.rad(20), math.rad(9))}, "Quad", "InOut", 0.1)
				else
					SetTween(RJW, {C0 = RootCF * cn(0, 0, -0.1 + 0.04 * math.cos(sine / 8)) * angles(math.rad(1.5 - math.cos(sine / 8)), 0, 0)}, "Quad", "InOut", 0.1)
					SetTween(NeckW, {C0 = NeckCF * angles(math.rad(6 - 3 * math.sin(sine / 8)), math.rad(2 - 5 * math.cos(sine / 16)), math.rad(20))}, "Quad", "InOut", 0.1)
					SetTween(RW, {C0 = cf(1.45, 0.5 + 0.05 * math.cos(sine / 8), 0) * angles(math.rad(3 * math.sin(sine / 8)), math.rad(-5), math.rad(15 + 4 * math.cos(sine / 8)))}, "Quad", "Out", 0.2)
					SetTween(LW, {C0 = cf(-1.45, 0.5 + 0.05 * math.cos(sine / 8), 0) * angles(math.rad(3 * math.sin(sine / 8)), math.rad(5), math.rad(-15 - 4 * math.cos(sine / 8)))}, "Quad", "Out", 0.2)
					SetTween(RH, {C0 = CFrame.new(0.5, -0.95 - 0.04 * math.cos(sine / 8), 0) * angles(math.rad(-math.cos(sine / 8)), 0, math.rad(-9))}, "Quad", "InOut", 0.1)
					SetTween(LH, {C0 = CFrame.new(-0.5, -0.95 - 0.04 * math.cos(sine / 8), 0) * angles(math.rad(-math.cos(sine / 8)), 0, math.rad(9))}, "Quad", "InOut", 0.1)
				end
			elseif Anim == "Walk" then
				if agresive then
					-- All-fours cat run (from source script F-mode walk)
					local speed = 1.6
					change = 2.5 * speed
					Humanoid.WalkSpeed = 22 * speed
					Humanoid.JumpPower = 60 * speed
					local RH2 = cf(-forWRL / 7 * math.cos(sine / 8), 0, forWFB / 7 * math.cos(sine / 8))
						* angles(math.rad(forWFB * 89) * math.cos(sine / 8), math.rad(-forWRL * 55 / 2 * math.cos(sine / 8)), math.rad(forWRL * 55 * math.cos(sine / 8)))
					local LH2 = cf(forWRL / 7 * math.sin(sine / 8), 0, -forWFB / 7 * math.cos(sine / 8))
						* angles(math.rad(forWFB * 89) * math.cos(sine / 8), math.rad(forWRL * 55 / 2 * math.sin(sine / 8)), math.rad(-forWRL * 55 * math.sin(sine / 8)))
					SetTween(RJW, {C0 = RootCF * CFrame.new(forWRL * math.sin(sine / 8), forWFB * math.sin(sine / 8), -0.5 - 0.255 * math.cos(sine / 8) - math.sin(sine / 8) / 8)
						* angles(math.rad(85 + forWFB * math.cos(sine / 8) * 20), math.rad(-forWRL * math.cos(sine / 4)), math.rad(-forWRL * math.cos(sine / 8) * 10))}, "Linear", "InOut", WalkAnimMove / speed)
					SetTween(NeckW, {C0 = NeckCF * CFrame.new(0, 0, 0.025 * math.cos(sine / 4))
						* angles(math.rad(-20 + (-forWFB + forWFB * math.cos(sine / 4)) * 5), math.rad((forWRL * 2 - forWRL * math.cos(sine / 4)) * 3.5), math.rad(-forWRL * 45 - 8 * math.cos(sine / 8)))}, "Linear", "InOut", WalkAnimMove / speed)
					-- Softened arm reach for all-fours (less wild sway)
					SetTween(RW, {C0 = cf(1, 0.5 - forWFB * 0.25 * math.sin(sine / 8), -0.35)
						* angles(math.rad(90 - forWFB * 35 * math.sin(sine / 8)), 0, math.rad(-6 - forWRL * 25 * math.sin(sine / 8)))}, "Linear", "Out", WalkAnimMove / speed)
					SetTween(LW, {C0 = cf(-1, 0.5 - forWFB * 0.25 * math.sin(sine / 8), -0.35)
						* angles(math.rad(90 - forWFB * 35 * math.sin(sine / 8)), 0, math.rad(6 + forWRL * 25 * math.cos(sine / 8)))}, "Linear", "Out", WalkAnimMove / speed)
					SetTween(RH, {C0 = CFrame.new(0.5, -0.85 - 0.25 * math.sin(sine / 8), -0.15 - 0.25 * math.sin(sine / 8)) * RH2
						* angles(math.rad(60 - 5 * math.cos(sine / 8)), 0, math.rad(-2.5))}, "Linear", "InOut", WalkAnimMove / speed)
					SetTween(LH, {C0 = CFrame.new(-0.5, -0.85 - 0.25 * math.sin(sine / 8), -0.15 - 0.25 * math.sin(sine / 8)) * LH2
						* angles(math.rad(60 - 5 * math.sin(sine / 8)), 0, math.rad(2.5))}, "Linear", "InOut", WalkAnimMove / speed)
				else
					local speed = 1
					change = 2.4 * speed
					Humanoid.WalkSpeed = 16 * speed
					Humanoid.JumpPower = 50
					local RH2 = cf(-forWRL / 7 * math.cos(sine / 8), 0, forWFB / 7 * math.cos(sine / 8)) * angles(math.rad(-forWFB * 30) * math.cos(sine / 8), 0, math.rad(-forWRL * 30) * math.cos(sine / 8))
					local LH2 = cf(forWRL / 7 * math.cos(sine / 8), 0, -forWFB / 7 * math.cos(sine / 8)) * angles(math.rad(forWFB * 30) * math.cos(sine / 8), 0, math.rad(forWRL * 30) * math.cos(sine / 8))
					SetTween(RJW, {C0 = RootCF * CFrame.new(0, 0, -0.05 + 0.05 * math.cos(sine / 4)) * angles(math.rad((forWFB * 2) * 7), math.rad((-forWRL * 2) * 5), math.rad(8 * math.cos(sine / 8)))}, "Quad", "InOut", WalkAnimMove / speed)
					SetTween(NeckW, {C0 = NeckCF * angles(math.rad((-forWFB) * 7), math.rad((forWRL * 2) * 3.5), math.rad(-forWRL * 45 - 8 * math.cos(sine / 8)))}, "Quad", "InOut", WalkAnimMove / speed)
					-- Low arm sway (normal walk)
					SetTween(RW, {C0 = cf(1.45, 0.5, 0) * angles(math.rad(forWFB * 3 * math.cos(sine / 8)), 0, math.rad(4 + forWRL * 2 * math.cos(sine / 8)))}, "Quad", "Out", WalkAnimMove / speed)
					SetTween(LW, {C0 = cf(-1.45, 0.5, 0) * angles(math.rad(-forWFB * 3 * math.cos(sine / 8)), 0, math.rad(-4 - forWRL * 2 * math.cos(sine / 8)))}, "Quad", "Out", WalkAnimMove / speed)
					SetTween(RH, {C0 = CFrame.new(0.5, -0.85 + 0.15 * math.sin(sine / 8), -0.15 + 0.15 * math.cos(sine / 8)) * RH2 * angles(math.rad(-5 * math.cos(sine / 8)), 0, math.rad(2.5))}, "Quad", "InOut", WalkAnimMove / speed)
					SetTween(LH, {C0 = CFrame.new(-0.5, -0.85 - 0.15 * math.sin(sine / 8), -0.15 - 0.15 * math.cos(sine / 8)) * LH2 * angles(math.rad(5 * math.cos(sine / 8)), 0, math.rad(-2.5))}, "Quad", "InOut", WalkAnimMove / speed)
				end
			elseif Anim == "Jump" then
				change = 1.2
				SetTween(RJW, {C0 = RootCF * angles(math.rad(-10), 0, 0)}, "Quad", "Out", 0.2)
				SetTween(NeckW, {C0 = NeckCF * angles(math.rad(-20), 0, 0)}, "Quad", "Out", 0.2)
				SetTween(RW, {C0 = cf(1.4, 0.5, 0) * angles(math.rad(140), 0, math.rad(20))}, "Quad", "Out", 0.2)
				SetTween(LW, {C0 = cf(-1.4, 0.5, 0) * angles(math.rad(140), 0, math.rad(-20))}, "Quad", "Out", 0.2)
				SetTween(RH, {C0 = CFrame.new(0.5, -0.8, -0.2) * angles(math.rad(-20), 0, 0)}, "Quad", "InOut", 0.1)
				SetTween(LH, {C0 = CFrame.new(-0.5, -0.4, -0.3) * angles(math.rad(-30), 0, 0)}, "Quad", "InOut", 0.1)
			elseif Anim == "Fall" then
				change = 1.2
				SetTween(RJW, {C0 = RootCF * angles(math.rad(10), 0, 0)}, "Quad", "Out", 0.3)
				SetTween(NeckW, {C0 = NeckCF * angles(math.rad(20), 0, 0)}, "Quad", "Out", 0.2)
				SetTween(RW, {C0 = cf(1.4, 0.5, 0) * angles(math.rad(100), 0, math.rad(80))}, "Quad", "Out", 0.2)
				SetTween(LW, {C0 = cf(-1.4, 0.5, 0) * angles(math.rad(100), 0, math.rad(-80))}, "Quad", "Out", 0.2)
				SetTween(RH, {C0 = CFrame.new(0.5, -0.2, -0.3) * angles(math.rad(-15), 0, 0)}, "Quad", "InOut", 0.1)
				SetTween(LH, {C0 = CFrame.new(-0.5, -0.5, -0.3)}, "Quad", "InOut", 0.1)
			elseif Anim == "Sit" then
				SetTween(RJW, {C0 = RootCF}, "Quad", "InOut", 0.1)
				SetTween(NeckW, {C0 = NeckCF}, "Quad", "InOut", 0.1)
				SetTween(RW, {C0 = CFrame.new(1.5, 0.5, 0)}, "Quad", "Out", 0.1)
				SetTween(LW, {C0 = CFrame.new(-1.5, 0.5, 0)}, "Quad", "Out", 0.1)
				SetTween(RH, {C0 = CFrame.new(0.5, -1, 0) * angles(math.rad(90), 0, 0)}, "Quad", "InOut", 0.1)
				SetTween(LH, {C0 = CFrame.new(-0.5, -1, 0) * angles(math.rad(90), 0, 0)}, "Quad", "InOut", 0.1)
			end
		end

		RootPart.Anchored = false
		for _, p in ipairs({Torso, Head, RightArm, LeftArm, RightLeg, LeftLeg}) do
			if p then p.Anchored = false end
		end

		Swait()
	end
end)()

print("[Neko] Mobile UI version loaded – use the buttons only")

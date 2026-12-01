local Rig = workspace:WaitForChild("Rig")
local RootDirectory = Rig:WaitForChild("Torso")

local ReturnTable = {}
local NameCounters = {}
local EntryKeyByInstance = {}
local CollectedColors = {}
local ColorByKey = {}
local BaseParts = {}

--// COLOR FUNCTIONS

local function colorToRGB(color: Color3)
	return
		math.clamp(math.floor(color.R * 255 + 0.5), 0, 255),
		math.clamp(math.floor(color.G * 255 + 0.5), 0, 255),
		math.clamp(math.floor(color.B * 255 + 0.5), 0, 255)
end

local function colorToString(color: Color3): string
	local r, g, b = colorToRGB(color)
	return string.format("%d,%d,%d", r, g, b)
end

local function getRelLuminance(color: Color3): number
	local function linearize(channel)
		if channel <= 0.04045 then
			return channel / 12.92
		end

		return ((channel + 0.055) / 1.055) ^ 2.4
	end

	local r = linearize(color.R)
	local g = linearize(color.G)
	local b = linearize(color.B)

	return 0.2126 * r + 0.7152 * g + 0.0722 * b
end

--// UNIQUE TABLE KEYS

local function getUniqueKey(name: string): string
	local key = name

	if ReturnTable[key] == nil then
		return key
	end

	local counter = NameCounters[name] or 0

	repeat
		counter += 1
		key = name .. "." .. counter
	until ReturnTable[key] == nil

	NameCounters[name] = counter

	return key
end

local function getUniqueChildKey(container, name: string): string
	local key = name
	local counter = 0

	while container[key] ~= nil do
		counter += 1
		key = name .. "." .. counter
	end

	return key
end

--// HIERARCHY

local function getHierarchy(instance: Instance)
	local hierarchy = {}
	local current = instance.Parent

	while current and current ~= RootDirectory do
		table.insert(
			hierarchy,
			1,
			current.Name
		)

		current = current.Parent
	end

	if current == RootDirectory then
		table.insert(hierarchy, 1, RootDirectory.Name)
	end

	return hierarchy
end

--// CFRAME SERIALIZATION

local function getRotDeg(cf: CFrame)
	local rx, ry, rz = cf:ToEulerAnglesYXZ()

	return {
		x = math.deg(rx),
		y = math.deg(ry),
		z = math.deg(rz),
	}
end

local function cframeToTable(cf: CFrame)
	return {
		Position = {
			x = cf.Position.X,
			y = cf.Position.Y,
			z = cf.Position.Z,
		},

		Rotation = getRotDeg(cf),
	}
end

--// GET DESCENDANTS

local Descendants = RootDirectory:GetDescendants()

-- Prefer the root's color as the base skin tone.
local skinTone = nil

if RootDirectory:IsA("BasePart") then
	skinTone = RootDirectory.Color
end

--// FIRST PASS: INDEX MODELS AND PARTS

for _, Instance in ipairs(Descendants) do

	if Instance:IsA("Model") then
		local key = getUniqueKey(Instance.Name)

		EntryKeyByInstance[Instance] = key

		ReturnTable[key] = {
			Instance = "Model",
			Name = Instance.Name,
		}

	elseif Instance:IsA("BasePart") then
		local key = getUniqueKey(Instance.Name)

		EntryKeyByInstance[Instance] = key
		table.insert(BaseParts, Instance)

		local Entry = {
			Instance = Instance:IsA("MeshPart") and "Mesh" or "Part",
			Name = Instance.Name,

			Size = {
				x = Instance.Size.X,
				y = Instance.Size.Y,
				z = Instance.Size.Z,
			},

			Transparency = Instance.Transparency,
			Material = Instance.Material,

			Function = {},
			Extra = {},
		}

		-- Only regular Parts have the Shape property.
		if Instance:IsA("Part") then
			Entry.Shape = Instance.Shape
		end

		-- MeshPart properties.
		if Instance:IsA("MeshPart") then
			Entry.MeshId = Instance.MeshId
			Entry.TextureId = Instance.TextureID
		end

		-- SpecialMesh properties.
		if Instance:IsA("Part") then
			local SM = Instance:FindFirstChildOfClass("SpecialMesh")

			if SM then
				Entry.Mesh = {
					MeshType = SM.MeshType,
					MeshId = SM.MeshId,
					TextureId = SM.TextureId,

					Scale = {
						x = SM.Scale.X,
						y = SM.Scale.Y,
						z = SM.Scale.Z,
					},

					Offset = {
						x = SM.Offset.X,
						y = SM.Offset.Y,
						z = SM.Offset.Z,
					},

					VertexColor = {
						x = SM.VertexColor.X,
						y = SM.VertexColor.Y,
						z = SM.VertexColor.Z,
					},
				}
			end
		end

		-- Collect colors for skin-tone calculations.
		local colorKey = colorToString(Instance.Color)

		CollectedColors[colorKey] = getRelLuminance(Instance.Color)
		ColorByKey[colorKey] = Instance.Color

		-- Collect Decals.
		for _, Child in ipairs(Instance:GetChildren()) do
			if Child:IsA("Decal") then
				local decalKey = getUniqueChildKey(Entry.Extra, Child.Name)

				Entry.Extra[decalKey] = {
					Color3 = colorToString(Child.Color3),
					Texture = Child.Texture,
					Transparency = Child.Transparency,
					ZIndex = Child.ZIndex,
					Face = Child.Face,
				}
			end
		end

		ReturnTable[key] = Entry
	end
end

--// DETERMINE SKIN TONE

if not skinTone then
	local brightestColorKey = nil
	local brightestLuminance = -math.huge

	for key, luminance in pairs(CollectedColors) do
		if luminance > brightestLuminance then
			brightestLuminance = luminance
			brightestColorKey = key
		end
	end

	skinTone = brightestColorKey
		and ColorByKey[brightestColorKey]
		or Color3.new(1, 1, 1)
end

local skinToneKey = colorToString(skinTone)
local skinToneLuminance = getRelLuminance(skinTone)

--// COLOR DARKENING

local function getDarkenValue(color: Color3): number
	if skinToneLuminance <= 0.000001 then
		return 0
	end

	local colorLuminance = getRelLuminance(color)

	return math.clamp(
		1 - (colorLuminance / skinToneLuminance),
		0,
		1
	)
end

--// COLLECT JOINTS
-- Supports Weld, Motor6D, and WeldConstraint.
-- Does not destroy or convert existing joints.

local JointsByPart = {}
local SeenJoints = {}

local function isSupportedJoint(joint: Instance): boolean
	return joint:IsA("Weld")
		or joint:IsA("Motor6D")
		or joint:IsA("WeldConstraint")
end

local function registerJoint(joint: Instance)
	if not isSupportedJoint(joint) then
		return
	end

	if SeenJoints[joint] then
		return
	end

	SeenJoints[joint] = true

	local part0 = joint.Part0
	local part1 = joint.Part1

	if part0 then
		JointsByPart[part0] = JointsByPart[part0] or {}
		table.insert(JointsByPart[part0], joint)
	end

	if part1 then
		JointsByPart[part1] = JointsByPart[part1] or {}
		table.insert(JointsByPart[part1], joint)
	end
end

-- Find joints stored under the rig.
for _, Instance in ipairs(Descendants) do
	registerJoint(Instance)
end

-- Also find joints connected to parts but parented elsewhere.
for _, Part in ipairs(BaseParts) do
	for _, Joint in ipairs(Part:GetJoints()) do
		registerJoint(Joint)
	end
end

--// SERIALIZE JOINTS

local function getInstanceName(instance: Instance?)
	if not instance then
		return nil
	end

	return EntryKeyByInstance[instance] or instance.Name
end

local function jointToTable(joint: Instance)
	local part0 = joint.Part0
	local part1 = joint.Part1

	if not part0 or not part1 then
		return nil
	end

	local C0
	local C1

	if joint:IsA("WeldConstraint") then
		-- WeldConstraint does not have C0/C1.
		-- Calculate equivalent frames without modifying the joint.
		C0 = part0.CFrame:ToObjectSpace(part1.CFrame)
		C1 = CFrame.new()
	else
		C0 = joint.C0
		C1 = joint.C1
	end

	local result = {
		JointType = joint.ClassName,

		CFrame = cframeToTable(C0),
		CFrame1 = cframeToTable(C1),

		Part0 = getInstanceName(part0),
		Part1 = getInstanceName(part1),
	}

	-- Preserve the current Motor6D transform too.
	if joint:IsA("Motor6D") then
		result.Transform = cframeToTable(joint.Transform)
	end

	return result
end

--// SECOND PASS: PROCESS PARTS AND HIERARCHY

for _, Instance in ipairs(Descendants) do
	local key = EntryKeyByInstance[Instance]

	if not key then
		continue
	end

	local Entry = ReturnTable[key]

	-- Parent hierarchy for Models and BaseParts.
	Entry.Parent = getHierarchy(Instance)

	if Instance:IsA("BasePart") then
		-- Color processing.
		if colorToString(Instance.Color) == skinToneKey then
			Entry.Color = "Base"
		else
			Entry.Color = getDarkenValue(Instance.Color)
		end

		-- Joint processing.
		local connectedJoints = JointsByPart[Instance] or {}
		local serializedJoints = {}

		-- Prefer the joint for which this part is Part1; that is normally
		-- the joint that defines this part's local placement under its parent.
		table.sort(connectedJoints, function(a, b)
			return (a.Part1 == Instance) and (b.Part1 ~= Instance)
		end)

		for _, Joint in ipairs(connectedJoints) do
			local jointData = jointToTable(Joint)
			if jointData then table.insert(serializedJoints, jointData) end
		end

		if #serializedJoints > 0 then
			-- Keep the original Joint field for compatibility.
			Entry.Joint = serializedJoints[1]

			-- Preserve additional joints if a part has more than one.
			if #serializedJoints > 1 then
				Entry.Joints = serializedJoints
			end
		end
	end
end

print("Indexed:", #Descendants, "descendants")

--// TABLE STRINGIFIER

local function stringify(value, indentWidth, useSemicolons, depth)
	indentWidth = indentWidth or 4
	depth = depth or 1

	local valueType = typeof(value)

	if valueType == "string" then
		-- Properly escape quotes, newlines, and special characters.
		return string.format("%q", value)

	elseif valueType == "EnumItem" then
		return tostring(value)

	elseif valueType == "number" then
		if value ~= value then
			return "(0/0)"
		elseif value == math.huge then
			return "math.huge"
		elseif value == -math.huge then
			return "-math.huge"
		end

		return tostring(value)

	elseif valueType == "boolean" or value == nil then
		return tostring(value)

	elseif valueType ~= "table" then
		error("Cannot stringify unsupported value type: " .. valueType)
	end

	if next(value) == nil then
		return "{}"
	end

	local keys = {}

	for key in pairs(value) do
		table.insert(keys, key)
	end

	-- Consistent output ordering.
	table.sort(keys, function(a, b)
		local typeA = type(a)
		local typeB = type(b)

		if typeA ~= typeB then
			return typeA < typeB
		end

		if typeA == "number" or typeA == "string" then
			return a < b
		end

		return tostring(a) < tostring(b)
	end)

	local separator = useSemicolons and ";" or ","
	local currentIndent = string.rep(" ", depth * indentWidth)
	local closingIndent = string.rep(" ", (depth - 1) * indentWidth)

	local lines = {}

	for _, key in ipairs(keys) do
		local serializedKey

		if type(key) == "string" then
			serializedKey = "[" .. string.format("%q", key) .. "]"

		elseif type(key) == "number" or type(key) == "boolean" then
			serializedKey = "[" .. tostring(key) .. "]"

		else
			error("Unsupported table key type: " .. type(key))
		end

		local serializedValue = stringify(
			value[key],
			indentWidth,
			useSemicolons,
			depth + 1
		)

		table.insert(
			lines,
			currentIndent .. serializedKey .. " = " .. serializedValue
		)
	end

	return "{\n"
		.. table.concat(lines, separator .. "\n")
		.. "\n"
		.. closingIndent
		.. "}"
end

--// OUTPUT

print(stringify(ReturnTable, 4, false))

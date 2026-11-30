	end
	return nil
end

local function serialize(value: any, depth: number?): string
	depth = depth or 0
	local valueType = typeof(value)

	if valueType == "string" then
		return string.format("%q", value)
	elseif valueType == "number" then
		assert(value == value and value ~= math.huge and value ~= -math.huge,
			"PartCacher: cannot serialize NaN or infinity")
		return tostring(value)
	elseif valueType == "boolean" or value == nil then
		return tostring(value)
	elseif valueType == "EnumItem" then
		return tostring(value)
	elseif type(value) ~= "table" then
		error("PartCacher: unsupported value type " .. valueType)
	end

	if next(value) == nil then
		return "{}"
	end

	local indent = string.rep(" ", (depth + 1) * 4)
	local closingIndent = string.rep(" ", depth * 4)
	local entries = {}

	local keys = {}
	for key in pairs(value) do
		table.insert(keys, key)
	end
	table.sort(keys, function(a, b)
		if typeof(a) == typeof(b) then
			return tostring(a) < tostring(b)
		end
		return typeof(a) < typeof(b)
	end)

	for _, key in ipairs(keys) do
		local serializedKey
		if type(key) == "number" then
			serializedKey = "[" .. tostring(key) .. "]"
		elseif type(key) == "string" then
			serializedKey = "[" .. string.format("%q", key) .. "]"
		else
			error("PartCacher: table keys must be strings or numbers")
		end

		table.insert(entries, indent .. serializedKey .. " = " .. serialize(value[key], depth + 1))
	end

	return "{\n" .. table.concat(entries, ",\n") .. "\n" .. closingIndent .. "}"
end

local descendants = RootDirectory:GetDescendants()
local processed = 0

for _, instance in ipairs(descendants) do
	if not instance:IsA("BasePart") then
		continue
	end

	local part = instance :: BasePart
	local key = uniqueKey(part.Name)

	local entry: {[string]: any} = {
		Instance = part:IsA("MeshPart") and "Mesh" or "Part",
		Name = part.Name,
		Size = {x = part.Size.X, y = part.Size.Y, z = part.Size.Z},
		Transparency = part.Transparency,
		Material = part.Material,
		Shape = Enum.PartType.Block,
		Function = {},
		Extra = {},
		Parent = getHierarchy(part),
		Color = part.Color == rootColor and "Base" or getDarkenValue(part.Color, rootColor),
	}

	local jointData = getJointData(part)
	if jointData then
		entry.Joint = jointData
	else
		warn(("PartCacher: %s has no supported joint; exported without Joint data"):format(part:GetFullName()))
	end

	if part:IsA("Part") then
		entry.Shape = part.Shape
		local specialMesh = part:FindFirstChildOfClass("SpecialMesh")
		if specialMesh then
			entry.Mesh = {
				MeshType = specialMesh.MeshType,
				MeshId = specialMesh.MeshId,
				Scale = {
					x = specialMesh.Scale.X,
					y = specialMesh.Scale.Y,
					z = specialMesh.Scale.Z,
				},
				TextureId = specialMesh.TextureId,
			}
		end
	end

	if part:IsA("MeshPart") then
		entry.MeshId = part.MeshId
		entry.TextureId = part.TextureID
	end

	for _, child in ipairs(part:GetChildren()) do
		if child:IsA("Decal") then
			entry.Extra[child.Name] = {
				Color3 = colorToRGBString(child.Color3),
				Texture = child.Texture,
				Transparency = child.Transparency,
				ZIndex = child.ZIndex,
				Face = child.Face,
			}
		end
	end

	ReturnTable[key] = entry
	processed += 1

	if YIELD_EVERY > 0 and processed % YIELD_EVERY == 0 then
		task.wait()
	end

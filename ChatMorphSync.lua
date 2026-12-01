--!strict
-- Unavatar manual Roblox-chat transport proof of concept.
--
-- This module NEVER sends chat messages. The player manually copies the
-- generated lines into Roblox chat (preferably a private whisper).
-- It transports JSON-safe MORPH DATA only; it does not execute Lua source.
--
-- API:
--   local ChatMorphSync = loadstring(game:HttpGet(rawUrl))()
--   local packet = ChatMorphSync.CreateMessages(morphData)
--   -- Show packet.CodeName and packet.Messages in your UI for manual copying.
--   local stop = ChatMorphSync.Listen(function(data, codeName, senderUserId) ... end)
--
-- ClemonRC.lua provides the Unavatar-specific serializer, validator, and renderer.
-- Roblox chat filtering, chat settings, and message length limits can prevent
-- delivery. This remains best-effort client-side transport.

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local HttpService = game:GetService("HttpService")

local PREFIX = "!UA1"
local CHUNK_SIZE = 140
local MAX_JSON_BYTES = 24000
local MAX_CHUNKS = 256
local MESSAGE_TTL = 120
local MAX_ACTIVE_ASSEMBLIES = 24

local ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local DECODE = {}
for index = 1, #ALPHABET do
	DECODE[string.sub(ALPHABET, index, index)] = index - 1
end

local function base64Encode(input: string): string
	local output = {}
	for index = 1, #input, 3 do
		local a = string.byte(input, index) or 0
		local b = string.byte(input, index + 1)
		local c = string.byte(input, index + 2)

		local triple = bit32.lshift(a, 16)
			+ bit32.lshift(b or 0, 8)
			+ (c or 0)

		local n1 = bit32.band(bit32.rshift(triple, 18), 63) + 1
		local n2 = bit32.band(bit32.rshift(triple, 12), 63) + 1
		local n3 = bit32.band(bit32.rshift(triple, 6), 63) + 1
		local n4 = bit32.band(triple, 63) + 1

		output[#output + 1] = string.sub(ALPHABET, n1, n1)
		output[#output + 1] = string.sub(ALPHABET, n2, n2)
		output[#output + 1] = b and string.sub(ALPHABET, n3, n3) or "="
		output[#output + 1] = c and string.sub(ALPHABET, n4, n4) or "="
	end
	return table.concat(output)
end

local function base64Decode(input: string): string?
	if #input == 0 or #input % 4 ~= 0 then
		return nil
	end

	local output = {}
	for index = 1, #input, 4 do
		local c1 = string.sub(input, index, index)
		local c2 = string.sub(input, index + 1, index + 1)
		local c3 = string.sub(input, index + 2, index + 2)
		local c4 = string.sub(input, index + 3, index + 3)

		local a, b = DECODE[c1], DECODE[c2]
		local c = c3 == "=" and 0 or DECODE[c3]
		local d = c4 == "=" and 0 or DECODE[c4]
		if a == nil or b == nil or c == nil or d == nil then
			return nil
		end
		if c3 == "=" and c4 ~= "=" then
			return nil
		end

		local triple = bit32.lshift(a, 18)
			+ bit32.lshift(b, 12)
			+ bit32.lshift(c, 6)
			+ d

		output[#output + 1] = string.char(bit32.band(bit32.rshift(triple, 16), 255))
		if c3 ~= "=" then
			output[#output + 1] = string.char(bit32.band(bit32.rshift(triple, 8), 255))
		end
		if c4 ~= "=" then
			output[#output + 1] = string.char(bit32.band(triple, 255))
		end
	end
	return table.concat(output)
end

-- Small fixed-width LZW codec. JSON morph tables contain many repeated keys,
-- so compression keeps the number of manually sent chat lines manageable.
local function lzwCompress(input: string): string
	local dictionary = {}
	for value = 0, 255 do dictionary[string.char(value)] = value end
	local nextCode = 256
	local codes = {}
	local current = ""
	for index = 1, #input do
		local character = string.sub(input, index, index)
		local combined = current .. character
		if dictionary[combined] ~= nil then
			current = combined
		else
			if current ~= "" then codes[#codes + 1] = dictionary[current] end
			if nextCode < 4096 then
				dictionary[combined] = nextCode
				nextCode += 1
			end
			current = character
		end
	end
	if current ~= "" then codes[#codes + 1] = dictionary[current] end

	local output = {}
	local count = #codes
	output[1] = string.char(
		bit32.band(bit32.rshift(count, 24), 255),
		bit32.band(bit32.rshift(count, 16), 255),
		bit32.band(bit32.rshift(count, 8), 255),
		bit32.band(count, 255)
	)
	local accumulator, bits = 0, 0
	for _, code in ipairs(codes) do
		accumulator = accumulator * 4096 + code
		bits += 12
		while bits >= 8 do
			local shift = bits - 8
			local byte = math.floor(accumulator / (2 ^ shift)) % 256
			output[#output + 1] = string.char(byte)
			accumulator = accumulator % (2 ^ shift)
			bits -= 8
		end
	end
	if bits > 0 then
		output[#output + 1] = string.char(accumulator * (2 ^ (8 - bits)))
	end
	return table.concat(output)
end

local function lzwDecompress(input: string): string?
	if #input < 4 then return nil end
	local count = string.byte(input, 1) * 16777216
		+ string.byte(input, 2) * 65536
		+ string.byte(input, 3) * 256
		+ string.byte(input, 4)
	if count < 1 or count > 100000 then return nil end

	local dictionary = {}
	for value = 0, 255 do dictionary[value] = string.char(value) end
	local nextCode = 256
	local accumulator, bits, position = 0, 0, 5
	local previous
	local output = {}
	local outputLength = 0
	for _ = 1, count do
		while bits < 12 do
			if position > #input then return nil end
			accumulator = accumulator * 256 + string.byte(input, position)
			position += 1
			bits += 8
		end
		local shift = bits - 12
		local code = math.floor(accumulator / (2 ^ shift))
		accumulator = accumulator % (2 ^ shift)
		bits -= 12

		local entry = dictionary[code]
		if not entry and code == nextCode and previous then
			entry = previous .. string.sub(previous, 1, 1)
		end
		if not entry then return nil end
		outputLength += #entry
		if outputLength > MAX_JSON_BYTES then return nil end
		output[#output + 1] = entry
		if previous and nextCode < 4096 then
			dictionary[nextCode] = previous .. string.sub(entry, 1, 1)
			nextCode += 1
		end
		previous = entry
	end
	return table.concat(output)
end

local function newCodeName(): string
	return "Yumers" .. tostring(math.random(1000, 9999))
end

local function createMessages(morphData: any, requestedCodeName: string?)
	assert(typeof(morphData) == "table", "morphData must be a table")
	local ok, json = pcall(function()
		return HttpService:JSONEncode(morphData)
	end)
	assert(ok and typeof(json) == "string", "morphData must be JSON-safe")
	assert(#json <= MAX_JSON_BYTES, "Morph is too large for the chat proof of concept")

	local compressed = lzwCompress(json)
	local encoded = base64Encode(compressed)
	local total = math.ceil(#encoded / CHUNK_SIZE)
	assert(total > 0 and total <= MAX_CHUNKS, "Morph requires too many chat messages")

	local codeName = requestedCodeName or newCodeName()
	assert(string.match(codeName, "^[%w_%-]+$") and #codeName <= 24, "Invalid code name")

	local messages = {}
	for part = 1, total do
		local chunk = string.sub(encoded, (part - 1) * CHUNK_SIZE + 1, part * CHUNK_SIZE)
		messages[#messages + 1] = string.format("%s|%s|%d|%d|%s", PREFIX, codeName, part, total, chunk)
	end

	return {
		CodeName = codeName,
		Messages = messages,
		EncodedLength = #encoded,
		OriginalLength = #json,
	}
end

local function listen(onMorphReceived: (any, string, number) -> (), onStatus: ((string) -> ())?)
	assert(typeof(onMorphReceived) == "function", "onMorphReceived callback is required")
	assert(TextChatService.ChatVersion == Enum.ChatVersion.TextChatService,
		"Unavatar chat sync requires TextChatService chat")

	local assemblies = {}
	local connection
	local stopped = false

	local function status(message: string)
		if onStatus then
			pcall(onStatus, message)
		end
	end

	connection = TextChatService.MessageReceived:Connect(function(message)
		if stopped or not message.TextSource then
			return
		end

		local senderId = message.TextSource.UserId
		local localPlayer = Players.LocalPlayer
		if not localPlayer or senderId == localPlayer.UserId then
			return
		end

		local codeName, partText, totalText, chunk = string.match(
			message.Text,
			"^" .. PREFIX .. "|([%w_%-]+)|(%d+)|(%d+)|([A-Za-z0-9+/=]+)$"
		)
		if not codeName then
			return
		end

		local part, total = tonumber(partText), tonumber(totalText)
		if not part or not total or total < 1 or total > MAX_CHUNKS
			or part < 1 or part > total or #chunk > CHUNK_SIZE then
			return
		end

		local key = tostring(senderId) .. ":" .. codeName
		local assembly = assemblies[key]
		if not assembly then
			local activeCount = 0
			for _ in pairs(assemblies) do activeCount += 1 end
			if activeCount >= MAX_ACTIVE_ASSEMBLIES then
				status("Too many incomplete morph shares are active; try again shortly.")
				return
			end
			assembly = {
				Total = total,
				Parts = {},
				Count = 0,
				Length = 0,
				CreatedAt = os.clock(),
			}
			assemblies[key] = assembly
		elseif assembly.Total ~= total then
			assemblies[key] = nil
			status("Conflicting chunk count for morph " .. codeName .. ".")
			return
		end

		if not assembly.Parts[part] then
			assembly.Parts[part] = chunk
			assembly.Count += 1
			assembly.Length += #chunk
		end
		if assembly.Length > 36000 then
			assemblies[key] = nil
			status("Ignored an oversized Unavatar chat payload.")
			return
		end

		if assembly.Count == assembly.Total then
			local encodedParts = {}
			for index = 1, assembly.Total do
				if not assembly.Parts[index] then
					return
				end
				encodedParts[index] = assembly.Parts[index]
			end
			assemblies[key] = nil

			local compressed = base64Decode(table.concat(encodedParts))
			local decoded = compressed and lzwDecompress(compressed) or nil
			if not decoded or #decoded > MAX_JSON_BYTES then
				status("Could not decode morph " .. codeName .. ". Chat may have filtered a message.")
				return
			end

			local ok, data = pcall(function()
				return HttpService:JSONDecode(decoded)
			end)
			if not ok or typeof(data) ~= "table" then
				status("Morph " .. codeName .. " was incomplete or invalid.")
				return
			end

			local success, err = pcall(onMorphReceived, data, codeName, senderId)
			if not success then
				warn("Unavatar chat receiver callback failed:", err)
				status("Received " .. codeName .. ", but Unavatar could not apply it.")
			else
				status("Received morph " .. codeName .. ".")
			end
		end
	end)

	task.spawn(function()
		while not stopped do
			task.wait(10)
			local now = os.clock()
			for key, assembly in pairs(assemblies) do
				if now - assembly.CreatedAt > MESSAGE_TTL then
					assemblies[key] = nil
				end
			end
		end
	end)

	return function()
		if stopped then
			return
		end
		stopped = true
		if connection then
			connection:Disconnect()
		end
		table.clear(assemblies)
	end
end

return {
	CreateMessages = createMessages,
	Listen = listen,
}

# 🧬 Unavatar
> **A client-sided Roblox morphing and customization script.**

## Original morph system
Unavatar keeps its original morph controls and client-side workflow. Local visual changes do not replicate to other Roblox clients by themselves.

## Use
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/main/UnavatarUI.lua"))()
```

## Manual Roblox chat morph sync — proof of concept

`ChatMorphSync.lua` is an experimental transport prototype. It does **not** send chat messages automatically.

1. A future Unavatar integration serializes a morph into JSON-safe data and generates a random label such as `Yumers4821`.
2. The player manually copies the generated message lines into Roblox chat. A private whisper is preferable where supported.
3. Other Unavatar clients listen for the messages, reassemble the payload, and pass the decoded table to the morph importer.

The short codename alone cannot recreate a morph. The actual morph data must be included in the chat payload.

### Prototype API

```lua
local ChatMorphSync = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/PletzelOnYT/Unavatar/feature/manual-chat-morph-poc/ChatMorphSync.lua"
))()

local packet = ChatMorphSync.CreateMessages(morphData) -- JSON-safe table
print("Morph code:", packet.CodeName)
for _, message in ipairs(packet.Messages) do
    print(message) -- manually copy each line into chat
end

local stopListening = ChatMorphSync.Listen(function(morphData, codeName, senderUserId)
    -- TODO: pass validated data to Unavatar's existing morph importer.
end, warn)
```

### Limitations
- This transport prototype is **not yet connected** to the original morph UI or morph importer.
- Roblox chat filtering can alter or block payload text. TextChatService availability/settings vary by experience.
- Large morphs require multiple manually sent chat lines. The prototype caps JSON at 6,000 bytes and uses numbered chunks.
- Anyone who can read and copy a public payload can import it. A private whisper is preferable; a codename is not encryption or authentication.
- Only JSON-safe data is supported. EnumItems, Instances, functions, and other Roblox-only values need conversion before export.
- No Roblox Studio or Delta runtime test has been performed.

## Disclaimer
Unavatar is client-sided and does not change the server-authoritative character. Use responsibly and follow Roblox and experience rules.

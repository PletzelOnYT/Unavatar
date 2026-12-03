local success, err = pcall(function()
    loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/PletzelOnYT/Unavatar/refs/heads/main/TEST.lua"
    ))()
end)

if not success then
    warn("Unavatar failed to load:", err)
end

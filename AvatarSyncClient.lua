-- Unavatar Avatar Sync
-- Optional visual sync relay. Configure API_BASE after deploying your own Cloudflare Worker.
-- This does not use Roblox server replication; each Unavatar client renders received morphs locally.

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Controls = PlayerGui:WaitForChild("UnavatarLocalControls", 20)
local ScreenGui = PlayerGui:WaitForChild("UnavatarUI", 20)
if not Controls or not ScreenGui then
    warn("Unavatar Avatar Sync: original Unavatar controls were not found.")
    return
end

local API_BASE = "https://YOUR-WORKER.workers.dev"
local ACTOR_ID = tostring(LocalPlayer.UserId)
local POLL_INTERVAL = 5
local HEARTBEAT_INTERVAL = 15
local syncEnabled = false
local alive = true
local applied = {}
local lastSnapshotJson = nil
local lastHeartbeat = 0

local stopEvent = PlayerGui:FindFirstChild("UnavatarAvatarSyncStop")
if not stopEvent then
    stopEvent = Instance.new("BindableEvent")
    stopEvent.Name = "UnavatarAvatarSyncStop"
    stopEvent.Parent = PlayerGui
end
stopEvent:Fire()

local syncButton
local statusLabel

local function setButtonState()
    if syncButton and syncButton.Parent then
        syncButton.Text = syncEnabled and "🌐 Avatar Sync: ON" or "🌐 Avatar Sync: OFF"
        syncButton.BackgroundColor3 = syncEnabled and Color3.fromRGB(35, 105, 75) or Color3.fromRGB(42, 48, 60)
    end
end

local function setStatus(message)
    if statusLabel and statusLabel.Parent then statusLabel.Text = tostring(message) end
end

local function getRequestFunction()
    if type(request) == "function" then return request end
    if type(http_request) == "function" then return http_request end
    if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
    return nil
end

local function apiRequest(path, body)
    if API_BASE:find("YOUR%-WORKER") then
        error("Set API_BASE in AvatarSyncClient.lua to your deployed Cloudflare Worker URL.")
    end
    local requestFunction = getRequestFunction()
    if not requestFunction then
        error("This executor needs request, http_request, or syn.request for Avatar Sync.")
    end
    local response = requestFunction({
        Url = API_BASE:gsub("/+$", "") .. path,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = HttpService:JSONEncode(body),
    })
    local status = tonumber(response.StatusCode or response.Status or 0) or 0
    local responseBody = response.Body or response.body or ""
    local decoded
    local ok = pcall(function() decoded = HttpService:JSONDecode(responseBody) end)
    if status < 200 or status >= 300 then
        error(decoded and decoded.error or ("Cloudflare returned HTTP " .. tostring(status)))
    end
    if not ok or type(decoded) ~= "table" then
        error("Cloudflare returned invalid JSON.")
    end
    return decoded
end

local function encodeEnums(value, depth, budget)
    depth = depth or 0
    budget = budget or { count = 0 }
    budget.count += 1
    if depth > 20 or budget.count > 6000 then error("Morph data is too complex to sync.") end
    if typeof(value) == "EnumItem" then return tostring(value) end
    if type(value) == "number" then
        if value ~= value or math.abs(value) == math.huge then error("Morph contains an invalid number.") end
        return value
    end
    if type(value) ~= "table" then
        if type(value) == "string" and #value > 16384 then error("Morph string is too long.") end
        return value
    end
    local result = {}
    for key, child in pairs(value) do
        if type(key) ~= "string" and type(key) ~= "number" then error("Morph contains an unsupported key.") end
        result[key] = encodeEnums(child, depth + 1, budget)
    end
    return result
end

local function getSnapshot()
    local getter = Controls:FindFirstChild("GetSyncSnapshot")
    if not getter or not getter:IsA("BindableFunction") then
        error("Update Unavatar's core script before enabling Avatar Sync.")
    end
    local snapshot = getter:Invoke()
    if type(snapshot) ~= "table" or type(snapshot.morph) ~= "table" then
        error("Unavatar did not return an active morph.")
    end
    return encodeEnums(snapshot)
end

local function applyRemote(userId, snapshot)
    local event = Controls:FindFirstChild("ApplySyncedMorph")
    if event and event:IsA("BindableEvent") then event:Fire(userId, snapshot) end
end

local menu = ScreenGui:FindFirstChild("MainFrame")
local menuFrame = menu and menu:FindFirstChild("MenuFrame")
if not menuFrame then
    warn("Unavatar Avatar Sync: original menu frame was not found.")
    return
end

local previousButton = menuFrame:FindFirstChild("AvatarSyncButton")
if previousButton then previousButton:Destroy() end
local previousStatus = menuFrame:FindFirstChild("AvatarSyncStatus")
if previousStatus then previousStatus:Destroy() end

syncButton = Instance.new("TextButton")
syncButton.Name = "AvatarSyncButton"
syncButton.Size = UDim2.new(1, -12, 0, 32)
syncButton.BackgroundColor3 = Color3.fromRGB(42, 48, 60)
syncButton.BorderSizePixel = 0
syncButton.Text = "🌐 Avatar Sync: OFF"
syncButton.TextColor3 = Color3.new(1, 1, 1)
syncButton.TextScaled = true
syncButton.Font = Enum.Font.GothamMedium
syncButton.LayoutOrder = 11
syncButton.Parent = menuFrame
Instance.new("UICorner", syncButton).CornerRadius = UDim.new(0, 6)

statusLabel = Instance.new("TextLabel")
statusLabel.Name = "AvatarSyncStatus"
statusLabel.Size = UDim2.new(1, -12, 0, 28)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Optional: enable to see other Unavatar users."
statusLabel.TextColor3 = Color3.fromRGB(190, 200, 215)
statusLabel.TextSize = 10
statusLabel.TextWrapped = true
statusLabel.Font = Enum.Font.Gotham
statusLabel.LayoutOrder = 12
statusLabel.Parent = menuFrame

local function clearApplied()
    for userId in pairs(applied) do applyRemote(tonumber(userId), nil) end
    table.clear(applied)
end

local function leaveRoom()
    pcall(function()
        apiRequest("/v1/sync/leave", {
            placeId = tostring(game.PlaceId),
            jobId = game.JobId,
            actorId = ACTOR_ID,
        })
    end)
end

local function stopSync()
    if syncEnabled then leaveRoom() end
    syncEnabled = false
    lastSnapshotJson = nil
    lastHeartbeat = 0
    clearApplied()
    setButtonState()
end

syncButton.Activated:Connect(function()
    if syncEnabled then
        stopSync()
        setStatus("Avatar Sync is off.")
        return
    end
    if game.JobId == "" then
        setStatus("Join a live Roblox server to use Avatar Sync.")
        return
    end
    if API_BASE:find("YOUR%-WORKER") then
        setStatus("Set your Cloudflare Worker URL in AvatarSyncClient.lua first.")
        return
    end
    syncEnabled = true
    setButtonState()
    setStatus("Connecting to the Avatar Sync relay...")
end)

local stopConnection
stopConnection = stopEvent.Event:Connect(function()
    alive = false
    stopSync()
    if stopConnection then stopConnection:Disconnect() end
end)

task.spawn(function()
    while alive do
        if syncEnabled then
            local ok, result = pcall(function()
                local snapshot = getSnapshot()
                local snapshotJson = HttpService:JSONEncode(snapshot)
                local now = os.clock()
                local shouldPublish = snapshotJson ~= lastSnapshotJson or now - lastHeartbeat >= HEARTBEAT_INTERVAL
                local payload = {
                    placeId = tostring(game.PlaceId),
                    jobId = game.JobId,
                    actorId = ACTOR_ID,
                    displayName = LocalPlayer.DisplayName,
                }
                if shouldPublish then payload.snapshot = snapshot end

                local response = apiRequest("/v1/sync/tick", payload)
                if shouldPublish and response.acceptedSnapshot ~= false then
                    lastSnapshotJson = snapshotJson
                    lastHeartbeat = now
                end

                local seen = {}
                for _, entry in ipairs(response.players or {}) do
                    local userId = tonumber(entry.actorId)
                    if userId and userId ~= LocalPlayer.UserId and type(entry.snapshot) == "table" then
                        local key = tostring(userId)
                        seen[key] = true
                        local target = Players:GetPlayerByUserId(userId)
                        if target then
                            local previous = applied[key]
                            if not previous or previous.updatedAt ~= entry.updatedAt or previous.character ~= target.Character then
                                applyRemote(userId, entry.snapshot)
                                applied[key] = { updatedAt = entry.updatedAt, character = target.Character }
                            end
                        end
                    end
                end

                for userId in pairs(applied) do
                    if not seen[userId] then
                        applyRemote(tonumber(userId), nil)
                        applied[userId] = nil
                    end
                end
                return #((response.players) or {})
            end)

            if ok then
                setStatus("Connected • " .. tostring(result) .. " other Unavatar user(s) found.")
            else
                setStatus("Sync error: " .. tostring(result))
            end
        end
        task.wait(POLL_INTERVAL)
    end
end)

print("Unavatar Avatar Sync loaded. Enable it from the original Unavatar menu.")

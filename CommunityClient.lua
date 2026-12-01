-- Unavatar Community Client
-- Configure API_BASE after deploying community-api. No admin or Discord secrets belong here.

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Controls = PlayerGui:WaitForChild("UnavatarLocalControls", 20)
local ScreenGui = PlayerGui:WaitForChild("UnavatarUI", 20)

if not Controls or not ScreenGui then
    warn("Unavatar Community: core UI controls were not found.")
    return
end

local API_BASE = "https://YOUR-WORKER.workers.dev"
local CLIENT_ID = HttpService:GenerateGUID(false)
local ACTOR_ID = tostring(LocalPlayer.UserId)
local syncEnabled = false
local applied = {}
local panel
local statusLabel

local function setStatus(message)
    if statusLabel and statusLabel.Parent then
        statusLabel.Text = tostring(message)
    end
end

local function encodeEnums(value, depth)
    depth = depth or 0
    if depth > 20 then error("Morph data is nested too deeply.") end
    if typeof(value) == "EnumItem" then
        return tostring(value)
    end
    if type(value) ~= "table" then
        if type(value) == "number" and (value ~= value or math.abs(value) == math.huge) then
            error("Morph contains an invalid number.")
        end
        return value
    end
    local result = {}
    for key, child in pairs(value) do
        if type(key) ~= "string" and type(key) ~= "number" then
            error("Morph contains an unsupported table key.")
        end
        result[key] = encodeEnums(child, depth + 1)
    end
    return result
end

local function getRequestFunction()
    if type(request) == "function" then return request end
    if type(http_request) == "function" then return http_request end
    if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
    return nil
end

local function apiRequest(method, path, body)
    if API_BASE:find("YOUR%-WORKER") then
        error("Set API_BASE in CommunityClient.lua to your deployed Cloudflare Worker URL.")
    end
    local url = API_BASE:gsub("/+$", "") .. path
    local headers = {
        ["Content-Type"] = "application/json",
        ["X-Client-ID"] = CLIENT_ID,
    }
    local requestFunction = getRequestFunction()
    if not requestFunction then
        if method == "GET" then
            local raw = game:HttpGet(url)
            return HttpService:JSONDecode(raw)
        end
        error("This executor does not expose request/http_request for POST requests.")
    end
    local response = requestFunction({
        Url = url,
        Method = method,
        Headers = headers,
        Body = body and HttpService:JSONEncode(body) or "",
    })
    local status = tonumber(response.StatusCode or response.Status or 0) or 0
    local responseBody = response.Body or response.body or ""
    local decoded
    local ok, result = pcall(function() return HttpService:JSONDecode(responseBody) end)
    if ok then decoded = result end
    if status < 200 or status >= 300 then
        error(decoded and decoded.error or ("Community API returned HTTP " .. tostring(status)))
    end
    if not decoded then error("Community API returned invalid JSON.") end
    return decoded
end

local function currentMorphData()
    local getter = Controls:FindFirstChild("GetCurrentMorph")
    if not getter or not getter:IsA("BindableFunction") then
        error("The updated Unavatar core is required for community morphs.")
    end
    local morph = getter:Invoke()
    if type(morph) ~= "table" then error("No active morph is available to export.") end
    return encodeEnums(morph)
end

local function applyRemoteMorph(userId, data)
    local event = Controls:FindFirstChild("ApplyCommunityMorph")
    if event and event:IsA("BindableEvent") then
        event:Fire(userId, data)
    end
end

local function makeButton(parent, label, position, size, callback)
    local button = Instance.new("TextButton")
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(42, 48, 60)
    button.BorderSizePixel = 0
    button.Text = label
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamMedium
    button.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button
    button.Activated:Connect(callback)
    return button
end

local menu = ScreenGui:FindFirstChild("MainFrame")
local menuFrame = menu and menu:FindFirstChild("MenuFrame")
if not menuFrame then
    warn("Unavatar Community: menu frame was not found.")
    return
end

local openButton = makeButton(menuFrame, "🌐 Community", UDim2.new(), UDim2.new(1, -12, 0, 32), function()
    panel.Visible = not panel.Visible
end)
openButton.Name = "CommunityButton"
openButton.LayoutOrder = 11

panel = Instance.new("Frame")
panel.Name = "CommunityPanel"
panel.Size = UDim2.fromOffset(390, 500)
panel.Position = UDim2.new(0.5, -195, 0.5, -250)
panel.BackgroundColor3 = Color3.fromRGB(22, 26, 34)
panel.BorderSizePixel = 0
panel.Visible = false
panel.Parent = ScreenGui
local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 12)
panelCorner.Parent = panel
local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(80, 180, 255)
panelStroke.Thickness = 2
panelStroke.Parent = panel

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, -20, 0, 32)
heading.Position = UDim2.fromOffset(10, 8)
heading.BackgroundTransparency = 1
heading.Text = "Unavatar Community"
heading.TextColor3 = Color3.new(1, 1, 1)
heading.TextSize = 19
heading.Font = Enum.Font.GothamBold
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Parent = panel

statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 34)
statusLabel.Position = UDim2.fromOffset(10, 42)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Set your Worker URL in CommunityClient.lua."
statusLabel.TextColor3 = Color3.fromRGB(190, 200, 215)
statusLabel.TextSize = 12
statusLabel.TextWrapped = true
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = panel

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -20, 0, 30)
searchBox.Position = UDim2.fromOffset(10, 80)
searchBox.BackgroundColor3 = Color3.fromRGB(38, 44, 55)
searchBox.BorderSizePixel = 0
searchBox.PlaceholderText = "Search approved morphs..."
searchBox.Text = ""
searchBox.TextColor3 = Color3.new(1, 1, 1)
searchBox.PlaceholderColor3 = Color3.fromRGB(150, 160, 175)
searchBox.TextSize = 13
searchBox.Font = Enum.Font.Gotham
searchBox.ClearTextOnFocus = false
searchBox.Parent = panel
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)

local nameBox = Instance.new("TextBox")
nameBox.Size = UDim2.new(1, -20, 0, 32)
nameBox.Position = UDim2.fromOffset(10, 118)
nameBox.BackgroundColor3 = Color3.fromRGB(38, 44, 55)
nameBox.BorderSizePixel = 0
nameBox.PlaceholderText = "Name your morph..."
nameBox.Text = ""
nameBox.TextColor3 = Color3.new(1, 1, 1)
nameBox.PlaceholderColor3 = Color3.fromRGB(150, 160, 175)
nameBox.TextSize = 13
nameBox.Font = Enum.Font.Gotham
nameBox.ClearTextOnFocus = false
nameBox.Parent = panel
Instance.new("UICorner", nameBox).CornerRadius = UDim.new(0, 6)

makeButton(panel, "Submit Current Morph", UDim2.fromOffset(10, 158), UDim2.new(0.48, -5, 0, 32), function()
    task.spawn(function()
        local ok, result = pcall(function()
            local data = currentMorphData()
            local name = nameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
            if name == "" then error("Enter a morph name first.") end
            return apiRequest("POST", "/v1/submissions", {
                name = name,
                description = "Community morph submitted through Unavatar.",
                authorName = LocalPlayer.DisplayName,
                data = data,
            })
        end)
        if ok then
            setStatus("Submitted! Your morph is pending moderator approval.")
        else
            setStatus("Submit failed: " .. tostring(result))
        end
    end)
end)

local syncButton
syncButton = makeButton(panel, "Enable Live Sync", UDim2.new(0.52, 5, 0, 158), UDim2.new(0.48, -15, 0, 32), function()
    syncEnabled = not syncEnabled
    syncButton.Text = syncEnabled and "Disable Live Sync" or "Enable Live Sync"
    if not syncEnabled then
        pcall(function()
            apiRequest("POST", "/v1/sync/leave", {
                placeId = tostring(game.PlaceId), jobId = game.JobId, actorId = ACTOR_ID,
            })
        end)
        for userId in pairs(applied) do applyRemoteMorph(userId, nil) end
        table.clear(applied)
        setStatus("Live sync disabled.")
        return
    end
    if game.JobId == "" then
        syncEnabled = false
        syncButton.Text = "Enable Live Sync"
        setStatus("Live sync needs a live Roblox server (JobId is empty here).")
        return
    end
    setStatus("Live sync enabled. Sharing your morph with compatible clients in this server.")
    task.spawn(function()
        local lastPublish = 0
        while syncEnabled do
            local now = os.clock()
            if now - lastPublish >= 60 then
                local published, publishError = pcall(function()
                    apiRequest("POST", "/v1/sync/publish", {
                        placeId = tostring(game.PlaceId),
                        jobId = game.JobId,
                        actorId = ACTOR_ID,
                        displayName = LocalPlayer.DisplayName,
                        data = currentMorphData(),
                    })
                end)
                if not published then setStatus("Sync publish: " .. tostring(publishError)) end
                lastPublish = now
            end

            local polled, result = pcall(function()
                return apiRequest("GET", "/v1/sync/poll?placeId=" .. tostring(game.PlaceId)
                    .. "&jobId=" .. HttpService:UrlEncode(game.JobId)
                    .. "&actorId=" .. HttpService:UrlEncode(ACTOR_ID))
            end)
            if polled and result and type(result.players) == "table" then
                local seen = {}
                for _, entry in ipairs(result.players) do
                    local userId = tonumber(entry.actorId)
                    if userId and type(entry.data) == "table" then
                        seen[tostring(userId)] = true
                        local target = Players:GetPlayerByUserId(userId)
                        if target then
                            local previous = applied[tostring(userId)]
                            if not previous or previous.updatedAt ~= entry.updatedAt or previous.character ~= target.Character then
                                applyRemoteMorph(userId, entry.data)
                                applied[tostring(userId)] = { updatedAt = entry.updatedAt, character = target.Character }
                            end
                        end
                    end
                end
                for userId in pairs(applied) do
                    if not seen[userId] then
                        applyRemoteMorph(userId, nil)
                        applied[userId] = nil
                    end
                end
            elseif not polled then
                setStatus("Sync poll: " .. tostring(result))
            end
            task.wait(4)
        end
    end)
end)

makeButton(panel, "Refresh Library", UDim2.fromOffset(10, 198), UDim2.new(0.48, -5, 0, 30), function()
    task.spawn(function()
        local ok, result = pcall(function()
            return apiRequest("GET", "/v1/morphs?limit=25&q=" .. HttpService:UrlEncode(searchBox.Text))
        end)
        if not ok then
            setStatus("Library error: " .. tostring(result))
            return
        end
        local list = panel:FindFirstChild("MorphList")
        if not list then return end
        for _, child in ipairs(list:GetChildren()) do
            if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
        end
        local y = 0
        for _, morph in ipairs(result.morphs or {}) do
            local item = Instance.new("TextButton")
            item.Size = UDim2.new(1, -8, 0, 38)
            item.Position = UDim2.fromOffset(4, y)
            item.BackgroundColor3 = Color3.fromRGB(42, 48, 60)
            item.BorderSizePixel = 0
            item.Text = tostring(morph.name) .. "  •  by " .. tostring(morph.author_name)
            item.TextColor3 = Color3.new(1, 1, 1)
            item.TextSize = 12
            item.Font = Enum.Font.Gotham
            item.Parent = list
            Instance.new("UICorner", item).CornerRadius = UDim.new(0, 6)
            item.Activated:Connect(function()
                task.spawn(function()
                    local fetched, detail = pcall(function()
                        return apiRequest("GET", "/v1/morphs/" .. tostring(morph.id))
                    end)
                    if not fetched then
                        setStatus("Could not load morph: " .. tostring(detail))
                        return
                    end
                    applyRemoteMorph(LocalPlayer.UserId, detail.morph.data)
                    setStatus("Applied community morph: " .. tostring(detail.morph.name))
                end)
            end)
            y = y + 42
        end
        list.CanvasSize = UDim2.fromOffset(0, y)
        setStatus("Loaded " .. tostring(#(result.morphs or {})) .. " approved morphs.")
    end)
end)

local importBox
makeButton(panel, "Import JSON", UDim2.new(0.52, 5, 0, 198), UDim2.new(0.48, -15, 0, 30), function()
    task.spawn(function()
        local ok, result = pcall(function()
            if importBox.Text == "" then error("Paste a compatible morph JSON object first.") end
            local data = HttpService:JSONDecode(importBox.Text)
            if type(data) ~= "table" then error("Morph JSON must be an object.") end
            applyRemoteMorph(LocalPlayer.UserId, data)
        end)
        if ok then
            setStatus("Imported morph. You can now submit it to the community.")
        else
            setStatus("Import failed: " .. tostring(result))
        end
    end)
end)

importBox = Instance.new("TextBox")
importBox.Size = UDim2.new(1, -20, 0, 68)
importBox.Position = UDim2.fromOffset(10, 236)
importBox.BackgroundColor3 = Color3.fromRGB(38, 44, 55)
importBox.BorderSizePixel = 0
importBox.PlaceholderText = "Advanced: paste Unavatar-compatible morph JSON here..."
importBox.Text = ""
importBox.TextColor3 = Color3.new(1, 1, 1)
importBox.PlaceholderColor3 = Color3.fromRGB(150, 160, 175)
importBox.TextSize = 10
importBox.Font = Enum.Font.Code
importBox.TextWrapped = true
importBox.TextXAlignment = Enum.TextXAlignment.Left
importBox.TextYAlignment = Enum.TextYAlignment.Top
importBox.MultiLine = true
importBox.ClearTextOnFocus = false
importBox.Parent = panel
Instance.new("UICorner", importBox).CornerRadius = UDim.new(0, 6)

local morphList = Instance.new("ScrollingFrame")
morphList.Name = "MorphList"
morphList.Size = UDim2.new(1, -20, 1, -350)
morphList.Position = UDim2.fromOffset(10, 312)
morphList.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
morphList.BorderSizePixel = 0
morphList.ScrollBarThickness = 5
morphList.CanvasSize = UDim2.new()
morphList.Parent = panel
Instance.new("UICorner", morphList).CornerRadius = UDim.new(0, 7)

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = morphList

print("Unavatar Community client loaded. Configure API_BASE before using online features.")

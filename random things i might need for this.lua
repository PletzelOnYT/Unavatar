-- Clean Loader for Advanced Neko Script V.2
-- This runs the ORIGINAL script exactly as the author made it, 
-- ensuring all buttons, hide/show features, and animations work perfectly.

local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching original script...")
local source = game:HttpGet(url)

-- 1. Clean up any broken UIs from previous failed executions
local player = game.Players.LocalPlayer
local playerGui = player:FindFirstChild("PlayerGui")
if playerGui then
    if playerGui:FindFirstChild("NekoMobileUI") then playerGui.NekoMobileUI:Destroy() end
    if playerGui:FindFirstChild("RoClothesModUI") then playerGui.RoClothesModUI:Destroy() end
end

-- 2. Execute the ORIGINAL script without modifying its internal logic
print("[Neko Loader] Executing original script...")
local success, err = pcall(function()
    loadstring(source)()
end)

if not success then
    warn("[Neko Loader] Execution failed: " .. tostring(err))
else
    print("[Neko Loader] Script loaded successfully! All original buttons and animations are intact.")
end

-- 3. Safety Net: A tiny button in the top-left to force-show the UI if it ever gets stuck hidden
local forceShowBtn = Instance.new("TextButton")
forceShowBtn.Size = UDim2.new(0, 45, 0, 45)
forceShowBtn.Position = UDim2.new(0, 10, 0, 10)
forceShowBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
forceShowBtn.TextColor3 = Color3.fromRGB(255, 170, 200)
forceShowBtn.Text = "▲"
forceShowBtn.Font = Enum.Font.GothamBold
forceShowBtn.TextSize = 22
forceShowBtn.ZIndex = 100
forceShowBtn.AutoButtonColor = true
forceShowBtn.Parent = playerGui or game:GetService("CoreGui")

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = forceShowBtn

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 150, 200)
stroke.Thickness = 2
stroke.Parent = forceShowBtn

forceShowBtn.MouseButton1Click:Connect(function()
    local pg = game.Players.LocalPlayer:FindFirstChild("PlayerGui")
    if pg then
        local nekoUI = pg:FindFirstChild("NekoMobileUI")
        if nekoUI then
            local panel = nekoUI:FindFirstChild("Panel")
            local showBtn = nekoUI:FindFirstChild("ShowUI")
            if panel and showBtn then
                -- Force the original tween to show the panel
                local TweenService = game:GetService("TweenService")
                TweenService:Create(panel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.025, 0, 1, -190)
                }):Play()
                
                task.delay(0.35, function()
                    showBtn.Visible = false
                    local hideBtn = panel:FindFirstChild("HideUI")
                    if hideBtn then hideBtn.Visible = true end
                end)
                print("[Neko Loader] UI forced to show!")
            end
        else
            print("[Neko Loader] Original UI not found. The script may have failed to load.")
        end
    end
end)

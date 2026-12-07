-- Advanced Neko Script V.2 - Bulletproof Post-Creation UI Hook
local url = "https://gist.githubusercontent.com/bakeman333/1af0112e4f65d2514d145a5929f141a5/raw/233542546ce7a912d74a259f176d3d02771e397a/gistfile1.txt"

print("[Neko Loader] Fetching original script...")
local source = game:HttpGet(url)

-- 1. Execute the original script EXACTLY as the author wrote it. 
-- No text replacement, no gsub. This guarantees your character, animations, and songs will NOT break.
print("[Neko Loader] Executing original script (untouched)...")
local success, err = pcall(function()
    loadstring(source)()
end)

if not success then
    warn("[Neko Loader] Original script failed to load: " .. tostring(err))
    return
end

print("[Neko Loader] Script loaded. Waiting for UI to generate...")

-- 2. Wait for the original UI to be created by the script
local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui", 10)
local nekoUI = PlayerGui:WaitForChild("NekoMobileUI", 10)

if nekoUI then
    print("[Neko Loader] UI found. Modifying to 2-column circular grid...")
    
    local panel = nekoUI:FindFirstChild("Panel")
    if panel then
        -- Hide the original massive panel background and title
        panel.BackgroundTransparency = 1
        for _, child in ipairs(panel:GetChildren()) do
            if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("UIStroke") or child:IsA("UICorner") then
                child:Destroy()
            end
        end

        -- Find the grid containing the buttons
        local grid = panel:FindFirstChildOfClass("Frame")
        if grid then
            -- Move grid to ScreenGui so it's independent of the panel
            grid.Parent = nekoUI
            grid.BackgroundTransparency = 1
            grid.Size = UDim2.new(0, 140, 0, 220)
            -- Position: Left of the jump button, not covering it
            grid.Position = UDim2.new(1, -230, 1, -230) 

            -- Remove original layout
            local layout = grid:FindFirstChildOfClass("UIGridLayout")
            if layout then layout:Destroy() end

            -- Configuration for our 2-column circular buttons
            local buttonConfig = {
                ["ATTACK"]    = {icon = "⚔️", text = "ATK",   color = Color3.fromRGB(255, 100, 150), x = 5,  y = 5,   flowers = false},
                ["CLAWS"]     = {icon = "🐾", text = "CLAWS", color = Color3.fromRGB(200, 100, 255), x = 70, y = 5,   flowers = false},
                ["LAY"]       = {icon = "🛏️", text = "LAY",   color = Color3.fromRGB(100, 180, 255), x = 5,  y = 70,  flowers = false},
                ["NAKED"]     = {icon = "🌸", text = "NUDE",  color = Color3.fromRGB(255, 150, 180), x = 70, y = 70,  flowers = true},
                ["TAUNT"]     = {icon = "😊", text = "TAUNT", color = Color3.fromRGB(255, 200, 100), x = 5,  y = 135, flowers = false},
                ["MUSIC"]     = {icon = "♪",  text = "MUSIC", color = Color3.fromRGB(100, 220, 180), x = 70, y = 135, flowers = false},
                ["NEXT SONG"] = {icon = "⏭", text = "NEXT",  color = Color3.fromRGB(180, 120, 255), x = 35, y = 200, flowers = false}
            }

            -- Modify each button to match the Roblox jump button style
            for _, btn in ipairs(grid:GetChildren()) do
                if btn:IsA("TextButton") then
                    local config = buttonConfig[btn.Name]
                    if config then
                        -- Reset size and position for 2-column grid
                        btn.Size = UDim2.new(0, 60, 0, 60)
                        btn.Position = UDim2.new(0, config.x, 0, config.y)
                        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                        btn.BackgroundTransparency = 0.3
                        btn.Text = config.icon .. "\n" .. config.text
                        btn.TextColor3 = config.color
                        btn.TextSize = 11
                        btn.Font = Enum.Font.GothamBold
                        btn.AutoButtonColor = true

                        -- Add perfect circle shape
                        if not btn:FindFirstChildOfClass("UICorner") then
                            local corner = Instance.new("UICorner")
                            corner.CornerRadius = UDim.new(1, 0)
                            corner.Parent = btn
                        end

                        -- Add white outline like the jump button
                        if not btn:FindFirstChildOfClass("UIStroke") then
                            local stroke = Instance.new("UIStroke")
                            stroke.Color = Color3.fromRGB(255, 255, 255)
                            stroke.Thickness = 2
                            stroke.Transparency = 0.4
                            stroke.Parent = btn
                        end

                        -- Add hanging flower vines to the NUDE button (top 1/4)
                        if config.flowers and not btn:FindFirstChild("FlowerFrame") then
                            local flowerFrame = Instance.new("Frame")
                            flowerFrame.Name = "FlowerFrame"
                            flowerFrame.Size = UDim2.new(1, 0, 0.25, 0) -- Top 25% of button
                            flowerFrame.Position = UDim2.new(0, 0, 0, 0)
                            flowerFrame.BackgroundTransparency = 1
                            flowerFrame.ClipsDescendants = true
                            flowerFrame.Parent = btn

                            for i = 1, 4 do
                                -- Green hanging vine
                                local vine = Instance.new("Frame")
                                vine.Size = UDim2.new(0, 2, 0.6, 0)
                                vine.Position = UDim2.new((i-1)*0.25 + 0.1, 0, 0, 0)
                                vine.BackgroundColor3 = Color3.fromRGB(100, 180, 100)
                                vine.BorderSizePixel = 0
                                vine.Parent = flowerFrame

                                -- Pink flower
                                local flower = Instance.new("TextLabel")
                                flower.Size = UDim2.new(0, 14, 0, 14)
                                flower.Position = UDim2.new((i-1)*0.25 + 0.1, -7, 0.5, -7)
                                flower.BackgroundTransparency = 1
                                flower.Text = "🌸"
                                flower.TextColor3 = Color3.fromRGB(255, 180, 200)
                                flower.TextSize = 14
                                flower.Font = Enum.Font.GothamBold
                                flower.Parent = flowerFrame
                            end
                        end
                    else
                        btn:Destroy() -- Remove any extra buttons not in our config
                    end
                end
            end
            print("[Neko Loader] UI successfully modified! All buttons should work perfectly.")
        end
    end
else
    warn("[Neko Loader] Could not find NekoMobileUI. The script may have failed to load.")
end

local URL = " https://gist.githubusercontent.com/bakeman333/2aec315aeed96f0d44a1516fe773e9cb/raw/131a61f6c2d837aeb78bf0e2ff85229504923e8e/gistfile1.txt "

local Players = game : GetService ( " Players " )
local player = Players . LocalPlayer
local parent = player : WaitForChild ( " PlayerGui " )

local old = parent : FindFirstChild ( " CatalogLoader " )
if old then old : Destroy () end

local gui = Instance . new ( " ScreenGui " )
gui . Name = " CatalogLoader "
gui . ResetOnSpawn = false
gui . DisplayOrder = 999
gui . Parent = parent

local button = Instance . new ( " TextButton " )
button . Size = UDim2 . fromOffset ( 180 , 50 )
button . Position = UDim2 . new ( 0.5 , - 90 , 0.2 , 0 )
button . BackgroundColor3 = Color3 . fromRGB ( 35 , 35 , 45 )
button . TextColor3 = Color3 . fromRGB ( 255 , 255 , 255 )
button . TextSize = 17
button . Font = Enum . Font . GothamBold
button . Text = " Load Catalog "
button . Parent = gui

Instance . new ( " UICorner " , button ). CornerRadius =
UDim . new ( 0 , 12 )

local status = Instance . new ( " TextLabel " )
status . Size = UDim2 . new ( 0.9 , 0 , 0 , 90 )
status . Position = UDim2 . new ( 0.05 , 0 , 0.2 , 55 )
status . BackgroundTransparency = 1
status . TextColor3 = Color3 . new ( 1 , 1 , 1 )
status . TextStrokeTransparency = 0.4
status . TextWrapped = true
status . TextSize = 14
status . Text = " Ready. Remote script unverified. "
status . Parent = gui

local busy = false

button . Activated : Connect ( function ()
if busy then return end
busy = true

status . Text = " Downloading... "

local ok , err = pcall ( function ()
local source = game : HttpGet ( URL )

status . Text = " Compiling " .. # source .. " bytes... "

local fn , compileError = loadstring ( source )

if not fn then
error ( compileError or " Compilation failed " )
end

status . Text = " Executing... "
fn ()
status . Text = " Script returned successfully. "
end )

if not ok then
status . Text = tostring ( err )
warn ( " [CatalogLoader] " , err )
end

busy = false

print ( " [CatalogLoader] UI initialized " )

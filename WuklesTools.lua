-- Wükle's logger
local TweenService = game:GetService("TweenService")
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseBtn = Instance.new("TextButton")
local MinBtn = Instance.new("TextButton")
local RefreshBtn = Instance.new("TextButton")
local SearchBar = Instance.new("TextBox")
local ContentFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "WuklesLogger"

local function round(obj, amount)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, amount or 12)
    c.Parent = obj
end

-- Main Window setup for animation
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -300)
MainFrame.Size = UDim2.new(0, 0, 0, 0) -- Начинаем с нуля для анимации
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
round(MainFrame, 15)

-- АНИМАЦИЯ ОТКРЫТИЯ
MainFrame:TweenSize(UDim2.new(0, 520, 0, 600), "Out", "Quart", 0.5, true)

-- Top Bar
TopBar.Size = UDim2.new(1, 0, 0, 50)
TopBar.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
TopBar.Parent = MainFrame
round(TopBar, 15)

Title.Size = UDim2.new(1, -160, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.Text = "Wükle's logger"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 28
Title.Parent = TopBar

-- Close Button with Animation
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Position = UDim2.new(1, -50, 0, 5)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 24
CloseBtn.Parent = TopBar
round(CloseBtn, 10)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame:TweenSize(UDim2.new(0, 0, 0, 0), "In", "Quart", 0.4, true)
    wait(0.4)
    ScreenGui:Destroy()
end)

-- Minimize Animation
local minimized = false
MinBtn.Size = UDim2.new(0, 40, 0, 40)
MinBtn.Position = UDim2.new(1, -95, 0, 5)
MinBtn.Text = "-"
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
MinBtn.TextColor3 = Color3.new(1, 1, 1)
MinBtn.Font = Enum.Font.SourceSansBold
MinBtn.TextSize = 30
MinBtn.Parent = TopBar
round(MinBtn, 10)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    local goalSize = minimized and UDim2.new(0, 520, 0, 50) or UDim2.new(0, 520, 0, 600)
    TweenService:Create(MainFrame, TweenInfo.new(0.4), {Size = goalSize}):Play()
end)

-- Refresh
RefreshBtn.Size = UDim2.new(1, -30, 0, 50)
RefreshBtn.Position = UDim2.new(0, 15, 0, 65)
RefreshBtn.Text = "REFRESH ALL PLAYERS"
RefreshBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 80)
RefreshBtn.TextColor3 = Color3.new(1, 1, 1)
RefreshBtn.Font = Enum.Font.SourceSansBold
RefreshBtn.TextSize = 24
RefreshBtn.Parent = MainFrame
round(RefreshBtn, 12)

-- Search
SearchBar.Size = UDim2.new(1, -30, 0, 45)
SearchBar.Position = UDim2.new(0, 15, 0, 125)
SearchBar.PlaceholderText = "SEARCH BY NAME OR DISPLAY NAME..."
SearchBar.Text = ""
SearchBar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
SearchBar.TextColor3 = Color3.new(1, 1, 1)
SearchBar.Font = Enum.Font.SourceSansBold
SearchBar.TextSize = 20
SearchBar.Parent = MainFrame
round(SearchBar, 12)

-- List
ContentFrame.Size = UDim2.new(1, 0, 1, -185)
ContentFrame.Position = UDim2.new(0, 0, 0, 185)
ContentFrame.BackgroundTransparency = 1
ContentFrame.BorderSizePixel = 0
ContentFrame.ScrollBarThickness = 10
ContentFrame.Parent = MainFrame

UIListLayout.Parent = ContentFrame
UIListLayout.Padding = UDim.new(0, 12)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function getFullPath(obj)
    local p = obj.Name
    local cur = obj.Parent
    while cur and cur ~= game do
        p = cur.Name .. " > " .. p
        cur = cur.Parent
    end
    return p
end

local function addEntry(id, obj, player)
    local displayName = player.DisplayName
    local userName = player.Name
    
    local Entry = Instance.new("Frame")
    Entry.Size = UDim2.new(0, 480, 0, 185)
    Entry.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Entry.Name = (displayName .. " " .. userName):lower() -- Для поиска по обоим именам
    Entry.Parent = ContentFrame
    round(Entry, 15)

    local AssetImg = Instance.new("ImageLabel")
    AssetImg.Size = UDim2.new(0, 140, 0, 140)
    AssetImg.Position = UDim2.new(0, 15, 0, 22)
    AssetImg.Image = "rbxassetid://" .. id
    AssetImg.ScaleType = Enum.ScaleType.Fit
    AssetImg.BackgroundTransparency = 1
    AssetImg.Parent = Entry

    local Info = Instance.new("TextLabel")
    Info.Size = UDim2.new(1, -180, 0, 110)
    Info.Position = UDim2.new(0, 165, 0, 10)
    Info.Text = "NAME: " .. displayName .. "\n(@ " .. userName .. ")\nPATH: " .. getFullPath(obj) .. "\nID: " .. id
    Info.TextColor3 = Color3.fromRGB(0, 255, 170)
    Info.TextSize = 17
    Info.TextWrapped = true
    Info.TextXAlignment = Enum.TextXAlignment.Left
    Info.BackgroundTransparency = 1
    Info.Font = Enum.Font.SourceSansBold
    Info.Parent = Entry

    local Copy = Instance.new("TextButton")
    Copy.Size = UDim2.new(0, 145, 0, 45)
    Copy.Position = UDim2.new(0, 165, 0, 130)
    Copy.Text = "COPY ID"
    Copy.BackgroundColor3 = Color3.fromRGB(0, 130, 240)
    Copy.TextColor3 = Color3.new(1, 1, 1)
    Copy.Font = Enum.Font.SourceSansBold
    Copy.TextSize = 20 -- Увеличен шрифт
    Copy.Parent = Entry
    round(Copy, 10)
    Copy.MouseButton1Click:Connect(function() setclipboard(id) Copy.Text = "OK!" wait(0.5) Copy.Text = "COPY ID" end)

    local TeleBtn = Instance.new("TextButton")
    TeleBtn.Size = UDim2.new(0, 145, 0, 45)
    TeleBtn.Position = UDim2.new(0, 320, 0, 130)
    TeleBtn.Text = "TELEPORT"
    TeleBtn.BackgroundColor3 = Color3.fromRGB(180, 130, 0)
    TeleBtn.TextColor3 = Color3.new(1, 1, 1)
    TeleBtn.Font = Enum.Font.SourceSansBold
    TeleBtn.TextSize = 20 -- Увеличен шрифт
    TeleBtn.Parent = Entry
    round(TeleBtn, 10)

    TeleBtn.MouseButton1Click:Connect(function()
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0))
            TeleBtn.Text = "READY!"
            wait(0.5)
            TeleBtn.Text = "TELEPORT"
        end
    end)
end

local function doRefresh()
    for _, v in ipairs(ContentFrame:GetChildren()) do if v:IsA("Frame") then v:Destroy() end end
    for _, player in ipairs(game.Players:GetPlayers()) do
        local character = player.Character or workspace:FindFirstChild(player.Name)
        if character and character:FindFirstChild("Head") then
            for _, asset in ipairs(character.Head:GetDescendants()) do
                local id = nil
                if asset:IsA("ImageLabel") or asset:IsA("ImageButton") then id = asset.Image:match("%d+")
                elseif asset:IsA("Decal") or asset:IsA("Texture") then id = asset.Texture:match("%d+") end
                if id then addEntry(id, asset, player) end
            end
        end
    end
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 20)
end

SearchBar:GetPropertyChangedSignal("Text"):Connect(function()
    local search = SearchBar.Text:lower()
    for _, child in ipairs(ContentFrame:GetChildren()) do
        if child:IsA("Frame") then child.Visible = child.Name:find(search) end
    end
end)

RefreshBtn.MouseButton1Click:Connect(doRefresh)
doRefresh()
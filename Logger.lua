local TweenService = game:GetService("TweenService")
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local AuthFrame = Instance.new("Frame")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "WuklesLoggerAuth"

local function round(obj, amount)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, amount or 12)
    c.Parent = obj
end

-------------------------------------------------------
-- AUTH SYSTEM SETUP
-------------------------------------------------------
AuthFrame.Name = "AuthFrame"
AuthFrame.Parent = ScreenGui
AuthFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
AuthFrame.Position = UDim2.new(0.5, -160, 0.5, -135)
AuthFrame.Size = UDim2.new(0, 320, 0, 270)
AuthFrame.Active = true
AuthFrame.Draggable = true
round(AuthFrame, 15)

local AuthClose = Instance.new("TextButton", AuthFrame)
AuthClose.Size = UDim2.new(0, 30, 0, 30)
AuthClose.Position = UDim2.new(1, -35, 0, 5)
AuthClose.Text = "X"
AuthClose.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
AuthClose.TextColor3 = Color3.new(1, 1, 1)
AuthClose.Font = Enum.Font.SourceSansBold
AuthClose.TextSize = 18
round(AuthClose, 8)
AuthClose.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local AuthTitle = Instance.new("TextLabel", AuthFrame)
AuthTitle.Size = UDim2.new(1, 0, 0, 50)
AuthTitle.Text = "AUTHORIZATION"
AuthTitle.TextColor3 = Color3.new(1, 1, 1)
AuthTitle.Font = Enum.Font.SourceSansBold
AuthTitle.TextSize = 24
AuthTitle.BackgroundTransparency = 1

local KeyInput = Instance.new("TextBox", AuthFrame)
KeyInput.Size = UDim2.new(0.85, 0, 0, 45)
KeyInput.Position = UDim2.new(0.075, 0, 0.22, 0)
KeyInput.PlaceholderText = "Enter Key"
KeyInput.Text = ""
KeyInput.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
KeyInput.TextColor3 = Color3.new(1, 1, 1)
KeyInput.Font = Enum.Font.SourceSans
KeyInput.TextSize = 20
round(KeyInput, 10)

local LoginBtn = Instance.new("TextButton", AuthFrame)
LoginBtn.Size = UDim2.new(0.85, 0, 0, 45)
LoginBtn.Position = UDim2.new(0.075, 0, 0.42, 0)
LoginBtn.Text = "LOGIN"
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 80)
LoginBtn.TextColor3 = Color3.new(1, 1, 1)
LoginBtn.Font = Enum.Font.SourceSansBold
LoginBtn.TextSize = 22
round(LoginBtn, 10)

-- Контакты
local ContactFrame = Instance.new("Frame", AuthFrame)
ContactFrame.Size = UDim2.new(1, 0, 0, 80)
ContactFrame.Position = UDim2.new(0, 0, 0.62, 0)
ContactFrame.BackgroundTransparency = 1

local function createContact(yPos, text, nick)
    local label = Instance.new("TextLabel", ContactFrame)
    label.Size = UDim2.new(1, 0, 0, 20)
    label.Position = UDim2.new(0, 0, 0, yPos)
    label.RichText = true
    label.Text = text .. " <font color='rgb(255,255,255)'><b>" .. nick .. "</b></font>"
    label.TextColor3 = Color3.fromRGB(180, 180, 180)
    label.Font = Enum.Font.SourceSans
    label.TextSize = 14
    label.BackgroundTransparency = 1

    local btn = Instance.new("TextButton", label)
    btn.Size = UDim2.new(0, 80, 1, 0)
    btn.Position = UDim2.new(0.5, 30, 0, 0) -- Точное наложение на ник
    btn.BackgroundTransparency = 1
    btn.Text = ""
    
    btn.MouseButton1Click:Connect(function()
        setclipboard(nick)
        label.Text = text .. " <font color='rgb(0,255,0)'><b>" .. nick .. "</b></font>"
        task.wait(0.6)
        label.Text = text .. " <font color='rgb(255,255,255)'><b>" .. nick .. "</b></font>"
    end)
    
    -- Визуальный отклик при наведении
    btn.MouseEnter:Connect(function() label.TextTransparency = 0.3 end)
    btn.MouseLeave:Connect(function() label.TextTransparency = 0 end)
end

createContact(5, "dm me for key in discord:", "w8kl8")
createContact(25, "or Telegram:", "Xiojia")

local Hint = Instance.new("TextLabel", ContactFrame)
Hint.Size = UDim2.new(1, 0, 0, 20)
Hint.Position = UDim2.new(0, 0, 0, 50)
Hint.Text = "click on username to copy"
Hint.TextColor3 = Color3.fromRGB(110, 110, 110)
Hint.Font = Enum.Font.SourceSansItalic
Hint.TextSize = 13
Hint.BackgroundTransparency = 1

-------------------------------------------------------
-- Main code
-------------------------------------------------------
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseBtn = Instance.new("TextButton")
local MinBtn = Instance.new("TextButton")
local RefreshBtn = Instance.new("TextButton")
local SearchBar = Instance.new("TextBox")
local ContentFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -300)
MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Visible = false
round(MainFrame, 15)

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

RefreshBtn.Size = UDim2.new(1, -30, 0, 50)
RefreshBtn.Position = UDim2.new(0, 15, 0, 65)
RefreshBtn.Text = "REFRESH ALL PLAYERS"
RefreshBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 80)
RefreshBtn.TextColor3 = Color3.new(1, 1, 1)
RefreshBtn.Font = Enum.Font.SourceSansBold
RefreshBtn.TextSize = 24
RefreshBtn.Parent = MainFrame
round(RefreshBtn, 12)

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
    Entry.Name = (displayName .. " " .. userName):lower()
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
    Copy.TextSize = 20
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
    TeleBtn.TextSize = 20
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
end

SearchBar:GetPropertyChangedSignal("Text"):Connect(function()
    local search = SearchBar.Text:lower()
    for _, child in ipairs(ContentFrame:GetChildren()) do
        if child:IsA("Frame") then child.Visible = child.Name:find(search) end
    end
end)

RefreshBtn.MouseButton1Click:Connect(doRefresh)

-------------------------------------------------------
-- AUTH LOGIC
-------------------------------------------------------
LoginBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == "Wükles2026" then
        AuthFrame:TweenPosition(UDim2.new(0.5, -160, 0.5, -600), "In", "Quart", 0.5, true)
        wait(0.5)
        AuthFrame.Visible = false
        MainFrame.Visible = true
        MainFrame:TweenSize(UDim2.new(0, 520, 0, 600), "Out", "Quart", 0.5, true)
        doRefresh()
    else
        LoginBtn.Text = "WRONG KEY"
        LoginBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        wait(1)
        LoginBtn.Text = "LOGIN"
        LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 80)
    end
end)
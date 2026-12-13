
-- TOP STORE PREMIUM UI
-- LocalScript | Roblox Studio

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local Theme = {
    Background = Color3.fromRGB(12, 14, 22),
    Sidebar = Color3.fromRGB(17, 20, 31),
    Panel = Color3.fromRGB(23, 27, 41),
    Element = Color3.fromRGB(31, 37, 54),
    Accent = Color3.fromRGB(0, 170, 255),
    Text = Color3.fromRGB(240, 244, 255),
    Muted = Color3.fromRGB(135, 146, 170),
    Green = Color3.fromRGB(55, 220, 145)
}

local Config = {
    MenuKey = Enum.KeyCode.F1,
    FlyKey = Enum.KeyCode.G,
    NoclipKey = Enum.KeyCode.N,
    FlySpeed = 65
}

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 9)
    c.Parent = obj
end

local function Stroke(obj, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0.5
    s.Thickness = 1
    s.Parent = obj
end

local function Tween(obj, properties, duration)
    TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    ):Play()
end

local GUI = Instance.new("ScreenGui")
GUI.Name = "TOPSTORE_PREMIUM"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(720, 465)
Main.Position = UDim2.new(0.5, -360, 0.5, -232)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
Main.Parent = GUI
Corner(Main, 14)
Stroke(Main, Theme.Accent, 0.65)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 175, 1, 0)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Corner(Sidebar, 14)

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(1, -25, 0, 65)
Logo.Position = UDim2.fromOffset(15, 10)
Logo.BackgroundTransparency = 1
Logo.Text = "TOP STORE"
Logo.TextColor3 = Theme.Accent
Logo.TextSize = 22
Logo.Font = Enum.Font.GothamBlack
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = Sidebar

local SubLogo = Instance.new("TextLabel")
SubLogo.Position = UDim2.fromOffset(16, 57)
SubLogo.Size = UDim2.new(1, -20, 0, 20)
SubLogo.BackgroundTransparency = 1
SubLogo.Text = "PREMIUM CONTROL PANEL"
SubLogo.TextColor3 = Theme.Muted
SubLogo.TextSize = 9
SubLogo.Font = Enum.Font.GothamBold
SubLogo.TextXAlignment = Enum.TextXAlignment.Left
SubLogo.Parent = Sidebar

local Navigation = Instance.new("Frame")
Navigation.Position = UDim2.fromOffset(10, 100)
Navigation.Size = UDim2.new(1, -20, 1, -115)
Navigation.BackgroundTransparency = 1
Navigation.Parent = Sidebar

local NavLayout = Instance.new("UIListLayout")
NavLayout.Padding = UDim.new(0, 8)
NavLayout.Parent = Navigation

local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(190, 15)
Content.Size = UDim2.new(1, -205, 1, -30)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundTransparency = 1
Header.Text = "Dashboard"
Header.TextColor3 = Theme.Text
Header.TextSize = 23
Header.Font = Enum.Font.GothamBold
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Content

local Pages = {}
local ActivePage = nil

local function CreatePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Position = UDim2.fromOffset(0, 55)
    page.Size = UDim2.new(1, 0, 1, -55)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Theme.Accent
    page.Visible = false
    page.CanvasSize = UDim2.new()
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 12)
    layout.Parent = page

    Pages[name] = page
    return page
end

local function ShowPage(name)
    if not Pages[name] then return end

    if ActivePage then
        Pages[ActivePage].Visible = false
    end

    ActivePage = name
    Pages[name].Visible = true
    Header.Text = name

    for _, item in ipairs(Navigation:GetChildren()) do
        if item:IsA("TextButton") then
            Tween(item, {
                BackgroundColor3 = item.Name == name and Theme.Element or Theme.Sidebar
            })
        end
    end
end

local function AddTab(name, icon)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Theme.Sidebar
    button.Text = icon .. "   " .. name
    button.TextColor3 = Theme.Text
    button.TextSize = 13
    button.Font = Enum.Font.GothamSemibold
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.AutoButtonColor = false
    button.Parent = Navigation
    Corner(button, 8)

    button.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)

    button.MouseEnter:Connect(function()
        if ActivePage ~= name then
            Tween(button, {BackgroundColor3 = Theme.Element})
        end
    end)

    button.MouseLeave:Connect(function()
        if ActivePage ~= name then
            Tween(button, {BackgroundColor3 = Theme.Sidebar})
        end
    end)
end

local function Section(page, name)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -5, 0, 28)
    label.BackgroundTransparency = 1
    label.Text = string.upper(name)
    label.TextColor3 = Theme.Accent
    label.TextSize = 11
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = page
end

local function Card(page, name, description)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -5, 0, 65)
    card.BackgroundColor3 = Theme.Panel
    card.BorderSizePixel = 0
    card.Parent = page
    Corner(card, 9)

    local title = Instance.new("TextLabel")
    title.Position = UDim2.fromOffset(13, 8)
    title.Size = UDim2.new(1, -100, 0, 23)
    title.BackgroundTransparency = 1
    title.Text = name
    title.TextColor3 = Theme.Text
    title.TextSize = 13
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = card

    local desc = Instance.new("TextLabel")
    desc.Position = UDim2.fromOffset(13, 32)
    desc.Size = UDim2.new(1, -100, 0, 20)
    desc.BackgroundTransparency = 1
    desc.Text = description
    desc.TextColor3 = Theme.Muted
    desc.TextSize = 10
    desc.Font = Enum.Font.Gotham
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.Parent = card

    return card
end

local function Toggle(page, name, description)
    local card = Card(page, name, description)
    local enabled = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(48, 25)
    button.Position = UDim2.new(1, -62, 0.5, -12)
    button.BackgroundColor3 = Theme.Element
    button.Text = "OFF"
    button.TextColor3 = Theme.Muted
    button.TextSize = 10
    button.Font = Enum.Font.GothamBold
    button.Parent = card
    Corner(button, 7)

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = enabled and "ON" or "OFF"
        Tween(button, {
            BackgroundColor3 = enabled and Theme.Accent or Theme.Element
        })
    end)

    return button
end

local function Keybind(page, name, keyName)
    local card = Card(page, name, "Click to change keyboard shortcut")
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(75, 27)
    button.Position = UDim2.new(1, -90, 0.5, -13)
    button.BackgroundColor3 = Theme.Element
    button.Text = Config[keyName].Name
    button.TextColor3 = Theme.Text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 11
    button.Parent = card
    Corner(button, 6)

    local waiting = false

    button.MouseButton1Click:Connect(function()
        waiting = true
        button.Text = "PRESS KEY"
        button.TextColor3 = Theme.Accent
    end)

    UIS.InputBegan:Connect(function(input)
        if waiting and input.UserInputType == Enum.UserInputType.Keyboard then
            Config[keyName] = input.KeyCode
            button.Text = input.KeyCode.Name
            button.TextColor3 = Theme.Text
            waiting = false
        end
    end)
end

local Dashboard = CreatePage("Dashboard")
local Movement = CreatePage("Movement")
local Visuals = CreatePage("Visuals")
local Settings = CreatePage("Settings")

AddTab("Dashboard", "◆")
AddTab("Movement", "➤")
AddTab("Visuals", "◈")
AddTab("Settings", "⚙")

Section(Dashboard, "Session Overview")
Card(Dashboard, "Player", Player.Name)
Card(Dashboard, "Interface", "TOP STORE Premium")
Card(Dashboard, "Version", "3.0 Premium UI")

Section(Movement, "Movement Controls")
Toggle(Movement, "Fly", "Flight control")
Toggle(Movement, "Noclip", "Collision control")

Section(Movement, "Movement Settings")

local speedCard = Card(Movement, "Fly Speed", "Adjust movement speed")
local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.fromOffset(70, 28)
speedBox.Position = UDim2.new(1, -85, 0.5, -14)
speedBox.BackgroundColor3 = Theme.Element
speedBox.TextColor3 = Theme.Text
speedBox.Text = tostring(Config.FlySpeed)
speedBox.Font = Enum.Font.GothamBold
speedBox.TextSize = 12
speedBox.Parent = speedCard
Corner(speedBox, 6)

speedBox.FocusLost:Connect(function()
    Config.FlySpeed = math.clamp(tonumber(speedBox.Text) or 65, 10, 200)
    speedBox.Text = tostring(Config.FlySpeed)
end)

Section(Visuals, "Player Visuals")
Toggle(Visuals, "Box ESP", "Character outline")
Toggle(Visuals, "Health Bar", "Player health display")
Toggle(Visuals, "Player Names", "Display player names")
Toggle(Visuals, "Distance", "Show player distance")
Toggle(Visuals, "Skeleton", "Character skeleton")
Toggle(Visuals, "Radar", "Nearby player radar")

Section(Settings, "Keyboard Shortcuts")
Keybind(Settings, "Menu Toggle", "MenuKey")
Keybind(Settings, "Fly Toggle", "FlyKey")
Keybind(Settings, "Noclip Toggle", "NoclipKey")

Section(Settings, "Interface")
Card(Settings, "Menu Toggle", "Default shortcut: F1")
Card(Settings, "Theme", "Dark / Neon Blue")

ShowPage("Dashboard")

-- Dragging
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UIS.InputBegan:Connect(function(input, processed)
    if input.UserInputType == Enum.UserInputType.Keyboard
        and input.KeyCode == Config.MenuKey then

        Main.Visible = not Main.Visible
    end
end)

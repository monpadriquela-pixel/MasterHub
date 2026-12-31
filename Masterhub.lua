
--[[
    MASTER HUB V1
    FORSAKEN EDITION

    Made by MasteryV2 (@L10S3XP)
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- EXPERIENCE CHECK
local FORSAKEN_UNIVERSE_ID = 6331902150

if game.GameId ~= FORSAKEN_UNIVERSE_ID then
    Player:Kick("Master Hub v1 only works in FORSAKEN!")
    return
end

-- REMOVE OLD GUI
local OldGui = PlayerGui:FindFirstChild("MasterHubV1")
if OldGui then
    OldGui:Destroy()
end

-- COLORS
local Background = Color3.fromRGB(17, 19, 29)
local Panel = Color3.fromRGB(25, 28, 41)
local Accent = Color3.fromRGB(92, 115, 255)
local TextColor = Color3.fromRGB(240, 242, 255)

-- SCREEN GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MasterHubV1"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 100
ScreenGui.Parent = PlayerGui

-- LOADING SCREEN
local Loading = Instance.new("Frame")
Loading.Size = UDim2.fromScale(0.58, 0.16)
Loading.Position = UDim2.fromScale(0.21, 0.42)
Loading.BackgroundColor3 = Panel
Loading.BorderSizePixel = 0
Loading.Parent = ScreenGui

Instance.new("UICorner", Loading).CornerRadius =
    UDim.new(0, 12)

local LoadingText = Instance.new("TextLabel")
LoadingText.Size = UDim2.new(1, -20, 0.55, 0)
LoadingText.Position = UDim2.fromOffset(10, 0)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "MASTER HUB V1"
LoadingText.TextColor3 = TextColor
LoadingText.Font = Enum.Font.GothamBold
LoadingText.TextScaled = true
LoadingText.Parent = Loading

local BarBack = Instance.new("Frame")
BarBack.Size = UDim2.fromScale(0.82, 0.09)
BarBack.Position = UDim2.fromScale(0.09, 0.75)
BarBack.BackgroundColor3 = Background
BarBack.Parent = Loading

Instance.new("UICorner", BarBack).CornerRadius =
    UDim.new(1, 0)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.fromScale(0, 1)
Bar.BackgroundColor3 = Accent
Bar.Parent = BarBack

Instance.new("UICorner", Bar).CornerRadius =
    UDim.new(1, 0)

TweenService:Create(
    Bar,
    TweenInfo.new(1.2),
    {Size = UDim2.fromScale(1, 1)}
):Play()

task.wait(1.4)
Loading:Destroy()

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromScale(0.92, 0.76)
Main.Position = UDim2.fromScale(0.04, 0.12)
Main.BackgroundColor3 = Background
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 12)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Accent
MainStroke.Transparency = 0.45
MainStroke.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 43)
Header.BackgroundColor3 = Panel
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.62, -10, 1, 0)
Title.Position = UDim2.fromOffset(13, 0)
Title.BackgroundTransparency = 1
Title.Text = "Master Hub v1"
Title.TextColor3 = TextColor
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextTruncate = Enum.TextTruncate.AtEnd
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(32, 28)
Minimize.Position = UDim2.new(1, -76, 0, 7)
Minimize.Text = "—"
Minimize.TextColor3 = TextColor
Minimize.BackgroundColor3 = Background
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 16
Minimize.Parent = Header

Instance.new("UICorner", Minimize).CornerRadius =
    UDim.new(0, 6)

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(32, 28)
Close.Position = UDim2.new(1, -38, 0, 7)
Close.Text = "X"
Close.TextColor3 = TextColor
Close.BackgroundColor3 = Color3.fromRGB(150, 55, 65)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 14
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0, 6)

-- SCROLLABLE SIDEBAR
local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 112, 1, -53)
Sidebar.Position = UDim2.fromOffset(7, 49)
Sidebar.BackgroundColor3 = Panel
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 3
Sidebar.ScrollBarImageColor3 = Accent
Sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
Sidebar.Parent = Main

Instance.new("UICorner", Sidebar).CornerRadius =
    UDim.new(0, 9)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 5)
SideLayout.HorizontalAlignment =
    Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 9)
SidePadding.PaddingBottom = UDim.new(0, 9)
SidePadding.Parent = Sidebar

-- PAGE
local Page = Instance.new("ScrollingFrame")
Page.Size = UDim2.new(1, -137, 1, -58)
Page.Position = UDim2.fromOffset(130, 50)
Page.BackgroundColor3 = Panel
Page.BorderSizePixel = 0
Page.ScrollBarThickness = 3
Page.ScrollBarImageColor3 = Accent
Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
Page.CanvasSize = UDim2.new(0, 0, 0, 0)
Page.ScrollingDirection = Enum.ScrollingDirection.Y
Page.Parent = Main

Instance.new("UICorner", Page).CornerRadius =
    UDim.new(0, 9)

local PageLayout = Instance.new("UIListLayout")
PageLayout.Padding = UDim.new(0, 9)
PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
PageLayout.Parent = Page

local PagePadding = Instance.new("UIPadding")
PagePadding.PaddingTop = UDim.new(0, 12)
PagePadding.PaddingLeft = UDim.new(0, 12)
PagePadding.PaddingRight = UDim.new(0, 12)
PagePadding.PaddingBottom = UDim.new(0, 12)
PagePadding.Parent = Page

-- STATE
local SelectedRole = "Unselected"
local SessionStart = os.clock()
local CompactMode = false

-- CONTENT HELPERS
local function ClearPage()
    for _, child in ipairs(Page:GetChildren()) do
        if child:IsA("GuiObject")
            and child ~= PageLayout
            and child ~= PagePadding then
            child:Destroy()
        end
    end
end

local function AddLabel(text, height)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -8, 0, height or 38)
    Label.AutomaticSize = Enum.AutomaticSize.Y
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = TextColor
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 12
    Label.TextWrapped = true
    Label.TextScaled = false
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextYAlignment = Enum.TextYAlignment.Center
    Label.Parent = Page

    return Label
end

local function AddButton(text, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -8, 0, 38)
    Button.AutomaticSize = Enum.AutomaticSize.Y
    Button.BackgroundColor3 = Background
    Button.Text = text
    Button.TextColor3 = TextColor
    Button.Font = Enum.Font.GothamSemibold
    Button.TextSize = 12
    Button.TextWrapped = true
    Button.Parent = Page

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 8)
    Padding.PaddingBottom = UDim.new(0, 8)
    Padding.PaddingLeft = UDim.new(0, 6)
    Padding.PaddingRight = UDim.new(0, 6)
    Padding.Parent = Button

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 7)

    Button.MouseButton1Click:Connect(callback)

    return Button
end

-- PAGE FUNCTIONS
local Pages = {}

Pages.Universal = function()
    ClearPage()

    AddLabel("UNIVERSAL", 28)
    AddLabel("Welcome, " .. Player.DisplayName .. "!")
    AddLabel("Username: @" .. Player.Name)
    AddLabel("User ID: " .. Player.UserId)
    AddLabel("Selected role: " .. SelectedRole)

    AddButton("Refresh Player Information", function()
        Pages.Universal()
    end)

    AddButton("Reset Session Timer", function()
        SessionStart = os.clock()
        Pages.Universal()
    end)

    AddLabel("Session: " ..
        math.floor(os.clock() - SessionStart) .. " seconds")
end

Pages.Survivor = function()
    ClearPage()

    AddLabel("SURVIVOR SECTION", 28)
    AddLabel("Survivor information and personal reminders.")

    AddButton("Set Role: Survivor", function()
        SelectedRole = "Survivor"
        Pages.Survivor()
    end)

    AddButton("Survivor Checklist", function()
        ClearPage()
        AddLabel("SURVIVOR CHECKLIST", 28)
        AddLabel("Check your current objectives.")
        AddLabel("Keep track of your teammates.")
        AddLabel("Pay attention to the round timer.")
        AddLabel("Review your character's abilities.")
        AddButton("Back", Pages.Survivor)
    end)
end

Pages.Killer = function()
    ClearPage()

    AddLabel("KILLER SECTION", 28)
    AddLabel("Killer information and personal reminders.")

    AddButton("Set Role: Killer", function()
        SelectedRole = "Killer"
        Pages.Killer()
    end)

    AddButton("Killer Checklist", function()
        ClearPage()
        AddLabel("KILLER CHECKLIST", 28)
        AddLabel("Review your character's abilities.")
        AddLabel("Check the round timer.")
        AddLabel("Learn the current map layout.")
        AddLabel("Review your character controls.")
        AddButton("Back", Pages.Killer)
    end)
end

Pages.Utilities = function()
    ClearPage()

    AddLabel("UTILITIES", 28)

    local function UpdateStats()
        ClearPage()

        local Character = Player.Character
        local Humanoid = Character
            and Character:FindFirstChildOfClass("Humanoid")
        local Root = Character
            and Character:FindFirstChild("HumanoidRootPart")

        AddLabel("PLAYER INFORMATION", 28)
        AddLabel("Player: " .. Player.Name)

        if Humanoid then
            AddLabel("Health: " ..
                math.floor(Humanoid.Health) .. " / " ..
                math.floor(Humanoid.MaxHealth))

            AddLabel("WalkSpeed: " ..
                tostring(Humanoid.WalkSpeed))
        else
            AddLabel("Character is not loaded.")
        end

        if Root then
            local P = Root.Position

            AddLabel(string.format(
                "Position: %.1f, %.1f, %.1f",
                P.X, P.Y, P.Z
            ))
        end

        AddButton("Refresh Information", UpdateStats)
    end

    AddButton("View Player Information", UpdateStats)

    AddButton("Show Session Time", function()
        ClearPage()
        AddLabel("SESSION TIME", 28)
        AddLabel(math.floor(os.clock() - SessionStart)
            .. " seconds")
        AddButton("Back", Pages.Utilities)
    end)
end

Pages.Settings = function()
    ClearPage()

    AddLabel("SETTINGS", 28)

    AddButton("Toggle Compact Mode", function()
        CompactMode = not CompactMode

        Main.Size = CompactMode
            and UDim2.fromScale(0.78, 0.60)
            or UDim2.fromScale(0.92, 0.76)

        Pages.Settings()
    end)

    AddLabel("Compact mode: " .. tostring(CompactMode))
    AddLabel("Version: 1.0")
end

-- CREDITS: ONLY THE CREATOR
Pages.Credits = function()
    ClearPage()

    AddLabel("CREDITS", 28)
    AddLabel("Master Hub v1")
    AddLabel("Made by MasteryV2 (@L10S3XP)")
    AddLabel("Creator and Owner of Master Hub v1.")
end

Pages.About = function()
    ClearPage()

    AddLabel("ABOUT MASTER HUB", 28)
    AddLabel("Master Hub v1 is a client-side utility interface.")
    AddLabel("Designed for Survivor and Killer players.")
    AddLabel("Version 1.0")
end

-- NAVIGATION
local Navigation = {
    "Universal",
    "Survivor",
    "Killer",
    "Utilities",
    "Settings",
    "Credits",
    "About"
}

for index, name in ipairs(Navigation) do
    local Button = Instance.new("TextButton")

    Button.Size = UDim2.new(1, -12, 0, 34)
    Button.BackgroundColor3 = Background
    Button.Text = name
    Button.TextColor3 = TextColor
    Button.Font = Enum.Font.GothamSemibold
    Button.TextSize = 11
    Button.LayoutOrder = index
    Button.Parent = Sidebar

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 6)

    Button.MouseButton1Click:Connect(function()
        for _, child in ipairs(Sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = Background
            end
        end

        Button.BackgroundColor3 = Accent
        Pages[name]()
    end)
end

-- MINIMIZE
local Minimized = false

Minimize.MouseButton1Click:Connect(function()
    Minimized = not Minimized

    Sidebar.Visible = not Minimized
    Page.Visible = not Minimized

    Main.Size = Minimized
        and UDim2.fromScale(0.92, 0.13)
        or (CompactMode
            and UDim2.fromScale(0.78, 0.60)
            or UDim2.fromScale(0.92, 0.76))
end)

-- CLOSE
Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- DRAGGING
local Dragging = false
local DragStart
local StartPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local Delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        Dragging = false
    end
end)

-- DEFAULT PAGE
Pages.Universal()

local FirstButton = Sidebar:FindFirstChildWhichIsA("TextButton")
if FirstButton then
    FirstButton.BackgroundColor3 = Accent
end

print("Master Hub v1 loaded successfully!")

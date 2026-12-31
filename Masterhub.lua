
--[[
    MASTER HUB V1.1
    FORSAKEN EDITION

    Made by MasteryV2 (@L10S3XP)
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- EXPERIENCE CHECK
local FORSAKEN_UNIVERSE_ID = 6331902150

if game.GameId ~= FORSAKEN_UNIVERSE_ID then
    Player:Kick("Master Hub is only available in FORSAKEN.")
    return
end

-- CLEANUP
local Previous = PlayerGui:FindFirstChild("MasterHubV1")
if Previous then
    Previous:Destroy()
end

-- THEME
local Theme = {
    Background = Color3.fromRGB(25, 27, 30),
    Sidebar = Color3.fromRGB(31, 33, 37),
    Surface = Color3.fromRGB(37, 40, 44),
    Button = Color3.fromRGB(45, 48, 53),
    ButtonHover = Color3.fromRGB(55, 59, 65),
    Accent = Color3.fromRGB(90, 130, 190),
    Text = Color3.fromRGB(235, 235, 235),
    Muted = Color3.fromRGB(155, 160, 168),
    Border = Color3.fromRGB(60, 64, 70)
}

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "MasterHubV1"
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 100
Gui.Parent = PlayerGui

-- LOADING PANEL
local Loading = Instance.new("Frame")
Loading.Size = UDim2.fromOffset(260, 95)
Loading.Position = UDim2.fromScale(0.5, 0.5)
Loading.AnchorPoint = Vector2.new(0.5, 0.5)
Loading.BackgroundColor3 = Theme.Background
Loading.BorderSizePixel = 1
Loading.BorderColor3 = Theme.Border
Loading.Parent = Gui

local LoadingTitle = Instance.new("TextLabel")
LoadingTitle.Size = UDim2.new(1, -20, 0, 35)
LoadingTitle.Position = UDim2.fromOffset(12, 10)
LoadingTitle.BackgroundTransparency = 1
LoadingTitle.Text = "Master Hub v1.1"
LoadingTitle.TextColor3 = Theme.Text
LoadingTitle.TextSize = 17
LoadingTitle.Font = Enum.Font.GothamBold
LoadingTitle.TextXAlignment = Enum.TextXAlignment.Left
LoadingTitle.Parent = Loading

local LoadingStatus = Instance.new("TextLabel")
LoadingStatus.Size = UDim2.new(1, -20, 0, 20)
LoadingStatus.Position = UDim2.fromOffset(12, 52)
LoadingStatus.BackgroundTransparency = 1
LoadingStatus.Text = "Starting..."
LoadingStatus.TextColor3 = Theme.Muted
LoadingStatus.TextSize = 11
LoadingStatus.Font = Enum.Font.Gotham
LoadingStatus.TextXAlignment = Enum.TextXAlignment.Left
LoadingStatus.Parent = Loading

task.wait(0.7)
LoadingStatus.Text = "Loading interface..."
task.wait(0.5)
Loading:Destroy()

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0.92, 0, 0.76, 0)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 1
Main.BorderColor3 = Theme.Border
Main.ClipsDescendants = true
Main.Parent = Gui

local SizeConstraint = Instance.new("UISizeConstraint")
SizeConstraint.MinSize = Vector2.new(300, 250)
SizeConstraint.MaxSize = Vector2.new(650, 550)
SizeConstraint.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 39)
Header.BackgroundColor3 = Theme.Sidebar
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, 0, 0, 1)
HeaderLine.Position = UDim2.new(0, 0, 1, -1)
HeaderLine.BackgroundColor3 = Theme.Border
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.fromOffset(12, 0)
Title.BackgroundTransparency = 1
Title.Text = "Master Hub v1.1"
Title.TextColor3 = Theme.Text
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(30, 27)
Minimize.Position = UDim2.new(1, -69, 0, 6)
Minimize.BackgroundColor3 = Theme.Button
Minimize.Text = "-"
Minimize.TextColor3 = Theme.Text
Minimize.TextSize = 17
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(30, 27)
Close.Position = UDim2.new(1, -35, 0, 6)
Close.BackgroundColor3 = Color3.fromRGB(125, 55, 55)
Close.Text = "X"
Close.TextColor3 = Theme.Text
Close.TextSize = 12
Close.Font = Enum.Font.GothamBold
Close.Parent = Header

-- SIDEBAR
local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 105, 1, -48)
Sidebar.Position = UDim2.fromOffset(6, 44)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 3
Sidebar.ScrollBarImageColor3 = Theme.Accent
Sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.CanvasSize = UDim2.new()
Sidebar.Parent = Main

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 3)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 7)
SidePadding.PaddingBottom = UDim.new(0, 7)
SidePadding.PaddingLeft = UDim.new(0, 5)
SidePadding.PaddingRight = UDim.new(0, 5)
SidePadding.Parent = Sidebar

-- CONTENT PAGE
local Page = Instance.new("ScrollingFrame")
Page.Name = "Page"
Page.Size = UDim2.new(1, -120, 1, -48)
Page.Position = UDim2.fromOffset(114, 44)
Page.BackgroundColor3 = Theme.Background
Page.BorderSizePixel = 0
Page.ScrollBarThickness = 3
Page.ScrollBarImageColor3 = Theme.Accent
Page.ScrollingDirection = Enum.ScrollingDirection.Y
Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
Page.CanvasSize = UDim2.new()
Page.Parent = Main

local PageLayout = Instance.new("UIListLayout")
PageLayout.Padding = UDim.new(0, 7)
PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
PageLayout.Parent = Page

local PagePadding = Instance.new("UIPadding")
PagePadding.PaddingTop = UDim.new(0, 10)
PagePadding.PaddingBottom = UDim.new(0, 12)
PagePadding.PaddingLeft = UDim.new(0, 10)
PagePadding.PaddingRight = UDim.new(0, 10)
PagePadding.Parent = Page

-- STATE
local SelectedRole = "Unknown"
local SessionStart = os.clock()
local CompactMode = false
local SelectedTab = "Universal"

-- PAGE HELPERS
local function ClearPage()
    for _, child in ipairs(Page:GetChildren()) do
        if child:IsA("GuiObject")
            and child ~= PageLayout
            and child ~= PagePadding then
            child:Destroy()
        end
    end

    Page.CanvasPosition = Vector2.zero
end

local function AddHeading(Text)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -5, 0, 27)
    Label.BackgroundTransparency = 1
    Label.Text = Text
    Label.TextColor3 = Theme.Text
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 15
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Page

    return Label
end

local function AddLabel(Text)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -5, 0, 25)
    Label.AutomaticSize = Enum.AutomaticSize.Y
    Label.BackgroundTransparency = 1
    Label.Text = Text
    Label.TextColor3 = Theme.Muted
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 12
    Label.TextWrapped = true
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Page

    return Label
end

local function AddButton(Text, Callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -5, 0, 32)
    Button.AutomaticSize = Enum.AutomaticSize.Y
    Button.BackgroundColor3 = Theme.Button
    Button.BorderSizePixel = 0
    Button.Text = Text
    Button.TextColor3 = Theme.Text
    Button.Font = Enum.Font.GothamMedium
    Button.TextSize = 12
    Button.TextWrapped = true
    Button.Parent = Page

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 7)
    Padding.PaddingBottom = UDim.new(0, 7)
    Padding.PaddingLeft = UDim.new(0, 8)
    Padding.PaddingRight = UDim.new(0, 8)
    Padding.Parent = Button

    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Theme.ButtonHover
    end)

    Button.MouseLeave:Connect(function()
        Button.BackgroundColor3 = Theme.Button
    end)

    Button.Activated:Connect(function()
        if Callback then
            Callback()
        end
    end)

    return Button
end

local function AddDivider()
    local Divider = Instance.new("Frame")
    Divider.Size = UDim2.new(1, -5, 0, 1)
    Divider.BackgroundColor3 = Theme.Border
    Divider.BorderSizePixel = 0
    Divider.Parent = Page
end

local function AddStatus(Text, Color)
    local Label = AddLabel(Text)
    Label.TextColor3 = Color or Theme.Muted
    return Label
end

-- PAGE DEFINITIONS
local Pages = {}

Pages.Universal = function()
    ClearPage()

    AddHeading("Universal")
    AddLabel("General player information.")
    AddDivider()

    AddLabel("Display name: " .. Player.DisplayName)
    AddLabel("Username: @" .. Player.Name)
    AddLabel("User ID: " .. Player.UserId)
    AddLabel("Selected role: " .. SelectedRole)

    AddDivider()

    local Timer = AddLabel("Session: 0 seconds")

    local Refresh = AddButton("Refresh information", function()
        Pages.Universal()
    end)

    AddButton("Reset session timer", function()
        SessionStart = os.clock()
        Pages.Universal()
    end)

    task.spawn(function()
        while Timer.Parent and SelectedTab == "Universal" do
            Timer.Text = "Session: "
                .. math.floor(os.clock() - SessionStart)
                .. " seconds"
            task.wait(1)
        end
    end)
end

Pages.Survivor = function()
    ClearPage()

    AddHeading("Survivor")
    AddLabel("Survivor information and tools.")
    AddDivider()

    AddButton("Set selected role to Survivor", function()
        SelectedRole = "Survivor"
        Pages.Survivor()
    end)

    AddLabel("Current selection: " .. SelectedRole)
    AddDivider()

    AddHeading("Reminders")
    AddLabel("Review your character's abilities.")
    AddLabel("Keep track of your objectives.")
    AddLabel("Check the round timer.")

    AddButton("View character information", function()
        local Character = Player.Character
        local Humanoid = Character
            and Character:FindFirstChildOfClass("Humanoid")

        ClearPage()
        AddHeading("Character information")

        if Humanoid then
            AddLabel("Health: " .. math.floor(Humanoid.Health))
            AddLabel("Maximum health: " .. math.floor(Humanoid.MaxHealth))
            AddLabel("WalkSpeed: " .. Humanoid.WalkSpeed)
        else
            AddLabel("Character not loaded.")
        end

        AddButton("Back", Pages.Survivor)
    end)
end

Pages.Killer = function()
    ClearPage()

    AddHeading("Killer")
    AddLabel("Killer information and tools.")
    AddDivider()

    AddButton("Set selected role to Killer", function()
        SelectedRole = "Killer"
        Pages.Killer()
    end)

    AddLabel("Current selection: " .. SelectedRole)
    AddDivider()

    AddHeading("Reminders")
    AddLabel("Review your character's abilities.")
    AddLabel("Check the round timer.")
    AddLabel("Review the map layout.")

    AddButton("View character information", function()
        local Character = Player.Character
        local Humanoid = Character
            and Character:FindFirstChildOfClass("Humanoid")

        ClearPage()
        AddHeading("Character information")

        if Humanoid then
            AddLabel("Health: " .. math.floor(Humanoid.Health))
            AddLabel("Maximum health: " .. math.floor(Humanoid.MaxHealth))
            AddLabel("WalkSpeed: " .. Humanoid.WalkSpeed)
        else
            AddLabel("Character not loaded.")
        end

        AddButton("Back", Pages.Killer)
    end)
end

Pages.ESP = function()
    ClearPage()

    AddHeading("ESP")
    AddLabel("Visibility information")
    AddDivider()

    AddStatus("Wallhack and hidden-player tracking are not included.")
    AddLabel("This section can display information about players your character is legitimately able to see.")
    AddDivider()

    AddHeading("Visible player list")

    local List = AddLabel("Press refresh to check nearby visible characters.")

    AddButton("Refresh visible player list", function()
        local Count = 0

        for _, OtherPlayer in ipairs(Players:GetPlayers()) do
            if OtherPlayer ~= Player and OtherPlayer.Character then
                local Root = OtherPlayer.Character:FindFirstChild("HumanoidRootPart")

                if Root then
                    Count += 1
                end
            end
        end

        List.Text = "Loaded character models: " .. Count
    end)
end

Pages.Utilities = function()
    ClearPage()

    AddHeading("Utilities")
    AddLabel("Local player information.")
    AddDivider()

    local Character = Player.Character
    local Humanoid = Character
        and Character:FindFirstChildOfClass("Humanoid")
    local Root = Character
        and Character:FindFirstChild("HumanoidRootPart")

    if Humanoid then
        AddLabel("Health: " .. math.floor(Humanoid.Health))
        AddLabel("Max health: " .. math.floor(Humanoid.MaxHealth))
        AddLabel("WalkSpeed: " .. Humanoid.WalkSpeed)
    else
        AddLabel("Character is not loaded.")
    end

    if Root then
        local Position = Root.Position

        AddLabel(string.format(
            "Position: %.1f, %.1f, %.1f",
            Position.X,
            Position.Y,
            Position.Z
        ))
    end

    AddDivider()

    AddButton("Refresh information", Pages.Utilities)
end

Pages.Settings = function()
    ClearPage()

    AddHeading("Settings")
    AddLabel("Customize the interface.")
    AddDivider()

    AddButton("Toggle compact mode", function()
        CompactMode = not CompactMode

        if CompactMode then
            Main.Size = UDim2.new(0.82, 0, 0.65, 0)
        else
            Main.Size = UDim2.new(0.92, 0, 0.76, 0)
        end

        Pages.Settings()
    end)

    AddLabel("Compact mode: " .. tostring(CompactMode))
end

Pages.Credits = function()
    ClearPage()

    AddHeading("Credits")
    AddLabel("Master Hub v1.1")
    AddDivider()

    AddLabel("Made by MasteryV2 (@L10S3XP)")
    AddLabel("Creator and Owner of Master Hub v1.")
end

Pages.About = function()
    ClearPage()

    AddHeading("About")
    AddLabel("Master Hub v1.1")
    AddDivider()

    AddLabel("FORSAKEN Edition")
    AddLabel("Client-side interface and utilities.")
    AddLabel("Version 1.1")
end

-- NAVIGATION
local Navigation = {
    "Universal",
    "Survivor",
    "Killer",
    "ESP",
    "Utilities",
    "Settings",
    "Credits",
    "About"
}

local NavigationButtons = {}

local function OpenPage(Name)
    if not Pages[Name] then
        return
    end

    SelectedTab = Name

    for TabName, Button in pairs(NavigationButtons) do
        Button.BackgroundColor3 =
            TabName == Name and Theme.Surface or Theme.Sidebar

        Button.TextColor3 =
            TabName == Name and Theme.Text or Theme.Muted
    end

    Pages[Name]()
end

for Index, Name in ipairs(Navigation) do
    local Button = Instance.new("TextButton")
    Button.Name = Name .. "Button"
    Button.Size = UDim2.new(1, -2, 0, 31)
    Button.BackgroundColor3 = Theme.Sidebar
    Button.BorderSizePixel = 0
    Button.Text = Name
    Button.TextColor3 = Theme.Muted
    Button.Font = Enum.Font.GothamMedium
    Button.TextSize = 11
    Button.TextXAlignment = Enum.TextXAlignment.Left
    Button.LayoutOrder = Index
    Button.Parent = Sidebar

    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 8)
    Padding.Parent = Button

    NavigationButtons[Name] = Button

    Button.Activated:Connect(function()
        OpenPage(Name)
    end)
end

-- MINIMIZE
local Minimized = false

Minimize.Activated:Connect(function()
    Minimized = not Minimized

    Sidebar.Visible = not Minimized
    Page.Visible = not Minimized

    Main.Size = Minimized
        and UDim2.new(0.65, 0, 0, 39)
        or (CompactMode
            and UDim2.new(0.82, 0, 0.65, 0)
            or UDim2.new(0.92, 0, 0.76, 0))
end)

-- CLOSE
Close.Activated:Connect(function()
    Gui:Destroy()
end)

-- DRAGGING
local Dragging = false
local DragStart
local StartPosition

Header.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = Input.Position
        StartPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(Input)
    if Dragging and (
        Input.UserInputType == Enum.UserInputType.MouseMovement
        or Input.UserInputType == Enum.UserInputType.Touch
    ) then
        local Delta = Input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then

        Dragging = false
    end
end)

-- START
OpenPage("Universal")

print("Master Hub v1.1 loaded.")


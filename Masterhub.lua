
--[[
    MASTER HUB V1.4
    FORSAKEN EDITION

    Made by MasteryV2 (@L10S3XP)
]]

-- SERVICES
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

-- FORSAKEN EXPERIENCE CHECK
local FORSAKEN_UNIVERSE_ID = 6331902150

if game.GameId ~= FORSAKEN_UNIVERSE_ID then
    Player:Kick("Master Hub is only available in Forsaken.")
    return
end

-- REMOVE OLD GUI
pcall(function()
    local old = CoreGui:FindFirstChild("MasterHubV1")
    if old then old:Destroy() end
end)

pcall(function()
    local old = Player:WaitForChild("PlayerGui"):FindFirstChild("MasterHubV1")
    if old then old:Destroy() end
end)

-- GUI SETUP
local Gui = Instance.new("ScreenGui")
Gui.Name = "MasterHubV1"
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 100
Gui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 500, 0, 340)
Main.Position = UDim2.new(0.5, -250, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
Main.BorderSizePixel = 0
Main.Parent = Gui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(40, 145, 220)
MainStroke.Thickness = 1.5
MainStroke.Transparency = 0.15
MainStroke.Parent = Main

-- HELPERS
local function Create(class, parent, properties)
    local object = Instance.new(class)
    for property, value in pairs(properties or {}) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local function Corner(object, radius)
    Create("UICorner", object, {
        CornerRadius = UDim.new(0, radius or 6)
    })
end

local function Stroke(object, color, thickness)
    return Create("UIStroke", object, {
        Color = color or Color3.fromRGB(50, 145, 220),
        Thickness = thickness or 1
    })
end

local function Label(parent, text, size, position, fontSize, color)
    return Create("TextLabel", parent, {
        BackgroundTransparency = 1,
        Text = text,
        Size = size,
        Position = position,
        Font = Enum.Font.Gotham,
        TextSize = fontSize or 13,
        TextColor3 = color or Color3.fromRGB(230, 235, 245),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })
end

local function Button(parent, text, size, position, callback)
    local button = Create("TextButton", parent, {
        Size = size,
        Position = position,
        BackgroundColor3 = Color3.fromRGB(35, 39, 49),
        BorderSizePixel = 0,
        Text = text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(225, 235, 245),
        AutoButtonColor = false
    })

    Corner(button, 6)

    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(48, 65, 85)
        }):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(35, 39, 49)
        }):Play()
    end)

    button.Activated:Connect(function()
        if callback then callback() end
    end)

    return button
end

local function MakeDraggable(object, handle)
    local dragging = false
    local dragStart
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = object.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

local function Clear(parent)
    for _, child in ipairs(parent:GetChildren()) do
        if not child:IsA("UIListLayout")
        and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
end

local function Heading(parent, text, y)
    return Label(
        parent,
        text,
        UDim2.new(1, -20, 0, 28),
        UDim2.new(0, 10, 0, y),
        16,
        Color3.fromRGB(90, 185, 255)
    )
end

local function Info(parent, text, y)
    return Label(
        parent,
        text,
        UDim2.new(1, -20, 0, 25),
        UDim2.new(0, 12, 0, y),
        12,
        Color3.fromRGB(190, 200, 215)
    )
end

-- HEADER
local Header = Create("Frame", Main, {
    Size = UDim2.new(1, 0, 0, 43),
    BackgroundColor3 = Color3.fromRGB(27, 31, 41),
    BorderSizePixel = 0
})
Corner(Header, 10)

Label(
    Header,
    "MASTER HUB  |  v1.4",
    UDim2.new(1, -115, 1, 0),
    UDim2.new(0, 14, 0, 0),
    14,
    Color3.fromRGB(100, 190, 255)
).Font = Enum.Font.GothamBold

local Minimize = Button(
    Header, "—",
    UDim2.new(0, 32, 0, 27),
    UDim2.new(1, -75, 0, 8)
)

local Close = Button(
    Header, "×",
    UDim2.new(0, 32, 0, 27),
    UDim2.new(1, -38, 0, 8)
)

MakeDraggable(Main, Header)

-- SIDEBAR
local Sidebar = Create("ScrollingFrame", Main, {
    Position = UDim2.new(0, 0, 0, 43),
    Size = UDim2.new(0, 125, 1, -43),
    BackgroundColor3 = Color3.fromRGB(24, 27, 35),
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Color3.fromRGB(65, 155, 220),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0)
})

Create("UIListLayout", Sidebar, {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder
})

Create("UIPadding", Sidebar, {
    PaddingTop = UDim.new(0, 10),
    PaddingLeft = UDim.new(0, 7),
    PaddingRight = UDim.new(0, 7)
})

-- CONTENT
local Content = Create("ScrollingFrame", Main, {
    Position = UDim2.new(0, 135, 0, 53),
    Size = UDim2.new(1, -145, 1, -63),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Color3.fromRGB(65, 155, 220),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0)
})

-- FLOATING REOPEN BUTTON
local Reopen = Create("TextButton", Gui, {
    Name = "ReopenButton",
    Size = UDim2.new(0, 58, 0, 58),
    Position = UDim2.new(0, 20, 0.5, -29),
    BackgroundColor3 = Color3.fromRGB(22, 27, 38),
    BorderSizePixel = 0,
    Text = "",
    Visible = false,
    AutoButtonColor = false
})

Corner(Reopen, 100)
Stroke(Reopen, Color3.fromRGB(40, 175, 255), 2)

Label(
    Reopen,
    "M",
    UDim2.new(1, 0, 0, 34),
    UDim2.new(0, 0, 0, 4),
    25,
    Color3.fromRGB(100, 200, 255)
).TextXAlignment = Enum.TextXAlignment.Center

Label(
    Reopen,
    "HUB",
    UDim2.new(1, 0, 0, 15),
    UDim2.new(0, 0, 0, 35),
    9,
    Color3.fromRGB(220, 235, 255)
).TextXAlignment = Enum.TextXAlignment.Center

-- DRAG FLOATING BUTTON
local reopenDragging = false
local reopenStart
local reopenPosition
local moved = false

Reopen.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        reopenDragging = true
        moved = false
        reopenStart = input.Position
        reopenPosition = Reopen.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if reopenDragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - reopenStart

        if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
            moved = true
        end

        Reopen.Position = UDim2.new(
            reopenPosition.X.Scale,
            reopenPosition.X.Offset + delta.X,
            reopenPosition.Y.Scale,
            reopenPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        reopenDragging = false
    end
end)

-- OPEN / CLOSE
local function HideHub()
    Main.Visible = false
    Reopen.Visible = true
end

local function ShowHub()
    Main.Visible = true
    Reopen.Visible = false
end

Close.Activated:Connect(HideHub)

Reopen.Activated:Connect(function()
    if not moved then
        ShowHub()
    end
end)

Minimize.Activated:Connect(function()
    Content.Visible = not Content.Visible
    Sidebar.Visible = not Sidebar.Visible
    Main.Size = Content.Visible
        and UDim2.new(0, 500, 0, 340)
        or UDim2.new(0, 500, 0, 43)
end)

-- PAGE SYSTEM
local SelectedRole = "Not selected"
local CompactMode = false
local SessionStart = os.clock()

local function CharacterInfo()
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if not humanoid then
        return "Character unavailable"
    end

    return
        "Health: " .. math.floor(humanoid.Health)
        .. " / " .. math.floor(humanoid.MaxHealth)
        .. "\nWalkSpeed: " .. tostring(humanoid.WalkSpeed)
end

local function AddPage(name, callback)
    local nav = Button(
        Sidebar,
        name,
        UDim2.new(1, 0, 0, 32),
        UDim2.new(0, 0, 0, 0),
        function()
            Clear(Content)
            callback()
            Content.CanvasPosition = Vector2.new(0, 0)
        end
    )

    nav.LayoutOrder = #Sidebar:GetChildren()
end

-- UNIVERSAL
AddPage("Universal", function()
    Heading(Content, "Universal", 5)
    Info(Content, "Player: " .. Player.Name, 42)
    Info(Content, "Display name: " .. Player.DisplayName, 68)
    Info(Content, "User ID: " .. Player.UserId, 94)
    Info(Content, "Selected role: " .. SelectedRole, 120)

    local timer = Info(Content, "Session time: 0 seconds", 146)

    task.spawn(function()
        while timer.Parent and Gui.Parent do
            local elapsed = math.floor(os.clock() - SessionStart)
            timer.Text = "Session time: " .. elapsed .. " seconds"
            task.wait(1)
        end
    end)

    Heading(Content, "Character", 190)
    Info(Content, CharacterInfo(), 225)
end)

-- SURVIVOR
AddPage("Survivor", function()
    Heading(Content, "Survivor", 5)
    Info(Content, "Role selection is for your personal notes.", 42)
    Info(Content, "Current selection: " .. SelectedRole, 70)

    Button(Content, "Set role: Survivor",
        UDim2.new(0, 180, 0, 32),
        UDim2.new(0, 10, 0, 110),
        function()
            SelectedRole = "Survivor"
        end
    )

    Heading(Content, "Character information", 160)
    Info(Content, CharacterInfo(), 195)
end)

-- KILLER
AddPage("Killer", function()
    Heading(Content, "Killer", 5)
    Info(Content, "Role selection is for your personal notes.", 42)
    Info(Content, "Current selection: " .. SelectedRole, 70)

    Button(Content, "Set role: Killer",
        UDim2.new(0, 180, 0, 32),
        UDim2.new(0, 10, 0, 110),
        function()
            SelectedRole = "Killer"
        end
    )

    Heading(Content, "Character information", 160)
    Info(Content, CharacterInfo(), 195)
end)

-- UTILITIES
AddPage("Utilities", function()
    Heading(Content, "Utilities", 5)
    Info(Content, "Personal character information", 42)
    Info(Content, CharacterInfo(), 75)

    Button(Content, "Refresh information",
        UDim2.new(0, 180, 0, 32),
        UDim2.new(0, 10, 0, 145),
        function()
            Clear(Content)
            Heading(Content, "Utilities", 5)
            Info(Content, "Information refreshed.", 42)
            Info(Content, CharacterInfo(), 75)
        end
    )

    Button(Content, "Reset role selection",
        UDim2.new(0, 180, 0, 32),
        UDim2.new(0, 10, 0, 190),
        function()
            SelectedRole = "Not selected"
        end
    )
end)

-- SETTINGS
AddPage("Settings", function()
    Heading(Content, "Settings", 5)
    Info(Content, "Customize the hub display.", 42)

    Button(Content, "Toggle compact mode",
        UDim2.new(0, 180, 0, 32),
        UDim2.new(0, 10, 0, 85),
        function()
            CompactMode = not CompactMode

            if CompactMode then
                Main.Size = UDim2.new(0, 420, 0, 300)
            else
                Main.Size = UDim2.new(0, 500, 0, 340)
            end
        end
    )

    Button(Content, "Reset hub position",
        UDim2.new(0, 180, 0, 32),
        UDim2.new(0, 10, 0, 130),
        function()
            Main.Position = UDim2.new(0.5, -250, 0.5, -170)
        end
    )
end)

-- CREDITS
AddPage("Credits", function()
    Heading(Content, "Credits", 5)
    Info(Content, "Made by MasteryV2 (@L10S3XP)", 48)
    Info(Content, "Creator and owner of Master Hub.", 76)
end)

-- ABOUT
AddPage("About", function()
    Heading(Content, "About Master Hub", 5)
    Info(Content, "Master Hub v1.4", 48)
    Info(Content, "Forsaken Edition", 75)
    Info(Content, "A personal UI and utility hub.", 102)
    Info(Content, "Experience check enabled.", 129)
end)

-- DEFAULT PAGE
Clear(Content)
Heading(Content, "Welcome to Master Hub", 5)
Info(Content, "Forsaken Edition v1.4", 45)
Info(Content, "Choose a section from the sidebar.", 75)
Info(Content, "Made by MasteryV2 (@L10S3XP)", 105)

-- REOPEN BUTTON HOVER
Reopen.MouseEnter:Connect(function()
    TweenService:Create(
        Reopen,
        TweenInfo.new(0.15),
        {Size = UDim2.new(0, 64, 0, 64)}
    ):Play()
end)

Reopen.MouseLeave:Connect(function()
    TweenService:Create(
        Reopen,
        TweenInfo.new(0.15),
        {Size = UDim2.new(0, 58, 0, 58)}
    ):Play()
end)

print("Master Hub v1.4 loaded.")

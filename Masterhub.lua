
--[[
    MASTER HUB V1.3
    FORSAKEN EDITION
    Made by MasteryV2 (@L10S3XP)
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Old = PlayerGui:FindFirstChild("MasterHubV1")
if Old then Old:Destroy() end

local Theme = {
    Background = Color3.fromRGB(25,27,30),
    Sidebar = Color3.fromRGB(31,33,37),
    Surface = Color3.fromRGB(37,40,44),
    Button = Color3.fromRGB(45,48,53),
    Hover = Color3.fromRGB(55,59,65),
    Accent = Color3.fromRGB(90,160,220),
    Text = Color3.fromRGB(235,235,235),
    Muted = Color3.fromRGB(155,160,168),
    Border = Color3.fromRGB(60,64,70)
}

local Gui = Instance.new("ScreenGui")
Gui.Name = "MasterHubV1"
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 100
Gui.Parent = PlayerGui

local function Create(class,parent,properties)
    local object = Instance.new(class)
    for key,value in pairs(properties or {}) do
        object[key] = value
    end
    object.Parent = parent
    return object
end

local function Corner(parent,radius)
    Create("UICorner",parent,{
        CornerRadius = UDim.new(0,radius)
    })
end

local function Stroke(parent,color,thickness)
    return Create("UIStroke",parent,{
        Color = color,
        Thickness = thickness
    })
end

local function Label(parent,text,size,color,font)
    return Create("TextLabel",parent,{
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or Theme.Muted,
        TextSize = size or 12,
        Font = font or Enum.Font.Gotham,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1,-8,0,20)
    })
end

local Main = Create("Frame",Gui,{
    Name = "Main",
    Size = UDim2.new(.92,0,.76,0),
    Position = UDim2.fromScale(.5,.5),
    AnchorPoint = Vector2.new(.5,.5),
    BackgroundColor3 = Theme.Background,
    BorderColor3 = Theme.Border,
    ClipsDescendants = true
})

Create("UISizeConstraint",Main,{
    MinSize = Vector2.new(300,250),
    MaxSize = Vector2.new(650,550)
})

local Header = Create("Frame",Main,{
    Size = UDim2.new(1,0,0,39),
    BackgroundColor3 = Theme.Sidebar,
    BorderSizePixel = 0
})

Label(Header,"Master Hub v1.3",14,Theme.Text,Enum.Font.GothamBold).Size =
    UDim2.new(1,-100,1,0)

local Minimize = Create("TextButton",Header,{
    Size = UDim2.fromOffset(30,27),
    Position = UDim2.new(1,-69,0,6),
    Text = "-",
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextColor3 = Theme.Text,
    BackgroundColor3 = Theme.Button
})

local Close = Create("TextButton",Header,{
    Size = UDim2.fromOffset(30,27),
    Position = UDim2.new(1,-35,0,6),
    Text = "X",
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    TextColor3 = Theme.Text,
    BackgroundColor3 = Color3.fromRGB(125,55,55)
})

local Reopen = Create("TextButton",Gui,{
    Name = "ReopenButton",
    Size = UDim2.fromOffset(58,58),
    Position = UDim2.new(1,-82,1,-100),
    BackgroundColor3 = Color3.fromRGB(19,23,30),
    Text = "M",
    TextColor3 = Color3.fromRGB(215,235,255),
    TextSize = 29,
    Font = Enum.Font.GothamBlack,
    Visible = false,
    AutoButtonColor = false
})
Corner(Reopen,100)
Stroke(Reopen,Theme.Accent,2)

Create("TextLabel",Reopen,{
    Size = UDim2.new(1,0,0,12),
    Position = UDim2.new(0,0,1,-15),
    BackgroundTransparency = 1,
    Text = "HUB",
    TextColor3 = Theme.Accent,
    TextSize = 7,
    Font = Enum.Font.GothamBold
})

local Sidebar = Create("ScrollingFrame",Main,{
    Size = UDim2.new(0,105,1,-48),
    Position = UDim2.fromOffset(6,44),
    BackgroundColor3 = Theme.Sidebar,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.Accent,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new()
})

Create("UIListLayout",Sidebar,{
    Padding = UDim.new(0,3),
    SortOrder = Enum.SortOrder.LayoutOrder
})

Create("UIPadding",Sidebar,{
    PaddingTop = UDim.new(0,7),
    PaddingLeft = UDim.new(0,5),
    PaddingRight = UDim.new(0,5)
})

local Page = Create("ScrollingFrame",Main,{
    Size = UDim2.new(1,-120,1,-48),
    Position = UDim2.fromOffset(114,44),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.Accent,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new()
})

local Layout = Create("UIListLayout",Page,{
    Padding = UDim.new(0,7),
    SortOrder = Enum.SortOrder.LayoutOrder
})

Create("UIPadding",Page,{
    PaddingTop = UDim.new(0,10),
    PaddingBottom = UDim.new(0,12),
    PaddingLeft = UDim.new(0,10),
    PaddingRight = UDim.new(0,10)
})

local function Clear()
    for _,v in ipairs(Page:GetChildren()) do
        if v:IsA("GuiObject") and v ~= Layout
            and not v:IsA("UIPadding") then
            v:Destroy()
        end
    end
    Page.CanvasPosition = Vector2.zero
end

local function Heading(text)
    local v = Label(Page,text,15,Theme.Text,Enum.Font.GothamBold)
    v.Size = UDim2.new(1,-5,0,27)
    return v
end

local function Info(text)
    return Label(Page,text,12,Theme.Muted)
end

local function Button(text,callback)
    local b = Create("TextButton",Page,{
        Size = UDim2.new(1,-5,0,32),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.Button,
        Text = text,
        TextColor3 = Theme.Text,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextWrapped = true
    })

    Create("UIPadding",b,{
        PaddingTop = UDim.new(0,7),
        PaddingBottom = UDim.new(0,7),
        PaddingLeft = UDim.new(0,8),
        PaddingRight = UDim.new(0,8)
    })

    b.MouseEnter:Connect(function()
        b.BackgroundColor3 = Theme.Hover
    end)

    b.MouseLeave:Connect(function()
        b.BackgroundColor3 = Theme.Button
    end)

    b.Activated:Connect(function()
        if callback then callback() end
    end)

    return b
end

local function Divider()
    Create("Frame",Page,{
        Size = UDim2.new(1,-5,0,1),
        BackgroundColor3 = Theme.Border,
        BorderSizePixel = 0
    })
end

local SelectedRole = "Unknown"
local SessionStart = os.clock()
local Compact = false
local SelectedTab = "Universal"

local Pages = {}

Pages.Universal = function()
    Clear()
    Heading("Universal")
    Info("General player information.")
    Divider()
    Info("Display name: "..Player.DisplayName)
    Info("Username: @"..Player.Name)
    Info("User ID: "..Player.UserId)
    Info("Selected role: "..SelectedRole)
    Divider()

    local timer = Info("Session: 0 seconds")

    Button("Refresh information",function()
        Pages.Universal()
    end)

    Button("Reset session timer",function()
        SessionStart = os.clock()
        Pages.Universal()
    end)

    task.spawn(function()
        while timer.Parent and SelectedTab == "Universal" do
            timer.Text = "Session: "..math.floor(os.clock()-SessionStart).." seconds"
            task.wait(1)
        end
    end)
end

local function CharacterPage(back)
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    Clear()
    Heading("Character information")

    if humanoid then
        Info("Health: "..math.floor(humanoid.Health))
        Info("Maximum health: "..math.floor(humanoid.MaxHealth))
        Info("WalkSpeed: "..humanoid.WalkSpeed)
    else
        Info("Character not loaded.")
    end

    Button("Back",back)
end

Pages.Survivor = function()
    Clear()
    Heading("Survivor")
    Info("Survivor information and reminders.")
    Divider()

    Button("Set selected role to Survivor",function()
        SelectedRole = "Survivor"
        Pages.Survivor()
    end)

    Info("Current selection: "..SelectedRole)
    Divider()
    Heading("Reminders")
    Info("Review your character's abilities.")
    Info("Keep track of your objectives.")
    Info("Check the round timer.")
    Button("View character information",function()
        CharacterPage(Pages.Survivor)
    end)
end

Pages.Killer = function()
    Clear()
    Heading("Killer")
    Info("Killer information and reminders.")
    Divider()

    Button("Set selected role to Killer",function()
        SelectedRole = "Killer"
        Pages.Killer()
    end)

    Info("Current selection: "..SelectedRole)
    Divider()
    Heading("Reminders")
    Info("Review your character's abilities.")
    Info("Check the round timer.")
    Info("Review the map layout.")
    Button("View character information",function()
        CharacterPage(Pages.Killer)
    end)
end

Pages.Utilities = function()
    Clear()
    Heading("Utilities")
    Info("Local player information.")
    Divider()

    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if humanoid then
        Info("Health: "..math.floor(humanoid.Health))
        Info("Maximum health: "..math.floor(humanoid.MaxHealth))
        Info("WalkSpeed: "..humanoid.WalkSpeed)
    else
        Info("Character not loaded.")
    end

    if root then
        local p = root.Position
        Info(string.format("Position: %.1f, %.1f, %.1f",p.X,p.Y,p.Z))
    end

    Button("Refresh information",Pages.Utilities)
end

Pages.Settings = function()
    Clear()
    Heading("Settings")
    Info("Customize the interface.")
    Divider()

    Button("Toggle compact mode",function()
        Compact = not Compact
        Main.Size = Compact
            and UDim2.new(.82,0,.65,0)
            or UDim2.new(.92,0,.76,0)
        Pages.Settings()
    end)

    Info("Compact mode: "..tostring(Compact))
end

Pages.Credits = function()
    Clear()
    Heading("Credits")
    Info("Master Hub v1.3")
    Divider()
    Info("Made by MasteryV2 (@L10S3XP)")
    Info("Creator and Owner of Master Hub v1.")
end

Pages.About = function()
    Clear()
    Heading("About")
    Info("Master Hub v1.3")
    Divider()
    Info("FORSAKEN Edition")
    Info("Client-side interface and utilities.")
    Info("Version 1.3")
end

local Navigation = {
    "Universal",
    "Survivor",
    "Killer",
    "Utilities",
    "Settings",
    "Credits",
    "About"
}

local NavButtons = {}

local function OpenPage(name)
    if not Pages[name] then return end
    SelectedTab = name

    for tab,b in pairs(NavButtons) do
        b.BackgroundColor3 = tab == name and Theme.Surface or Theme.Sidebar
        b.TextColor3 = tab == name and Theme.Text or Theme.Muted
    end

    Pages[name]()
end

for i,name in ipairs(Navigation) do
    local b = Create("TextButton",Sidebar,{
        Name = name.."Button",
        Size = UDim2.new(1,-2,0,31),
        BackgroundColor3 = Theme.Sidebar,
        Text = name,
        TextColor3 = Theme.Muted,
        TextSize = 11,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = i
    })

    Create("UIPadding",b,{
        PaddingLeft = UDim.new(0,8)
    })

    NavButtons[name] = b
    b.Activated:Connect(function()
        OpenPage(name)
    end)
end

-- MINIMIZE
local Minimized = false

Minimize.Activated:Connect(function()
    Minimized = not Minimized
    Sidebar.Visible = not Minimized
    Page.Visible = not Minimized

    Main.Size = Minimized
        and UDim2.new(.65,0,0,39)
        or (Compact
            and UDim2.new(.82,0,.65,0)
            or UDim2.new(.92,0,.76,0))
end)

-- HIDE AND REOPEN
Close.Activated:Connect(function()
    Main.Visible = false
    Reopen.Visible = true
end)

Reopen.Activated:Connect(function()
    Main.Visible = true
    Reopen.Visible = false
end)

-- DRAG FUNCTION
local function MakeDraggable(object,handle)
    local dragging = false
    local startInput
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startInput = input.Position
            startPosition = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position-startInput
            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset+delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset+delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

MakeDraggable(Main,Header)
MakeDraggable(Reopen,Reopen)

OpenPage("Universal")

print("Master Hub v1.3 loaded.")

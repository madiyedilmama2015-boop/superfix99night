print("MADI DIAMOND HUB PRO Loaded")

local plr = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

repeat task.wait() until plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

-- Settings
local settings = {
    bringEnabled = false,
    bringRange = 5,
    resourceType = "Flower",
    autoEnabled = false,
    autoCampfire = false,
    autoFood = false,
    autoBolts = false,
    teleportEnabled = false,
    rgbTheme = false,
}

local resources = {
    Flower = "Flower",
    Gold = "GoldStack",
    Wood = "WoodLog",
    Stone = "Stone",
    Berry = "Berry",
    Mushroom = "Mushroom",
}

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = plr:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- SPLASH PRO
local splashFrame = Instance.new("Frame", gui)
splashFrame.Size = UDim2.new(0, 400, 0, 150)
splashFrame.Position = UDim2.new(0.5, -200, 0.5, -75)
splashFrame.BackgroundColor3 = Color3.fromRGB(25, 10, 15)
splashFrame.BackgroundTransparency = 0.8
splashFrame.BorderSizePixel = 0
Instance.new("UICorner", splashFrame).CornerRadius = UDim.new(0, 20)

local splashText = Instance.new("TextLabel", splashFrame)
splashText.Size = UDim2.new(1, 0, 1, 0)
splashText.BackgroundTransparency = 1
splashText.Text = "💎 MADI DIAMOND HUB PRO 💎"
splashText.TextColor3 = Color3.fromRGB(255, 100, 150)
splashText.TextSize = 28
splashText.Font = Enum.Font.GothamBold
splashText.TextScaled = true

local subText = Instance.new("TextLabel", splashFrame)
subText.Size = UDim2.new(1, 0, 0, 30)
subText.Position = UDim2.new(0, 0, 1, -35)
subText.BackgroundTransparency = 1
subText.Text = "💎 VOIDWARE PRO EDITION 💎"
subText.TextColor3 = Color3.fromRGB(255, 180, 100)
subText.TextSize = 14
subText.Font = Enum.Font.Gotham

-- Animate Splash
splashFrame:TweenSize(UDim2.new(0, 450, 0, 180), "Out", "Sine", 0.6, true)
TweenService:Create(splashText, TweenInfo.new(0.5), {TextColor3 = Color3.fromRGB(255, 200, 200)}):Play()
TweenService:Create(splashFrame, TweenInfo.new(0.4), {BackgroundTransparency = 0.2}):Play()
task.wait(0.8)
TweenService:Create(splashFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
TweenService:Create(splashText, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
TweenService:Create(subText, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
task.wait(0.4)
splashFrame:Destroy()

-- OPEN BUTTON
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0,50,0,50)
openBtn.Position = UDim2.new(0,20,0.5,-25)
openBtn.Text = "+"
openBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
openBtn.TextColor3 = Color3.new(1,1,1)
openBtn.Visible = false
openBtn.TextSize = 24
Instance.new("UICorner", openBtn)

-- MAIN FRAME
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,650,0,550)
main.Position = UDim2.new(0.5,-325,0.5,-275)
main.BackgroundColor3 = Color3.fromRGB(45,10,20)
main.BackgroundTransparency = 0.05
Instance.new("UICorner", main)

-- TOP
local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,45)
top.BackgroundColor3 = Color3.fromRGB(60,10,25)
Instance.new("UICorner", top)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "💎 MADI DIAMOND HUB | PRO"
title.TextColor3 = Color3.fromRGB(255,180,200)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- HIDE BUTTON
local hide = Instance.new("TextButton", top)
hide.Size = UDim2.new(0,40,0,30)
hide.Position = UDim2.new(1,-45,0.5,-15)
hide.Text = "-"
hide.BackgroundColor3 = Color3.fromRGB(120,40,60)
hide.TextColor3 = Color3.new(1,1,1)
hide.TextSize = 20
Instance.new("UICorner", hide)

-- DRAG LOGIC
local dragging=false
local dragStart,startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=true
        dragStart=input.Position
        startPos=main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging then
        local delta=input.Position-dragStart
        main.Position=UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset+delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=false
    end
end)

-- SIDEBAR + PAGES
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,170,1,-45)
sidebar.Position = UDim2.new(0,0,0,45)
sidebar.BackgroundColor3 = Color3.fromRGB(55,15,25)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,-170,1,-45)
content.Position = UDim2.new(0,170,0,45)
content.BackgroundTransparency = 1

local function tab(name,y)
    local b = Instance.new("TextButton", sidebar)
    b.Size = UDim2.new(1,0,0,50)
    b.Position = UDim2.new(0,0,0,y)
    b.Text = name
    b.BackgroundColor3 = Color3.fromRGB(80,20,35)
    b.TextColor3 = Color3.fromRGB(255,200,210)
    b.Font = Enum.Font.Gotham
    Instance.new("UICorner", b)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(110,30,50)}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80,20,35)}):Play()
    end)
    return b
end

local tabs = {
    Main = tab("MAIN",0),
    Bring = tab("BRING",55),
    Auto = tab("AUTO",110),
    Teleport = tab("TELEPORT",165),
    Settings = tab("SETTINGS",220)
}

local pages = {}
for name,_ in pairs(tabs) do
    local p = Instance.new("ScrollingFrame", content)
    p.Size = UDim2.new(1,-20,1,-20)
    p.Position = UDim2.new(0,10,0,10)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.CanvasSize = UDim2.new(0,0,0,0)
    p.ScrollBarThickness = 4
    pages[name] = p
end
pages.Main.Visible = true

for name,btn in pairs(tabs) do
    btn.MouseButton1Click:Connect(function()
        for _,p in pairs(pages) do p.Visible=false end
        pages[name].Visible = true
    end)
end

-- BUTTON FUNCTION
local function button(parent,text,y,callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.8,0,0,45)
    b.Position = UDim2.new(0.1,0,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(120,40,60)
    b.TextColor3 = Color3.fromRGB(255,220,230)
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    Instance.new("UICorner", b)
    if callback then
        b.MouseButton1Click:Connect(callback)
    end
    return b
end

-- MAIN PAGE EXAMPLE BUTTON
button(pages.Main, "INFO: Click buttons to enable", 10, function() end)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Settings = {
    Aimbot = false,
    ESP = false,
    Tracers = false,
    FOV = 150,
    MaxFOV = 600,
    TargetPart = "Head",
    MenuOpen = false
}

local ESPHighlights = {}
local TracerLines = {}

-- Создание графического интерфейса
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OneTapMobile"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")

-- ПЛАВАЮЩАЯ КНОПКА ДЛЯ ОТКРЫТИЯ/ЗАКРЫТИЯ (Для телефонов)
local ToggleMenuBtn = Instance.new("TextButton")
ToggleMenuBtn.Size = UDim2.new(0, 45, 0, 45)
ToggleMenuBtn.Position = UDim2.new(0, 10, 0.5, -22)
ToggleMenuBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleMenuBtn.Text = "👽"
ToggleMenuBtn.TextSize = 20
ToggleMenuBtn.Parent = ScreenGui
ToggleMenuBtn.Active = true
ToggleMenuBtn.Draggable = true -- Можно двигать кнопку по экрану

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0) -- Круглая кнопка
ToggleCorner.Parent = ToggleMenuBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(255, 50, 50)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleMenuBtn

-- ГЛАВНОЕ МЕНЮ (Красивый дизайн)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 220)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(50, 50, 60)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- ЗАГОЛОВОК
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Text = " ONE TAP | MOBILE MENU"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

local TitlePadding = Instance.new("UIPadding")
TitlePadding.PaddingLeft = UDim.new(0, 15)
TitlePadding.Parent = Title

local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, 0, 0, 1)
Divider.Position = UDim2.new(0, 0, 0, 35)
Divider.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
Divider.BorderSizePixel = 0
Divider.Parent = MainFrame

-- ВКЛАДКИ
local TabPanel = Instance.new("Frame")
TabPanel.Size = UDim2.new(0, 100, 1, -36)
TabPanel.Position = UDim2.new(0, 0, 0, 36)
TabPanel.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
TabPanel.BorderSizePixel = 0
TabPanel.Parent = MainFrame

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 12)
TabCorner.Parent = TabPanel

local PageContainer = Instance.new("Frame")
PageContainer.Size = UDim2.new(1, -100, 1, -36)
PageContainer.Position = UDim2.new(0, 100, 0, 36)
PageContainer.BackgroundTransparency = 1
PageContainer.Parent = MainFrame

local function CreateButton(parent, text, pos)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.9, 0, 0, 32)
    Btn.Position = pos
    Btn.Text = text
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 13
    Btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    Btn.Parent = parent
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Btn
    
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(60, 60, 70)
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Stroke.Parent = Btn
    
    return Btn
end

local AimPage = Instance.new("Frame")
AimPage.Size = UDim2.new(1, 0, 1, 0)
AimPage.BackgroundTransparency = 1
AimPage.Parent = PageContainer

local ESPPage = Instance.new("Frame")
ESPPage.Size = UDim2.new(1, 0, 1, 0)
ESPPage.BackgroundTransparency = 1
ESPPage.Visible = false
ESPPage.Parent = PageContainer

local AimTabBtn = CreateButton(TabPanel, "AIMBOT", UDim2.new(0.05, 0, 0.05, 0))
local ESPTabBtn = CreateButton(TabPanel, "ESP", UDim2.new(0.05, 0, 0.25, 0))

AimTabBtn.MouseButton1Click:Connect(function() AimPage.Visible = true; ESPPage.Visible = false end)
ESPTabBtn.MouseButton1Click:Connect(function() AimPage.Visible = false; ESPPage.Visible = true end)

-- ЭЛЕМЕНТЫ УПРАВЛЕНИЯ
local function TweenColor(obj, color)
    TweenService:Create(obj, TweenInfo.new(0.3), {BackgroundColor3 = color}):Play()
end

local AimbotToggle = CreateButton(AimPage, "Aimbot: OFF", UDim2.new(0.05, 0, 0.05, 0))
AimbotToggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)

local ESPToggle = CreateButton(ESPPage, "ESP Highlight: OFF", UDim2.new(0.05, 0, 0.05, 0))
ESPToggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)

local TracerToggle = CreateButton(ESPPage, "Tracers: OFF", UDim2.new(0.05, 0, 0.25, 0))
TracerToggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)

-- ПОЛЗУНОК FOV (Оптимизирован для сенсора)
local FOVLabel = Instance.new("TextLabel")
FOVLabel.Size = UDim2.new(0.9, 0, 0, 20)
FOVLabel.Position = UDim2.new(0.05, 0, 0.3, 0)
FOVLabel.Text = "FOV: " .. Settings.FOV
FOVLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FOVLabel.BackgroundTransparency = 1
FOVLabel.Font = Enum.Font.Gotham
FOVLabel.Parent = AimPage

local SliderBg = Instance.new("Frame")
SliderBg.Size = UDim2.new(0.9, 0, 0, 8)
SliderBg.Position = UDim2.new(0.05, 0, 0.45, 0)
SliderBg.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
SliderBg.Parent = AimPage

local SliderCorner = Instance.new("UICorner")
SliderCorner.CornerRadius = UDim.new(1, 0)
SliderCorner.Parent = SliderBg

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(Settings.FOV / Settings.MaxFOV, 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
SliderFill.Parent = SliderBg

local SliderFillCorner = Instance.new("UICorner")
SliderFillCorner.CornerRadius = UDim.new(1, 0)
SliderFillCorner.Parent = SliderFill

local SliderBtn = Instance.new("TextButton")
SliderBtn.Size = UDim2.new(1, 0, 1, 0)
SliderBtn.BackgroundTransparency = 1
SliderBtn.Text = ""
SliderBtn.Parent = SliderBg

-- ОТРИСОВКА КРУГА FOV ПО ЦЕНТРУ
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1.5
FOVCircle.NumSides = 60
FOVCircle.Radius = Settings.FOV
FOVCircle.Filled = false
FOVCircle.Visible = false
FOVCircle.Color = Color3.fromRGB(255, 80, 80)

-- ЛОГИКА ИНТЕРФЕЙСА
ToggleMenuBtn.MouseButton1Click:Connect(function()
    Settings.MenuOpen = not Settings.MenuOpen
    MainFrame.Visible = Settings.MenuOpen
end)

AimbotToggle.MouseButton1Click:Connect(function()
    Settings.Aimbot = not Settings.Aimbot
    AimbotToggle.Text = Settings.Aimbot and "Aimbot: ON" or "Aimbot: OFF"
    TweenColor(AimbotToggle, Settings.Aimbot and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(180, 50, 50))
    FOVCircle.Visible = Settings.Aimbot
end)

ESPToggle.MouseButton1Click:Connect(function()
    Settings.ESP = not Settings.ESP
    ESPToggle.Text = Settings.ESP and "ESP: ON" or "ESP: OFF"
    TweenColor(ESPToggle, Settings.ESP and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(180, 50, 50))
end)

TracerToggle.MouseButton1Click:Connect(function()
    Settings.Tracers = not Settings.Tracers
    TracerToggle.Text = Settings.Tracers and "Tracers: ON" or "Tracers: OFF"
    TweenColor(TracerToggle, Settings.Tracers and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(180, 50, 50))
end)

-- РАБОТА СЛАЙДЕРА НА СЕНСОРЕ
local dragging = false
SliderBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local inputPos = input.Position.X
        local sliderPos = SliderBg.AbsolutePosition.X
        local sliderSize = SliderBg.AbsoluteSize.X
        local pct = math.clamp((inputPos - sliderPos) / sliderSize, 0, 1)
        
        SliderFill.Size = UDim2.new(pct, 0, 1, 0)
        Settings.FOV = math.floor(pct * Settings.MaxFOV)
        FOVLabel.Text = "FOV: " .. Settings.FOV
        FOVCircle.Radius = Settings.FOV
    end
end)

-- ФУНКЦИЯ АИМБОТА: ПОИСК ОТ ЦЕНТРА ЭКРАНА (А НЕ ОТ ПАЛЬЦА)
local function GetClosestPlayer()
    local NearestPlayer = nil
    local ShortestDistance = Settings.FOV
    -- Получаем реальный центр экрана
    local CenterScreen = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character and Player.Character:FindFirstChild(Settings.TargetPart) then
            local Hum = Player.Character:FindFirstChildOfClass("Humanoid")
            if Hum and Hum.Health > 0 then
                local TargetPart = Player.Character[Settings.TargetPart]
                local ScreenPos, OnScreen = Camera:WorldToViewportPoint(TargetPart.Position)

                if OnScreen then
                    -- Расстояние от центра экрана до игрока
                    local Distance = (Vector2.new(ScreenPos.X, ScreenPos.Y) - CenterScreen).Magnitude

                    if Distance < ShortestDistance then
                        ShortestDistance = Distance
                        NearestPlayer = Player
                    end
                end
            end
        end
    end
    return NearestPlayer
end

-- ОСНОВНОЙ ЦИКЛ РЕНДЕРА
RunService.RenderStepped:Connect(function()
    -- ЖЕСТКО ФИКСИРУЕМ КРУГ ПО ЦЕНТРУ ЭКРАНА
    local CenterScreen = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    FOVCircle.Position = CenterScreen

    -- Работа Аимбота
    if Settings.Aimbot then
        local Target = GetClosestPlayer()
        if Target and Target.Character and Target.Character:FindFirstChild(Settings.TargetPart) then
            local TargetPos = Target.Character[Settings.TargetPart].Position
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, TargetPos), 0.5)
        end
    end

    -- Работа ESP и Трейсеров
    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer then
            if not Player.Character or not Player.Character:FindFirstChildOfClass("Humanoid") or Player.Character:FindFirstChildOfClass("Humanoid").Health <= 0 then
                if ESPHighlights[Player] then ESPHighlights[Player]:Destroy(); ESPHighlights[Player] = nil end
                if TracerLines[Player] then TracerLines[Player].Visible = false end
                continue
            end

            local Character = Player.Character

            if Settings.ESP then
                if not ESPHighlights[Player] then
                    local Highlight = Instance.new("Highlight")
                    Highlight.FillColor = Color3.fromRGB(255, 50, 50)
                    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    Highlight.FillTransparency = 0.5
                    Highlight.Parent = Character
                    ESPHighlights[Player] = Highlight
                end
            else
                if ESPHighlights[Player] then ESPHighlights[Player]:Destroy(); ESPHighlights[Player] = nil end
            end

            if not TracerLines[Player] then
                local Line = Drawing.new("Line")
                Line.Thickness = 1.5
                Line.Color = Color3.fromRGB(255, 50, 50)
                Line.Transparency = 1
                TracerLines[Player] = Line
            end

            if Settings.Tracers then
                local RootPart = Character:FindFirstChild("HumanoidRootPart")
                if RootPart then
                    local Vector, OnScreen = Camera:WorldToViewportPoint(RootPart.Position)
                    if OnScreen then
                        TracerLines[Player].From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                        TracerLines[Player].To = Vector2.new(Vector.X, Vector.Y)
                        TracerLines[Player].Visible = true
                    else
                        TracerLines[Player].Visible = false
                    end
                end
            else
                TracerLines[Player].Visible = false
            end
        end
    end
end)

Players.PlayerRemoving:Connect(function(Player)
    if ESPHighlights[Player] then ESPHighlights[Player]:Destroy(); ESPHighlights[Player] = nil end
    if TracerLines[Player] then TracerLines[Player]:Remove(); TracerLines[Player] = nil end
end)

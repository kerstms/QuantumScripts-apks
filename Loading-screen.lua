local QuantumSplash = {}
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

QuantumSplash.BgColor = Color3.fromRGB(75, 0, 130)
QuantumSplash.AccentColor = Color3.fromRGB(20, 10, 30)

function QuantumSplash.Play(ShowWelcome)
    local SplashGui = Instance.new("ScreenGui")
    SplashGui.Name = "QuantumSplash"
    SplashGui.ResetOnSpawn = false
    SplashGui.Parent = CoreGui

    local SplashBg = Instance.new("Frame", SplashGui)
    SplashBg.Size = UDim2.new(1, 0, 1, 0)
    SplashBg.BackgroundColor3 = QuantumSplash.BgColor
    SplashBg.BorderSizePixel = 0

    for i = 1, 15 do
        local stick = Instance.new("Frame", SplashBg)
        stick.Size = UDim2.new(0, math.random(100, 200), 0, math.random(10, 30))
        stick.Position = UDim2.new(math.random(), 0, math.random(), 0)
        stick.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        stick.BorderSizePixel = 0
        Instance.new("UICorner", stick).CornerRadius = UDim.new(1, 0)
        stick.Rotation = math.random(0, 360)
        
        task.spawn(function()
            while stick.Parent do
                local targetPos = UDim2.new(math.random(), 0, math.random(), 0)
                local targetRot = math.random(0, 360)
                TweenService:Create(stick, TweenInfo.new(math.random(3, 6), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Position = targetPos,
                    Rotation = targetRot
                }):Play()
                task.wait(math.random(3, 6))
            end
        end)
    end

    task.wait(3.5)

    if ShowWelcome then
        local WelcomeFrame = Instance.new("Frame", SplashGui)
        WelcomeFrame.Size = UDim2.new(0, 350, 0, 400)
        WelcomeFrame.Position = UDim2.new(0.5, -175, 0.5, -200)
        WelcomeFrame.BackgroundColor3 = QuantumSplash.AccentColor
        WelcomeFrame.BorderSizePixel = 2
        WelcomeFrame.BorderColor3 = QuantumSplash.BgColor
        Instance.new("UICorner", WelcomeFrame).CornerRadius = UDim.new(0, 15)

        local Avatar = Instance.new("ImageLabel", WelcomeFrame)
        Avatar.Size = UDim2.new(0, 120, 0, 120)
        Avatar.Position = UDim2.new(0.5, -60, 0, 30)
        Avatar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150"
        Instance.new("UICorner", Avatar).CornerRadius = UDim.new(1, 0)

        local NameText = Instance.new("TextLabel", WelcomeFrame)
        NameText.Size = UDim2.new(1, 0, 0, 40)
        NameText.Position = UDim2.new(0, 0, 0, 160)
        NameText.BackgroundTransparency = 1
        NameText.Text = "¡Bienvenido, " .. LocalPlayer.DisplayName .. "!"
        NameText.TextColor3 = Color3.fromRGB(255, 255, 255)
        NameText.Font = Enum.Font.GothamBold
        NameText.TextSize = 22

        task.wait(2.5)
    end

    SplashGui:Destroy()
end

return QuantumSplash 

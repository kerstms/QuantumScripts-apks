local QuantumUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/ewertikezst/QuantumScripts-apks/main/QuantumUI.lua"))()

QuantumUI.ShowSplash(false)
local Menu = QuantumUI.CreateMenu("QuantumOS | MM2")

local State = { Aimbot = false, SilentAim = false, Noclip = false, FOV = 120 }

Menu:AddToggle("Silent Aim", false, function(v) State.SilentAim = v end)
Menu:AddToggle("Aimbot", false, function(v) State.Aimbot = v end)
Menu:AddToggle("Noclip", false, function(v) State.Noclip = v end)
Menu:AddSlider("Tamaño FOV", 50, 500, 120, function(v) State.FOV = v end)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

task.spawn(function()
    local FOVCircle
    pcall(function() FOVCircle = Drawing.new("Circle") FOVCircle.Thickness = 1.5 FOVCircle.Color = QuantumUI.AccentColor FOVCircle.Filled = false end)
    
    RunService.RenderStepped:Connect(function()
        pcall(function()
            if FOVCircle then
                FOVCircle.Position = UserInputService.TouchEnabled and (Camera.ViewportSize / 2) or UserInputService:GetMouseLocation()
                FOVCircle.Radius = State.FOV
                FOVCircle.Visible = State.Aimbot or State.SilentAim
            end
        end)
    end)
    
    RunService.Stepped:Connect(function()
        pcall(function()
            if State.Noclip and LocalPlayer.Character then
                for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end)
    end)
    
    local function getTarget()
        local closest, dist = nil, State.FOV
        local center = UserInputService.TouchEnabled and (Camera.ViewportSize / 2) or UserInputService:GetMouseLocation()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local screen, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
                if onScreen then
                    local d = (Vector2.new(screen.X, screen.Y) - center).Magnitude
                    if d < dist then dist = d closest = p.Character.Head end
                end
            end
        end
        return closest
    end
    
    RunService.RenderStepped:Connect(function()
        pcall(function()
            if State.Aimbot then
                local target = getTarget()
                if target then Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Position), 0.2) end
            end
        end)
    end)
    
    local oldIndex
    pcall(function()
        oldIndex = hookmetamethod(game, "__index", function(self, method)
            if self == game.Players.LocalPlayer:GetMouse() and method == "Hit" and State.SilentAim then
                local target = getTarget()
                if target then return CFrame.new(target.Position) end
            end
            return oldIndex(self, method)
        end)
    end)
end) 

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local TextLabel = Instance.new("TextLabel")
local status = Instance.new("TextLabel")

ScreenGui.Name = "SanderXYIntro"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.Position = UDim2.new(0.5, 0, 0.5, 10)
Frame.Size = UDim2.new(0, 260, 0, 130)
Frame.BackgroundTransparency = 1

UICorner.CornerRadius = UDim.new(0, 14)
UICorner.Parent = Frame

TextLabel.Parent = Frame
TextLabel.BackgroundTransparency = 1
TextLabel.Size = UDim2.new(1, -24, 0, 32)
TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
TextLabel.Position = UDim2.new(0.5, 0, 0.4, 0)
TextLabel.Font = Enum.Font.SourceSansBold
TextLabel.Text = (...) or "SanderXY Reversed by Hisako"
TextLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
TextLabel.TextScaled = true
TextLabel.TextXAlignment = Enum.TextXAlignment.Center

status.Parent = Frame
status.BackgroundTransparency = 1
status.Size = UDim2.new(1, 0, 0, 34)
status.AnchorPoint = Vector2.new(0.5, 0.5)
status.Position = UDim2.new(0.5, 0, 0.8, 0)
status.Font = Enum.Font.SourceSansBold
status.Text = "Loading..."
status.TextColor3 = Color3.fromRGB(255, 255, 255)
status.TextSize = 24
status.TextXAlignment = Enum.TextXAlignment.Center

game:GetService("TweenService"):Create(
    Frame, 
    TweenInfo.new(0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), 
    {Size = UDim2.new(0, 320, 0, 159), BackgroundTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0)}
):Play()

task.wait(0.9)

ScreenGui:Destroy()
return true

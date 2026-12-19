local modules = {}

modules.Main = function(...)
local modules = ...
modules.Brand = "SanderXY Reversed by Hisako"
local prefix = "[" .. modules.Brand .. "]"
if not game:IsLoaded() then game.Loaded:Wait() end
local players = game:GetService("Players")
if not players.LocalPlayer then players:GetPropertyChangedSignal("LocalPlayer"):Wait() end
local player = players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local existing = playerGui:FindFirstChild("SanderXYLauncher")
if playerGui:FindFirstChild("SanderXYHub") then
	warn(prefix .. " Already open. Press Left Ctrl if the window is hidden.")
	return
end
if existing then
	local title = existing:FindFirstChild("Brand", true)
	if not existing:IsA("ScreenGui") or not existing.Enabled or not title
		or not title:IsA("TextLabel") or title.Text ~= modules.Brand then return end
	existing:Destroy()
end

local tbl = {}
tbl["1"] = Instance.new("ScreenGui")
tbl["1"].Name = "SanderXYLauncher"
tbl["1"].ResetOnSpawn = false
tbl["1"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
tbl.a = Instance.new("Frame", tbl["1"])
tbl.a.BorderSizePixel = 0
tbl.a.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl.a.Size = UDim2.new(0, 393, 0, 256)
tbl.a.Position = UDim2.new(0.37994, 0, 0.41927, 0)
tbl.a.BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl.a.Name = "Panel"
tbl.d = Instance.new("UIStroke", tbl.a)
tbl.d.Color = Color3.fromRGB(255, 255, 255)
tbl.e = Instance.new("UICorner", tbl.a)
tbl.f = Instance.new("Frame", tbl.a)
tbl.f.BorderSizePixel = 0
tbl.f.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
tbl.f.Size = UDim2.new(0, 106, 0, 241)
tbl.f.Position = UDim2.new(0.01733, 0, 0.02733, 0)
tbl.f.BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl.f.Name = "Buttons"
tbl["10"] = Instance.new("UIStroke", tbl.f)
tbl["10"].Color = Color3.fromRGB(255, 255, 255)
tbl["11"] = Instance.new("UICorner", tbl.f)
tbl["12"] = Instance.new("TextButton", tbl.f)
tbl["12"].BorderSizePixel = 0
tbl["12"].TextTransparency = 1
tbl["12"].TextSize = 14
tbl["12"].AutoButtonColor = false
tbl["12"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["12"].BackgroundColor3 = Color3.fromRGB(53, 127, 26)
tbl["12"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["12"].ZIndex = 2
tbl["12"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["12"].Size = UDim2.new(0.83936, 0, 0.13795, 0)
tbl["12"].LayoutOrder = 2
tbl["12"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["12"].Text = ""
tbl["12"].Name = "WelcomeFrame"
tbl["12"].Position = UDim2.new(0.4882, 0, 0.2349, 0)
tbl["12"]:SetAttribute("AnimationType", "Rotate")
tbl["14"] = Instance.new("Frame", tbl["12"])
tbl["14"].BorderSizePixel = 0
tbl["14"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["14"].AnchorPoint = Vector2.new(0.5, 0)
tbl["14"].Size = UDim2.new(1, 0, 0.93, 0)
tbl["14"].Position = UDim2.new(0.49581, 0, 0.04178, 0)
tbl["14"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["14"].Name = "Background"
tbl["15"] = Instance.new("UIGradient", tbl["14"])
tbl["15"].Rotation = 90
tbl["15"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(68, 255, 39)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 246, 108))
	}
)
tbl["16"] = Instance.new("ImageLabel", tbl["14"])
tbl["16"].ZIndex = 0
tbl["16"].BorderSizePixel = 0
tbl["16"].ScaleType = Enum.ScaleType.Tile
tbl["16"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["16"].ImageTransparency = 0.9
tbl["16"].Image = "rbxassetid://6907781960"
tbl["16"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["16"].Size = UDim2.new(1, 0, 1, 0)
tbl["16"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["16"].BackgroundTransparency = 1
tbl["16"].Name = "Texture"
tbl["16"].Position = UDim2.new(-0.00369, 0, 0.00993, 0)
tbl["17"] = Instance.new("UICorner", tbl["16"])
tbl["17"].CornerRadius = UDim.new(0.1, 0)
tbl["18"] = Instance.new("UICorner", tbl["14"])
tbl["18"].CornerRadius = UDim.new(0.1, 0)
tbl["19"] = Instance.new("TextLabel", tbl["12"])
tbl["19"].TextWrapped = true
tbl["19"].BorderSizePixel = 0
tbl["19"].TextSize = 14
tbl["19"].TextScaled = true
tbl["19"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["19"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["19"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["19"].BackgroundTransparency = 1
tbl["19"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["19"].Size = UDim2.new(0.95749, 0, 0.51704, 0)
tbl["19"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["19"].Text = "HOME"
tbl["19"].Name = "Title"
tbl["19"].Position = UDim2.new(0.4918, 0, 0.49613, 0)
tbl["1a"] = Instance.new("UIStroke", tbl["19"])
tbl["1a"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["1a"].Thickness = 2
tbl["1a"].Color = Color3.fromRGB(53, 127, 26)
tbl["1b"] = Instance.new("UIStroke", tbl["12"])
tbl["1b"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["1b"].Thickness = 2
tbl["1b"].Color = Color3.fromRGB(53, 127, 26)
tbl["1c"] = Instance.new("UICorner", tbl["12"])
tbl["1c"].CornerRadius = UDim.new(0.1, 0)
tbl["1d"] = Instance.new("TextButton", tbl.f)
tbl["1d"].BorderSizePixel = 0
tbl["1d"].TextTransparency = 1
tbl["1d"].TextSize = 14
tbl["1d"].AutoButtonColor = false
tbl["1d"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["1d"].BackgroundColor3 = Color3.fromRGB(53, 118, 146)
tbl["1d"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["1d"].ZIndex = 2
tbl["1d"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["1d"].Size = UDim2.new(0.8382, 0, 0.12744, 0)
tbl["1d"].LayoutOrder = 3
tbl["1d"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["1d"].Text = ""
tbl["1d"].Name = "DiscordFrame"
tbl["1d"].Position = UDim2.new(0.49125, 0, 0.60566, 0)
tbl["1d"]:SetAttribute("AnimationType", "TextRotate")
tbl["1e"] = Instance.new("Frame", tbl["1d"])
tbl["1e"].BorderSizePixel = 0
tbl["1e"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["1e"].AnchorPoint = Vector2.new(0.5, 0)
tbl["1e"].Size = UDim2.new(0.98984, 0, 0.95609, 0)
tbl["1e"].Position = UDim2.new(0.50009, 0, 0.01647, 0)
tbl["1e"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["1e"].Name = "Background"
tbl["1f"] = Instance.new("UIGradient", tbl["1e"])
tbl["1f"].Rotation = 90
tbl["1f"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(9, 67, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(117, 173, 255))
	}
)
tbl["20"] = Instance.new("ImageLabel", tbl["1e"])
tbl["20"].ZIndex = 0
tbl["20"].BorderSizePixel = 0
tbl["20"].ScaleType = Enum.ScaleType.Tile
tbl["20"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["20"].ImageTransparency = 0.9
tbl["20"].Image = "rbxassetid://6907781960"
tbl["20"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["20"].Size = UDim2.new(1, 0, 1, 0)
tbl["20"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["20"].BackgroundTransparency = 1
tbl["20"].Name = "Texture"
tbl["20"].Position = UDim2.new(-0.0116, 0, -0.0534, 0)
tbl["21"] = Instance.new("UICorner", tbl["20"])
tbl["21"].CornerRadius = UDim.new(0.1, 0)
tbl["22"] = Instance.new("UICorner", tbl["1e"])
tbl["22"].CornerRadius = UDim.new(0.1, 0)
tbl["23"] = Instance.new("TextLabel", tbl["1d"])
tbl["23"].TextWrapped = true
tbl["23"].BorderSizePixel = 0
tbl["23"].TextSize = 14
tbl["23"].TextScaled = true
tbl["23"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["23"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["23"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["23"].BackgroundTransparency = 1
tbl["23"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["23"].Size = UDim2.new(1, 0, 0.6, 0)
tbl["23"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["23"].Text = "DISCORD"
tbl["23"].Name = "Title"
tbl["23"].Position = UDim2.new(0.47862, 0, 0.49669, 0)
tbl["24"] = Instance.new("UIStroke", tbl["23"])
tbl["24"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["24"].Thickness = 2
tbl["24"].Color = Color3.fromRGB(53, 118, 146)
tbl["25"] = Instance.new("UIStroke", tbl["1d"])
tbl["25"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["25"].Thickness = 2
tbl["25"].Color = Color3.fromRGB(53, 118, 146)
tbl["26"] = Instance.new("UICorner", tbl["1d"])
tbl["26"].CornerRadius = UDim.new(0.1, 0)
tbl["27"] = Instance.new("TextButton", tbl.f)
tbl["27"].BorderSizePixel = 0
tbl["27"].TextTransparency = 1
tbl["27"].TextSize = 14
tbl["27"].AutoButtonColor = false
tbl["27"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["27"].BackgroundColor3 = Color3.fromRGB(177, 124, 44)
tbl["27"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["27"].ZIndex = 2
tbl["27"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["27"].Size = UDim2.new(0.83792, 0, 0.12679, 0)
tbl["27"].LayoutOrder = 6
tbl["27"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["27"].Text = ""
tbl["27"].Name = "DeluxFrame"
tbl["27"].Position = UDim2.new(0.49339, 0, 0.78226, 0)
tbl["27"]:SetAttribute("AnimationType", "SharpCorners")
tbl["28"] = Instance.new("Frame", tbl["27"])
tbl["28"].BorderSizePixel = 0
tbl["28"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["28"].AnchorPoint = Vector2.new(0.5, 0)
tbl["28"].Size = UDim2.new(0.96809, 0, 0.93, 0)
tbl["28"].Position = UDim2.new(0.49006, 0, 0.04701, 0)
tbl["28"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["28"].Name = "Background"
tbl["29"] = Instance.new("UIGradient", tbl["28"])
tbl["29"].Rotation = 90
tbl["29"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 182, 63)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 247, 115))
	}
)
tbl["2a"] = Instance.new("ImageLabel", tbl["28"])
tbl["2a"].ZIndex = 0
tbl["2a"].BorderSizePixel = 0
tbl["2a"].ScaleType = Enum.ScaleType.Tile
tbl["2a"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["2a"].ImageTransparency = 0.9
tbl["2a"].Image = "rbxassetid://6907781960"
tbl["2a"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["2a"].Size = UDim2.new(1, 0, 1, 0)
tbl["2a"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["2a"].BackgroundTransparency = 1
tbl["2a"].Name = "Texture"
tbl["2a"].Position = UDim2.new(0.00637, 0, -0.0144, 0)
tbl["2b"] = Instance.new("UICorner", tbl["2a"])
tbl["2b"].CornerRadius = UDim.new(0.1, 0)
tbl["2c"] = Instance.new("UICorner", tbl["28"])
tbl["2c"].CornerRadius = UDim.new(0.1, 0)
tbl["2d"] = Instance.new("TextLabel", tbl["27"])
tbl["2d"].TextWrapped = true
tbl["2d"].BorderSizePixel = 0
tbl["2d"].TextSize = 14
tbl["2d"].TextScaled = true
tbl["2d"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["2d"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["2d"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["2d"].BackgroundTransparency = 1
tbl["2d"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["2d"].Size = UDim2.new(1, 0, 0.6, 0)
tbl["2d"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["2d"].Text = "DELUX"
tbl["2d"].Name = "Title"
tbl["2d"].Position = UDim2.new(0.49669, 0, 0.52803, 0)
tbl["2e"] = Instance.new("UIStroke", tbl["2d"])
tbl["2e"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["2e"].Thickness = 2
tbl["2e"].Color = Color3.fromRGB(177, 124, 44)
tbl["2f"] = Instance.new("UIStroke", tbl["27"])
tbl["2f"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["2f"].Thickness = 2
tbl["2f"].Color = Color3.fromRGB(177, 124, 44)
tbl["30"] = Instance.new("UICorner", tbl["27"])
tbl["30"].CornerRadius = UDim.new(0.1, 0)
tbl["31"] = Instance.new("TextButton", tbl.f)
tbl["31"].BorderSizePixel = 0
tbl["31"].TextTransparency = 1
tbl["31"].TextSize = 14
tbl["31"].AutoButtonColor = false
tbl["31"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["31"].BackgroundColor3 = Color3.fromRGB(103, 27, 27)
tbl["31"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["31"].ZIndex = 2
tbl["31"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["31"].Size = UDim2.new(0.83936, 0, 0.13804, 0)
tbl["31"].LayoutOrder = 1
tbl["31"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["31"].Text = ""
tbl["31"].Name = "ScriptsFrame"
tbl["31"].Position = UDim2.new(0.47876, 0, 0.41934, 0)
tbl["31"]:SetAttribute("AnimationType", "Basic")
tbl["32"] = Instance.new("Frame", tbl["31"])
tbl["32"].BorderSizePixel = 0
tbl["32"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["32"].AnchorPoint = Vector2.new(0.5, 0)
tbl["32"].Size = UDim2.new(0.98755, 0, 0.93, 0)
tbl["32"].Position = UDim2.new(0.51206, 0, 0.04133, 0)
tbl["32"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["32"].Name = "Background"
tbl["33"] = Instance.new("ImageLabel", tbl["32"])
tbl["33"].ZIndex = 0
tbl["33"].BorderSizePixel = 0
tbl["33"].ScaleType = Enum.ScaleType.Tile
tbl["33"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["33"].ImageTransparency = 0.9
tbl["33"].Image = "rbxassetid://6907781960"
tbl["33"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["33"].Size = UDim2.new(1, 0, 1, 0)
tbl["33"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["33"].BackgroundTransparency = 1
tbl["33"].Name = "Texture"
tbl["33"].Position = UDim2.new(-0.03547, 0, 0.00029, 0)
tbl["34"] = Instance.new("UICorner", tbl["33"])
tbl["34"].CornerRadius = UDim.new(0.1, 0)
tbl["35"] = Instance.new("UIGradient", tbl["32"])
tbl["35"].Rotation = 90
tbl["35"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 29, 29)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 99, 99))
	}
)
tbl["36"] = Instance.new("UICorner", tbl["32"])
tbl["36"].CornerRadius = UDim.new(0.1, 0)
tbl["37"] = Instance.new("TextLabel", tbl["31"])
tbl["37"].TextWrapped = true
tbl["37"].BorderSizePixel = 0
tbl["37"].TextSize = 14
tbl["37"].TextScaled = true
tbl["37"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["37"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["37"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["37"].BackgroundTransparency = 1
tbl["37"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["37"].Size = UDim2.new(1.01769, 0, 0.6, 0)
tbl["37"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["37"].Text = "SCRIPTS"
tbl["37"].Name = "Title"
tbl["37"].Position = UDim2.new(0.52514, 0, 0.5508, 0)
tbl["38"] = Instance.new("UIStroke", tbl["37"])
tbl["38"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["38"].Thickness = 2
tbl["38"].Color = Color3.fromRGB(103, 27, 27)
tbl["39"] = Instance.new("UIStroke", tbl["31"])
tbl["39"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["39"].Thickness = 2
tbl["39"].Color = Color3.fromRGB(103, 27, 27)
tbl["3a"] = Instance.new("UICorner", tbl["31"])
tbl["3a"].CornerRadius = UDim.new(0.1, 0)
tbl["3b"] = Instance.new("UIScale", tbl.a)
tbl["3c"] = Instance.new("Frame", tbl.a)
tbl["3c"].BorderSizePixel = 0
tbl["3c"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["3c"].Size = UDim2.new(0, 259, 0, 242)
tbl["3c"].Position = UDim2.new(0.32316, 0, 0.02344, 0)
tbl["3c"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["3c"].Name = "Pages"
tbl["3d"] = Instance.new("Frame", tbl["3c"])
tbl["3d"].BorderSizePixel = 0
tbl["3d"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["3d"].Size = UDim2.new(0, 259, 0, 242)
tbl["3d"].Position = UDim2.new(-0.00117, 0, 0.00278, 0)
tbl["3d"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["3d"].Name = "WelcomePage"
tbl["3e"] = Instance.new("ImageLabel", tbl["3d"])
tbl["3e"].BorderSizePixel = 0
tbl["3e"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["3e"].Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
tbl["3e"].Size = UDim2.new(0, 157, 0, 157)
tbl["3e"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["3e"].Name = "zdjecie"
tbl["3e"].Position = UDim2.new(0.19691, 0, 0.04545, 0)
tbl["3f"] = Instance.new("UICorner", tbl["3e"])
tbl["3f"].CornerRadius = UDim.new(1, 0)
tbl["40"] = Instance.new("TextLabel", tbl["3d"])
tbl["40"].TextWrapped = true
tbl["40"].BorderSizePixel = 0
tbl["40"].TextSize = 14
tbl["40"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
tbl["40"].TextScaled = true
tbl["40"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["40"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Normal
)
tbl["40"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["40"].Size = UDim2.new(0, 257, 0, 43)
tbl["40"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["40"].Text = modules.Brand .. "\nWelcome, " .. player.DisplayName
tbl["40"].Name = "Witaj"
tbl["40"].Position = UDim2.new(0.00468, 0, 0.75428, 0)
tbl["41"] = Instance.new("Frame", tbl["3c"])
tbl["41"].BorderSizePixel = 0
tbl["41"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["41"].Size = UDim2.new(0, 259, 0, 242)
tbl["41"].Position = UDim2.new(0.00269, 0, 0.00278, 0)
tbl["41"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["41"].Name = "DeluxPage"
tbl["42"] = Instance.new("ImageLabel", tbl["41"])
tbl["42"].BorderSizePixel = 0
tbl["42"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["42"].Image = "rbxassetid://106811703145246"
tbl["42"].Size = UDim2.new(0, 130, 0, 130)
tbl["42"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["42"].Position = UDim2.new(0.24758, 0, 0.00413, 0)
tbl["43"] = Instance.new("UICorner", tbl["42"])
tbl["44"] = Instance.new("TextButton", tbl["41"])
tbl["44"].BorderSizePixel = 0
tbl["44"].TextTransparency = 1
tbl["44"].TextSize = 14
tbl["44"].AutoButtonColor = false
tbl["44"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["44"].BackgroundColor3 = Color3.fromRGB(177, 124, 44)
tbl["44"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["44"].ZIndex = 2
tbl["44"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["44"].Size = UDim2.new(0.69812, 0, 0.12506, 0)
tbl["44"].LayoutOrder = 6
tbl["44"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["44"].Text = ""
tbl["44"].Name = "StartDelux"
tbl["44"].Position = UDim2.new(0.50115, 0, 0.93443, 0)
tbl["44"]:SetAttribute("AnimationType", "SharpCorners")
tbl["46"] = Instance.new("Frame", tbl["44"])
tbl["46"].BorderSizePixel = 0
tbl["46"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["46"].AnchorPoint = Vector2.new(0.5, 0)
tbl["46"].Size = UDim2.new(1.00265, 0, 0.93, 0)
tbl["46"].Position = UDim2.new(0.50133, 0, 0.05474, 0)
tbl["46"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["46"].Name = "Background"
tbl["47"] = Instance.new("UIGradient", tbl["46"])
tbl["47"].Rotation = 90
tbl["47"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 0)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 195, 90))
	}
)
tbl["48"] = Instance.new("ImageLabel", tbl["46"])
tbl["48"].ZIndex = 0
tbl["48"].BorderSizePixel = 0
tbl["48"].ScaleType = Enum.ScaleType.Tile
tbl["48"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["48"].ImageTransparency = 0.9
tbl["48"].Image = "rbxassetid://6907781960"
tbl["48"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["48"].Size = UDim2.new(1, 0, 1, 0)
tbl["48"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["48"].BackgroundTransparency = 1
tbl["48"].Name = "Texture"
tbl["48"].Position = UDim2.new(6.0000000000000002e-05, 0, -0.05042, 0)
tbl["49"] = Instance.new("UICorner", tbl["48"])
tbl["49"].CornerRadius = UDim.new(0.1, 0)
tbl["4a"] = Instance.new("UICorner", tbl["46"])
tbl["4a"].CornerRadius = UDim.new(0.1, 0)
tbl["4b"] = Instance.new("TextLabel", tbl["44"])
tbl["4b"].TextWrapped = true
tbl["4b"].BorderSizePixel = 0
tbl["4b"].TextSize = 14
tbl["4b"].TextScaled = true
tbl["4b"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["4b"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["4b"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["4b"].BackgroundTransparency = 1
tbl["4b"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["4b"].Size = UDim2.new(1, 0, 0.6, 0)
tbl["4b"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["4b"].Text = "Run Delux"
tbl["4b"].Name = "Title"
tbl["4b"].Position = UDim2.new(0.49509, 0, 0.51694, 0)
tbl["4c"] = Instance.new("UIStroke", tbl["4b"])
tbl["4c"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["4c"].Thickness = 2
tbl["4c"].Color = Color3.fromRGB(177, 124, 44)
tbl["4d"] = Instance.new("UIStroke", tbl["44"])
tbl["4d"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["4d"].Thickness = 2
tbl["4d"].Color = Color3.fromRGB(177, 124, 44)
tbl["4e"] = Instance.new("UICorner", tbl["44"])
tbl["4e"].CornerRadius = UDim.new(0.1, 0)
tbl["4f"] = Instance.new("TextLabel", tbl["41"])
tbl["4f"].TextWrapped = true
tbl["4f"].BorderSizePixel = 0
tbl["4f"].TextSize = 14
tbl["4f"].TextScaled = true
tbl["4f"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["4f"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Normal
)
tbl["4f"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["4f"].Size = UDim2.new(0, 258, 0, 73)
tbl["4f"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["4f"].Text =
	"Delux is free for everyone. Customize your avatar, try trails, play music and use the spectator camera."
tbl["4f"].Position = UDim2.new(0.00117, 0, 0.54248, 0)
tbl["50"] = Instance.new("Frame", tbl["3c"])
tbl["50"].BorderSizePixel = 0
tbl["50"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["50"].Size = UDim2.new(0, 259, 0, 242)
tbl["50"].Position = UDim2.new(0.00269, 0, 0.00278, 0)
tbl["50"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["50"].Name = "DiscordPage"
tbl["51"] = Instance.new("ImageLabel", tbl["50"])
tbl["51"].BorderSizePixel = 0
tbl["51"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["51"].Image = "rbxassetid://73933234818641"
tbl["51"].Size = UDim2.new(0, 259, 0, 130)
tbl["51"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["52"] = Instance.new("UICorner", tbl["51"])
tbl["53"] = Instance.new("TextLabel", tbl["50"])
tbl["53"].TextWrapped = true
tbl["53"].BorderSizePixel = 0
tbl["53"].TextSize = 14
tbl["53"].TextScaled = true
tbl["53"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["53"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Normal
)
tbl["53"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["53"].Size = UDim2.new(0, 259, 0, 70)
tbl["53"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["53"].Text =
	"Show the invite link for the " .. modules.Brand .. " community."
tbl["53"].Position = UDim2.new(0.00117, 0, 0.55785, 0)
tbl["54"] = Instance.new("TextButton", tbl["50"])
tbl["54"].BorderSizePixel = 0
tbl["54"].TextTransparency = 1
tbl["54"].TextSize = 14
tbl["54"].AutoButtonColor = false
tbl["54"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["54"].BackgroundColor3 = Color3.fromRGB(177, 124, 44)
tbl["54"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["54"].ZIndex = 2
tbl["54"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["54"].Size = UDim2.new(0.69812, 0, 0.12506, 0)
tbl["54"].LayoutOrder = 6
tbl["54"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["54"].Text = ""
tbl["54"].Name = "ShowInvite"
tbl["54"].Position = UDim2.new(0.50115, 0, 0.93443, 0)
tbl["54"]:SetAttribute("AnimationType", "SharpCorners")
tbl["56"] = Instance.new("Frame", tbl["54"])
tbl["56"].BorderSizePixel = 0
tbl["56"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["56"].AnchorPoint = Vector2.new(0.5, 0)
tbl["56"].Size = UDim2.new(1.00265, 0, 0.93, 0)
tbl["56"].Position = UDim2.new(0.50133, 0, 0.05474, 0)
tbl["56"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["56"].Name = "Background"
tbl["57"] = Instance.new("UIGradient", tbl["56"])
tbl["57"].Rotation = 90
tbl["57"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 0)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 195, 90))
	}
)
tbl["58"] = Instance.new("ImageLabel", tbl["56"])
tbl["58"].ZIndex = 0
tbl["58"].BorderSizePixel = 0
tbl["58"].ScaleType = Enum.ScaleType.Tile
tbl["58"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["58"].ImageTransparency = 0.9
tbl["58"].Image = "rbxassetid://6907781960"
tbl["58"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["58"].Size = UDim2.new(1, 0, 1, 0)
tbl["58"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["58"].BackgroundTransparency = 1
tbl["58"].Name = "Texture"
tbl["58"].Position = UDim2.new(6.0000000000000002e-05, 0, -0.05042, 0)
tbl["59"] = Instance.new("UICorner", tbl["58"])
tbl["59"].CornerRadius = UDim.new(0.1, 0)
tbl["5a"] = Instance.new("UICorner", tbl["56"])
tbl["5a"].CornerRadius = UDim.new(0.1, 0)
tbl["5b"] = Instance.new("TextLabel", tbl["54"])
tbl["5b"].TextWrapped = true
tbl["5b"].BorderSizePixel = 0
tbl["5b"].TextSize = 14
tbl["5b"].TextScaled = true
tbl["5b"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["5b"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["5b"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["5b"].BackgroundTransparency = 1
tbl["5b"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["5b"].Size = UDim2.new(1, 0, 0.6, 0)
tbl["5b"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["5b"].Text = "Show invite"
tbl["5b"].Name = "Title"
tbl["5b"].Position = UDim2.new(0.49509, 0, 0.51694, 0)
tbl["5c"] = Instance.new("UIStroke", tbl["5b"])
tbl["5c"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["5c"].Thickness = 2
tbl["5c"].Color = Color3.fromRGB(177, 124, 44)
tbl["5d"] = Instance.new("UIStroke", tbl["54"])
tbl["5d"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["5d"].Thickness = 2
tbl["5d"].Color = Color3.fromRGB(177, 124, 44)
tbl["5e"] = Instance.new("UICorner", tbl["54"])
tbl["5e"].CornerRadius = UDim.new(0.1, 0)
tbl["5f"] = Instance.new("Frame", tbl["3c"])
tbl["5f"].BorderSizePixel = 0
tbl["5f"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["5f"].Size = UDim2.new(0, 259, 0, 242)
tbl["5f"].Position = UDim2.new(-0.00503, 0, 0.00691, 0)
tbl["5f"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["5f"].Name = "ScriptsPage"
tbl["60"] = Instance.new("ImageLabel", tbl["5f"])
tbl["60"].BorderSizePixel = 0
tbl["60"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["60"].Image = "rbxassetid://88947738158588"
tbl["60"].Size = UDim2.new(0, 113, 0, 69)
tbl["60"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["60"].Position = UDim2.new(0.05405, 0, 0.57025, 0)
tbl["61"] = Instance.new("UICorner", tbl["60"])
tbl["62"] = Instance.new("ImageLabel", tbl["5f"])
tbl["62"].BorderSizePixel = 0
tbl["62"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["62"].Image = "rbxassetid://121592283325267"
tbl["62"].Size = UDim2.new(0, 114, 0, 70)
tbl["62"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["62"].Position = UDim2.new(0.05405, 0, 0.13636, 0)
tbl["63"] = Instance.new("UICorner", tbl["62"])
tbl["64"] = Instance.new("TextButton", tbl["5f"])
tbl["64"].BorderSizePixel = 0
tbl["64"].TextTransparency = 1
tbl["64"].TextSize = 14
tbl["64"].AutoButtonColor = false
tbl["64"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["64"].BackgroundColor3 = Color3.fromRGB(118, 144, 177)
tbl["64"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["64"].ZIndex = 2
tbl["64"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["64"].Size = UDim2.new(0.39107, 0, 0.12506, 0)
tbl["64"].LayoutOrder = 6
tbl["64"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["64"].Text = ""
tbl["64"].Name = "ExecuteFree"
tbl["64"].Position = UDim2.new(0.72958, 0, 0.44683, 0)
tbl["64"]:SetAttribute("AnimationType", "SharpCorners")
tbl["66"] = Instance.new("Frame", tbl["64"])
tbl["66"].BorderSizePixel = 0
tbl["66"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["66"].AnchorPoint = Vector2.new(0.5, 0)
tbl["66"].Size = UDim2.new(0.98247, 0, 0.93, 0)
tbl["66"].Position = UDim2.new(0.49495, 0, 0.06721, 0)
tbl["66"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["66"].Name = "Background"
tbl["67"] = Instance.new("UIGradient", tbl["66"])
tbl["67"].Rotation = 90
tbl["67"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(118, 254, 255)),
		ColorSequenceKeypoint.new(0.965, Color3.fromRGB(153, 172, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 172, 255))
	}
)
tbl["68"] = Instance.new("ImageLabel", tbl["66"])
tbl["68"].ZIndex = 0
tbl["68"].BorderSizePixel = 0
tbl["68"].ScaleType = Enum.ScaleType.Tile
tbl["68"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["68"].ImageTransparency = 0.9
tbl["68"].Image = "rbxassetid://6907781960"
tbl["68"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["68"].Size = UDim2.new(1, 0, 1, 0)
tbl["68"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["68"].BackgroundTransparency = 1
tbl["68"].Name = "Texture"
tbl["68"].Position = UDim2.new(-0.01174, 0, -0.0063, 0)
tbl["69"] = Instance.new("UICorner", tbl["68"])
tbl["69"].CornerRadius = UDim.new(0.1, 0)
tbl["6a"] = Instance.new("UICorner", tbl["66"])
tbl["6a"].CornerRadius = UDim.new(0.1, 0)
tbl["6b"] = Instance.new("TextLabel", tbl["64"])
tbl["6b"].TextWrapped = true
tbl["6b"].BorderSizePixel = 0
tbl["6b"].TextSize = 14
tbl["6b"].TextScaled = true
tbl["6b"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["6b"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["6b"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["6b"].BackgroundTransparency = 1
tbl["6b"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["6b"].Size = UDim2.new(1, 0, 0.6, 0)
tbl["6b"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["6b"].Text = "Run Free"
tbl["6b"].Name = "Title"
tbl["6b"].Position = UDim2.new(0.48323, 0, 0.51771, 0)
tbl["6c"] = Instance.new("UIStroke", tbl["6b"])
tbl["6c"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["6c"].Thickness = 2
tbl["6c"].Color = Color3.fromRGB(39, 141, 141)
tbl["6d"] = Instance.new("UIStroke", tbl["64"])
tbl["6d"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["6d"].Thickness = 2
tbl["6d"].Color = Color3.fromRGB(60, 75, 85)
tbl["6e"] = Instance.new("UICorner", tbl["64"])
tbl["6e"].CornerRadius = UDim.new(0.1, 0)
tbl["6f"] = Instance.new("TextButton", tbl["5f"])
tbl["6f"].BorderSizePixel = 0
tbl["6f"].TextTransparency = 1
tbl["6f"].TextSize = 14
tbl["6f"].AutoButtonColor = false
tbl["6f"].TextColor3 = Color3.fromRGB(0, 0, 0)
tbl["6f"].BackgroundColor3 = Color3.fromRGB(177, 124, 44)
tbl["6f"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["6f"].ZIndex = 2
tbl["6f"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["6f"].Size = UDim2.new(0.38375, 0, 0.12506, 0)
tbl["6f"].LayoutOrder = 6
tbl["6f"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["6f"].Text = ""
tbl["6f"].Name = "ExecuteDelux"
tbl["6f"].Position = UDim2.new(0.72783, 0, 0.89311, 0)
tbl["6f"]:SetAttribute("AnimationType", "SharpCorners")
tbl["71"] = Instance.new("Frame", tbl["6f"])
tbl["71"].BorderSizePixel = 0
tbl["71"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["71"].AnchorPoint = Vector2.new(0.5, 0)
tbl["71"].Size = UDim2.new(0.98247, 0, 0.93, 0)
tbl["71"].Position = UDim2.new(0.49747, 0, 0.05474, 0)
tbl["71"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["71"].Name = "Background"
tbl["72"] = Instance.new("UIGradient", tbl["71"])
tbl["72"].Rotation = 90
tbl["72"].Color = ColorSequence.new(
	{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 182, 63)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 247, 115))
	}
)
tbl["73"] = Instance.new("ImageLabel", tbl["71"])
tbl["73"].ZIndex = 0
tbl["73"].BorderSizePixel = 0
tbl["73"].ScaleType = Enum.ScaleType.Tile
tbl["73"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["73"].ImageTransparency = 0.9
tbl["73"].Image = "rbxassetid://6907781960"
tbl["73"].TileSize = UDim2.new(0, 40, 0, 40)
tbl["73"].Size = UDim2.new(1, 0, 1, 0)
tbl["73"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["73"].BackgroundTransparency = 1
tbl["73"].Name = "Texture"
tbl["73"].Position = UDim2.new(-0.00137, 0, -0.01489, 0)
tbl["74"] = Instance.new("UICorner", tbl["73"])
tbl["74"].CornerRadius = UDim.new(0.1, 0)
tbl["75"] = Instance.new("UICorner", tbl["71"])
tbl["75"].CornerRadius = UDim.new(0.1, 0)
tbl["76"] = Instance.new("TextLabel", tbl["6f"])
tbl["76"].TextWrapped = true
tbl["76"].BorderSizePixel = 0
tbl["76"].TextSize = 14
tbl["76"].TextScaled = true
tbl["76"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl["76"].FontFace = Font.new(
	"rbxasset://fonts/families/FredokaOne.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
tbl["76"].TextColor3 = Color3.fromRGB(255, 255, 255)
tbl["76"].BackgroundTransparency = 1
tbl["76"].AnchorPoint = Vector2.new(0.5, 0.5)
tbl["76"].Size = UDim2.new(1, 0, 0.6, 0)
tbl["76"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["76"].Text = "Run Delux"
tbl["76"].Name = "Title"
tbl["76"].Position = UDim2.new(0.4909, 0, 0.51694, 0)
tbl["77"] = Instance.new("UIStroke", tbl["76"])
tbl["77"].LineJoinMode = Enum.LineJoinMode.Miter
tbl["77"].Thickness = 2
tbl["77"].Color = Color3.fromRGB(177, 124, 44)
tbl["78"] = Instance.new("UIStroke", tbl["6f"])
tbl["78"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tbl["78"].Thickness = 2
tbl["78"].Color = Color3.fromRGB(177, 124, 44)
tbl["79"] = Instance.new("UICorner", tbl["6f"])
tbl["79"].CornerRadius = UDim.new(0.1, 0)
tbl["7a"] = Instance.new("TextLabel", tbl["5f"])
tbl["7a"].TextWrapped = true
tbl["7a"].BorderSizePixel = 0
tbl["7a"].TextSize = 14
tbl["7a"].TextScaled = true
tbl["7a"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["7a"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Normal
)
tbl["7a"].TextColor3 = Color3.fromRGB(57, 255, 255)
tbl["7a"].Size = UDim2.new(0, 109, 0, 60)
tbl["7a"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["7a"].Text = "Free • Avatar, camera and radio"
tbl["7a"].Position = UDim2.new(0.5238, 0, 0.09091, 0)
tbl["7b"] = Instance.new("TextLabel", tbl["5f"])
tbl["7b"].TextWrapped = true
tbl["7b"].BorderSizePixel = 0
tbl["7b"].TextSize = 14
tbl["7b"].TextScaled = true
tbl["7b"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tbl["7b"].FontFace = Font.new(
	"rbxasset://fonts/families/SourceSansPro.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Normal
)
tbl["7b"].TextColor3 = Color3.fromRGB(255, 255, 0)
tbl["7b"].Size = UDim2.new(0, 109, 0, 60)
tbl["7b"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl["7b"].Text = "Delux • Avatar, music and tools"
tbl["7b"].Position = UDim2.new(0.52766, 0, 0.53719, 0)

local launcher, panel = tbl["1"], tbl.a
local pages, buttons = panel.Pages, panel.Buttons
local title = Instance.new("TextLabel")
title.Name = "Brand"
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, -12, 0, 20)
title.Position = UDim2.new(0, 6, 0, 1)
title.Text = modules.Brand
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Parent = pages.ScriptsPage
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.5)
local function resize()
	local size = launcher.AbsoluteSize
	if size.X > 0 and size.Y > 0 then
		panel.UIScale.Scale = math.min(1.25, size.X / 420, size.Y / 280)
	end
end
launcher:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)

local function show(page)
	for _, item in ipairs(pages:GetChildren()) do
		if item:IsA("Frame") then item.Visible = item == page end
	end
end
for _, name in ipairs({ "Welcome", "Scripts", "Delux", "Discord" }) do
	local page = pages[name .. "Page"]
	buttons[name .. "Frame"].Activated:Connect(function() show(page) end)
end
pages.WelcomePage.zdjecie.Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=420&h=420"
pages.DiscordPage.ShowInvite.Activated:Connect(function()
	tbl["53"].Text = "dsc.gg/sanderteam"
end)

local launching = false
local function launch(edition)
	if launching then return end
	launching = true
	local ok, reason = pcall(function()
		modules.Hub(modules, edition, function() launcher.Enabled = true end)
	end)
	if ok then
		launcher.Enabled = false
		launching = false
	else
		warn(prefix .. " " .. edition, reason)
		launching = false
		local partial = playerGui:FindFirstChild("SanderXYHub")
		if partial then partial:Destroy() end
		pages.WelcomePage.Witaj.Text = "Launch failed. Check the console."
		show(pages.WelcomePage)
	end
end

pages.ScriptsPage.ExecuteFree.Activated:Connect(function() launch("Free") end)
pages.ScriptsPage.ExecuteDelux.Activated:Connect(function() launch("Delux") end)
pages.DeluxPage.StartDelux.Activated:Connect(function() launch("Delux") end)
show(pages.ScriptsPage)
launcher.Enabled = false
launcher.Parent = playerGui
local ok, reason = pcall(modules.Intro, modules.Brand)
if not ok then warn(prefix .. " Intro", reason) end
launcher.Enabled = true
resize()
end

modules.Intro = function(...)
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
end

modules.UI = function(...)
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local Library = {
	Elements = {},
	ThemeObjects = {},
	Connections = {},
	Flags = {},
	Themes = {
    Default = {
			Main = Color3.fromRGB(0, 0, 0),
			Second = Color3.fromRGB(0, 0, 0),
			Stroke = Color3.fromRGB(0, 255, 255),
			Divider = Color3.fromRGB(60, 60, 60),
			Text = Color3.fromRGB(255, 255, 255),
			TextDark = Color3.fromRGB(0, 255, 255)
    }
},
	SelectedTheme = "Default",
	Font = Enum.Font.Gotham
}

local function GetIcon(IconName)
	return nil
end

local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local Container = Instance.new("ScreenGui")
Container.Name = "SanderXYHub"
Container.ResetOnSpawn = false
Container.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Container.DisplayOrder = 10
Container.Parent = playerGui

function Library:IsRunning()
	return Container.Parent == playerGui
end

local function AddConnection(Signal, Function)
	if (not Library:IsRunning()) then
		return
	end
	local SignalConnect = Signal:Connect(Function)
	table.insert(Library.Connections, SignalConnect)
	return SignalConnect
end

Container.Destroying:Connect(function()
	for _, connection in ipairs(Library.Connections) do
		connection:Disconnect()
	end
end)

local function MakeDraggable(DragPoint, Main)
    local IsResizing = false

    pcall(function()
        local Dragging, DragInput, MousePos, FramePos = false

        DragPoint.InputBegan:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                if not IsResizing then
                    Dragging = true
                    MousePos = Input.Position
                    FramePos = Main.Position
                end

                Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.End then
                        Dragging = false
                    end
                end)
            end
        end)

        DragPoint.InputChanged:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                DragInput = Input
            end
        end)

        AddConnection(UserInputService.InputChanged, function(Input)
            if Input == DragInput and Dragging and not IsResizing then
                local Delta = Input.Position - MousePos
                TweenService:Create(Main, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Position = UDim2.new(FramePos.X.Scale, FramePos.X.Offset + Delta.X, FramePos.Y.Scale, FramePos.Y.Offset + Delta.Y)
                }):Play()
            end
        end)
    end)

    return function(resizing)
        IsResizing = resizing
        if resizing then
            Dragging = false
        end
    end
end

local function MakeResizable(ResizeButton, Main, MinSize, MaxSize, SetResizingCallback)
    pcall(function()
        local Resizing = false
        local StartSize, StartPos

        ResizeButton.InputBegan:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                Resizing = true
                if SetResizingCallback then
                    SetResizingCallback(true)
                end
                StartSize = Main.Size
                StartPos = Vector2.new(Mouse.X, Mouse.Y)
            end
        end)

        ResizeButton.InputEnded:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                Resizing = false
                if SetResizingCallback then
                    SetResizingCallback(false)
                end
            end
        end)

        AddConnection(UserInputService.InputChanged, function()
            if Resizing then
                local CurrentPos = Vector2.new(Mouse.X, Mouse.Y)
                local Delta = CurrentPos - StartPos

                local NewWidth = math.clamp(StartSize.X.Offset + Delta.X, MinSize.X, MaxSize.X)
                local NewHeight = math.clamp(StartSize.Y.Offset + Delta.Y, MinSize.Y, MaxSize.Y)

                Main.Size = UDim2.new(0, NewWidth, 0, NewHeight)
            end
        end)
    end)
end

local function Create(Name, Properties, Children)
	local Object = Instance.new(Name)
	for i, v in next, Properties or {} do
		Object[i] = v
	end
	for i, v in next, Children or {} do
		v.Parent = Object
	end
	return Object
end

local function CreateElement(ElementName, ElementFunction)
	Library.Elements[ElementName] = function(...)
		return ElementFunction(...)
	end
end

local function MakeElement(ElementName, ...)
	local NewElement = Library.Elements[ElementName](...)
	return NewElement
end

local function SetProps(Element, Props)
	table.foreach(Props, function(Property, Value)
		Element[Property] = Value
	end)
	return Element
end

local function SetChildren(Element, Children)
	table.foreach(Children, function(_, Child)
		Child.Parent = Element
	end)
	return Element
end

local function Round(Number, Factor)
	return math.round(Number / Factor) * Factor
end

local function ReturnProperty(Object)
	if Object:IsA("Frame") or Object:IsA("TextButton") then
		return "BackgroundColor3"
	end
	if Object:IsA("ScrollingFrame") then
		return "ScrollBarImageColor3"
	end
	if Object:IsA("UIStroke") then
		return "Color"
	end
	if Object:IsA("TextLabel") or Object:IsA("TextBox") then
		return "TextColor3"
	end
	if Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
		return "ImageColor3"
	end
end

local function AddThemeObject(Object, Type)
	if not Library.ThemeObjects[Type] then
		Library.ThemeObjects[Type] = {}
	end
	table.insert(Library.ThemeObjects[Type], Object)
	Object[ReturnProperty(Object)] = Library.Themes[Library.SelectedTheme][Type]
	return Object
end

local function SetTheme()
	for Name, Type in pairs(Library.ThemeObjects) do
		for _, Object in pairs(Type) do
			Object[ReturnProperty(Object)] = Library.Themes[Library.SelectedTheme][Name]
		end
	end
end

local WhitelistedMouse = {Enum.UserInputType.MouseButton1, Enum.UserInputType.MouseButton2,Enum.UserInputType.MouseButton3,Enum.UserInputType.Touch}
local BlacklistedKeys = {Enum.KeyCode.Unknown,Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.Up,Enum.KeyCode.Left,Enum.KeyCode.Down,Enum.KeyCode.Right,Enum.KeyCode.Slash,Enum.KeyCode.Tab,Enum.KeyCode.Backspace,Enum.KeyCode.Escape}

local function CheckKey(Table, Key)
	for _, v in next, Table do
		if v == Key then
			return true
		end
	end
end

CreateElement("Corner", function(Scale, Offset)
    local Corner = Create("UICorner", {
        CornerRadius = UDim.new(Scale or 0, Offset or 8)
    })
    return Corner
end)

CreateElement("Stroke", function(Color, Thickness)
	local Stroke = Create("UIStroke", {
		Color = Color or Color3.fromRGB(255, 255, 255),
		Thickness = Thickness or 1
	})
	return Stroke
end)

CreateElement("List", function(Scale, Offset)
	local List = Create("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(Scale or 0, Offset or 0)
	})
	return List
end)

CreateElement("Padding", function(Bottom, Left, Right, Top)
	local Padding = Create("UIPadding", {
		PaddingBottom = UDim.new(0, Bottom or 4),
		PaddingLeft = UDim.new(0, Left or 4),
		PaddingRight = UDim.new(0, Right or 4),
		PaddingTop = UDim.new(0, Top or 4)
	})
	return Padding
end)

CreateElement("TFrame", function()
	local TFrame = Create("Frame", {
		BackgroundTransparency = 1
	})
	return TFrame
end)

CreateElement("Frame", function(Color)
	local Frame = Create("Frame", {
		BackgroundColor3 = Color or Color3.fromRGB(255, 255, 255),
		BorderSizePixel = 0
	})
	return Frame
end)

CreateElement("RoundFrame", function(Color, Scale, Offset)
	local Frame = Create("Frame", {
		BackgroundColor3 = Color or Color3.fromRGB(255, 255, 255),
		BorderSizePixel = 0
	}, {
		Create("UICorner", {
			CornerRadius = UDim.new(Scale, Offset)
		})
	})
	return Frame
end)

CreateElement("Button", function()
	local Button = Create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0
	})
	return Button
end)

CreateElement("ScrollFrame", function(Color, Width)
	local ScrollFrame = Create("ScrollingFrame", {
		BackgroundTransparency = 1,
		MidImage = "rbxassetid://7445543667",
		BottomImage = "rbxassetid://7445543667",
		TopImage = "rbxassetid://7445543667",
		ScrollBarImageColor3 = Color,
		BorderSizePixel = 0,
		ScrollBarThickness = Width,
		CanvasSize = UDim2.new(0, 0, 0, 0)
	})
	return ScrollFrame
end)

CreateElement("Image", function(ImageID)
	local ImageNew = Create("ImageLabel", {
		Image = ImageID,
		BackgroundTransparency = 1
	})

	if GetIcon(ImageID) ~= nil then
		ImageNew.Image = GetIcon(ImageID)
	end

	return ImageNew
end)

CreateElement("ImageButton", function(ImageID)
	local Image = Create("ImageButton", {
		Image = ImageID,
		BackgroundTransparency = 1
	})
	return Image
end)

CreateElement("Label", function(Text, TextSize, Transparency)
	local Label = Create("TextLabel", {
		Text = Text or "",
		TextColor3 = Color3.fromRGB(240, 240, 240),
		TextTransparency = Transparency or 0,
		TextSize = TextSize or 15,
		Font = Enum.Font.GothamMedium,
		RichText = true,
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left
	})
	return Label
end)

local NotificationHolder = SetProps(SetChildren(MakeElement("TFrame"), {
	SetProps(MakeElement("List"), {
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		Padding = UDim.new(0, 5)
	})
}), {
	Position = UDim2.new(1, -25, 1, -25),
	Size = UDim2.new(0, 300, 1, -25),
	AnchorPoint = Vector2.new(1, 1),
	Parent = Container
})

function Library:MakeNotification(NotificationConfig)
	task.spawn(function()
		NotificationConfig.Name = NotificationConfig.Name or "Notification"
		NotificationConfig.Content = NotificationConfig.Content or "Test"
		NotificationConfig.Image = NotificationConfig.Image or "rbxassetid://4384403532"
		NotificationConfig.Time = NotificationConfig.Time or 15

		local NotificationParent = SetProps(MakeElement("TFrame"), {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = NotificationHolder
		})

		local NotificationFrame = SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(25, 25, 25), 0, 10), {
			Parent = NotificationParent,
			Size = UDim2.new(1, 0, 0, 0),
			Position = UDim2.new(1, -55, 0, 0),
			BackgroundTransparency = 0,
			AutomaticSize = Enum.AutomaticSize.Y
		}), {
			MakeElement("Stroke", Color3.fromRGB(93, 93, 93), 1.2),
			MakeElement("Padding", 12, 12, 12, 12),
			SetProps(MakeElement("Image", NotificationConfig.Image), {
				Size = UDim2.new(0, 20, 0, 20),
				ImageColor3 = Color3.fromRGB(240, 240, 240),
				Name = "Icon"
			}),
			SetProps(MakeElement("Label", NotificationConfig.Name, 15), {
				Size = UDim2.new(1, -30, 0, 20),
				Position = UDim2.new(0, 30, 0, 0),
				Font = Enum.Font.FredokaOne,
				Name = "Title"
			}),
			SetProps(MakeElement("Label", NotificationConfig.Content, 14), {
				Size = UDim2.new(1, 0, 0, 0),
				Position = UDim2.new(0, 0, 0, 25),
				Font = Enum.Font.FredokaOne,
				Name = "Content",
				AutomaticSize = Enum.AutomaticSize.Y,
				TextColor3 = Color3.fromRGB(200, 200, 200),
				TextWrapped = true
			})
		})
		TweenService:Create(NotificationFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Position = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(NotificationConfig.Time - 0.88)
		if not NotificationFrame.Parent then return end
		TweenService:Create(NotificationFrame.Icon, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {ImageTransparency = 1}):Play()
		TweenService:Create(NotificationFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {BackgroundTransparency = 0.6}):Play()
		task.wait(0.3)
		if not NotificationFrame.Parent then return end
		TweenService:Create(NotificationFrame.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {Transparency = 0.9}):Play()
		TweenService:Create(NotificationFrame.Title, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {TextTransparency = 0.4}):Play()
		TweenService:Create(NotificationFrame.Content, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {TextTransparency = 0.5}):Play()
		wait(0.05)
		NotificationFrame:TweenPosition(UDim2.new(1, 20, 0, 0),'In','Quint',0.8,true)
		wait(1.35)
		NotificationParent:Destroy()
	end)
end

function Library:MakeWindow(WindowConfig)
	local FirstTab = true
	local Minimized = false
	local Loaded = false
	local UIHidden = false

	WindowConfig = WindowConfig or {}
	WindowConfig.Name = WindowConfig.Name or "SanderXY Reversed by Hisako"
	WindowConfig.HidePremium = WindowConfig.HidePremium or false
	if WindowConfig.IntroEnabled == nil then
		WindowConfig.IntroEnabled = true
	end
	WindowConfig.IntroToggleIcon = WindowConfig.IntroToggleIcon or "rbxassetid://8834748103"
	WindowConfig.IntroText = WindowConfig.IntroText or WindowConfig.Name
	WindowConfig.CloseCallback = WindowConfig.CloseCallback or function() end
	WindowConfig.ShowIcon = WindowConfig.ShowIcon or false
	WindowConfig.Icon = WindowConfig.Icon or "rbxassetid://8834748103"
	WindowConfig.IntroIcon = WindowConfig.IntroIcon or "rbxassetid://8834748103"

	local TabHolder = AddThemeObject(SetChildren(SetProps(MakeElement("ScrollFrame", Color3.fromRGB(255, 255, 255), 4), {
		Size = UDim2.new(1, 0, 1, -50)
	}), {
		MakeElement("List"),
		MakeElement("Padding", 8, 0, 0, 8)
	}), "Divider")

	AddConnection(TabHolder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
		TabHolder.CanvasSize = UDim2.new(0, 0, 0, TabHolder.UIListLayout.AbsoluteContentSize.Y + 16)
	end)

	local CloseBtn = SetChildren(SetProps(MakeElement("Button"), {
		Size = UDim2.new(0.33, 0, 1, 0),
		Position = UDim2.new(0.66, 0, 0, 0),
		BackgroundTransparency = 1
	}), {
		AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://7072725342"), {
			Position = UDim2.new(0, 9, 0, 6),
			Size = UDim2.new(0, 18, 0, 18)
		}), "Text")
	})

	local MinimizeBtn = SetChildren(SetProps(MakeElement("Button"), {
		Size = UDim2.new(0.33, 0, 1, 0),
		Position = UDim2.new(0.33, 0, 0, 0),
		BackgroundTransparency = 1
	}), {
		AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://7072719338"), {
			Position = UDim2.new(0, 9, 0, 6),
			Size = UDim2.new(0, 18, 0, 18),
			Name = "Ico"
		}), "Text")
	})

local ResizeBtn = SetChildren(SetProps(MakeElement("Button"), {
	Size = UDim2.new(0.33, 0, 1, 0),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundTransparency = 1
}), {
	AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://117273761878755"), {
		Position = UDim2.new(0, 9, 0, 6),
		Size = UDim2.new(0, 18, 0, 18)
	}), "Text")
})

	local DragPoint = SetProps(MakeElement("TFrame"), {
		Size = UDim2.new(1, 0, 0, 50)
	})

	local WindowStuff = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 10), {
		Size = UDim2.new(0, 150, 1, -50),
		Position = UDim2.new(0, 0, 0, 50)
	}), {
		AddThemeObject(SetProps(MakeElement("Frame"), {
			Size = UDim2.new(1, 0, 0, 10),
			Position = UDim2.new(0, 0, 0, 0)
		}), "Second"),
		AddThemeObject(SetProps(MakeElement("Frame"), {
			Size = UDim2.new(0, 10, 1, 0),
			Position = UDim2.new(1, -10, 0, 0)
		}), "Second"),
		AddThemeObject(SetProps(MakeElement("Frame"), {
			Size = UDim2.new(0, 1, 1, 0),
			Position = UDim2.new(1, -1, 0, 0)
		}), "Stroke"),
		TabHolder,
		SetChildren(SetProps(MakeElement("TFrame"), {
			Size = UDim2.new(1, 0, 0, 50),
			Position = UDim2.new(0, 0, 1, -50)
		}), {
			AddThemeObject(SetProps(MakeElement("Frame"), {
				Size = UDim2.new(1, 0, 0, 1)
			}), "Stroke"),
			AddThemeObject(SetChildren(SetProps(MakeElement("Frame"), {
				AnchorPoint = Vector2.new(0, 0.5),
				Size = UDim2.new(0, 32, 0, 32),
				Position = UDim2.new(0, 10, 0.5, 0)
			}), {
				SetProps(MakeElement("Image", "rbxthumb://type=AvatarHeadShot&id="..LocalPlayer.UserId.."&w=420&h=420"), {
					Size = UDim2.new(1, 0, 1, 0)
				}),
				AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://4031889928"), {
					Size = UDim2.new(1, 0, 1, 0),
				}), "Second"),
				MakeElement("Corner", 1)
			}), "Divider"),
			SetChildren(SetProps(MakeElement("TFrame"), {
				AnchorPoint = Vector2.new(0, 0.5),
				Size = UDim2.new(0, 32, 0, 32),
				Position = UDim2.new(0, 10, 0.5, 0)
			}), {
				AddThemeObject(MakeElement("Stroke"), "Stroke"),
				MakeElement("Corner", 1)
			}),
			AddThemeObject(SetProps(MakeElement("Label", "Welcome!", WindowConfig.HidePremium and 14 or 13), {
				Size = UDim2.new(1, -60, 0, 13),
				Position = WindowConfig.HidePremium and UDim2.new(0, 50, 0, 19) or UDim2.new(0, 50, 0, 12),
				Font = Enum.Font.FredokaOne,
				ClipsDescendants = true
			}), "Text"),
			AddThemeObject(SetProps(MakeElement("Label", "Reversed by Hisako", 12), {
				TextScaled = true,
				Size = UDim2.new(1, -60, 0, 12),
				Position = UDim2.new(0, 50, 1, -25),
				Visible = not WindowConfig.HidePremium
			}), "TextDark")
		}),
	}), "Second")

local WindowName = SetProps(MakeElement("Label", WindowConfig.Name, 14), {
    Size = UDim2.new(1, -160, 0, 22),
    Position = UDim2.new(0, 25, 0, 14),
    Font = Enum.Font.FredokaOne,
    TextScaled = true,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    RichText = true,
    Text = WindowConfig.Name
})

	local WindowTopBarLine = AddThemeObject(SetProps(MakeElement("Frame"), {
		Size = UDim2.new(1, 0, 0, 1),
		Position = UDim2.new(0, 0, 1, -1)
	}), "Stroke")

	local MainWindow = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 10), {
		Parent = Container,
		Position = UDim2.new(0.5, -307, 0.5, -172),
		Size = UDim2.new(0, 615, 0, 344),
		ClipsDescendants = true
	}), {
		SetChildren(SetProps(MakeElement("TFrame"), {
			Size = UDim2.new(1, 0, 0, 50),
			Name = "TopBar"
		}), {
			WindowName,
			WindowTopBarLine,
			AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 7), {
				Size = UDim2.new(0, 105, 0, 30),
				Position = UDim2.new(1, -125, 0, 10)
			}), {
				AddThemeObject(MakeElement("Stroke"), "Stroke"),
				AddThemeObject(SetProps(MakeElement("Frame"), {
					Size = UDim2.new(0, 1, 1, 0),
					Position = UDim2.new(0.33, 0, 0, 0)
				}), "Stroke"),
				AddThemeObject(SetProps(MakeElement("Frame"), {
					Size = UDim2.new(0, 1, 1, 0),
					Position = UDim2.new(0.66, 0, 0, 0)
				}), "Stroke"),
				ResizeBtn,
				MinimizeBtn,
				CloseBtn
			}), "Second"),
		}),
		DragPoint,
		WindowStuff
	}), "Main")

	if WindowConfig.ShowIcon then
	WindowName.Position = UDim2.new(0, 60, 0, 14)
	WindowName.Size = UDim2.new(1, -195, 0, 22)
	local WindowIcon = SetProps(MakeElement("Image", WindowConfig.Icon), {
		Size = UDim2.new(0, 30, 0, 30),
		Position = UDim2.new(0, 20, 0, 10)
	})
	WindowIcon.Parent = MainWindow.TopBar
end

local SetResizingCallback = MakeDraggable(DragPoint, MainWindow)
MakeResizable(ResizeBtn, MainWindow, Vector2.new(400, 250), Vector2.new(1200, 800), SetResizingCallback)
	local scale = Instance.new("UIScale", MainWindow)
	MainWindow.AnchorPoint = Vector2.new(0.5, 0.5)
	MainWindow.Position = UDim2.fromScale(0.5, 0.5)
	local function fitWindow()
		local viewport = Container.AbsoluteSize
		if viewport.X > 0 and viewport.Y > 0 then
			scale.Scale = math.min(1, viewport.X / 635, viewport.Y / 364)
		end
	end
	AddConnection(Container:GetPropertyChangedSignal("AbsoluteSize"), fitWindow)
	fitWindow()

    local MobileReopenButton = SetChildren(SetProps(MakeElement("Button"), {
		Parent = Container,
		Size = UDim2.new(0, 40, 0, 40),
		Position = UDim2.new(0.5, -20, 0, 20),
		BackgroundTransparency = 0,
		BackgroundColor3 = Library.Themes[Library.SelectedTheme].Main,
		Visible = false
	}), {
		AddThemeObject(SetProps(MakeElement("Image", WindowConfig.IntroToggleIcon or "http://www.roblox.com/asset/?id=8834748103"), {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0.7, 0, 0.7, 0),
		}), "Text"),
		MakeElement("Corner", 1)
	})

	AddConnection(CloseBtn.MouseButton1Up, function()
		MainWindow.Visible = false
		MobileReopenButton.Visible = true
		UIHidden = true
		Library:MakeNotification({
			Name = "Window hidden",
			Content = "Press Left Ctrl or use the top button to reopen.",
			Time = 5
		})
		WindowConfig.CloseCallback()
	end)

	AddConnection(UserInputService.InputBegan, function(Input)
		if Input.KeyCode == Enum.KeyCode.LeftControl and UIHidden == true then
			MainWindow.Visible = true
			MobileReopenButton.Visible = false
			UIHidden = false
		end
	end)

	AddConnection(MobileReopenButton.Activated, function()
		MainWindow.Visible = true
		MobileReopenButton.Visible = false
		UIHidden = false
	end)

	AddConnection(MinimizeBtn.MouseButton1Up, function()
		if Minimized then
			TweenService:Create(MainWindow, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, 615, 0, 344)}):Play()
			MinimizeBtn.Ico.Image = "rbxassetid://7072719338"
			wait(.02)
			MainWindow.ClipsDescendants = false
			WindowStuff.Visible = true
			WindowTopBarLine.Visible = true
		else
			MainWindow.ClipsDescendants = true
			WindowTopBarLine.Visible = false
			MinimizeBtn.Ico.Image = "rbxassetid://7072720870"

			TweenService:Create(MainWindow, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, WindowName.TextBounds.X + 140, 0, 50)}):Play()
			wait(0.1)
			WindowStuff.Visible = false
		end
		Minimized = not Minimized
	end)

	local function LoadSequence()
		MainWindow.Visible = false
		local LoadSequenceLogo = SetProps(MakeElement("Image", WindowConfig.IntroIcon), {
			Parent = Container,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.4, 0),
			Size = UDim2.new(0, 28, 0, 28),
			ImageColor3 = Color3.fromRGB(255, 255, 255),
			ImageTransparency = 1
		})

		local LoadSequenceText = SetProps(MakeElement("Label", WindowConfig.IntroText, 14), {
			Parent = Container,
			Size = UDim2.new(1, 0, 1, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 19, 0.5, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			Font = Enum.Font.GothamBold,
			TextTransparency = 1
		})

		TweenService:Create(LoadSequenceLogo, TweenInfo.new(.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
		wait(0.8)
		TweenService:Create(LoadSequenceLogo, TweenInfo.new(.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, -(LoadSequenceText.TextBounds.X/2), 0.5, 0)}):Play()
		wait(0.3)
		TweenService:Create(LoadSequenceText, TweenInfo.new(.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		wait(2)
		TweenService:Create(LoadSequenceText, TweenInfo.new(.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()
		MainWindow.Visible = true
		LoadSequenceLogo:Destroy()
		LoadSequenceText:Destroy()
	end

	if WindowConfig.IntroEnabled then
		LoadSequence()
	end

	local TabFunction = {}
	function TabFunction:MakeTab(TabConfig)
		TabConfig = TabConfig or {}
		TabConfig.Name = TabConfig.Name or "Tab"
		TabConfig.Icon = TabConfig.Icon or ""

		local TabFrame = SetChildren(SetProps(MakeElement("Button"), {
			Size = UDim2.new(1, 0, 0, 30),
			Parent = TabHolder
		}), {
			AddThemeObject(SetProps(MakeElement("Image", TabConfig.Icon), {
				AnchorPoint = Vector2.new(0, 0.5),
				Size = UDim2.new(0, 18, 0, 18),
				Position = UDim2.new(0, 10, 0.5, 0),
				ImageTransparency = 0.4,
				Name = "Ico"
			}), "Text"),
			AddThemeObject(SetProps(MakeElement("Label", TabConfig.Name, 14), {
				Size = UDim2.new(1, -35, 1, 0),
				Position = UDim2.new(0, 35, 0, 0),
				Font = Enum.Font.GothamBold,
				TextTransparency = 0.4,
				Name = "Title"
			}), "Text")
		})

		if GetIcon(TabConfig.Icon) ~= nil then
			TabFrame.Ico.Image = GetIcon(TabConfig.Icon)
		end

		local Container = AddThemeObject(SetChildren(SetProps(MakeElement("ScrollFrame", Color3.fromRGB(255, 255, 255), 5), {
			Size = UDim2.new(1, -150, 1, -50),
			Position = UDim2.new(0, 150, 0, 50),
			Parent = MainWindow,
			Visible = false,
			Name = "ItemContainer"
		}), {
			MakeElement("List", 0, 6),
			MakeElement("Padding", 15, 10, 10, 15)
		}), "Divider")

		AddConnection(Container.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			Container.CanvasSize = UDim2.new(0, 0, 0, Container.UIListLayout.AbsoluteContentSize.Y + 30)
		end)

		if FirstTab then
			FirstTab = false
			TabFrame.Ico.ImageTransparency = 0
			TabFrame.Title.TextTransparency = 0
			TabFrame.Title.Font = Enum.Font.GothamBold
			TabFrame.Ico.ImageColor3 = Color3.fromRGB(135, 206, 250)
			TabFrame.Title.TextColor3 = Color3.fromRGB(135, 206, 250)
			Container.Visible = true
		end

		AddConnection(TabFrame.MouseButton1Click, function()
			for _, Tab in next, TabHolder:GetChildren() do
				if Tab:IsA("TextButton") then
					Tab.Title.Font = Enum.Font.GothamBold
					TweenService:Create(Tab.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
						ImageTransparency = 0.4,
						ImageColor3 = Color3.fromRGB(240, 240, 240)
					}):Play()
					TweenService:Create(Tab.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
						TextTransparency = 0.4,
						TextColor3 = Color3.fromRGB(240, 240, 240)
					}):Play()
				end
			end
			for _, ItemContainer in next, MainWindow:GetChildren() do
				if ItemContainer.Name == "ItemContainer" then
					ItemContainer.Visible = false
				end
			end
			TweenService:Create(TabFrame.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				ImageTransparency = 0,
				ImageColor3 = Color3.fromRGB(135, 206, 250)
			}):Play()
			TweenService:Create(TabFrame.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				TextTransparency = 0,
				TextColor3 = Color3.fromRGB(135, 206, 250)
			}):Play()
			TabFrame.Title.Font = Enum.Font.GothamBold
			Container.Visible = true
		end)

		local function GetElements(ItemParent)
			local ElementFunction = {}
			function ElementFunction:AddLabel(Text)
				local LabelFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 30),
					BackgroundTransparency = 0.7,
					Parent = ItemParent
				}), {
					AddThemeObject(SetProps(MakeElement("Label", Text, 15), {
						Size = UDim2.new(1, -24, 1, 0),
						TextTruncate = Enum.TextTruncate.AtEnd,
						RichText = false,
						Position = UDim2.new(0, 12, 0, 0),
						Font = Enum.Font.FredokaOne,
						Name = "Content"
					}), "Text"),
					AddThemeObject(MakeElement("Stroke"), "Stroke")
				}), "Second")

				local LabelFunction = {}
				function LabelFunction:Set(ToChange)
					LabelFrame.Content.Text = ToChange
				end
				return LabelFunction
			end
			function ElementFunction:AddParagraph(Text, Content)
				Text = Text or "Text"
				Content = Content or "Content"

				local ParagraphFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 30),
					BackgroundTransparency = 0.7,
					Parent = ItemParent
				}), {
					AddThemeObject(SetProps(MakeElement("Label", Text, 15), {
						Size = UDim2.new(1, -12, 0, 14),
						Position = UDim2.new(0, 12, 0, 10),
						Font = Enum.Font.FredokaOne,
						Name = "Title"
					}), "Text"),
					AddThemeObject(SetProps(MakeElement("Label", "", 13), {
						Size = UDim2.new(1, -24, 0, 0),
						Position = UDim2.new(0, 12, 0, 26),
						Font = Enum.Font.FredokaOne,
						Name = "Content",
						TextWrapped = true
					}), "TextDark"),
					AddThemeObject(MakeElement("Stroke"), "Stroke")
				}), "Second")

				ParagraphFrame.Content.AutomaticSize = Enum.AutomaticSize.Y
				ParagraphFrame.AutomaticSize = Enum.AutomaticSize.Y
				ParagraphFrame.Content.Text = Content
				local pad = Instance.new("UIPadding")
				pad.PaddingBottom = UDim.new(0, 9)
				pad.Parent = ParagraphFrame

				local ParagraphFunction = {}
				function ParagraphFunction:Set(ToChange)
					ParagraphFrame.Content.Text = ToChange
				end
				return ParagraphFunction
			end
			function ElementFunction:AddButton(ButtonConfig)
				ButtonConfig = ButtonConfig or {}
				ButtonConfig.Name = ButtonConfig.Name or "Button"
				ButtonConfig.Callback = ButtonConfig.Callback or function() end
				ButtonConfig.Icon = ButtonConfig.Icon or "rbxassetid://3944703587"

				local Button = {}

				local Click = SetProps(MakeElement("Button"), {
					Size = UDim2.new(1, 0, 1, 0)
				})

				local ButtonFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 33),
					Parent = ItemParent
				}), {
					AddThemeObject(SetProps(MakeElement("Label", ButtonConfig.Name, 15), {
						Size = UDim2.new(1, -12, 1, 0),
						Position = UDim2.new(0, 12, 0, 0),
						Font = Enum.Font.FredokaOne,
						Name = "Content"
					}), "Text"),
					AddThemeObject(SetProps(MakeElement("Image", ButtonConfig.Icon), {
						Size = UDim2.new(0, 20, 0, 20),
						Position = UDim2.new(1, -30, 0, 7),
					}), "TextDark"),
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					Click
				}), "Second")

				AddConnection(Click.MouseEnter, function()
					TweenService:Create(ButtonFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
				end)

				AddConnection(Click.MouseLeave, function()
					TweenService:Create(ButtonFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Library.Themes[Library.SelectedTheme].Second}):Play()
				end)

				AddConnection(Click.MouseButton1Up, function()
					TweenService:Create(ButtonFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
					task.spawn(ButtonConfig.Callback)
				end)

				AddConnection(Click.MouseButton1Down, function()
					TweenService:Create(ButtonFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 6, Library.Themes[Library.SelectedTheme].Second.G * 255 + 6, Library.Themes[Library.SelectedTheme].Second.B * 255 + 6)}):Play()
				end)

				function Button:Set(ButtonText)
					ButtonFrame.Content.Text = ButtonText
				end

				return Button
			end
			function ElementFunction:AddToggle(ToggleConfig)
				ToggleConfig = ToggleConfig or {}
				ToggleConfig.Name = ToggleConfig.Name or "Toggle"
				ToggleConfig.Default = ToggleConfig.Default or false
				ToggleConfig.Callback = ToggleConfig.Callback or function() end
				ToggleConfig.Color = ToggleConfig.Color or Color3.fromRGB(9, 99, 195)
				ToggleConfig.Flag = ToggleConfig.Flag or nil
				ToggleConfig.Save = ToggleConfig.Save or false

				local Toggle = {Value = ToggleConfig.Default, Save = ToggleConfig.Save}

				local Click = SetProps(MakeElement("Button"), {
					Size = UDim2.new(1, 0, 1, 0)
				})

				local ToggleBox = SetChildren(SetProps(MakeElement("RoundFrame", ToggleConfig.Color, 0, 4), {
					Size = UDim2.new(0, 24, 0, 24),
					Position = UDim2.new(1, -24, 0.5, 0),
					AnchorPoint = Vector2.new(0.5, 0.5)
				}), {
					SetProps(MakeElement("Stroke"), {
						Color = ToggleConfig.Color,
						Name = "Stroke",
						Transparency = 0.5
					}),
					SetProps(MakeElement("Image", "rbxassetid://3944680095"), {
						Size = UDim2.new(0, 20, 0, 20),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
						ImageColor3 = Color3.fromRGB(255, 255, 255),
						Name = "Ico"
					}),
				})

				local ToggleFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 38),
					Parent = ItemParent
				}), {
					AddThemeObject(SetProps(MakeElement("Label", ToggleConfig.Name, 15), {
						Size = UDim2.new(1, -12, 1, 0),
						Position = UDim2.new(0, 12, 0, 0),
						Font = Enum.Font.FredokaOne,
						Name = "Content"
					}), "Text"),
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					ToggleBox,
					Click
				}), "Second")

				function Toggle:Set(Value)
					Toggle.Value = Value
					TweenService:Create(ToggleBox, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Toggle.Value and ToggleConfig.Color or Library.Themes.Default.Divider}):Play()
					TweenService:Create(ToggleBox.Stroke, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Color = Toggle.Value and ToggleConfig.Color or Library.Themes.Default.Stroke}):Play()
					TweenService:Create(ToggleBox.Ico, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = Toggle.Value and 0 or 1, Size = Toggle.Value and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 8, 0, 8)}):Play()
					ToggleConfig.Callback(Toggle.Value)
				end

				Toggle:Set(Toggle.Value)

				AddConnection(Click.MouseEnter, function()
					TweenService:Create(ToggleFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
				end)

				AddConnection(Click.MouseLeave, function()
					TweenService:Create(ToggleFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Library.Themes[Library.SelectedTheme].Second}):Play()
				end)

				AddConnection(Click.MouseButton1Up, function()
					TweenService:Create(ToggleFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
					Toggle:Set(not Toggle.Value)
				end)

				AddConnection(Click.MouseButton1Down, function()
					TweenService:Create(ToggleFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 6, Library.Themes[Library.SelectedTheme].Second.G * 255 + 6, Library.Themes[Library.SelectedTheme].Second.B * 255 + 6)}):Play()
				end)

				if ToggleConfig.Flag then
					Library.Flags[ToggleConfig.Flag] = Toggle
				end
				return Toggle
			end
			function ElementFunction:AddSlider(SliderConfig)
				SliderConfig = SliderConfig or {}
				SliderConfig.Name = SliderConfig.Name or "Slider"
				SliderConfig.Min = SliderConfig.Min or 0
				SliderConfig.Max = SliderConfig.Max or 100
				SliderConfig.Increment = SliderConfig.Increment or 1
				SliderConfig.Default = SliderConfig.Default or 50
				SliderConfig.Callback = SliderConfig.Callback or function() end
				SliderConfig.ValueName = SliderConfig.ValueName or ""
				SliderConfig.Color = SliderConfig.Color or Color3.fromRGB(9, 149, 98)
				SliderConfig.Flag = SliderConfig.Flag or nil
				SliderConfig.Save = SliderConfig.Save or false

				local Slider = {Value = SliderConfig.Default, Save = SliderConfig.Save}
				local Dragging = false

				local SliderDrag = SetChildren(SetProps(MakeElement("RoundFrame", SliderConfig.Color, 0, 5), {
					Size = UDim2.new(0, 0, 1, 0),
					BackgroundTransparency = 0.3,
					ClipsDescendants = true
				}), {
					AddThemeObject(SetProps(MakeElement("Label", "value", 13), {
						Size = UDim2.new(1, -12, 0, 14),
						Position = UDim2.new(0, 12, 0, 6),
						Font = Enum.Font.FredokaOne,
						Name = "Value",
						TextTransparency = 0
					}), "Text")
				})

				local SliderBar = SetChildren(SetProps(MakeElement("RoundFrame", SliderConfig.Color, 0, 5), {
					Size = UDim2.new(1, -24, 0, 26),
					Position = UDim2.new(0, 12, 0, 30),
					BackgroundTransparency = 0.9
				}), {
					SetProps(MakeElement("Stroke"), {
						Color = SliderConfig.Color
					}),
					AddThemeObject(SetProps(MakeElement("Label", "value", 13), {
						Size = UDim2.new(1, -12, 0, 14),
						Position = UDim2.new(0, 12, 0, 6),
						Font = Enum.Font.FredokaOne,
						Name = "Value",
						TextTransparency = 0.8
					}), "Text"),
					SliderDrag
				})

				local SliderFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 4), {
					Size = UDim2.new(1, 0, 0, 65),
					Parent = ItemParent
				}), {
					AddThemeObject(SetProps(MakeElement("Label", SliderConfig.Name, 15), {
						Size = UDim2.new(1, -12, 0, 14),
						Position = UDim2.new(0, 12, 0, 10),
						Font = Enum.Font.FredokaOne,
						Name = "Content"
					}), "Text"),
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					SliderBar
				}), "Second")

				SliderBar.InputBegan:Connect(function(Input)
					if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
						Dragging = true
					end
				end)
				SliderBar.InputEnded:Connect(function(Input)
					if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
						Dragging = false
					end
				end)

				AddConnection(UserInputService.InputChanged, function(Input)
					if Dragging then
						local SizeScale = math.clamp((Mouse.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1)
						Slider:Set(SliderConfig.Min + ((SliderConfig.Max - SliderConfig.Min) * SizeScale))
					end
				end)

				function Slider:Set(Value)
					self.Value = math.clamp(Round(Value, SliderConfig.Increment), SliderConfig.Min, SliderConfig.Max)
					TweenService:Create(SliderDrag,TweenInfo.new(.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),{Size = UDim2.fromScale((self.Value - SliderConfig.Min) / (SliderConfig.Max - SliderConfig.Min), 1)}):Play()
					SliderBar.Value.Text = tostring(self.Value) .. " " .. SliderConfig.ValueName
					SliderDrag.Value.Text = tostring(self.Value) .. " " .. SliderConfig.ValueName
					SliderConfig.Callback(self.Value)
				end

				Slider:Set(Slider.Value)
				if SliderConfig.Flag then
					Library.Flags[SliderConfig.Flag] = Slider
				end
				return Slider
			end
			function ElementFunction:AddDropdown(DropdownConfig)
				DropdownConfig = DropdownConfig or {}
				DropdownConfig.Name = DropdownConfig.Name or "Dropdown"
				DropdownConfig.Options = DropdownConfig.Options or {}
				DropdownConfig.Default = DropdownConfig.Default or ""
				DropdownConfig.Callback = DropdownConfig.Callback or function() end
				DropdownConfig.Flag = DropdownConfig.Flag or nil
				DropdownConfig.Save = DropdownConfig.Save or false

				local Dropdown = {Value = DropdownConfig.Default, Options = DropdownConfig.Options, Buttons = {}, Toggled = false, Type = "Dropdown", Save = DropdownConfig.Save}
				local MaxElements = 5

				if not table.find(Dropdown.Options, Dropdown.Value) then
					Dropdown.Value = "..."
				end

				local DropdownList = MakeElement("List")

				local DropdownContainer = AddThemeObject(SetProps(SetChildren(MakeElement("ScrollFrame", Color3.fromRGB(40, 40, 40), 4), {
					DropdownList
				}), {
					Parent = ItemParent,
					Position = UDim2.new(0, 0, 0, 38),
					Size = UDim2.new(1, 0, 1, -38),
					ClipsDescendants = true
				}), "Divider")

				local Click = SetProps(MakeElement("Button"), {
					Size = UDim2.new(1, 0, 1, 0)
				})

				local DropdownFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 38),
					Parent = ItemParent,
					ClipsDescendants = true
				}), {
					DropdownContainer,
					SetProps(SetChildren(MakeElement("TFrame"), {
						AddThemeObject(SetProps(MakeElement("Label", DropdownConfig.Name, 15), {
							Size = UDim2.new(1, -12, 1, 0),
							Position = UDim2.new(0, 12, 0, 0),
							Font = Enum.Font.FredokaOne,
							Name = "Content"
						}), "Text"),
						AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://7072706796"), {
							Size = UDim2.new(0, 20, 0, 20),
							AnchorPoint = Vector2.new(0, 0.5),
							Position = UDim2.new(1, -30, 0.5, 0),
							ImageColor3 = Color3.fromRGB(240, 240, 240),
							Name = "Ico"
						}), "TextDark"),
						AddThemeObject(SetProps(MakeElement("Label", "Selected", 13), {
							Size = UDim2.new(0.52, -40, 1, 0),
							Position = UDim2.fromScale(0.48, 0),
							TextTruncate = Enum.TextTruncate.AtEnd,
							RichText = false,
							Font = Enum.Font.FredokaOne,
							Name = "Selected",
							TextXAlignment = Enum.TextXAlignment.Right
						}), "TextDark"),
						AddThemeObject(SetProps(MakeElement("Frame"), {
							Size = UDim2.new(1, 0, 0, 1),
							Position = UDim2.new(0, 0, 1, -1),
							Name = "Line",
							Visible = false
						}), "Stroke"),
						Click
					}), {
						Size = UDim2.new(1, 0, 0, 38),
						ClipsDescendants = true,
						Name = "F"
					}),
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					MakeElement("Corner")
				}), "Second")

				AddConnection(DropdownList:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					DropdownContainer.CanvasSize = UDim2.new(0, 0, 0, DropdownList.AbsoluteContentSize.Y)
				end)

				local function SetOpen(open)
					Dropdown.Toggled = open
					DropdownFrame.F.Line.Visible = open
					local info = TweenInfo.new(.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					local height = open and math.min(#Dropdown.Options, MaxElements) * 28 or 0
					TweenService:Create(DropdownFrame.F.Ico, info, {Rotation = open and 180 or 0}):Play()
					TweenService:Create(DropdownFrame, info, {Size = UDim2.new(1, 0, 0, 38 + height)}):Play()
				end

				local function AddOptions(Options)
					for _, Option in pairs(Options) do
						local OptionBtn = AddThemeObject(SetProps(SetChildren(MakeElement("Button", Color3.fromRGB(40, 40, 40)), {
							MakeElement("Corner", 0, 6),
							AddThemeObject(SetProps(MakeElement("Label", Option, 13, 0.4), {
								Position = UDim2.new(0, 8, 0, 0),
								Size = UDim2.new(1, -8, 1, 0),
								Name = "Title"
							}), "Text")
						}), {
							Parent = DropdownContainer,
							Size = UDim2.new(1, 0, 0, 28),
							BackgroundTransparency = 1,
							ClipsDescendants = true
						}), "Divider")

						AddConnection(OptionBtn.MouseButton1Click, function()
							SetOpen(false)
							Dropdown:Set(Option)
						end)

						Dropdown.Buttons[Option] = OptionBtn
					end
				end

				function Dropdown:Refresh(Options, Delete)
					if Delete then
						for _,v in pairs(Dropdown.Buttons) do
							v:Destroy()
						end
						table.clear(Dropdown.Options)
						table.clear(Dropdown.Buttons)
					end
					Dropdown.Options = Options
					AddOptions(Dropdown.Options)
				end

				function Dropdown:Set(Value)
					local previous = Dropdown.Buttons[Dropdown.Value]
					local selected = Dropdown.Buttons[Value]
					local info = TweenInfo.new(.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					if previous and previous ~= selected then
						TweenService:Create(previous, info, {BackgroundTransparency = 1}):Play()
						TweenService:Create(previous.Title, info, {TextTransparency = 0.4}):Play()
					end
					Dropdown.Value = selected and Value or "..."
					DropdownFrame.F.Selected.Text = Dropdown.Value
					if not selected then return end
					TweenService:Create(selected, info, {BackgroundTransparency = 0}):Play()
					TweenService:Create(selected.Title, info, {TextTransparency = 0}):Play()
					return DropdownConfig.Callback(Dropdown.Value)
				end

				AddConnection(Click.MouseButton1Click, function()
					SetOpen(not Dropdown.Toggled)
				end)

				Dropdown:Refresh(Dropdown.Options, false)
				Dropdown:Set(Dropdown.Value)
				if DropdownConfig.Flag then
					Library.Flags[DropdownConfig.Flag] = Dropdown
				end
				return Dropdown
			end
			function ElementFunction:AddBind(BindConfig)
				BindConfig.Name = BindConfig.Name or "Bind"
				BindConfig.Default = BindConfig.Default or Enum.KeyCode.Unknown
				BindConfig.Hold = BindConfig.Hold or false
				BindConfig.Callback = BindConfig.Callback or function() end
				BindConfig.Flag = BindConfig.Flag or nil
				BindConfig.Save = BindConfig.Save or false

				local Bind = {Value, Binding = false, Type = "Bind", Save = BindConfig.Save}
				local Holding = false

				local Click = SetProps(MakeElement("Button"), {
					Size = UDim2.new(1, 0, 1, 0)
				})

				local BindBox = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 4), {
					Size = UDim2.new(0, 24, 0, 24),
					Position = UDim2.new(1, -12, 0.5, 0),
					AnchorPoint = Vector2.new(1, 0.5)
				}), {
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					AddThemeObject(SetProps(MakeElement("Label", BindConfig.Name, 14), {
						Size = UDim2.new(1, 0, 1, 0),
						Font = Enum.Font.FredokaOne,
						TextXAlignment = Enum.TextXAlignment.Center,
						Name = "Value"
					}), "Text")
				}), "Main")

				local BindFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 38),
					Parent = ItemParent
				}), {
					AddThemeObject(SetProps(MakeElement("Label", BindConfig.Name, 15), {
						Size = UDim2.new(1, -12, 1, 0),
						Position = UDim2.new(0, 12, 0, 0),
						Font = Enum.Font.FredokaOne,
						Name = "Content"
					}), "Text"),
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					BindBox,
					Click
				}), "Second")

				AddConnection(BindBox.Value:GetPropertyChangedSignal("Text"), function()
					TweenService:Create(BindBox, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, BindBox.Value.TextBounds.X + 16, 0, 24)}):Play()
				end)

				AddConnection(Click.InputEnded, function(Input)
					if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
						if Bind.Binding then return end
						Bind.Binding = true
						BindBox.Value.Text = ""
					end
				end)

				AddConnection(UserInputService.InputBegan, function(Input)
					if UserInputService:GetFocusedTextBox() then return end
					if (Input.KeyCode.Name == Bind.Value or Input.UserInputType.Name == Bind.Value) and not Bind.Binding then
						if BindConfig.Hold then
							Holding = true
							BindConfig.Callback(Holding)
						else
							BindConfig.Callback()
						end
					elseif Bind.Binding then
						local Key
						pcall(function()
							if not CheckKey(BlacklistedKeys, Input.KeyCode) then
								Key = Input.KeyCode
							end
						end)
						pcall(function()
							if CheckKey(WhitelistedMouse, Input.UserInputType) and not Key then
								Key = Input.UserInputType
							end
						end)
						Key = Key or Bind.Value
						Bind:Set(Key)
					end
				end)

				AddConnection(UserInputService.InputEnded, function(Input)
					if Input.KeyCode.Name == Bind.Value or Input.UserInputType.Name == Bind.Value then
						if BindConfig.Hold and Holding then
							Holding = false
							BindConfig.Callback(Holding)
						end
					end
				end)

				AddConnection(Click.MouseEnter, function()
					TweenService:Create(BindFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
				end)

				AddConnection(Click.MouseLeave, function()
					TweenService:Create(BindFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Library.Themes[Library.SelectedTheme].Second}):Play()
				end)

				AddConnection(Click.MouseButton1Up, function()
					TweenService:Create(BindFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
				end)

				AddConnection(Click.MouseButton1Down, function()
					TweenService:Create(BindFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 6, Library.Themes[Library.SelectedTheme].Second.G * 255 + 6, Library.Themes[Library.SelectedTheme].Second.B * 255 + 6)}):Play()
				end)

				function Bind:Set(Key)
					Bind.Binding = false
					Bind.Value = Key or Bind.Value
					Bind.Value = Bind.Value.Name or Bind.Value
					BindBox.Value.Text = Bind.Value
				end

				Bind:Set(BindConfig.Default)
				if BindConfig.Flag then
					Library.Flags[BindConfig.Flag] = Bind
				end
				return Bind
			end
			function ElementFunction:AddTextbox(TextboxConfig)
				TextboxConfig = TextboxConfig or {}
				TextboxConfig.Name = TextboxConfig.Name or "Textbox"
				TextboxConfig.Default = TextboxConfig.Default or ""
				TextboxConfig.TextDisappear = TextboxConfig.TextDisappear or false
				TextboxConfig.Callback = TextboxConfig.Callback or function() end

				local Click = SetProps(MakeElement("Button"), {
					Size = UDim2.new(1, 0, 1, 0)
				})

				local TextboxActual = AddThemeObject(Create("TextBox", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					TextColor3 = Color3.fromRGB(255, 255, 255),
					PlaceholderColor3 = Color3.fromRGB(210,210,210),
					PlaceholderText = "Input",
					Font = Enum.Font.GothamMedium,
					TextXAlignment = Enum.TextXAlignment.Center,
					TextSize = 14,
					ClearTextOnFocus = false
				}), "Text")

				local TextContainer = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 4), {
					Size = UDim2.new(0.52, -12, 0, 24),
					ClipsDescendants = true,
					Position = UDim2.new(1, -12, 0.5, 0),
					AnchorPoint = Vector2.new(1, 0.5)
				}), {
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					TextboxActual
				}), "Main")

				local TextboxFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 38),
					Parent = ItemParent
				}), {
					AddThemeObject(SetProps(MakeElement("Label", TextboxConfig.Name, 15), {
						Size = UDim2.new(1, -12, 1, 0),
						Position = UDim2.new(0, 12, 0, 0),
						Font = Enum.Font.FredokaOne,
						Name = "Content"
					}), "Text"),
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
					TextContainer,
					Click
				}), "Second")

				AddConnection(TextboxActual.FocusLost, function()
					TextboxConfig.Callback(TextboxActual.Text)
					if TextboxConfig.TextDisappear then
						TextboxActual.Text = ""
					end
				end)

				TextboxActual.Text = TextboxConfig.Default

				AddConnection(Click.MouseEnter, function()
					TweenService:Create(TextboxFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
				end)

				AddConnection(Click.MouseLeave, function()
					TweenService:Create(TextboxFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Library.Themes[Library.SelectedTheme].Second}):Play()
				end)

				AddConnection(Click.MouseButton1Up, function()
					TweenService:Create(TextboxFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 3, Library.Themes[Library.SelectedTheme].Second.G * 255 + 3, Library.Themes[Library.SelectedTheme].Second.B * 255 + 3)}):Play()
					TextboxActual:CaptureFocus()
				end)

				AddConnection(Click.MouseButton1Down, function()
					TweenService:Create(TextboxFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(Library.Themes[Library.SelectedTheme].Second.R * 255 + 6, Library.Themes[Library.SelectedTheme].Second.G * 255 + 6, Library.Themes[Library.SelectedTheme].Second.B * 255 + 6)}):Play()
				end)
				return TextboxActual
			end
			function ElementFunction:AddColorpicker(ColorpickerConfig)
				ColorpickerConfig = ColorpickerConfig or {}
				ColorpickerConfig.Name = ColorpickerConfig.Name or "Colorpicker"
				ColorpickerConfig.Default = ColorpickerConfig.Default or Color3.fromRGB(255,255,255)
				ColorpickerConfig.Callback = ColorpickerConfig.Callback or function() end
				ColorpickerConfig.Flag = ColorpickerConfig.Flag or nil
				ColorpickerConfig.Save = ColorpickerConfig.Save or false

				local ColorH, ColorS, ColorV = 1, 1, 1
				local Colorpicker = {Value = ColorpickerConfig.Default, Toggled = false, Type = "Colorpicker", Save = ColorpickerConfig.Save}

				local ColorSelection = Create("ImageLabel", {
					Size = UDim2.new(0, 18, 0, 18),
					Position = UDim2.new(select(3, Color3.toHSV(Colorpicker.Value))),
					ScaleType = Enum.ScaleType.Fit,
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundTransparency = 1,
					Image = "http://www.roblox.com/asset/?id=4805639000"
				})

				local HueSelection = Create("ImageLabel", {
					Size = UDim2.new(0, 18, 0, 18),
					Position = UDim2.new(0.5, 0, 1 - select(1, Color3.toHSV(Colorpicker.Value))),
					ScaleType = Enum.ScaleType.Fit,
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundTransparency = 1,
					Image = "http://www.roblox.com/asset/?id=4805639000"
				})

				local Color = Create("ImageLabel", {
					Size = UDim2.new(1, -25, 1, 0),
					Visible = false,
					Image = "rbxassetid://4155801252"
				}, {
					Create("UICorner", {CornerRadius = UDim.new(0, 5)}),
					ColorSelection
				})

				local Hue = Create("Frame", {
					Size = UDim2.new(0, 20, 1, 0),
					Position = UDim2.new(1, -20, 0, 0),
					Visible = false
				}, {
					Create("UIGradient", {Rotation = 270, Color = ColorSequence.new{ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 4)), ColorSequenceKeypoint.new(0.20, Color3.fromRGB(234, 255, 0)), ColorSequenceKeypoint.new(0.40, Color3.fromRGB(21, 255, 0)), ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0, 255, 255)), ColorSequenceKeypoint.new(0.80, Color3.fromRGB(0, 17, 255)), ColorSequenceKeypoint.new(0.90, Color3.fromRGB(255, 0, 251)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 4))},}),
					Create("UICorner", {CornerRadius = UDim.new(0, 5)}),
					HueSelection
				})

				local ColorpickerContainer = Create("Frame", {
					Position = UDim2.new(0, 0, 0, 32),
					Size = UDim2.new(1, 0, 1, -32),
					BackgroundTransparency = 1,
					ClipsDescendants = true
				}, {
					Hue,
					Color,
					Create("UIPadding", {
						PaddingLeft = UDim.new(0, 35),
						PaddingRight = UDim.new(0, 35),
						PaddingBottom = UDim.new(0, 10),
						PaddingTop = UDim.new(0, 17)
					})
				})

				local Click = SetProps(MakeElement("Button"), {
					Size = UDim2.new(1, 0, 1, 0)
				})

				local ColorpickerBox = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 4), {
					Size = UDim2.new(0, 24, 0, 24),
					Position = UDim2.new(1, -12, 0.5, 0),
					AnchorPoint = Vector2.new(1, 0.5)
				}), {
					AddThemeObject(MakeElement("Stroke"), "Stroke")
				}), "Main")

				local ColorpickerFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
					Size = UDim2.new(1, 0, 0, 38),
					Parent = ItemParent
				}), {
					SetProps(SetChildren(MakeElement("TFrame"), {
						AddThemeObject(SetProps(MakeElement("Label", ColorpickerConfig.Name, 15), {
							Size = UDim2.new(1, -12, 1, 0),
							Position = UDim2.new(0, 12, 0, 0),
							Font = Enum.Font.FredokaOne,
							Name = "Content"
						}), "Text"),
						ColorpickerBox,
						Click,
						AddThemeObject(SetProps(MakeElement("Frame"), {
							Size = UDim2.new(1, 0, 0, 1),
							Position = UDim2.new(0, 0, 1, -1),
							Name = "Line",
							Visible = false
						}), "Stroke"),
					}), {
						Size = UDim2.new(1, 0, 0, 38),
						ClipsDescendants = true,
						Name = "F"
					}),
					ColorpickerContainer,
					AddThemeObject(MakeElement("Stroke"), "Stroke"),
				}), "Second")

				AddConnection(Click.MouseButton1Click, function()
					Colorpicker.Toggled = not Colorpicker.Toggled
					TweenService:Create(ColorpickerFrame,TweenInfo.new(.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),{Size = Colorpicker.Toggled and UDim2.new(1, 0, 0, 148) or UDim2.new(1, 0, 0, 38)}):Play()
					Color.Visible = Colorpicker.Toggled
					Hue.Visible = Colorpicker.Toggled
					ColorpickerFrame.F.Line.Visible = Colorpicker.Toggled
				end)

				local function UpdateColorPicker()
					ColorpickerBox.BackgroundColor3 = Color3.fromHSV(ColorH, ColorS, ColorV)
					Color.BackgroundColor3 = Color3.fromHSV(ColorH, 1, 1)
					Colorpicker:Set(ColorpickerBox.BackgroundColor3)
					ColorpickerConfig.Callback(ColorpickerBox.BackgroundColor3)
				end

				ColorH = 1 - (math.clamp(HueSelection.AbsolutePosition.Y - Hue.AbsolutePosition.Y, 0, Hue.AbsoluteSize.Y) / Hue.AbsoluteSize.Y)
				ColorS = (math.clamp(ColorSelection.AbsolutePosition.X - Color.AbsolutePosition.X, 0, Color.AbsoluteSize.X) / Color.AbsoluteSize.X)
				ColorV = 1 - (math.clamp(ColorSelection.AbsolutePosition.Y - Color.AbsolutePosition.Y, 0, Color.AbsoluteSize.Y) / Color.AbsoluteSize.Y)

				AddConnection(Color.InputBegan, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						if ColorInput then
							ColorInput:Disconnect()
						end
						ColorInput = AddConnection(RunService.RenderStepped, function()
							local ColorX = (math.clamp(Mouse.X - Color.AbsolutePosition.X, 0, Color.AbsoluteSize.X) / Color.AbsoluteSize.X)
							local ColorY = (math.clamp(Mouse.Y - Color.AbsolutePosition.Y, 0, Color.AbsoluteSize.Y) / Color.AbsoluteSize.Y)
							ColorSelection.Position = UDim2.new(ColorX, 0, ColorY, 0)
							ColorS = ColorX
							ColorV = 1 - ColorY
							UpdateColorPicker()
						end)
					end
				end)

				AddConnection(Color.InputEnded, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						if ColorInput then
							ColorInput:Disconnect()
						end
					end
				end)

				AddConnection(Hue.InputBegan, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						if HueInput then
							HueInput:Disconnect()
						end;

						HueInput = AddConnection(RunService.RenderStepped, function()
							local HueY = (math.clamp(Mouse.Y - Hue.AbsolutePosition.Y, 0, Hue.AbsoluteSize.Y) / Hue.AbsoluteSize.Y)

							HueSelection.Position = UDim2.new(0.5, 0, HueY, 0)
							ColorH = 1 - HueY

							UpdateColorPicker()
						end)
					end
				end)

				AddConnection(Hue.InputEnded, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						if HueInput then
							HueInput:Disconnect()
						end
					end
				end)

				function Colorpicker:Set(Value)
					Colorpicker.Value = Value
					ColorpickerBox.BackgroundColor3 = Colorpicker.Value
					ColorpickerConfig.Callback(Colorpicker.Value)
				end

				Colorpicker:Set(Colorpicker.Value)
				if ColorpickerConfig.Flag then
					Library.Flags[ColorpickerConfig.Flag] = Colorpicker
				end
				return Colorpicker
			end
			return ElementFunction
		end

		local ElementFunction = {}

		function ElementFunction:AddSection(SectionConfig)
			SectionConfig.Name = SectionConfig.Name or "Section"

			local SectionFrame = SetChildren(SetProps(MakeElement("TFrame"), {
				Size = UDim2.new(1, 0, 0, 26),
				Parent = Container
			}), {
				AddThemeObject(SetProps(MakeElement("Label", SectionConfig.Name, 14), {
					Size = UDim2.new(1, -12, 0, 16),
					Position = UDim2.new(0, 0, 0, 3),
					Font = Enum.Font.FredokaOne
				}), "TextDark"),
				SetChildren(SetProps(MakeElement("TFrame"), {
					AnchorPoint = Vector2.new(0, 0),
					Size = UDim2.new(1, 0, 1, -24),
					Position = UDim2.new(0, 0, 0, 23),
					Name = "Holder"
				}), {
					MakeElement("List", 0, 6)
				}),
			})

			AddConnection(SectionFrame.Holder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
				SectionFrame.Size = UDim2.new(1, 0, 0, SectionFrame.Holder.UIListLayout.AbsoluteContentSize.Y + 31)
				SectionFrame.Holder.Size = UDim2.new(1, 0, 0, SectionFrame.Holder.UIListLayout.AbsoluteContentSize.Y)
			end)

			local SectionFunction = {}
			for i, v in next, GetElements(SectionFrame.Holder) do
				SectionFunction[i] = v
			end
			return SectionFunction
		end

		for i, v in next, GetElements(Container) do
			ElementFunction[i] = v
		end

		return ElementFunction
	end

	return TabFunction
end

function Library:Destroy()
	Container:Destroy()
end

return Library
end

modules.Hub = function(...)
local player = game:GetService("Players").LocalPlayer
local input = game:GetService("UserInputService")
local modules, edition, onReturn = ...
local registerEdition = assert(({ Free = modules.Free, Delux = modules.Delux })[edition], "Unknown edition")
local prefix = "[" .. modules.Brand .. "]"
local cleanup = {}
local function onClose(callback)
	table.insert(cleanup, callback)
end

local function movement(window)
	local tab = window:MakeTab({ Name = "PG", Icon = "rbxassetid://7734021680" })
	local function humanoid()
		local character = player.Character
		return character and character:FindFirstChildOfClass("Humanoid")
	end

	local initial = humanoid()
	local speed = initial and initial.WalkSpeed or 16
	local usePower = not initial or initial.UseJumpPower
	local jumpKey = usePower and "JumpPower" or "JumpHeight"
	local jump = initial and initial[jumpKey] or (usePower and 50 or 7.2)
	local gravity = workspace.Gravity
	local jumpEnabled, antiSit, ready = false, false, false
	local defaults = { WalkSpeed = speed, [jumpKey] = jump }
	local current = {}

	local function setProperty(key, value)
		if not ready then return end
		current[key] = value
		local human = humanoid()
		if human then human[key] = value end
	end

	local speedSlider = tab:AddSlider({
		Name = "Walk Speed", Min = 0, Max = math.max(100, speed), Default = speed, Increment = 1,
		Callback = function(value) setProperty("WalkSpeed", value) end,
	})
	local jumpSlider = tab:AddSlider({
		Name = usePower and "Jump power" or "Jump Height",
		Min = 0, Max = math.max(usePower and 150 or 40, jump), Default = jump, Increment = usePower and 1 or 0.1,
		Callback = function(value) setProperty(jumpKey, value) end,
	})
	local gravitySlider = tab:AddSlider({
		Name = "Gravity", Min = 0, Max = math.max(300, gravity), Default = gravity, Increment = 0.1,
		Callback = function(value) if ready then workspace.Gravity = value end end,
	})
	local jumpToggle = tab:AddToggle({ Name = "Inf Jump", Callback = function(value)
		jumpEnabled = value
	end })
	local sitToggle = tab:AddToggle({ Name = "No Sit", Callback = function(value)
		antiSit = value
		local human = humanoid()
		if human and value and human.Sit then human.Sit = false end
	end })
	ready = true

	local jumpRequest = input.JumpRequest:Connect(function()
		local human = humanoid()
		if jumpEnabled and human and human.Health > 0 then
			human:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end)

	local seated, closed
	local function bindCharacter(character)
		local human = character:WaitForChild("Humanoid", 10)
		if closed or not human or character ~= player.Character then return end
		for key in pairs(defaults) do
			defaults[key] = human[key]
			if current[key] ~= nil then human[key] = current[key] end
		end
		if seated then seated:Disconnect() end
		seated = human.Seated:Connect(function(active)
			if antiSit and active then human.Sit = false end
		end)
	end
	local added = player.CharacterAdded:Connect(bindCharacter)
	if player.Character then task.spawn(bindCharacter, player.Character) end

	local function reset()
		speedSlider:Set(defaults.WalkSpeed)
		jumpSlider:Set(defaults[jumpKey])
		gravitySlider:Set(gravity)
		jumpToggle:Set(false)
		sitToggle:Set(false)
		table.clear(current)
		local human = humanoid()
		if human then
			for key, value in pairs(defaults) do human[key] = value end
		end
		workspace.Gravity = gravity
	end
	tab:AddButton({ Name = "Reset values", Callback = reset })
	onClose(function()
		closed = true
		added:Disconnect()
		jumpRequest:Disconnect()
		if seated then seated:Disconnect() end
		reset()
	end)
end

local ui = modules.UI()
local function close()
	for i = #cleanup, 1, -1 do
		local ok, reason = pcall(cleanup[i])
		if not ok then warn(prefix, reason) end
	end
	table.clear(cleanup)
	ui:Destroy()
end
local delux = edition == "Delux"
if delux then
	ui.Themes.Default.Stroke = Color3.fromRGB(255, 255, 255)
	ui.Themes.Default.TextDark = Color3.fromRGB(255, 255, 255)
	ui.Themes.Default.Text = Color3.fromRGB(0, 255, 255)
end
local window = ui:MakeWindow({
	Name = modules.Brand .. "  •  " .. edition, IntroEnabled = false, HidePremium = not delux,
})
if delux then
	local info = window:MakeTab({ Name = "「 Information 」", Icon = "rbxassetid://7734021680" })
	info:AddParagraph("V2 Summer", "Delux by SanderDev. Local edition for all players.")
	info:AddTextbox({ Name = "Roblox Account", Default = "https://www.roblox.com/users/3016844381/profile" })
	info:AddTextbox({ Name = "Roblox Group", Default = "https://www.roblox.com/communities/35289663" })
end
local home = window:MakeTab({ Name = "Settings", Icon = "rbxassetid://7734021680" })
home:AddParagraph(modules.Brand, "Select a tool to add it to your inventory. To reopen the panel, use the left Ctrl key or the button at the top.")
local grantedTools = delux and {} or nil
local function addTool(tab, label, module)
	local busy = false
	tab:AddButton({ Name = label, Callback = function()
		if busy then return end
		busy = true
		local ok, reason = pcall(function()
			local backpack = player:FindFirstChildOfClass("Backpack")
			assert(backpack, "Backpack not available. Try again after respawning.")
			local character = player.Character
			if backpack:FindFirstChild(label) or (character and character:FindFirstChild(label)) then
				return
			end
			local tool = module(modules.Brand)
			if grantedTools then table.insert(grantedTools, tool) end
			onClose(function()
				local equipped = player.Character and tool.Parent == player.Character
				local human = equipped and player.Character:FindFirstChildOfClass("Humanoid")
				if human then human:UnequipTools() end
				tool:Destroy()
			end)
			tool.Name = label
			tool.CanBeDropped = false
			tool.Parent = backpack
		end)
		busy = false
		if not ok then warn(prefix, reason) end
		ui:MakeNotification({
			Name = label, Content = ok and "Tool available in the backpack." or "Tool not available. Try again.",
			Time = 3,
		})
	end })
end
addTool(home, "Click Teleport", modules.ClickTeleport)
home:AddParagraph("Click Teleport", "Equip the tool and select a point on the ground to move to.")
movement(window)
local ok, reason = pcall(registerEdition, modules, window, addTool, onClose, grantedTools)
if not ok then
	close()
	error(reason, 0)
end
home:AddButton({ Name = "Go back to the menu.", Callback = function()
	if not ui:IsRunning() then return end
	close()
	onReturn()
end })
end

modules.Free = function(...)
local modules, window, addTool, onClose, pages = ...
local players = game:GetService("Players")
local player = players.LocalPlayer
local run = game:GetService("RunService")

local function tab(name)
	if pages then return assert(pages[name], name) end
	return window:MakeTab({ Name = name, Icon = "rbxassetid://7734021680" })
end

local function toggle(page, name, changed)
	return page:AddToggle({ Name = name, Default = false, Callback = changed })
end

local palette = {
	White = Color3.fromRGB(255, 255, 255),
	Orange = Color3.fromRGB(255, 133, 34),
	Green = Color3.fromRGB(80, 255, 120),
	Blue = Color3.fromRGB(60, 170, 255),
	Purple = Color3.fromRGB(175, 95, 255),
	Black = Color3.fromRGB(22, 21, 28),
}

local function avatar()
	local role = tab("You")
	local skin = tab("Skin")
	local name, bio = "", ""
	local rgbName, rgbBio, rainbow, hideHats = false, false, false, false
	local tint = "Original"
	local character, badge, title, caption, added, animate
	local colors, accessories = {}, {}
	local hue = palette.Blue

	local function restore()
		for part, color in pairs(colors) do
			if part.Parent then part.Color = color end
		end
		for handle, transparency in pairs(accessories) do
			if handle.Parent then handle.Transparency = transparency end
		end
		table.clear(colors)
		table.clear(accessories)
	end

	local function paint()
		if title then
			title.TextColor3 = rgbName and hue or palette.White
			caption.TextColor3 = rgbBio and hue or palette.Blue
		end
		local color = rainbow and hue or palette[tint]
		if color then
			for part in pairs(colors) do
				if part.Parent == character then part.Color = color end
			end
		end
	end

	local function refresh()
		if not character then return end
		local head = character:FindFirstChild("Head")
		if badge and (not head or badge.Parent ~= head or (name == "" and bio == "")) then
			badge:Destroy()
			badge, title, caption = nil, nil, nil
		end
		if head and (name ~= "" or bio ~= "") then
			if not badge then
				badge = Instance.new("BillboardGui")
				badge.Name = "SanderXYRoleplay"
				badge.Size = UDim2.new(0, 265, 0, 56)
				badge.StudsOffset = Vector3.new(0, 3.2, 0)
				badge.MaxDistance = 100
				badge.Adornee = head
				badge.Parent = head
				local function line(key, size, offset)
					local label = Instance.new("TextLabel")
					label.Name = key
					label.Size = UDim2.new(1, 0, 0, size)
					label.Position = UDim2.new(0, 0, 0, offset)
					label.BackgroundTransparency = 1
					label.Font = Enum.Font.GothamBold
					label.TextStrokeTransparency = 0.3
					label.TextScaled = true
					label.RichText = false
					label.Parent = badge
					return label
				end
				title = line("RoleName", 25, 0)
				caption = line("RoleBio", 18, 30)
			end
			title.Text = name ~= "" and name or player.DisplayName
			caption.Text = bio
		end
		restore()
		if rainbow or palette[tint] or hideHats then
			for _, part in ipairs(character:GetChildren()) do
				if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and (rainbow or palette[tint]) then
					colors[part] = part.Color
				elseif hideHats and part:IsA("Accessory") then
					local handle = part:FindFirstChild("Handle")
					if handle and handle:IsA("BasePart") then
						accessories[handle] = handle.Transparency
						handle.Transparency = 1
					end
				end
			end
		end
		paint()
		local active = rainbow or (badge and (rgbName or rgbBio))
		if active and not animate then
			local elapsed = 0
			animate = run.Heartbeat:Connect(function(dt)
				elapsed += dt
				if elapsed < 0.05 then return end
				elapsed = 0
				hue = Color3.fromHSV(os.clock() % 6 / 6, 0.85, 1)
				paint()
			end)
		elseif not active and animate then
			animate:Disconnect()
			animate = nil
		end
	end

	local function attach(nextCharacter)
		if added then added:Disconnect() end
		restore()
		if badge then badge:Destroy() end
		badge, title, caption = nil, nil, nil
		character = nextCharacter
		if character then
			added = character.ChildAdded:Connect(function(child)
				if child:IsA("BasePart") or child:IsA("Accessory") then refresh() end
			end)
			refresh()
		end
	end
	local respawn = player.CharacterAdded:Connect(attach)
	onClose(function()
		respawn:Disconnect()
		if animate then animate:Disconnect() end
		attach(nil)
	end)
	attach(player.Character)

	local function text(value, limit)
		local clean = value:gsub("%c", " "):match("^%s*(.-)%s*$")
		local boundary = utf8.offset(clean, limit + 1)
		return boundary and clean:sub(1, boundary - 1) or clean
	end

	role:AddParagraph("Local roleplay card", "Your name and bio appear above your avatar on this device only. Leave both blank to hide the card.")
	local nameBox = role:AddTextbox({ Name = "Roleplay Name", Callback = function(value)
		name = text(value, 28)
		refresh()
	end })
	local bioBox = role:AddTextbox({ Name = "Roleplay Bio", Callback = function(value)
		bio = text(value, 64)
		refresh()
	end })
	local preset = role:AddDropdown({
		Name = "Custom Name", Options = pages and {
			"HACKER", "SANDER XY THE BEST", "DARK WEB", "2026", "1x1x1x1", "OWNER", "BYE SANDER X FOREVER!",
		} or { modules.Brand, "HACKER", "DARK WEB", "2026", "1x1x1x1", "OWNER" },
		Callback = function(value)
			nameBox.Text = value
			name = value
			refresh()
		end,
	})
	local nameToggle = toggle(role, "RGB Name", function(value) rgbName = value refresh() end)
	local bioToggle = toggle(role, "RGB Bio", function(value) rgbBio = value refresh() end)
	role:AddButton({ Name = "Clear roleplay card", Callback = function()
		name, bio = "", ""
		nameBox.Text, bioBox.Text = "", ""
		preset:Set("")
		nameToggle:Set(false)
		bioToggle:Set(false)
		refresh()
	end })

	skin:AddParagraph("Avatar preview", "Try colors on your character locally. Rainbow Skin temporarily overrides the selected color.")
	local picker = skin:AddDropdown({
		Name = "Body Color", Default = "Original",
		Options = { "Original", "White", "Orange", "Green", "Blue", "Purple", "Black" },
		Callback = function(value) tint = value refresh() end,
	})
	local rain = toggle(skin, "Rainbow Skin", function(value) rainbow = value refresh() end)
	local hats = toggle(skin, "Hide Accessories", function(value) hideHats = value refresh() end)
	skin:AddButton({ Name = "Reset appearance", Callback = function()
		rain:Set(false)
		hats:Set(false)
		picker:Set("Original")
	end })
end

local function effects()
	local page = tab("Fun")
	local smoke, glow, fire, trail, cycle = false, false, "Off", "Off", false
	local objects = {}
	local function clear()
		for _, object in ipairs(objects) do object:Destroy() end
		table.clear(objects)
	end
	local function apply()
		clear()
		local character = player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local function effect(class)
			local object = Instance.new(class)
			table.insert(objects, object)
			object.Parent = root
			return object
		end
		if smoke then
			local mist = effect("Smoke")
			mist.Size = 4
			mist.Opacity = 0.3
			mist.RiseVelocity = 3
		end
		if glow then
			local sparkles = effect("Sparkles")
			sparkles.SparkleColor = palette.Green
			local light = effect("PointLight")
			light.Color = palette.Green
			light.Range = 9
			light.Brightness = 1.6
		end
		if fire ~= "Off" or cycle then
			local flame = effect("Fire")
			flame.Color = palette[fire] or palette.Orange
			flame.SecondaryColor = flame.Color
			flame.Size, flame.Heat = 4, 3
			objects.flame = flame
		end
		if trail ~= "Off" then
			local top, bottom = effect("Attachment"), effect("Attachment")
			top.Position, bottom.Position = Vector3.new(0, 1, 0), Vector3.new(0, -1, 0)
			local streak = effect("Trail")
			streak.Attachment0, streak.Attachment1 = top, bottom
			streak.Lifetime = 0.6
			streak.Transparency = NumberSequence.new(0.1, 1)
			local first = trail == "Fire" and palette.Orange or palette.Blue
			local last = trail == "Blue Lights" and palette.White or palette.Purple
			streak.Color = ColorSequence.new(first, last)
		end
	end

	local animation
	local respawnActive = true
	local respawn = player.CharacterAdded:Connect(function(character)
		if character:WaitForChild("HumanoidRootPart", 10) and character == player.Character and respawnActive then apply() end
	end)
	onClose(function()
		respawnActive = false
		respawn:Disconnect()
		if animation then animation:Disconnect() end
		clear()
	end)
	page:AddParagraph("Avatar effects", "These local effects follow your character and return after respawn.")
	local firePicker = page:AddDropdown({
		Name = "Fire Effect", Default = "Off",
		Options = { "Off", "White", "Orange", "Green", "Blue", "Purple", "Black" },
		Callback = function(value) fire = value apply() end,
	})
	local fireLoop = toggle(page, "Loop Fire Effects", function(value)
		cycle = value
		if animation then animation:Disconnect() animation = nil end
		apply()
		if cycle then
			local elapsed = 0
			animation = run.Heartbeat:Connect(function(dt)
				elapsed += dt
				if elapsed < 0.06 then return end
				elapsed = 0
				local flame = objects.flame
				if flame and flame.Parent then
					local color = Color3.fromHSV(os.clock() % 5 / 5, 0.9, 1)
					flame.Color, flame.SecondaryColor = color, color
				end
			end)
		end
	end)
	local trailPicker = page:AddDropdown({
		Name = "Trails", Default = "Off", Options = { "Off", "Color", "Fire", "Blue Lights" },
		Callback = function(value) trail = value apply() end,
	})
	local mist = toggle(page, "Smoke Avatar", function(value) smoke = value apply() end)
	local radiation = toggle(page, "Radioactive Avatar", function(value) glow = value apply() end)
	page:AddButton({ Name = "Clear effects", Callback = function()
		fireLoop:Set(false)
		firePicker:Set("Off")
		trailPicker:Set("Off")
		mist:Set(false)
		radiation:Set(false)
	end })
end

local function view()
	local page = tab("People")
	page:AddParagraph("Local camera", "Use the normal camera to view a player. Unequip FreeCam before switching views.")
	local status = page:AddLabel("Viewing yourself")
	local watching, subject, previous, removing, respawning
	local camera = workspace.CurrentCamera
	local originalFov, slider, syncing
	local selected, viewToggle, syncingToggle
	local function showViewState(active)
		if viewToggle and viewToggle.Value ~= active then
			syncingToggle = true
			viewToggle:Set(active)
			syncingToggle = false
		end
	end
	local function stopWatching()
		if removing then removing:Disconnect() end
		if respawning then respawning:Disconnect() respawning = nil end
		if subject and camera and camera.Parent and camera.CameraSubject == subject then
			local character = player.Character
			local own = character and character:FindFirstChildOfClass("Humanoid")
			local target = previous and previous.Parent and previous or own
			if target then camera.CameraSubject = target end
		end
		watching, subject, previous, removing = nil, nil, nil, nil
		showViewState(false)
		status:Set("Viewing yourself")
	end
	local function restoreView()
		stopWatching()
		if originalFov and camera and camera.Parent then camera.FieldOfView = originalFov end
		originalFov = nil
		camera = workspace.CurrentCamera
		if slider and camera then
			syncing = true
			slider:Set(camera.FieldOfView)
			syncing = false
		end
	end
	local function getCamera()
		if camera ~= workspace.CurrentCamera then restoreView() end
		if not camera or camera.CameraType == Enum.CameraType.Scriptable then
			status:Set("Switch to the normal camera first")
			return nil
		end
		return camera
	end
	local function watch(other)
		if removing then removing:Disconnect() end
		if respawning then respawning:Disconnect() respawning = nil end
		if not watching then previous = camera.CameraSubject end
		watching = other
		subject = other.Character:FindFirstChildOfClass("Humanoid")
		camera.CameraSubject = subject
		status:Set("Viewing " .. other.DisplayName)
		if pages then
			selected = other
			showViewState(true)
			respawning = other.CharacterAdded:Connect(function(character)
				local human = character:WaitForChild("Humanoid", 10)
				if human and watching == other and other.Character == character and workspace.CurrentCamera == camera then
					subject = human
					camera.CameraSubject = subject
				end
			end)
		else
			removing = other.CharacterRemoving:Connect(stopWatching)
		end
	end
	local function step(delta)
		if not getCamera() then return end
		local available = {}
		for _, other in ipairs(players:GetPlayers()) do
			local character = other.Character
			local human = character and character:FindFirstChildOfClass("Humanoid")
			if other ~= player and human and human.Health > 0 then
				table.insert(available, other)
			end
		end
		if #available == 0 then
			stopWatching()
			status:Set("No other players available")
			return
		end
		local index = table.find(available, watching) or (delta > 0 and 0 or 1)
		watch(available[(index - 1 + delta) % #available + 1])
	end
	if pages then
		page:AddTextbox({ Name = "Player Name", Callback = function(value)
			if not getCamera() then return end
			local query = value:match("^%s*(.-)%s*$"):lower()
			local match
			local ambiguous = false
			for _, other in ipairs(players:GetPlayers()) do
				if query ~= "" and other ~= player then
					local username = other.Name:lower()
					local display = other.DisplayName:lower()
					if username == query then
						match = other
						ambiguous = false
						break
					end
					if username:sub(1, #query) == query or display:sub(1, #query) == query then
						if match then ambiguous = true end
						match = other
					end
				end
			end
			if match and not ambiguous and match.Character and match.Character:FindFirstChildOfClass("Humanoid") then
				selected = match
				if watching then watch(match) else status:Set("Selected " .. match.DisplayName) end
			else
				selected = nil
				stopWatching()
				if query ~= "" then status:Set(ambiguous and "Enter a longer name" or "Player unavailable") end
			end
		end })
		viewToggle = toggle(page, "View", function(active)
			if syncingToggle then return end
			if not active then
				stopWatching()
			elseif getCamera() and selected and selected.Character and selected.Character:FindFirstChildOfClass("Humanoid") then
				watch(selected)
			else
				showViewState(false)
				status:Set("Select a player with a character to view")
			end
		end)
	end
	page:AddButton({ Name = "Previous player", Callback = function() step(-1) end })
	page:AddButton({ Name = "Next player", Callback = function() step(1) end })
	slider = page:AddSlider({
		Name = "Field of View", Default = camera and camera.FieldOfView or 70, Min = 1, Max = 120, Increment = 1,
		Callback = function(value)
			if not slider or syncing or not getCamera() then return end
			originalFov = originalFov or camera.FieldOfView
			camera.FieldOfView = value
		end,
	})
	page:AddButton({ Name = "Reset view", Callback = restoreView })
	local leaving = players.PlayerRemoving:Connect(function(other)
		if selected == other then selected = nil end
		if other == watching then stopWatching() end
	end)
	local respawn = player.CharacterAdded:Connect(stopWatching)
	onClose(function()
		leaving:Disconnect()
		respawn:Disconnect()
		restoreView()
	end)
end

avatar()
effects()
local tools = tab("Tools")
tools:AddParagraph("FreeCam", "Equip to fly the camera with WASD. Use Q/E to move down or up and the mouse wheel to zoom.")
addTool(tools, "FreeCam", modules.FreeCam)
tools:AddParagraph("Telekinesis", "Equip and hold to move a local orb. Unequip to remove it.")
addTool(tools, "Telekinesis", modules.Telekinesis)
view()
modules.FreeRadio(tab("Radio"), onClose)
end

modules.FreeRadio = function(...)
local page, onClose = ...
local service = game:GetService("SoundService")
local playlists = {
	{
		name = "Polish Songs",
		tracks = {
			{ "Fligru & Witti - DOSC", "135675751098770" },
			{ "Gaz gaz gaz policja goni nas", "103722026186207" },
			{ "Pryzmat", "123512437650780" },
			{ "Vivalavida", "138146600644510" },
			{ "Sobel - Kochasz?", "118956178693000" },
			{ "Boks stop btkey Vixa", "85182733163715" },
			{ "Ty i Ja Vixa", "100100513266930" },
			{ "Nie widzisz mnie", "101911861939400" },
			{ "Verba", "121150743044940" },
			{ "Ostatnia nocka", "97830350531476" },
			{ "Odgadnij moje sny", "132664527096990" },
			{ "Nie daj zyciu sie", "91497324146586" },
			{ "BEJBE", "92255134063806" },
			{ "Czarne Oczy", "123732222551250" },
			{ "Egzotyczne Dziwki", "109451104937827" },
			{ "Dotyk", "80283262789278" },
			{ "Akcent - Gwiazda (Hardstyle)", "112936707379500" },
			{ "Deszcz Pieniedzy", "110741134957700" },
			{ "Ale zanim pojde", "107903472079420" },
			{ "Katowice Noca", "122149674775330" },
			{ "W snach", "91762328956311" },
			{ "Posluchaj mala", "9325768029246400" },
			{ "Patolove", "102336373420024" },
			{ "Szon Lover", "71036945862923" },
			{ "Czinklaczento", "120116907663610" },
			{ "Z toba", "135169286737601" },
			{ "BFF", "133187958926560" },
			{ "Tu cie mam", "137277734586950" },
			{ "Afterparty", "124345798028280" },
			{ "Wygryw anthem", "84327073725789" },
			{ "Piwko nie mozna - Show", "119274127658070" },
			{ "Ile czasu nam", "75919534503419" },
			{ "1dayinla", "98026976351792" },
			{ "Nie musze pamietac", "86946303530939" },
			{ "Zabieram cie na chate", "106670515208405" },
		},
	},
	{
		name = "Phonk Songs",
		tracks = {
			{ "Hollywood", "81495562539173" },
			{ "Loud Phonk", "16190756998" },
			{ "Scary Phonk", "13530437708" },
			{ "Flex Phonk", "103965834613926" },
			{ "67 Phonk", "112214814544630" },
			{ "Winter Phonk", "137723036891450" },
			{ "Crystal Phonk", "132367259509030" },
			{ "Edit Phonk", "115491312021930" },
			{ "Chwyku Phonk", "80796352391107" },
			{ "Hell Phonk", "125106989226648" },
			{ "Alvoeado Sinistra Phonk", "116440470492600" },
			{ "Metamorphosis Phonk", "15689451063" },
			{ "In Ohio Phonk", "13530438676" },
			{ "Porsche Phonk", "71704299912964" },
			{ "Ritual Phonk", "115175275895590" },
			{ "City Lights Phonk", "130020237868400" },
			{ "F40 Phonk", "106487735936050" },
		},
	},
	{
		name = "Boombox",
		tracks = {
			{ "PLAYBOI CARTTI - JUMPIN", "136089291723510" },
			{ "Phonk", "17422173467" },
			{ "Dreaming", "92770692696583" },
			{ "Poland", "89446012745308" },
			{ "Life Styl3", "106431836746309" },
			{ "Porsche?", "6789012345" },
			{ "Pushing Forward", "134037306729704" },
			{ "Universe", "118888943008373" },
			{ "Funk Festa", "103409297553965" },
			{ "Goofy Phonk", "105832154444494" },
		},
	},
}

local sound, chosen, title
local volume, loop = 0.35, false
local pickers = {}
page:AddParagraph("Local radio", "Select a track or enter an audio ID, then press Play. Only audio available in this experience can play.")
local status = page:AddLabel("Select a track")

local function selectTrack(id, name, source)
	for _, picker in ipairs(pickers) do
		if picker ~= source and picker.Value ~= "..." then picker:Set("") end
	end
	chosen, title = id, name
	status:Set(id and "Selected • " .. name or "Enter a valid audio ID")
end

local input = page:AddTextbox({ Name = "Music ID", Callback = function(value)
	local id = value:match("^%s*(%d+)%s*$")
	if id and (#id > 19 or not id:find("[1-9]")) then id = nil end
	if id ~= chosen then selectTrack(id, id) end
end })

for _, playlist in ipairs(playlists) do
	local titles, ids = {}, {}
	for _, track in ipairs(playlist.tracks) do
		table.insert(titles, track[1])
		ids[track[1]] = track[2]
	end
	local picker
	picker = page:AddDropdown({
		Name = playlist.name, Options = titles,
		Callback = function(name)
			input.Text = ids[name]
			selectTrack(ids[name], name, picker)
		end,
	})
	table.insert(pickers, picker)
end

local function stop()
	if not sound then return end
	local previous = sound
	sound = nil
	previous:Destroy()
end
onClose(stop)

page:AddButton({ Name = "Play", Callback = function()
	if not chosen then
		status:Set("Select a track or enter an audio ID")
		return
	end
	stop()
	local current = Instance.new("Sound")
	sound = current
	local playing = title
	current.Name = "SanderXYRadio"
	current.Volume = volume
	current.Looped = loop
	status:Set("Loading • " .. playing)
	local function loaded()
		if sound == current then status:Set("Playing • " .. playing) end
	end
	current.Loaded:Connect(loaded)
	current.Ended:Connect(function()
		if sound ~= current then return end
		stop()
		status:Set("Finished • " .. playing)
	end)
	current.SoundId = "rbxassetid://" .. chosen
	current.Parent = service
	current:Play()
	if current.IsLoaded then loaded() end
	task.delay(12, function()
		if sound == current and not current.IsLoaded then
			stop()
			status:Set("Audio unavailable in this experience")
		end
	end)
end })
page:AddButton({ Name = "Stop", Callback = function()
	stop()
	status:Set("Stopped")
end })
page:AddToggle({ Name = "Loop", Default = false, Callback = function(value)
	loop = value
	if sound then sound.Looped = loop end
end })
page:AddSlider({
	Name = "Volume", Min = 0, Max = 100, Increment = 1, Default = 35, ValueName = "%",
	Callback = function(value)
		volume = value / 100
		if sound then sound.Volume = volume end
	end,
})
end

modules.Delux = function(...)
local player = game:GetService("Players").LocalPlayer

local modules, window, addTool, onClose, grantedTools = ...
local function tab(name)
	return window:MakeTab({ Name = "「 " .. name .. " 」", Icon = "rbxassetid://7734021680" })
end

local you = tab("You")
local fun = tab("Fun")
local radio = tab("Car/Boat/Bike")
local items = tab("Toggle Core"):AddSection({ Name = "「 Items Toggle 」" })
local people = tab("People")
local skin = tab("Skin")
local effects = fun:AddSection({ Name = "「 Trails 」" })
modules.Free(modules, window, addTool, onClose, {
	You = you:AddSection({ Name = "「 RP/BIO Name 」" }),
	Skin = skin:AddSection({ Name = "「 Body Function 」" }),
	Fun = you:AddSection({ Name = "「 Fire Effects / Smoke 」" }),
	Tools = people:AddSection({ Name = "「 Effects Add-ons 」" }),
	People = people:AddSection({ Name = "「 View 」" }),
	Radio = radio:AddSection({ Name = "「 Radio Music 」" }),
})

local itemNames = {
	"Boombox", "Megaphone", "BrushAndPalette", "Cupcake", "Lipstick", "MuffinBlueBerry",
	"PaintRoller", "PowderCompactBrush", "SprayCan", "CakePink", "Bow", "Donut", "HorseBrush",
	"FoamFinger", "GlowingBatons",
}
items:AddParagraph("Held items", "Equip an item you already have to preview its colors on this device.")
local toggles, originalColors = {}, {}
local selectedItem, colorUpdate
local function stopColorPreview()
	if colorUpdate then colorUpdate:Disconnect() colorUpdate = nil end
	for part, color in pairs(originalColors) do
		part.Color = color
	end
	table.clear(originalColors)
	selectedItem = nil
end
local function startColorPreview(name)
	if selectedItem then toggles[selectedItem]:Set(false) end
	selectedItem = name
	local elapsed = 0.1
	colorUpdate = game:GetService("RunService").Heartbeat:Connect(function(dt)
		elapsed += dt
		if elapsed < 0.1 then return end
		elapsed = 0
		local character = player.Character
		local tool = character and character:FindFirstChild(name)
		if tool and not tool:IsA("Tool") then tool = nil end
		for part, color in pairs(originalColors) do
			if not tool or not part:IsDescendantOf(tool) then
				part.Color = color
				originalColors[part] = nil
			end
		end
		if tool then
			local color = Color3.fromHSV(os.clock() % 6 / 6, 0.85, 1)
			for _, part in ipairs(tool:GetDescendants()) do
				if part:IsA("BasePart") then
					originalColors[part] = originalColors[part] or part.Color
					part.Color = color
				end
			end
		end
	end)
end
for _, name in ipairs(itemNames) do
	toggles[name] = items:AddToggle({ Name = "RGB " .. name, Callback = function(value)
		if value then
			startColorPreview(name)
		elseif selectedItem == name then
			stopColorPreview()
		end
	end })
end
onClose(stopColorPreview)

local inventory = fun:AddSection({ Name = "「 Help 」" })
inventory:AddButton({ Name = "Equip all local tools", Callback = function()
	local backpack = player:FindFirstChildOfClass("Backpack")
	local character = player.Character
	if not backpack or not character then return end
	for _, tool in ipairs(grantedTools) do
		if tool.Parent == backpack then tool.Parent = character end
	end
end })
inventory:AddButton({ Name = "Return local tools to backpack", Callback = function()
	local backpack = player:FindFirstChildOfClass("Backpack")
	local character = player.Character
	if not backpack or not character then return end
	for _, tool in ipairs(grantedTools) do
		if tool.Parent == character then tool.Parent = backpack end
	end
end })

local poses = fun:AddSection({ Name = "「 Spin / Illusion 」" })
local renderStep = game:GetService("RunService").RenderStepped
local spin, illusion, frame = false, false, nil
local joint, restingPose
local function resetJoint()
	if joint and joint.Parent then joint.C0 = restingPose end
	joint, restingPose = nil, nil
end
local function updateAnimation()
	if frame then frame:Disconnect() frame = nil end
	resetJoint()
	if not spin and not illusion then return end
	local angle = 0
	frame = renderStep:Connect(function(dt)
		local character = player.Character
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not rootPart then resetJoint() return end
		if not joint or not joint.Parent or joint.Part0 ~= rootPart then
			resetJoint()
			local torso = character:FindFirstChild("LowerTorso")
			local motor = (torso and torso:FindFirstChild("Root")) or rootPart:FindFirstChild("RootJoint")
			if not motor or not motor:IsA("Motor6D") or motor.Part0 ~= rootPart then return end
			joint, restingPose = motor, motor.C0
		end
		angle = (angle + dt * math.pi * 2) % (2 * math.pi)
		local tilt = illusion and math.sin(angle) or 0
		joint.C0 = restingPose * CFrame.new(0, tilt * 0.5, 0)
			* CFrame.Angles(tilt, spin and angle or 0, tilt * 0.5)
	end)
end
poses:AddToggle({ Name = "Spin", Callback = function(value)
	spin = value
	updateAnimation()
end })
poses:AddToggle({ Name = "Illusion V1", Callback = function(value)
	illusion = value
	updateAnimation()
end })
onClose(function()
	if frame then frame:Disconnect() end
	resetJoint()
end)

local trailEnabled, fireEnabled = false, false
local trail, top, bottom, fire

local function updateEffects()
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if trail and (not trailEnabled or trail.Parent ~= root) then
		trail:Destroy()
		top:Destroy()
		bottom:Destroy()
		trail, top, bottom = nil, nil, nil
	end
	if fire and (not fireEnabled or fire.Parent ~= root) then
		fire:Destroy()
		fire = nil
	end
	if not root then return end

	if trailEnabled and not trail then
		top = Instance.new("Attachment")
		top.Position = Vector3.new(0, 1, 0)
		top.Parent = root
		bottom = Instance.new("Attachment")
		bottom.Position = Vector3.new(0, -1, 0)
		bottom.Parent = root
		trail = Instance.new("Trail")
		trail.Attachment0 = top
		trail.Attachment1 = bottom
		trail.Lifetime = 0.6
		trail.Color = ColorSequence.new(Color3.fromRGB(0, 240, 255), Color3.fromRGB(183, 85, 255))
		trail.Transparency = NumberSequence.new(0.1, 1)
		trail.Parent = root
	end

	if fireEnabled and not fire then
		fire = Instance.new("Fire")
		fire.Size = 4
		fire.Heat = 3
		fire.Color = Color3.fromRGB(0, 210, 255)
		fire.SecondaryColor = Color3.fromRGB(115, 59, 255)
		fire.Parent = root
	end
end

effects:AddToggle({ Name = "Color Trail", Callback = function(value)
	trailEnabled = value
	updateEffects()
end })
effects:AddToggle({ Name = "Blue Flames", Callback = function(value)
	fireEnabled = value
	updateEffects()
end })
local closed = false
local added = player.CharacterAdded:Connect(function(character)
	if character:WaitForChild("HumanoidRootPart", 10) and not closed and character == player.Character then
		updateEffects()
	end
end)
onClose(function()
	closed = true
	added:Disconnect()
	trailEnabled, fireEnabled = false, false
	updateEffects()
end)
end

modules.ClickTeleport = function(...)
local player = game:GetService("Players").LocalPlayer

local mouse = player:GetMouse()
local tool = Instance.new("Tool")
tool.RequiresHandle = false
tool.Activated:Connect(function()
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if not root or not mouse.Target then return end
	local position = mouse.Hit.Position + Vector3.new(0, 3, 0)
	character:PivotTo(CFrame.new(position) * root.CFrame.Rotation)
end)
return tool
end

modules.FreeCam = function(...)
local brand = (...) or "SanderXY Reversed by Hisako"
local actions = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")

local tool = Instance.new("Tool")
tool.TextureId = "rbxassetid://130069738634749"
tool.RequiresHandle = false
local action = "SanderXYFreeCam"
local camera, saved, inputChanged
local cameraPosition, cameraRotation, cameraFov
local MOVE_GAIN = Vector3.new(1, 1, 1) * 64
local PAN_GAIN = Vector2.new(0.75, 1) * 8
local FOV_GAIN = 300
local PITCH_LIMIT = math.rad(90)

local Spring = {}
Spring.__index = Spring

function Spring.new(frequency, initial)
    local self = setmetatable({}, Spring)
    self.f = frequency
    self.p = initial
    self.v = initial * 0
    return self
end

function Spring:Update(dt, goal)
    local omega = self.f * 2 * math.pi
    local velocity = self.v
    local offset = goal - self.p
    local decay = math.exp(-omega * dt)
    self.p = goal + (velocity * dt - offset * (omega * dt + 1)) * decay
    self.v = (omega * dt * (offset * omega - velocity) + velocity) * decay
    return self.p
end

function Spring:Reset(value)
    self.p = value
    self.v = value * 0
end

local velocitySpring = Spring.new(1.5, Vector3.new())
local panSpring = Spring.new(1, Vector2.new())
local fovSpring = Spring.new(4, 0)

local Input = {}
local CURVATURE = 2
local DEADZONE = 0.15

local function gamepadCurve(value)
    local scaled = (math.abs(value) - DEADZONE) / (1 - DEADZONE)
    local response = (math.exp(CURVATURE * scaled) - 1) / (math.exp(CURVATURE) - 1)
    return math.sign(value) * math.clamp(response, 0, 1)
end

local gamepad = {
    ButtonX = 0, ButtonY = 0, DPadDown = 0, DPadUp = 0,
    ButtonL2 = 0, ButtonR2 = 0,
    Thumbstick1 = Vector2.new(), Thumbstick2 = Vector2.new(),
}
local keyboard = {
    W = 0, A = 0, S = 0, D = 0, E = 0, Q = 0,
    U = 0, H = 0, J = 0, K = 0, I = 0, Y = 0,
    Up = 0, Down = 0, LeftShift = 0, RightShift = 0,
}
local mouse = { Delta = Vector2.new(), MouseWheel = 0 }

local GAMEPAD_MOVE = Vector3.new(1, 1, 1)
local KEYBOARD_MOVE = Vector3.new(1, 1, 1)
local MOUSE_PAN = Vector2.new(1, 1) * (math.pi / 64)
local GAMEPAD_PAN = Vector2.new(1, 1) * (math.pi / 8)
local MOUSE_FOV = 1
local GAMEPAD_FOV = 0.25
local SPEED_CHANGE = 0.75
local SLOW_FACTOR = 0.25
local speed = 1

function Input.Vel(dt)
    speed = math.clamp(speed + dt * (keyboard.Up - keyboard.Down) * SPEED_CHANGE, 0.01, 4)
    local fromPad = Vector3.new(
        gamepadCurve(gamepad.Thumbstick1.X),
        gamepadCurve(gamepad.ButtonR2) - gamepadCurve(gamepad.ButtonL2),
        gamepadCurve(-gamepad.Thumbstick1.Y)
    ) * GAMEPAD_MOVE
    local fromKeys = Vector3.new(
        keyboard.D - keyboard.A + keyboard.K - keyboard.H,
        keyboard.E - keyboard.Q + keyboard.I - keyboard.Y,
        keyboard.S - keyboard.W + keyboard.J - keyboard.U
    ) * KEYBOARD_MOVE
    local slow = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    return (fromPad + fromKeys) * (speed * (slow and SLOW_FACTOR or 1))
end

function Input.Pan(_dt)
    local fromPad = Vector2.new(
        gamepadCurve(gamepad.Thumbstick2.Y),
        gamepadCurve(-gamepad.Thumbstick2.X)
    ) * GAMEPAD_PAN
    local fromMouse = mouse.Delta * MOUSE_PAN
    mouse.Delta = Vector2.new()
    return fromPad + fromMouse
end

function Input.Fov(_dt)
    local fromPad = (gamepad.ButtonX - gamepad.ButtonY) * GAMEPAD_FOV
    local fromMouse = mouse.MouseWheel * MOUSE_FOV
    mouse.MouseWheel = 0
    return fromPad + fromMouse
end

local function onInput(_, state, item)
    local key = item.KeyCode.Name
    local ended = state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel
    if keyboard[key] ~= nil then
        keyboard[key] = ended and 0 or 1
    elseif key == "Thumbstick1" or key == "Thumbstick2" then
        gamepad[key] = ended and Vector2.zero or Vector2.new(item.Position.X, item.Position.Y)
    elseif gamepad[key] ~= nil then
        gamepad[key] = ended and 0 or item.Position.Z
    end
    return Enum.ContextActionResult.Sink
end

local keys = {}
for key in pairs(keyboard) do table.insert(keys, Enum.KeyCode[key]) end
for key in pairs(gamepad) do table.insert(keys, Enum.KeyCode[key]) end

local function stop()
    if not saved then return end
    runService:UnbindFromRenderStep(action)
    actions:UnbindAction(action)
    if inputChanged then inputChanged:Disconnect() end
    UserInputService.MouseBehavior = saved.mouse
    UserInputService.MouseIconEnabled = saved.cursor
    if camera and camera.Parent then
        camera.CFrame = saved.cframe
        camera.Focus = saved.focus
        camera.FieldOfView = saved.fov
        camera.CameraType = saved.kind
    end
    saved, camera, inputChanged = nil, nil, nil
end

local function render(dt)
    if workspace.CurrentCamera ~= camera then
        stop()
        return
    end
    dt = math.min(dt, 0.1)
    local movement = velocitySpring:Update(dt, Input.Vel(dt))
    local pan = panSpring:Update(dt, Input.Pan(dt))
    cameraFov = math.clamp(cameraFov + fovSpring:Update(dt, Input.Fov(dt)) * FOV_GAIN * dt, 10, 110)
    cameraRotation += pan * PAN_GAIN * dt
    cameraRotation = Vector2.new(math.clamp(cameraRotation.X, -PITCH_LIMIT, PITCH_LIMIT), cameraRotation.Y % (2 * math.pi))
    local frame = CFrame.new(cameraPosition)
        * CFrame.fromOrientation(cameraRotation.X, cameraRotation.Y, 0)
        * CFrame.new(movement * MOVE_GAIN * dt)
    cameraPosition = frame.Position
    camera.CFrame = frame
    camera.Focus = frame * CFrame.new(0, 0, -16)
    camera.FieldOfView = cameraFov
end

local function start()
    stop()
    camera = workspace.CurrentCamera
    if not camera then return end
    local pitch, yaw = camera.CFrame:ToOrientation()
    cameraPosition = camera.CFrame.Position
    cameraRotation = Vector2.new(pitch, yaw)
    cameraFov = camera.FieldOfView
    saved = {
        cframe = camera.CFrame, focus = camera.Focus, fov = cameraFov, kind = camera.CameraType,
        mouse = UserInputService.MouseBehavior, cursor = UserInputService.MouseIconEnabled,
    }
    velocitySpring:Reset(Vector3.zero)
    panSpring:Reset(Vector2.zero)
    fovSpring:Reset(0)
    for key in pairs(keyboard) do keyboard[key] = 0 end
    for key, value in pairs(gamepad) do gamepad[key] = value * 0 end
    mouse.Delta, mouse.MouseWheel, speed = Vector2.zero, 0, 1
    camera.CameraType = Enum.CameraType.Scriptable
    if UserInputService.MouseEnabled then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        UserInputService.MouseIconEnabled = false
    end
    actions:BindActionAtPriority(action, onInput, false, Enum.ContextActionPriority.High.Value, table.unpack(keys))
    inputChanged = UserInputService.InputChanged:Connect(function(item)
        if item.UserInputType == Enum.UserInputType.MouseMovement or item.UserInputType == Enum.UserInputType.Touch then
            mouse.Delta -= Vector2.new(item.Delta.Y, item.Delta.X)
        elseif item.UserInputType == Enum.UserInputType.MouseWheel then
            mouse.MouseWheel -= item.Position.Z
        end
    end)
    runService:BindToRenderStep(action, Enum.RenderPriority.Camera.Value + 1, render)
end

tool.Equipped:Connect(function()
    local ok, reason = pcall(start)
    if not ok then
        stop()
        warn("[" .. brand .. "] FreeCam", reason)
    end
end)
tool.Unequipped:Connect(stop)
tool.Destroying:Connect(stop)
return tool
end

modules.Telekinesis = function(...)
local player = game:GetService("Players").LocalPlayer
local runService = game:GetService("RunService")

local mouse = player:GetMouse()
local tool = Instance.new("Tool")
tool.RequiresHandle = false
local orb, dragging

local function release()
	if dragging then
		dragging:Disconnect()
		dragging = nil
	end
end

local function cleanup()
	release()
	if orb then
		orb:Destroy()
		orb = nil
	end
end

tool.Equipped:Connect(function()
	cleanup()
	local camera = workspace.CurrentCamera
	if not camera then return end
	orb = Instance.new("Part")
	orb.Name = "SanderXYOrb"
	orb.Shape = Enum.PartType.Ball
	orb.Size = Vector3.new(2, 2, 2)
	orb.Material = Enum.Material.Neon
	orb.Color = Color3.fromRGB(0, 220, 255)
	orb.Anchored = true
	orb.CanCollide = false
	orb.CanQuery = false
	orb.CanTouch = false
	orb.Position = camera.CFrame.Position + camera.CFrame.LookVector * 15
	orb.Parent = workspace
end)
tool.Activated:Connect(function()
	if not orb or dragging then return end
	dragging = runService.RenderStepped:Connect(function(dt)
		if not orb then return end
		local ray = mouse.UnitRay
		local target = ray.Origin + ray.Direction * 15
		orb.Position = orb.Position:Lerp(target, 1 - math.exp(-14 * dt))
	end)
end)
tool.Deactivated:Connect(release)
tool.Unequipped:Connect(cleanup)
tool.Destroying:Connect(cleanup)
return tool
end

return modules.Main(modules)

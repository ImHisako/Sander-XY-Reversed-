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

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

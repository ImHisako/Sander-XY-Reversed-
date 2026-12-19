local player = game:GetService("Players").LocalPlayer

local modules, window, addTool, onClose = ...
local tools = window:MakeTab({ Name = "Delux", Icon = "rbxassetid://7734021680" })
tools:AddParagraph("FreeCam", "Equip the tool. Use WASD to move, Q/E for down or up, the mouse to turn and the wheel to zoom. Unequip to return.")
addTool(tools, "FreeCam", modules.FreeCam)
tools:AddParagraph("Telekinesis", "Equip the tool and hold to move the glowing orb. Release to leave it in place.")
addTool(tools, "Telekinesis", modules.Telekinesis)

local effects = window:MakeTab({ Name = "Effects", Icon = "rbxassetid://7734021680" })
local trailEnabled, fireEnabled = false, false
local trail, top, bottom, fire

local function updateEffects()
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	if trailEnabled and (not trail or trail.Parent ~= root) then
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
	elseif not trailEnabled and trail then
		trail:Destroy()
		top:Destroy()
		bottom:Destroy()
		trail, top, bottom = nil, nil, nil
	end

	if fireEnabled and (not fire or fire.Parent ~= root) then
		fire = Instance.new("Fire")
		fire.Size = 4
		fire.Heat = 3
		fire.Color = Color3.fromRGB(0, 210, 255)
		fire.SecondaryColor = Color3.fromRGB(115, 59, 255)
		fire.Parent = root
	elseif not fireEnabled and fire then
		fire:Destroy()
		fire = nil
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
local added = player.CharacterAdded:Connect(function(character)
	if character:WaitForChild("HumanoidRootPart", 10) and character == player.Character then
		updateEffects()
	end
end)
onClose(function()
	added:Disconnect()
	trailEnabled, fireEnabled = false, false
	updateEffects()
end)

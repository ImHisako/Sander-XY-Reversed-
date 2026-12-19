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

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

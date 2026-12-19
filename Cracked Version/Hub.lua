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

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

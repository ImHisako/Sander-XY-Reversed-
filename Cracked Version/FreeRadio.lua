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

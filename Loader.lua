local encoding = game:GetService("EncodingService")
local base = "https://raw.githubusercontent.com/ImHisako/Sander-XY-Reversed-/main/Cracked%20Version/"

local files = {
	{ "Main", "main.lua", "8c47c7bbb06ce3179cdd8a109a609098f0e8843526c46c6d756214ffbed29121" },
	{ "Intro", "SanderXYINTRO.lua", "486a119f6f67c6c4b58429ac025ce86f236271101d6379ecd978b6cfd16f95d2" },
	{ "UI", "SanderXYUI.lua", "aa18d3e74978a11fe8739da0d0d2f533498e07519319a07f9d87af65317c193d" },
	{ "Hub", "etghrltiojktvipdasdfsdfsd.lua", "8ad0e6235a5b2d82e13f489543ad0693436c6a8849961eab5da3c8e0e0365d75" },
	{ "Delux", "main11.lua", "61d19c12aa3b5d57a914617d6ad1d545d732fbb7653730a2586d3098edff2e9a" },
	{ "ClickTeleport", "Click Teleport.lua", "9dd67f3cc053fb7d019f3d2453c766a3e31e5dd7b878fa7cc0efe925eb0bdc4a" },
	{ "FreeCam", "FreeCamBySanderDev.lua", "f707e04e886b5bb85252cda2eb625fa91683135f2f56b9d941aa7224455faea1" },
	{ "Telekinesis", "Telekinesis.lua", "fb437eee08958315e9737d55006319ae384b453ef2fe863636e07907c816bd51" },
}

local function digest(source)
	local hash = encoding:ComputeBufferHash(buffer.fromstring(source), Enum.HashAlgorithm.Sha256)
	local parts = {}
	for i = 0, buffer.len(hash) - 1 do
		parts[i + 1] = string.format("%02x", buffer.readu8(hash, i))
	end
	return table.concat(parts)
end

local function download(file, expected)
	local url = base .. (file:gsub(" ", "%%20"))
	local ok, source = pcall(function() return game:HttpGet(url) end)
	if not ok then
		error(("Could not download %s. Check that the files are public on main and that HTTP is available. %s"):format(file, tostring(source)), 0)
	end
	assert(type(source) == "string", "Invalid response for " .. file)
	source = source:gsub("\r\n", "\n")
	if digest(source) ~= expected then
		error(("Unexpected content for %s. Use Loader.lua from the same revision as the source files."):format(file), 0)
	end
	return source
end

local modules = {}
for _, entry in ipairs(files) do
	local name, file, expected = table.unpack(entry)
	local source = download(file, expected)
	local chunk, reason = loadstring(source, "@" .. file)
	assert(chunk, reason)
	modules[name] = chunk
end
return modules.Main(modules)

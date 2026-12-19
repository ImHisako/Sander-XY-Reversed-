local brand = (...) or "SanderXY Reversed by Hisako"
local actions = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")

local tool = Instance.new("Tool")
tool.TextureId = "rbxassetid://130069738634749"
tool.RequiresHandle = false
local action = "SanderXYFreeCam"
local camera, saved, inputChanged
local cameraPosition, cameraRotation, cameraFov
local MOVE_GAIN = Vector3.new(1, 1, 1) * 64
local PAN_GAIN = Vector2.new(0.75, 1) * 8
local FOV_GAIN = 300
local PITCH_LIMIT = math.rad(90)

local Spring = {}
Spring.__index = Spring

function Spring.new(frequency, initial)
    local self = setmetatable({}, Spring)
    self.f = frequency
    self.p = initial
    self.v = initial * 0
    return self
end

function Spring:Update(dt, goal)
    local omega = self.f * 2 * math.pi
    local velocity = self.v
    local offset = goal - self.p
    local decay = math.exp(-omega * dt)
    self.p = goal + (velocity * dt - offset * (omega * dt + 1)) * decay
    self.v = (omega * dt * (offset * omega - velocity) + velocity) * decay
    return self.p
end

function Spring:Reset(value)
    self.p = value
    self.v = value * 0
end

local velocitySpring = Spring.new(1.5, Vector3.new())
local panSpring = Spring.new(1, Vector2.new())
local fovSpring = Spring.new(4, 0)

local Input = {}
local CURVATURE = 2
local DEADZONE = 0.15

local function gamepadCurve(value)
    local scaled = (math.abs(value) - DEADZONE) / (1 - DEADZONE)
    local response = (math.exp(CURVATURE * scaled) - 1) / (math.exp(CURVATURE) - 1)
    return math.sign(value) * math.clamp(response, 0, 1)
end

local gamepad = {
    ButtonX = 0, ButtonY = 0, DPadDown = 0, DPadUp = 0,
    ButtonL2 = 0, ButtonR2 = 0,
    Thumbstick1 = Vector2.new(), Thumbstick2 = Vector2.new(),
}
local keyboard = {
    W = 0, A = 0, S = 0, D = 0, E = 0, Q = 0,
    U = 0, H = 0, J = 0, K = 0, I = 0, Y = 0,
    Up = 0, Down = 0, LeftShift = 0, RightShift = 0,
}
local mouse = { Delta = Vector2.new(), MouseWheel = 0 }

local GAMEPAD_MOVE = Vector3.new(1, 1, 1)
local KEYBOARD_MOVE = Vector3.new(1, 1, 1)
local MOUSE_PAN = Vector2.new(1, 1) * (math.pi / 64)
local GAMEPAD_PAN = Vector2.new(1, 1) * (math.pi / 8)
local MOUSE_FOV = 1
local GAMEPAD_FOV = 0.25
local SPEED_CHANGE = 0.75
local SLOW_FACTOR = 0.25
local speed = 1

function Input.Vel(dt)
    speed = math.clamp(speed + dt * (keyboard.Up - keyboard.Down) * SPEED_CHANGE, 0.01, 4)
    local fromPad = Vector3.new(
        gamepadCurve(gamepad.Thumbstick1.X),
        gamepadCurve(gamepad.ButtonR2) - gamepadCurve(gamepad.ButtonL2),
        gamepadCurve(-gamepad.Thumbstick1.Y)
    ) * GAMEPAD_MOVE
    local fromKeys = Vector3.new(
        keyboard.D - keyboard.A + keyboard.K - keyboard.H,
        keyboard.E - keyboard.Q + keyboard.I - keyboard.Y,
        keyboard.S - keyboard.W + keyboard.J - keyboard.U
    ) * KEYBOARD_MOVE
    local slow = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    return (fromPad + fromKeys) * (speed * (slow and SLOW_FACTOR or 1))
end

function Input.Pan(_dt)
    local fromPad = Vector2.new(
        gamepadCurve(gamepad.Thumbstick2.Y),
        gamepadCurve(-gamepad.Thumbstick2.X)
    ) * GAMEPAD_PAN
    local fromMouse = mouse.Delta * MOUSE_PAN
    mouse.Delta = Vector2.new()
    return fromPad + fromMouse
end

function Input.Fov(_dt)
    local fromPad = (gamepad.ButtonX - gamepad.ButtonY) * GAMEPAD_FOV
    local fromMouse = mouse.MouseWheel * MOUSE_FOV
    mouse.MouseWheel = 0
    return fromPad + fromMouse
end

local function onInput(_, state, item)
    local key = item.KeyCode.Name
    local ended = state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel
    if keyboard[key] ~= nil then
        keyboard[key] = ended and 0 or 1
    elseif key == "Thumbstick1" or key == "Thumbstick2" then
        gamepad[key] = ended and Vector2.zero or Vector2.new(item.Position.X, item.Position.Y)
    elseif gamepad[key] ~= nil then
        gamepad[key] = ended and 0 or item.Position.Z
    end
    return Enum.ContextActionResult.Sink
end

local keys = {}
for key in pairs(keyboard) do table.insert(keys, Enum.KeyCode[key]) end
for key in pairs(gamepad) do table.insert(keys, Enum.KeyCode[key]) end

local function stop()
    if not saved then return end
    runService:UnbindFromRenderStep(action)
    actions:UnbindAction(action)
    if inputChanged then inputChanged:Disconnect() end
    UserInputService.MouseBehavior = saved.mouse
    UserInputService.MouseIconEnabled = saved.cursor
    if camera and camera.Parent then
        camera.CFrame = saved.cframe
        camera.Focus = saved.focus
        camera.FieldOfView = saved.fov
        camera.CameraType = saved.kind
    end
    saved, camera, inputChanged = nil, nil, nil
end

local function render(dt)
    if workspace.CurrentCamera ~= camera then
        stop()
        return
    end
    dt = math.min(dt, 0.1)
    local movement = velocitySpring:Update(dt, Input.Vel(dt))
    local pan = panSpring:Update(dt, Input.Pan(dt))
    cameraFov = math.clamp(cameraFov + fovSpring:Update(dt, Input.Fov(dt)) * FOV_GAIN * dt, 10, 110)
    cameraRotation += pan * PAN_GAIN * dt
    cameraRotation = Vector2.new(math.clamp(cameraRotation.X, -PITCH_LIMIT, PITCH_LIMIT), cameraRotation.Y % (2 * math.pi))
    local frame = CFrame.new(cameraPosition)
        * CFrame.fromOrientation(cameraRotation.X, cameraRotation.Y, 0)
        * CFrame.new(movement * MOVE_GAIN * dt)
    cameraPosition = frame.Position
    camera.CFrame = frame
    camera.Focus = frame * CFrame.new(0, 0, -16)
    camera.FieldOfView = cameraFov
end

local function start()
    stop()
    camera = workspace.CurrentCamera
    if not camera then return end
    local pitch, yaw = camera.CFrame:ToOrientation()
    cameraPosition = camera.CFrame.Position
    cameraRotation = Vector2.new(pitch, yaw)
    cameraFov = camera.FieldOfView
    saved = {
        cframe = camera.CFrame, focus = camera.Focus, fov = cameraFov, kind = camera.CameraType,
        mouse = UserInputService.MouseBehavior, cursor = UserInputService.MouseIconEnabled,
    }
    velocitySpring:Reset(Vector3.zero)
    panSpring:Reset(Vector2.zero)
    fovSpring:Reset(0)
    for key in pairs(keyboard) do keyboard[key] = 0 end
    for key, value in pairs(gamepad) do gamepad[key] = value * 0 end
    mouse.Delta, mouse.MouseWheel, speed = Vector2.zero, 0, 1
    camera.CameraType = Enum.CameraType.Scriptable
    if UserInputService.MouseEnabled then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        UserInputService.MouseIconEnabled = false
    end
    actions:BindActionAtPriority(action, onInput, false, Enum.ContextActionPriority.High.Value, table.unpack(keys))
    inputChanged = UserInputService.InputChanged:Connect(function(item)
        if item.UserInputType == Enum.UserInputType.MouseMovement or item.UserInputType == Enum.UserInputType.Touch then
            mouse.Delta -= Vector2.new(item.Delta.Y, item.Delta.X)
        elseif item.UserInputType == Enum.UserInputType.MouseWheel then
            mouse.MouseWheel -= item.Position.Z
        end
    end)
    runService:BindToRenderStep(action, Enum.RenderPriority.Camera.Value + 1, render)
end

tool.Equipped:Connect(function()
    local ok, reason = pcall(start)
    if not ok then
        stop()
        warn("[" .. brand .. "] FreeCam", reason)
    end
end)
tool.Unequipped:Connect(stop)
tool.Destroying:Connect(stop)
return tool

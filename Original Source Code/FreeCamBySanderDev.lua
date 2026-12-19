local Players = game:GetService("Players")
local player = Players.LocalPlayer

local tool = Instance.new("Tool")
tool.Name = "FreeCamBySanderDev"
tool.TextureId = "rbxassetid://130069738634749"
tool.RequiresHandle = false

local function onEquipped()
    local ContextActionService = game:GetService("ContextActionService")
    local RunService = game:GetService("RunService")
    local StarterGui = game:GetService("StarterGui")
    local UserInputService = game:GetService("UserInputService")
    local Workspace = game:GetService("Workspace")
    local settings = UserSettings()
    local gameSettings = settings.GameSettings

    local localPlayer = Players.LocalPlayer
    if not localPlayer then
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
        localPlayer = Players.LocalPlayer
    end

    local camera = Workspace.CurrentCamera
    Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        local newCamera = Workspace.CurrentCamera
        if newCamera then
            camera = newCamera
        end
    end)

    local function featureEnabled(name)
        local ok, value = pcall(function()
            return UserSettings():IsUserFeatureEnabled(name)
        end)
        return ok and value
    end

    local fixShiftLock = featureEnabled("UserExitFreecamBreaksWithShiftlock")
    local useAttribute = featureEnabled("UserShowGuiHideToggles")
    local ATTRIBUTE = "FreecamEnabled"
    local LOW_PRIORITY = Enum.ContextActionPriority.Low.Value
    local HIGH_PRIORITY = Enum.ContextActionPriority.High.Value
    local HOTKEY = { Enum.KeyCode.LeftShift, Enum.KeyCode.G }

    local MOVE_GAIN = Vector3.new(1, 1, 1) * 64
    local PAN_GAIN = Vector2.new(0.75, 1) * 8
    local FOV_GAIN = 300
    local PITCH_LIMIT = math.rad(90)

    -- Molla a smorzamento critico per scalari e vettori.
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

    local cameraPosition = Vector3.new()
    local cameraRotation = Vector2.new()
    local cameraFov = 0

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
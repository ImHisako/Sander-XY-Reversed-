local EndPoint = "https://scriptblox.com/ingest/v1"
local CacheFolder = "Scriptblox"
local HeartbeatInterval = 300
local Attempts = 3
local BodyBytes = 8000
local RequestTimeout = 10
local ResumeLifetime = 120

local _ProjectId, _ProjectVersion, _DEBUG = ...
local HttpService, UserInputService, Players

do
    local RecordingProjectIds = getgenv()._SblxRecordingProjectIds
    if not RecordingProjectIds then
        RecordingProjectIds = {}
        getgenv()._SblxRecordingProjectIds = RecordingProjectIds
    end

    if RecordingProjectIds[_ProjectId] then
        return
    end
    RecordingProjectIds[_ProjectId] = true
end

local DebugWarn, GetService, CacheFetch, CacheWrite, 
    HttpGet, HttpGetWithCache, ImportLib, FormatGUID, InitCache, 
    SendPacket, GetDevicePlatform, ConnectAsyncInterval

do
    function DebugWarn(...)
        if _DEBUG then
            warn("[Scriptblox-Analytics]:", ...)
        end
    end

    function GetService(ServiceName)
        return cloneref(game:GetService(ServiceName))
    end

    function CacheFetch(FileName)
        local Path = CacheFolder .. "/" .. FileName
        if isfile(Path) then
            return readfile(Path)
        end
    end
    function CacheWrite(FileName, Content)
        writefile(CacheFolder .. "/" .. FileName, Content)
    end

    function HttpGet(Url)
        while true do
            local Success, Response = pcall(game.HttpGet, game, Url)

            if Success then
                return Response
            end

            DebugWarn("Request failed for", Url, "Reason:", Response)
            task.wait(1)
        end
    end

    function HttpGetWithCache(FileName, Url)
        local Cached = CacheFetch(FileName)
        if Cached then
            return Cached
        end

        local Content = HttpGet(Url)
        CacheWrite(FileName, Content)

        return Content
    end

    function ImportLib(Name, Url)
        local Function, Reason = loadstring(
            HttpGetWithCache(Name, Url), 
            Name
        )

        if not Function then
            DebugWarn("Failed to compile bytecode of:", Name, "Reason:", Reason)
            return
        end

        return Function()
    end

    function FormatGUID(GUIDString)
        return GUIDString:gsub("%-", ""):lower()
    end

    function InitCache()
        if not isfolder(CacheFolder) then
            makefolder(CacheFolder)
        end
    end

    function AttemptSendPacket(Body)
        local EncodeSuccess, EncodedBody = pcall(HttpService.JSONEncode, HttpService, Body)
        if not EncodeSuccess then
            DebugWarn("POST encode failed, Reason:", EncodedBody)
            return false
        end

        if #EncodedBody > BodyBytes then 
            DebugWarn("POST encode failed, invalid payload size:", #EncodedBody)
            return
        end

        local Success, Response = pcall(request, {
            Url = EndPoint,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json",
                ["Content-Length"] = tostring(#EncodedBody),
                ["X-Reporter-Id"] = _ProjectId
            },
            Body = EncodedBody,
            Timeout = RequestTimeout,
            Redirects = false
        })

        if not Success then
            DebugWarn("POST fail, Reason:", Response)
            return false
        end

        if Response.StatusCode ~= 200 then
            DebugWarn("POST fail, Server rejected with StatusCode:", Response.StatusCode)
            return false
        end

        return true
    end

    function SendPacket(Body)
        for i = 1, Attempts do
            local Success = AttemptSendPacket(Body)
            if Success then
                break
            end

            task.wait(RequestTimeout)
        end
    end

    function GetDevicePlatform()
        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
            return "Mobile"
        else
            return "Computer"
        end
    end

    function ConnectAsyncInterval(Interval, Callback)
        task.spawn(function()
            while task.wait(Interval) do
                pcall(Callback)
            end
        end)
    end

    InitCache()
end

local Sha256 = ImportLib("SHA256", "https://github.com/Dekkonot/luau-hashing/raw/refs/heads/main/modules/sha256/init.luau")
if not Sha256 then 
    DebugWarn("Failed to import libraries")
    return 
end

HttpService = GetService("HttpService")
UserInputService = GetService("UserInputService")
Players = GetService("Players")

local LocalPlayer = cloneref(Players.LocalPlayer) 
local SessionID = FormatGUID(HttpService:GenerateGUID(false))
local ExecutorName, ExecutorVersion = identifyexecutor()
local UserIdHash = Sha256(tostring(LocalPlayer.UserId))
local Platform = GetDevicePlatform()
local StartTick = os.clock()
local StopTick = nil
local UniverseID = game.GameId
local PlaceID = game.PlaceId
local LocaleId = LocalPlayer.LocaleId
local HeartbeatClosed = false
local LastState = CacheFetch("LastState")
local LastTeleport = CacheFetch("LastTeleport")

local SendHeartbeat, ConnectEvent, SendAndClose, 
    AttemptSessionResume, ResumeHeartbeat
    
do
    function SendHeartbeat(Category, DisconnectReason)
        local State = DisconnectReason or Category
        DebugWarn("Heartbeat:", Category, DisconnectReason, "State:", State)
        CacheWrite("LastState", State)

        SendPacket({
            type = Category,
            reporter_id = _ProjectId,
            version = _ProjectVersion,
            session_id = SessionID,
            executor = ExecutorName,
            executor_version = ExecutorVersion,
            user_id = UserIdHash,
            platform = Platform,
            locale = LocaleId,
            place_id = PlaceID,
            universe_id = UniverseID,
            sent_at = math.floor(os.clock()),
            uptime = math.round(os.clock() - StartTick)
        })
    end

    function ResumeHeartbeat(Category, DisconnectReason)
        HeartbeatClosed = false
        SendHeartbeat(Category, DisconnectReason)
    end

    function ConnectEvent(Name, EventSignal)
        EventSignal:Connect(function()
            SendHeartbeat(Name)
        end)
    end

    function SendAndClose(DisconnectReason)
        HeartbeatClosed = true
        StopTick = os.clock()

        local TeleportData = table.concat({
            tostring(game.GameId),
            SessionID,
            tostring(StartTick)
        }, " ")

        CacheWrite("LastTeleport", TeleportData)
        SendHeartbeat("disconnect", DisconnectReason)
    end

    function AttemptSessionResume(Category, DisconnectReason)
        local TeleportData = LastTeleport:split(" ")
        local LastUniverse, LastSessionID, RealStartTick = unpack(TeleportData)

        if tonumber(LastUniverse) == game.GameId then
            SessionID = LastSessionID
            StartTick = tonumber(RealStartTick)
            SendHeartbeat(Category, DisconnectReason)
        end
    end
end

assert(
    typeof(UniverseID) == "number" and
    typeof(PlaceID) == "number" and
    typeof(LocaleId) == "string",
    
    "Saar pls no tamper"
)

if LastState == "heartbeat" then
    SendHeartbeat("disconnect", "crash")
    task.wait(1)

elseif LastState == "teleport" then
    AttemptSessionResume("resume", "teleported")
end

do
    ConnectAsyncInterval(HeartbeatInterval, function()
        if not HeartbeatClosed then
            SendHeartbeat("heartbeat")
            return
        
        elseif os.clock() - StopTick > ResumeLifetime then
            ResumeHeartbeat("error", "heartbeattimeout")
            return
        end
    end)

    LocalPlayer.OnTeleport:Connect(function(State)
        if State == Enum.TeleportState.InProgress then
            SendAndClose("teleport")
        elseif State == Enum.TeleportState.Failed then
            ResumeHeartbeat("error", "teleportfail")
        end
    end)
    Players.PlayerRemoving:Connect(function(LeavingPlayer, KickReason)
        if LeavingPlayer == LocalPlayer then 
            local IsKick = KickReason ~= Enum.PlayerExitReason.Unknown
            local ReasonString = IsKick and "kick" or "leave"

            SendAndClose("disconnect", ReasonString)
        end
    end)
end

SendHeartbeat("execution")
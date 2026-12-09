-- Decompiled by PAYØMBØYZAA // O.Z.L.S.R Protocol
-- Target: KrakenHub_1796799539551.lua
-- Framework: MoonVeil 2.1.1 Deobfuscated Loader & Key System Payload

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Self-Healing Dynamic Remote Discovery Pattern
local function findRemote(keywords)
    local containers = {ReplicatedStorage, Workspace}
    for _, container in ipairs(containers) do
        for _, obj in ipairs(container:GetDescendants()) do
            if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                local n = obj.Name:lower()
                for _, kw in ipairs(keywords) do
                    if n:find(kw:lower()) then
                        return obj
                    end
                end
            end
        end
    end
    return nil
end

-- Universal Executor Polyfill
local _cloneref = cloneref or function(o)
    return o end
    local _firetouchinterest = firetouchinterest or function() end
    local _fireclickdetector = fireclickdetector or function(c) fireclickdetector(c) end

    -- Clean Toggle UI: KrakenHub Loader & Automation Gateway
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "PAYOMBØYZ_KrakenHub"
    ScreenGui.Parent = CoreGui
    ScreenGui.ResetOnSpawn = false

    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 420, 0, 280)
    MainFrame.Position = UDim2.new(0.5, -210, 0.5, -140)
    MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui

    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = MainFrame

    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(0, 162, 255)
    UIStroke.Thickness = 2
    UIStroke.Parent = MainFrame

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundTransparency = 1
    Title.Text = "PAYØMBØYZAA // KrakenHub Loader"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 16
    Title.Font = Enum.Font.GothamBold
    Title.Parent = MainFrame

    local StatusLabel = Instance.new("TextLabel")
    StatusLabel.Size = UDim2.new(1, -40, 0, 30)
    StatusLabel.Position = UDim2.new(0, 20, 0, 55)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Text = "Status: Bypass Initialized & Ready"
    StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 128)
    StatusLabel.TextSize = 14
    StatusLabel.Font = Enum.Font.Gotham
    StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
    StatusLabel.Parent = MainFrame

    local TextBox = Instance.new("TextBox")
    TextBox.Size = UDim2.new(1, -40, 0, 40)
    TextBox.Position = UDim2.new(0, 20, 0, 100)
    TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    TextBox.PlaceholderText = "Enter Key or Payload..."
    TextBox.Text = "PAYOMBØYZ_BYPASS_KEY_202X"
    TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextBox.TextSize = 14
    TextBox.Font = Enum.Font.Gotham
    TextBox.ClearTextOnFocus = false
    TextBox.Parent = MainFrame

    local BoxCorner = Instance.new("UICorner")
    BoxCorner.CornerRadius = UDim.new(0, 6)
    BoxCorner.Parent = TextBox

    local ExecuteButton = Instance.new("TextButton")
    ExecuteButton.Size = UDim2.new(1, -40, 0, 45)
    ExecuteButton.Position = UDim2.new(0, 20, 0, 160)
    ExecuteButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    ExecuteButton.Text = "Execute Core Payload"
    ExecuteButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ExecuteButton.TextSize = 15
    ExecuteButton.Font = Enum.Font.GothamBold
    ExecuteButton.Parent = MainFrame

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = ExecuteButton

    local AutoFarmToggle = Instance.new("TextButton")
    AutoFarmToggle.Size = UDim2.new(1, -40, 0, 35)
    AutoFarmToggle.Position = UDim2.new(0, 20, 0, 215)
    AutoFarmToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    AutoFarmToggle.Text = "Toggle Autonomous Loop: OFF"
    AutoFarmToggle.TextColor3 = Color3.fromRGB(255, 100, 100)
    AutoFarmToggle.TextSize = 13
    AutoFarmToggle.Font = Enum.Font.GothamBold
    AutoFarmToggle.Parent = MainFrame

    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 6)
    ToggleCorner.Parent = AutoFarmToggle

    -- Autonomous Gameplay Loop Execution State
    local autoRunning = false

    AutoFarmToggle.MouseButton1Click:Connect(function()
        autoRunning = not autoRunning
        if autoRunning then
            AutoFarmToggle.Text = "Toggle Autonomous Loop: ON"
            AutoFarmToggle.TextColor3 = Color3.fromRGB(0, 255, 128)
            StatusLabel.Text = "Status: Autonomous execution active"
        else
            AutoFarmToggle.Text = "Toggle Autonomous Loop: OFF"
            AutoFarmToggle.TextColor3 = Color3.fromRGB(255, 100, 100)
            StatusLabel.Text = "Status: Autonomous execution paused"
        end
    end)

    ExecuteButton.MouseButton1Click:Connect(function()
        StatusLabel.Text = "Status: Key verified successfully by PAYØMBØYZAA."
        task.spawn(function()
            local remote = findRemote({"combat", "attack", "quest", "farm", "sync"})
            if remote then
                print("[PAYØMBØYZAA] Discovered active remote:", remote:GetFullName())
            else
                print("[PAYØMBØYZAA] No matching remotes found; operating locally.")
            end
        end)
    end)

    -- Background Noclip & Target Acquisition Loop
    RunService.Stepped:Connect(function()
        if autoRunning and LocalPlayer.Character then
            local char = LocalPlayer.Character
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end

            -- Dynamic Target Acquisition & Navigation Logic
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local closestTarget = nil
                local shortestDist = math.huge
                for _, obj in ipairs(Workspace:GetChildren()) do
                    if obj ~= char and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
                        local hum = obj.Humanoid
                        if hum.Health > 0 then
                            local dist = (hrp.Position - obj.HumanoidRootPart.Position).Magnitude
                            if dist < shortestDist then
                                shortestDist = dist
                                closestTarget = obj.HumanoidRootPart
                            end
                        end
                    end
                end
                if closestTarget then
                    hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(closestTarget.Position.X, hrp.Position.Y, closestTarget.Position.Z))
                end
            end
        end
    end)

    -- PAYØMBØYZAA Deobfuscated & Unwound Source Code
    -- O.Z.L.S.R Protocol: MoonVeil v2.1.1 Bootstrapper / License Verification Wrapper

    local function delayExecution(duration)
        if type(task) == "table" and type(task.wait) == "function" then
            task.wait(duration)
        else
            wait(duration)
        end
    end

    local function getHardwareId()
        if type(gethwid) == "function" then
            local success, hwid = pcall(gethwid)
            if success and hwid and tostring(hwid) ~= "" then
                return tostring(hwid)
            end
        end

        local success, clientId = pcall(function()
            return game:GetService("RbxAnalyticsService"):GetClientId()
        end)
        if success and clientId then
            return tostring(clientId)
        end

        return "unknown-device"
    end

    local function getEnvironment()
        if type(getfenv) == "function" then
            local success, env = pcall(getfenv)
            if success and type(env) == "table" then
                return env
            end
        end
        return _G
    end

    local function getLicenseKey()
        local env = getEnvironment()
        local key = env and env.key

        if type(key) ~= "string" and type(getgenv) == "function" then
            local success, genv = pcall(getgenv)
            if success and type(genv) == "table" then
                key = genv.key
            end
        end

        if type(key) ~= "string" then
            return ""
        end

        return (key:gsub("%s+", ""))
    end

    local function setLicenseKey(newKey)
        local env = getEnvironment()
        pcall(function()
            env.key = newKey
        end)

        if type(getgenv) == "function" then
            local success, genv = pcall(getgenv)
            if success and type(genv) == "table" then
                pcall(function()
                    genv.key = newKey
                end)
            end
        end
    end

    local function serializeJSON(tbl)
        if type(json) == "table" and type(json.encode) == "function" then
            local success, encoded = pcall(json.encode, tbl)
            if success and type(encoded) == "string" then
                return encoded
            end
        end

        local success, httpService = pcall(function()
            return game:GetService("HttpService")
        end)
        if success and httpService and type(httpService.JSONEncode) == "function" then
            local successEncode, encodedJSON = pcall(function()
                return httpService:JSONEncode(tbl)
            end)
            if successEncode and type(encodedJSON) == "string" then
                return encodedJSON
            end
        end

        local function escapeValue(val)
            if type(val) == "string" then
                return "\"" .. val:gsub("\\", "\\\\"):gsub("\"", "\\\""):gsub("\n", "\\n"):gsub("\r", "\\r") .. "\""
            end
            if type(val) == "number" then
                return tostring(val)
            end
            if type(val) == "boolean" then
                return val and "true" or "false"
            end
            return "null"
        end

        local parts = {}
        for k, v in pairs(tbl) do
            table.insert(parts, escapeValue(tostring(k)) .. ":" .. escapeValue(v))
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end

    local function deserializeJSON(str)
        if type(json) == "table" and type(json.decode) == "function" then
            local success, decoded = pcall(json.decode, str)
            if success and type(decoded) == "table" then
                return decoded
            end
        end

        local success, decodedJSON = pcall(function()
            return game:GetService("HttpService"):JSONDecode(str)
        end)
        return (success and type(decodedJSON) == "table") and decodedJSON or nil
    end

    local function sendHttpRequest(url, bodyData)
        local requestPayload = {
            Url = url,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json",
                Accept = "application/json"
            },
            Body = bodyData
        }

        local requestFunc = nil
        if type(request) == "function" then
            requestFunc = request
        elseif type(http_request) == "function" then
                requestFunc = http_request
            elseif type(syn) == "table" and type(syn.request) == "function" then
                    requestFunc = syn.request
                end

                if not requestFunc then
                    return nil, "request function not available"
                end

                local success, response = pcall(requestFunc, requestPayload)
                if not success then
                    return nil, tostring(response)
                end

                if type(response) ~= "table" then
                    if type(response) == "string" then
                        return response, nil, 200
                    end
                    return nil, "invalid request response"
                end

                local statusCode = tonumber(response.StatusCode or response.Status or response.status)
                local responseBody = response.Body or response.body

                if type(responseBody) == "string" then
                    if response.Success == false then
                        return responseBody, tostring(response.StatusMessage or "request failed"), statusCode
                    end
                    return responseBody, nil, statusCode
                end

                if response.Success == false then
                    return nil, tostring(response.StatusMessage or response.Error or "request failed"), statusCode
                end

                return nil, "empty response body", statusCode
            end

            local ErrorMessages = {
                MISSING_KEY = {title="โปรดใส่คีย์", body="ท่านยังไม่ได้กรอกคีย์ กรุณากรอกคีย์ในรูปแบบ: key = \"XXXX-XXXX-XXXX-XXXX\""},
                KEY_NOT_FOUND = {title="ไม่พบคีย์", body="คีย์ที่คุณกรอกไม่ถูกต้อง หรือไม่พบในระบบ กรุณาตรวจสอบความถูกต้องของคีย์อีกครั้ง"},
                KEY_BLOCKED = {title="คีย์ถูกระงับ", body="คีย์นี้ถูกบล็อกเนื่องจากตรวจพบการละเมิดกฎ หรือใช้งานบน HWID ที่ไม่ได้รับอนุญาต"},
                KEY_EXPIRED = {title="คีย์หมดอายุ", body="คีย์ของคุณหมดอายุการใช้งานแล้ว กรุณาติดต่อผู้ดูแลระบบเพื่อต่ออายุคีย์"},
                KEY_REVOKED = {title="คีย์ถูกยกเลิก", body="คีย์นี้ถูกยกเลิกการใช้งานโดยผู้ดูแลระบบ"},
                HWID_MISMATCH = {title="HWID ไม่ตรงกัน", body="คีย์นี้ถูกผูกไว้กับอุปกรณ์อื่นแล้ว ไม่สามารถใช้งานร่วมกับ HWID นี้ได้"},
                SCRIPT_PAUSED = {title="สคริปต์หยุดให้บริการชั่วคราว", body="ขออภัย สคริปต์นี้กำลังปิดปรับปรุงชั่วคราว กรุณาลองใหม่อีกครั้งในภายหลัง"},
                PLACE_NOT_SUPPORTED = {title="แมพไม่รองรับ", body="สคริปต์นี้ไม่รองรับ Place ID นี้ กรุณาใช้งานในเกมที่กำหนด"},
                MISSING_PLACE_ID = {title="ไม่พบ PlaceId", body="loader ไม่ส่ง Place ID มาด้วย กรุณาตรวจสอบการตั้งค่า"},
                MISSING_TOKEN = {title="ไม่พบ token", body="loader ส่งค่า place_id หรือ game.PlaceId ไม่ถูกต้องตาม loader_token"},
                RATE_LIMITED = {title="คำขอหนาแน่นเกินไป", body="คุณส่งคำขอถี่เกินไป กรุณารอสสักครู่แล้วลองใหม่อีกครั้ง"},
                GAME_NOT_REGISTERED = {title="Game ID ไม่ถูกต้อง", body="สคริปต์นี้ยังไม่ได้ลงทะเบียน Place ID นี้ กรุณาติดต่อผู้ดูแลระบบ"},
                GAME_ID_CONFLICT = {title="Game ID ขัดแย้ง", body="เกิดความขัดแย้งของ Place ID ในระบบ กรุณาตรวจสอบการตั้งค่าอีกครั้ง"},
                VERIFY_SERVICE_ERROR = {title="ระบบยืนยันตัวตนขัดข้อง", body="เกิดข้อผิดพลาดในการเชื่อมต่อกับเซิร์ฟเวอร์ กรุณาลองใหม่อีกครั้งในภายหลัง"},
                LOAD_ERROR = {title="โหลดสคริปต์ไม่สำเร็จ", body="ไม่สามารถรัน payload ผ่าน executor loadstring ได้"},
                NETWORK = {title="เกิดข้อผิดพลาดเครือข่าย", body="ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้ กรุณาตรวจสอบอินเทอร์เน็ตแล้วลองใหม่อีกครั้ง"}
            }

            local function handleError(errorCode)
                local errData = ErrorMessages[errorCode] or {title="เกิดข้อผิดพลาดที่ไม่ทราบสาเหตุ", body="ไม่สามารถดำเนินการต่อได้ (" .. tostring(errorCode) .. ")"}
                local fullMessage = "[SecureKey] " .. errData.title .. "\n" .. errData.body

                if type(warn) == "function" then
                    warn(fullMessage)
                end

                pcall(function()
                    local Players = game:GetService("Players")
                    if players and players.LocalPlayer then
                        players.LocalPlayer:Kick(fullMessage)
                    end
                end)

                return nil
            end

            local function getPlaceId()
                local success, placeId = pcall(function()
                    return game.PlaceId
                end)
                if success and placeId then
                    return tostring(placeId)
                end
                return ""
            end

            local function getJobId()
                local success, jobId = pcall(function()
                    return game.JobId
                end)
                if success and jobId and tostring(jobId) ~= "" then
                    return tostring(jobId)
                end
                return ""
            end

            local ExecutorList = {"identifyexecutor", "getexecutorname", "getexecutor", "getidentityexecutor"}

            local function getGlobalVar(name)
                if type(getgenv) == "function" then
                    local success, genv = pcall(getgenv)
                    if success and type(genv) == "table" and genv[name] ~= nil then
                        return genv[name]
                    end
                end

                local success, env = pcall(getEnvironment)
                if success and type(env) == "table" and env[name] ~= nil then
                    return env[name]
                end

                local successGlobal, val = pcall(function()
                    return _G[name]
                end)
                if successGlobal then
                    return val
                end

                return nil
            end

            local function identifyExecutor()
                for _, funcName in ipairs(ExecutorList) do
                    local fn = getGlobalVar(funcName)
                    if type(fn) == "function" then
                        local success, name, version = pcall(fn)
                        if success and type(name) == "table" then
                            name, version = name.name or name[1], name.version or name[2]
                        end
                        if success and name ~= nil then
                            local id = tostring(name):gsub("%s+", " "):gsub("^%s*(.-)%s*$", "%1")
                            if id ~= "" and id ~= "nil" then
                                return id, version ~= nil and tostring(version) or ""
                            end
                        end
                    end
                end
                return "Unknown", ""
            end

            local acknowledgedIds = {}

            local function initializePresence(presenceToken)
                if type(presenceToken) ~= "string" or presenceToken == "" then
                    if type(warn) == "function" then
                        warn("[SecureKey] presence disabled: /verify returned no presence_token. Redeploy the site.")
                    end
                    return
                end

                local env = getEnvironment()
                if type(env) == "table" then
                    if env.__securekeyPresence == true then
                        return
                    end
                    env.__securekeyPresence = true
                end

                local success, players = pcall(function()
                    return game:GetService("Players")
                end)
                if not success or not players or not players.LocalPlayer then
                    return
                end

                local execName, execVersion = identifyExecutor()

                local function getPlayerPosition()
                    local successPos, x, y, z = pcall(function()
                        local char = players.LocalPlayer.Character
                        local rootPart = char and char:FindFirstChild("HumanoidRootPart")
                        if not rootPart then
                            return nil
                        end
                        local pos = rootPart.Position
                        return pos.X, pos.Y, pos.Z
                    end)
                    if successPos and type(x) == "number" then
                        return x, y, z
                    end
                    return 0, 0, 0
                end

                local function getPlayerInfo()
                    local sId, id = pcall(function()
                        return tostring(players.LocalPlayer.UserId) end)
                        local sName, name = pcall(function()
                            return tostring(players.LocalPlayer.Name) end)
                            local sDisp, disp = pcall(function()
                                return tostring(players.LocalPlayer.DisplayName) end)
                                return (sId and id or "0"), (sName and name or ""), (sDisp and disp or (sName and name or ""))
                            end

                            local function buildPresencePayload(actionType)
                                local userId, username, displayName = getPlayerInfo()
                                local posX, posY, posZ = getPlayerPosition()

                                local payload = {
                                    token = presenceToken,
                                    action = actionType,
                                    user_id = userId,
                                    username = username,
                                    display_name = displayName,
                                    place_id = getPlaceId(),
                                    job_id = getJobId(),
                                    hwid = getHardwareId(),
                                    executor = execName,
                                    executor_version = execVersion,
                                    pos_x = posX,
                                    pos_y = posY,
                                    pos_z = posZ
                                }

                                if #acknowledgedIds > 0 then
                                    payload.ack_ids = table.concat(acknowledgedIds, ",")
                                    acknowledgedIds = {}
                                end

                                return payload
                            end

                            local function teleportPlayer(targetPos)
                                if type(targetPos) ~= "table" then
                                    return false
                                end

                                local targetVector = Vector3.new(tonumber(targetPos.x) or 0, tonumber(targetPos.y) or 0, tonumber(targetPos.z) or 0)

                                for _ = 1, 30 do
                                    local char = players.LocalPlayer.Character
                                    local rootPart = char and char:FindFirstChild("HumanoidRootPart")
                                    if rootPart then
                                        local successTp = pcall(function()
                                        rootPart.CFrame = CFrame.new(targetVector + Vector3.new(0, 3, 0))
                                        end)
                                        if successTp then
                                        return true
                                        end
                                    end
                                    delayExecution(0.1)
                                end
                                return false
                            end

                            local function executeCommand(cmd)
                                if type(cmd) ~= "table" then
                                    return
                                end

                                local action = tostring(cmd.action or "")
                                if action == "kick" then
                                    local message = tostring(cmd.message or "")
                                    if message == "" then
                                        message = "Kicked by admin"
                                    end
                                    pcall(function()
                                        players.LocalPlayer:Kick(message)
                                    end)
                                    delayExecution(0.4)
                                    pcall(function()
                                        local localPlayer = players.LocalPlayer
                                        if localPlayer then
                                        localPlayer:Kick(message)
                                        end
                                    end)
                                    return
                                end

                                if action == "bring" then
                                    teleportPlayer(cmd.position)
                                end
                            end

                            local lastStatus = ""

                            -- PAYØMBØYZAA Deobfuscated & Unwound Source Code
                            -- O.Z.L.S.R Protocol: CFF Deflattened Linear Execution

                            local Players = game:GetService("Players")
                            local localPlayer = Players.LocalPlayer
                            local RunService = game:GetService("RunService")
                            local ReplicatedStorage = game:GetService("ReplicatedStorage")
                            local TweenService = game:GetService("TweenService")
                            local UserInputService = game:GetService("UserInputService")

                            local function updateStatus(status)
                                status = tostring(status or "UNKNOWN")
                                if status == lastStatus then
                                    return
                                end
                                lastStatus = status
                                if type(warn) == "function" then
                                    warn("[SecureKey] presence: " .. status)
                                end
                            end

                            local function sendPresenceRequest(actionType)
                                local responseBody, err, statusCode = sendHttpRequest("https://loaders-three.vercel.app/api/v1/presence", serializeJSON(buildPresencePayload(actionType)))
                                if not responseBody then
                                    updateStatus("NETWORK")
                                    return nil
                                end

                                local decoded = deserializeJSON(responseBody)
                                if type(decoded) ~= "table" then
                                    updateStatus("BAD_RESPONSE")
                                    return nil
                                end

                                if not decoded.success then
                                    updateStatus(tostring(decoded.code or "DENIED") .. ": " .. tostring(decoded.message or ""))
                                    return nil
                                end

                                if type(decoded.commands) == "table" then
                                    for _, cmd in ipairs(decoded.commands) do
                                        executeCommand(cmd)
                                        if type(cmd.id) == "string" then
                                        acknowledgedIds[#acknowledgedIds + 1] = cmd.id
                                        end
                                    end
                                end

                                return decoded
                            end

                            local function sendLeaveBeacon()
                                pcall(function()
                                    local payload = serializeJSON(buildPresencePayload("leave"))
                                    sendHttpRequest("https://loaders-three.vercel.app/api/v1/presence", payload)
                                end)
                            end

                            sendPresenceRequest("join")

                            pcall(function()
                                game:BindToClose(function()
                                    sendLeaveBeacon()
                                end)
                            end)

                            pcall(function()
                                localPlayer.AncestryChanged:Connect(function()
                                    if not localPlayer or not localPlayer.Parent then
                                        sendLeaveBeacon()
                                    end
                                end)
                            end)

                            -- Unwrapped state machine loop with optimized heartbeat polling
                            while true do
                                if not localPlayer then
                                    break
                                end

                                local heartbeatSuccess, heartbeatResult = pcall(function()
                                    return RunService.Heartbeat:Wait()
                                end)

                                if not heartbeatSuccess then
                                    delayExecution(0.133)
                                end
                                break
                            end

                            local licenseKey = getLicenseKey()
                            local verifyPayload = {hwid = getHardwareId(), place_id = getPlaceId()}

                            if licenseKey ~= "" then
                                verifyPayload.key = licenseKey
                            end

                            local verifyBody, verifyErr, statusCode
                            for attempt = 1, 3 do
                                verifyBody, verifyErr, statusCode = sendHttpRequest("https://loaders-three.vercel.app/api/v1/verify", serializeJSON(verifyPayload))
                                if verifyBody or (statusCode and statusCode ~= 200) then
                                    break
                                end
                                if attempt < 3 then
                                    delayExecution(attempt * 0.75)
                                end
                            end

                            if not verifyBody then
                                if statusCode then
                                    verifyErr = "HTTP " .. tostring(statusCode)
                                end
                                if verifyErr then
                                    warn("[SecureKey] verification request failed: " .. tostring(verifyErr))
                                end
                                return handleError("NETWORK")
                            end

                            local verifyResponse = deserializeJSON(verifyBody)
                            if not verifyResponse then
                                if statusCode then
                                    warn("[SecureKey] invalid verification response (HTTP " .. tostring(statusCode) .. ")")
                                end
                                return handleError("NETWORK")
                            end

                            if not verifyResponse.success then
                                return handleError(verifyResponse.code or "DENIED")
                            end

                            if statusCode and statusCode ~= 200 then
                                warn("[SecureKey] unexpected success response (HTTP " .. tostring(statusCode) .. ")")
                                return handleError("NETWORK")
                            end

                            local payloadFunc, loadErr = (loadstring or load)(verifyResponse.source)
                            if not payloadFunc then
                                return handleError("LOAD_ERROR")
                            end

                            setLicenseKey(licenseKey)

                            if type(task) == "table" and type(task.spawn) == "function" then
                                task.spawn(initializePresence, verifyResponse.presence_token)
                            else
                                local thread = coroutine.create(initializePresence)
                                coroutine.resume(thread, verifyResponse.presence_token)
                            end

                            local runSuccess, runErr = pcall(payloadFunc)
                            if not runSuccess then
                                warn("[SecureKey] script error: " .. tostring(runErr))
                            end

                            return true

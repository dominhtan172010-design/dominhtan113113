loadstring([==[
--==================================================
-- BLOX FRUITS – ULTRA VIP MOBILE ALL-IN-ONE (DARK UI)
-- Full: HUD FPS/Ping/RAM, Menu Dark, AutoBoost, NetworkBoost, RAMCleaner, Modes...
-- Dán vào executor chạy trực tiếp
--==================================================

-- Services
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")

-- Utility
local function safeCall(fn, ...)
    local ok, res = pcall(fn, ...)
    return ok, res
end

local function setFPSCap(v)
    pcall(function() setfpscap(v) end)
end

local function setFlag(name, value)
    pcall(function() setfflag(name, tostring(value)) end)
end

-- Core: Lighting & Effects
local function SetLightingLow()
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    end)
    pcall(function()
        game.Lighting.GlobalShadows = false
        game.Lighting.Brightness = 1
        game.Lighting.ClockTime = 14
    end)
    for _, v in ipairs(game.Lighting:GetChildren()) do
        if v:IsA("PostEffect") or v:IsA("Atmosphere")
        or v:IsA("BloomEffect") or v:IsA("SunRaysEffect")
        or v:IsA("DepthOfFieldEffect") or v:IsA("ColorCorrectionEffect")
        or v:IsA("BlurEffect") then
            pcall(function() v.Enabled = false end)
        end
    end
end

local function ClearParticles(level)
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter")
        or v:IsA("Beam")
        or v:IsA("Trail")
        or v:IsA("Sparkles")
        or v:IsA("Fire")
        or v:IsA("Smoke") then
            pcall(function() v.Enabled = false end)
        end

        if level == "max" then
            if v:IsA("Decal") or v:IsA("Texture") then
                pcall(function() v.Transparency = 1 end)
            end
            if v:IsA("BasePart") then
                local n = (v.Name and v.Name:lower()) or ""
                if n:find("leaf") or n:find("grass") or n:find("tree") or n:find("deco") or n:find("bush") then
                    pcall(function() v.Transparency = 1; v.CanCollide = false end)
                end
            end
        elseif level == "smooth" then
            if v:IsA("Decal") or v:IsA("Texture") then
                pcall(function() v.Transparency = 0.2 end)
            end
        elseif level == "mobile" then
            if v:IsA("Decal") or v:IsA("Texture") then
                pcall(function() v.Transparency = 0.85 end)
            end
        end

        if level == "a5s_special" then
            if v:IsA("Decal") or v:IsA("Texture") then
                pcall(function() v.Transparency = 0.95 end)
            end
        end
    end
end

local function SetMeshPerformance()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("MeshPart") then
            pcall(function() v.RenderFidelity = Enum.RenderFidelity.Performance end)
        end
    end
end

local function RemoveDecorLight()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local n = (v.Name and v.Name:lower()) or ""
            if n:find("tree") or n:find("leaf") or n:find("grass") or n:find("bush") or n:find("flower") then
                pcall(function() v.Transparency = 1; v.CanCollide = false end)
            end
        end
    end
end

-- Modes
local function Mode_UltraMobile()
    SetLightingLow()
    ClearParticles("mobile")
    SetMeshPerformance()
    RemoveDecorLight()
    workspace.StreamingEnabled = true
    workspace.StreamingMinRadius = 15
    workspace.StreamingTargetRadius = 40
    setFPSCap(60)
    collectgarbage("collect")
end

local function Mode_UltraMobileMax()
    SetLightingLow()
    ClearParticles("max")
    SetMeshPerformance()
    RemoveDecorLight()
    workspace.StreamingEnabled = true
    workspace.StreamingMinRadius = 8
    workspace.StreamingTargetRadius = 30
    setFPSCap(120)
    collectgarbage("collect")
end

local function Mode_UltraSmooth()
    SetLightingLow()
    ClearParticles("smooth")
    SetMeshPerformance()
    RemoveDecorLight()
    workspace.StreamingEnabled = true
    workspace.StreamingMinRadius = 25
    workspace.StreamingTargetRadius = 60
    setFPSCap(60)
    collectgarbage("collect")
end

local function Mode_UltraA5s()
    SetLightingLow()
    ClearParticles("a5s_special")
    SetMeshPerformance()
    RemoveDecorLight()
    workspace.StreamingEnabled = true
    workspace.StreamingMinRadius = 6
    workspace.StreamingTargetRadius = 25
    setFPSCap(50)
    collectgarbage("collect")
end

local function Mode_UltraMaxCombat()
    SetLightingLow()
    ClearParticles("max")
    SetMeshPerformance()
    workspace.StreamingEnabled = true
    workspace.StreamingMinRadius = 5
    workspace.StreamingTargetRadius = 18
    setFPSCap(90)
    pcall(function()
        setFlag("NetworkClientSendRate", 1000)
        setFlag("NetworkClientReceiveRate", 1000)
    end)
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Character then
            for _, desc in ipairs(plr.Character:GetDescendants()) do
                if desc:IsA("Trail") or desc:IsA("ParticleEmitter") or desc:IsA("Sparkles") then
                    pcall(function() desc.Enabled = false end)
                end
            end
        end
    end
    collectgarbage("collect")
end

local function Mode_Restore()
    for _, v in ipairs(workspace:GetDescendants()) do
        pcall(function()
            if v:IsA("ParticleEmitter")
            or v:IsA("Beam")
            or v:IsA("Trail")
            or v:IsA("Sparkles")
            or v:IsA("Fire")
            or v:IsA("Smoke") then
                v.Enabled = true
            end

            if v:IsA("Decal") or v:IsA("Texture") then
                v.Transparency = 0
            end

            if v:IsA("BasePart") then
                pcall(function() v.Transparency = 0 end)
            end

            if v:IsA("MeshPart") then
                pcall(function() v.RenderFidelity = Enum.RenderFidelity.Automatic end)
            end
        end)
    end

    pcall(function() game.Lighting.GlobalShadows = true end)
    pcall(function() setFPSCap(999) end)
    collectgarbage("collect")
end

-- Network & RAM
local function ApplyNetworkBoost()
    pcall(function()
        setFlag("NetworkClientSendRate", 1000)
        setFlag("NetworkClientReceiveRate", 1000)
        setFlag("MaxNetworkBandwidthKBps", 999999)
    end)
end

local function StartRamCleaner()
    spawn(function()
        while task.wait(10) do
            pcall(function() collectgarbage("collect") end)
        end
    end)
end

-- FPS meter
local FPSMeter = {fps = 0}
do
    local frameCount = 0
    local lastTime = tick()
    RunService.RenderStepped:Connect(function()
        frameCount = frameCount + 1
        local now = tick()
        if now - lastTime >= 1 then
            FPSMeter.fps = frameCount
            frameCount = 0
            lastTime = now
        end
    end)
end

-- Ping meter (best-effort)
local function GetPing()
    local ok, Stats = pcall(function() return game:GetService("Stats") end)
    if ok and Stats and Stats.Network then
        local ok2, serverStats = pcall(function() return Stats.Network.ServerStatsItem end)
        if ok2 and serverStats then
            local pingVal = nil
            pcall(function()
                local item = serverStats["Data Ping"] or serverStats:FindFirstChild("Data Ping")
                if item and item.Value then pingVal = math.floor(tonumber(item.Value) or 0) end
            end)
            if pingVal then return tostring(pingVal).." ms" end
        end
    end
    return "N/A"
end

-- Memory usage (KB)
local function GetMemory()
    local ok, mem = pcall(function() return collectgarbage("count") end)
    if ok and mem then
        return math.floor(mem) .. " KB"
    end
    return "N/A"
end

-- HUD (Dark UI)
local function CreateDarkHUD()
    local success, CoreGui = pcall(function() return game:GetService("CoreGui") end)
    if not success then return end

    pcall(function() if CoreGui:FindFirstChild("ULTRA_VIP_HUD") then CoreGui.ULTRA_VIP_HUD:Destroy() end end)

    local screen = Instance.new("ScreenGui")
    screen.Name = "ULTRA_VIP_HUD"
    screen.ResetOnSpawn = false
    screen.Parent = CoreGui

    local bg = Instance.new("Frame", screen)
    bg.Name = "Background"
    bg.AnchorPoint = Vector2.new(0,0)
    bg.Position = UDim2.new(0.01,0,0.02,0)
    bg.Size = UDim2.new(0,230,0,82)
    bg.BackgroundColor3 = Color3.fromRGB(20,20,20)
    bg.BorderSizePixel = 0
    bg.ZIndex = 9999
    bg.Active = true
    bg.Draggable = true

    local title = Instance.new("TextLabel", bg)
    title.Name = "Title"
    title.Size = UDim2.new(1,-10,0,22)
    title.Position = UDim2.new(0,8,0,6)
    title.BackgroundTransparency = 1
    title.Text = "ULTRA VIP – DARK"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 15
    title.TextColor3 = Color3.fromRGB(235,235,235)
    title.TextXAlignment = Enum.TextXAlignment.Left

    local fpsLabel = Instance.new("TextLabel", bg)
    fpsLabel.Name = "FPS"
    fpsLabel.Size = UDim2.new(1,-10,0,18)
    fpsLabel.Position = UDim2.new(0,8,0,30)
    fpsLabel.BackgroundTransparency = 1
    fpsLabel.Text = "FPS: ..."
    fpsLabel.Font = Enum.Font.GothamSemibold
    fpsLabel.TextSize = 14
    fpsLabel.TextColor3 = Color3.fromRGB(0,255,150)
    fpsLabel.TextXAlignment = Enum.TextXAlignment.Left

    local pingLabel = Instance.new("TextLabel", bg)
    pingLabel.Name = "Ping"
    pingLabel.Size = UDim2.new(1,-10,0,16)
    pingLabel.Position = UDim2.new(0,8,0,48)
    pingLabel.BackgroundTransparency = 1
    pingLabel.Text = "Ping: ..."
    pingLabel.Font = Enum.Font.Gotham
    pingLabel.TextSize = 13
    pingLabel.TextColor3 = Color3.fromRGB(200,200,200)
    pingLabel.TextXAlignment = Enum.TextXAlignment.Left

    local memLabel = Instance.new("TextLabel", bg)
    memLabel.Name = "Mem"
    memLabel.Size = UDim2.new(1,-10,0,16)
    memLabel.Position = UDim2.new(0,8,0,64)
    memLabel.BackgroundTransparency = 1
    memLabel.Text = "RAM: ..."
    memLabel.Font = Enum.Font.Gotham
    memLabel.TextSize = 13
    memLabel.TextColor3 = Color3.fromRGB(190,190,190)
    memLabel.TextXAlignment = Enum.TextXAlignment.Left

    spawn(function()
        while task.wait(0.6) do
            pcall(function()
                fpsLabel.Text = "FPS: "..tostring(FPSMeter.fps)
                pingLabel.Text = "Ping: "..GetPing()
                memLabel.Text = "RAM: "..GetMemory()
            end)
        end
    end)

    return screen, bg, fpsLabel, pingLabel, memLabel
end

-- Menu (Dark UI, animated)
local function CreateDarkMenu()
    local success, CoreGui = pcall(function() return game:GetService("CoreGui") end)
    if not success then return end

    pcall(function() if CoreGui:FindFirstChild("ULTRA_VIP_MENU") then CoreGui.ULTRA_VIP_MENU:Destroy() end end)

    local screen = Instance.new("ScreenGui")
    screen.Name = "ULTRA_VIP_MENU"
    screen.ResetOnSpawn = false
    screen.Parent = CoreGui

    local panel = Instance.new("Frame", screen)
    panel.Name = "Panel"
    panel.AnchorPoint = Vector2.new(0.5,0.5)
    panel.Position = UDim2.new(0.5,0.5,0,0)
    panel.Size = UDim2.new(0,360,0,420)
    panel.BackgroundColor3 = Color3.fromRGB(12,12,12)
    panel.BorderSizePixel = 0
    panel.ZIndex = 9998
    panel.Active = true
    panel.Draggable = true

    local border = Instance.new("Frame", panel)
    border.Size = UDim2.new(1,4,1,4)
    border.Position = UDim2.new(0,-2,0,-2)
    border.BackgroundColor3 = Color3.fromRGB(30,30,30)
    border.ZIndex = 9997
    border.BorderSizePixel = 0

    local title = Instance.new("TextLabel", panel)
    title.Size = UDim2.new(1,-24,0,36)
    title.Position = UDim2.new(0,12,0,10)
    title.BackgroundTransparency = 1
    title.Text = "ULTRA VIP – DARK UI"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.TextColor3 = Color3.fromRGB(230,230,230)
    title.TextXAlignment = Enum.TextXAlignment.Left

    local function makeButton(text, posY, callback)
        local b = Instance.new("TextButton", panel)
        b.Size = UDim2.new(0.46, 0, 0, 42)
        b.Position = UDim2.new(0, 12 + (posY%2==0 and 0 or 180), 0, 60 + math.floor(posY/2)*56)
        b.Text = text
        b.Font = Enum.Font.GothamSemibold
        b.TextSize = 14
        b.TextColor3 = Color3.fromRGB(230,230,230)
        b.BackgroundColor3 = Color3.fromRGB(24,24,24)
        b.BorderSizePixel = 0
        b.AutoButtonColor = true

        b.MouseEnter:Connect(function()
            pcall(function()
                TweenService:Create(b, TweenInfo.new(0.12, Enum.EasingStyle.Quad), {BackgroundColor3 = Color3.fromRGB(44,44,44)}):Play()
            end)
        end)
        b.MouseLeave:Connect(function()
            pcall(function()
                TweenService:Create(b, TweenInfo.new(0.12, Enum.EasingStyle.Quad), {BackgroundColor3 = Color3.fromRGB(24,24,24)}):Play()
            end)
        end)

        b.MouseButton1Click:Connect(function()
            pcall(callback)
        end)
        return b
    end

    local btnUltraMobile = makeButton("Ultra Mobile", 0, function()
        Mode_UltraMobile()
    end)
    local btnUltraMax = makeButton("Ultra Mobile MAX", 1, function()
        Mode_UltraMobileMax()
    end)
    local btnSmooth = makeButton("Ultra Smooth (20% gfx)", 2, function()
        Mode_UltraSmooth()
    end)
    local btnA5s = makeButton("Ultra OPPO A5s", 3, function()
        Mode_UltraA5s()
    end)
    local btnCombat = makeButton("Ultra Max Combat", 4, function()
        Mode_UltraMaxCombat()
    end)
    local btnRestore = makeButton("Restore (Return)", 5, function()
        Mode_Restore()
    end)

    local togglesLabel = Instance.new("TextLabel", panel)
    togglesLabel.Size = UDim2.new(1,-24,0,18)
    togglesLabel.Position = UDim2.new(0,12,0,340)
    togglesLabel.BackgroundTransparency = 1
    togglesLabel.Text = "Toggles"
    togglesLabel.Font = Enum.Font.Gotham
    togglesLabel.TextSize = 14
    togglesLabel.TextColor3 = Color3.fromRGB(200,200,200)
    togglesLabel.TextXAlignment = Enum.TextXAlignment.Left

    local function makeToggle(labelText, posX, callback)
        local lbl = Instance.new("TextLabel", panel)
        lbl.Size = UDim2.new(0.6,0,0,28)
        lbl.Position = UDim2.new(0,12 + posX*0.5*180,0,364)
        lbl.BackgroundTransparency = 1
        lbl.Text = labelText
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 13
        lbl.TextColor3 = Color3.fromRGB(210,210,210)
        lbl.TextXAlignment = Enum.TextXAlignment.Left

        local tog = Instance.new("TextButton", panel)
        tog.Size = UDim2.new(0.2,0,0,28)
        tog.Position = UDim2.new(0,12 + posX*0.5*180 + 140,0,364)
        tog.Text = "On"
        tog.Font = Enum.Font.GothamBold
        tog.TextSize = 13
        tog.TextColor3 = Color3.fromRGB(230,230,230)
        tog.BackgroundColor3 = Color3.fromRGB(40,40,40)
        tog.BorderSizePixel = 0

        local state = true
        tog.MouseButton1Click:Connect(function()
            state = not state
            tog.Text = state and "On" or "Off"
            if callback then pcall(function() callback(state) end) end
        end)
        return tog
    end

    return {
        Screen = screen,
        Buttons = {
            UltraMobile = btnUltraMobile,
            UltraMax = btnUltraMax,
            Smooth = btnSmooth,
            A5s = btnA5s,
            Combat = btnCombat,
            Restore = btnRestore
        }
    }
end

-- Instantiate HUD & Menu
local HUD_SCREEN, HUD_BG, HUD_FPS, HUD_PING, HUD_MEM = CreateDarkHUD()
local MENU = CreateDarkMenu()

-- Auto-Boost logic with toggles
local AutoBoostEnabled = true
spawn(function()
    while task.wait(2) do
        local fps = FPSMeter.fps or 30
        if AutoBoostEnabled then
            if fps < 28 then
                Mode_UltraMobileMax()
            elseif fps < 40 then
                Mode_UltraMobile()
            else
                -- keep the current mode
            end
        end
    end
end)

-- Expose toggles via CoreGui buttons if needed (light-weight approach)
-- Network and RAM cleaner apply immediately and keep running
ApplyNetworkBoost()
StartRamCleaner()

-- Periodic reapply for stability
spawn(function()
    while task.wait(10) do
        pcall(function()
            SetLightingLow()
            SetMeshPerformance()
        end)
    end
end)

-- Startup default
Mode_UltraMobile()
pcall(function() print("[ULTRA VIP DARK] Loaded - Menu & HUD ready. Drag HUD or Menu to move. Toggle features from menu.") end)

]==])()
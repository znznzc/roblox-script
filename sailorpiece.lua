-- EXSULIA AFK v20: AUTO CONQ (J) + SPACE FLY + TOGGLE FPS
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("ExsuliaMenu") then
    CoreGui:FindFirstChild("ExsuliaMenu"):Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ExsuliaMenu"
ScreenGui.Parent = CoreGui

-- KHUNG MENU CHÍNH
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 230, 0, 460) -- Tăng chiều cao một chút để thêm nút
MainFrame.Active = true
MainFrame.Draggable = true

-- NÚT TRÒN THU NHỎ (DRAGGABLE)
local OpenBtn = Instance.new("TextButton")
OpenBtn.Parent = ScreenGui
OpenBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
OpenBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Text = "AFK"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.Visible = false
OpenBtn.Font = Enum.Font.SourceSansBold
OpenBtn.TextSize = 16
OpenBtn.Active = true
OpenBtn.Draggable = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = OpenBtn

-- NÚT MINIMIZE (-)
local MinBtn = Instance.new("TextButton")
MinBtn.Parent = MainFrame
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(0.85, 0, 0.01, 0)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 30

MinBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenBtn.Visible = false
end)

-- TIÊU ĐỀ
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0.1, 0)
Title.Text = "AFK v20 (AUTO J)"
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18

-- Biến điều khiển
_G.Anchor = false
_G.AnchorPos = nil
_G.Flying = false
_G.SpamV = false; _G.SpamC = false; _G.SpamZ = false; _G.SpamX = false
_G.AutoM1 = false
_G.LowFPS = false
_G.AutoConq = false

local vim = game:GetService("VirtualInputManager")
local uis = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

local function createBtn(text, pos, size, callback)
    local btn = Instance.new("TextButton", MainFrame)
    btn.Size = size
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.BorderSizePixel = 1
    btn.MouseButton1Click:Connect(function() callback(btn) end)
    return btn
end

-- 1. Fly & Anchor
createBtn("FLY: OFF", UDim2.new(0.05, 0, 0.12, 0), UDim2.new(0.42, 0, 0.08, 0), function(b) 
    _G.Flying = not _G.Flying 
    b.Text = _G.Flying and "FLY: ON" or "FLY: OFF"
    b.TextColor3 = _G.Flying and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
    if _G.Flying then
        task.spawn(function()
            local char = player.Character
            local hrp = char:WaitForChild("HumanoidRootPart")
            local hum = char:WaitForChild("Humanoid")
            local bv = Instance.new("BodyVelocity", hrp)
            bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            local bg = Instance.new("BodyGyro", hrp)
            bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
            while _G.Flying and char and hrp do
                local moveDir = hum.MoveDirection * 50
                local upVel = uis:IsKeyDown(Enum.KeyCode.Space) and 50 or 0
                bv.Velocity = Vector3.new(moveDir.X, upVel, moveDir.Z)
                bg.CFrame = workspace.CurrentCamera.CFrame
                task.wait()
            end
            bv:Destroy(); bg:Destroy()
        end)
    end
end)

createBtn("ANC: OFF", UDim2.new(0.53, 0, 0.12, 0), UDim2.new(0.42, 0, 0.08, 0), function(b)
    _G.Anchor = not _G.Anchor
    _G.AnchorPos = _G.Anchor and player.Character.HumanoidRootPart.CFrame or nil
    b.Text = _G.Anchor and "ANC: ON" or "ANC: OFF"
    b.TextColor3 = _G.Anchor and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- 2. Skills (V, C, Z, X)
createBtn("SPAM V", UDim2.new(0.05, 0, 0.22, 0), UDim2.new(0.42, 0, 0.07, 0), function(b) _G.SpamV = not _G.SpamV b.BackgroundColor3 = _G.SpamV and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)
createBtn("SPAM C", UDim2.new(0.53, 0, 0.22, 0), UDim2.new(0.42, 0, 0.07, 0), function(b) _G.SpamC = not _G.SpamC b.BackgroundColor3 = _G.SpamC and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)
createBtn("SPAM Z", UDim2.new(0.05, 0, 0.31, 0), UDim2.new(0.42, 0, 0.07, 0), function(b) _G.SpamZ = not _G.SpamZ b.BackgroundColor3 = _G.SpamZ and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)
createBtn("SPAM X", UDim2.new(0.53, 0, 0.31, 0), UDim2.new(0.42, 0, 0.07, 0), function(b) _G.SpamX = not _G.SpamX b.BackgroundColor3 = _G.SpamX and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)

-- 3. NÚT AUTO CONQ (PHÍM J)
createBtn("AUTO CONQ (J): OFF", UDim2.new(0.05, 0, 0.42, 0), UDim2.new(0.9, 0, 0.08, 0), function(b)
    _G.AutoConq = not _G.AutoConq
    b.Text = _G.AutoConq and "AUTO CONQ (J): ON" or "AUTO CONQ (J): OFF"
    b.TextColor3 = _G.AutoConq and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(255, 255, 255)
end)

-- 4. FPS Gộp
createBtn("FPS: NORMAL (60)", UDim2.new(0.05, 0, 0.55, 0), UDim2.new(0.9, 0, 0.08, 0), function(b)
    _G.LowFPS = not _G.LowFPS
    setfpscap(_G.LowFPS and 1 or 60)
    b.Text = _G.LowFPS and "FPS: ULTRA LOW (1)" or "FPS: NORMAL (60)"
    b.TextColor3 = _G.LowFPS and Color3.fromRGB(255, 165, 0) or Color3.fromRGB(255, 255, 255)
end)

-- 5. Auto M1 Status
local M1S = Instance.new("TextLabel", MainFrame)
M1S.Size = UDim2.new(0.9, 0, 0.1, 0); M1S.Position = UDim2.new(0.05, 0, 0.8)
M1S.Text = "M1: OFF [Key K]"; M1S.TextColor3 = Color3.fromRGB(200, 200, 200); M1S.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

uis.InputBegan:Connect(function(i, g)
    if not g and i.KeyCode == Enum.KeyCode.K then
        _G.AutoM1 = not _G.AutoM1
        M1S.Text = _G.AutoM1 and "M1: ON [Key K]" or "M1: OFF [Key K]"
        M1S.TextColor3 = _G.AutoM1 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(200, 200, 200)
    end
end)

-- LOOP RIÊNG CHO CONQ (J)
task.spawn(function()
    while true do
        if _G.AutoConq then
            vim:SendKeyEvent(true, Enum.KeyCode.J, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.J, false, game)
        end
        task.wait(0.5) -- Nghỉ 0.5s mỗi lần bấm J để tránh lag
    end
end)

-- LOOP CHO M1
task.spawn(function()
    while true do
        if _G.AutoM1 then
            vim:SendMouseButtonEvent(0, 0, 0, true, game, 0); task.wait(0.02); vim:SendMouseButtonEvent(0, 0, 0, false, game, 0)
        end
        task.wait(0.1)
    end
end)

-- LOOP CHO SKILL & ANCHOR
task.spawn(function()
    while true do
        if _G.Anchor and _G.AnchorPos then
            player.Character.HumanoidRootPart.CFrame = _G.AnchorPos
            player.Character.HumanoidRootPart.Velocity = Vector3.new(0,0,0)
        end
        if _G.SpamV then vim:SendKeyEvent(true, "V", false, game); task.wait(0.05); vim:SendKeyEvent(false, "V", false, game) end
        if _G.SpamC then vim:SendKeyEvent(true, "C", false, game); task.wait(0.05); vim:SendKeyEvent(false, "C", false, game) end
        if _G.SpamZ then vim:SendKeyEvent(true, "Z", false, game); task.wait(0.05); vim:SendKeyEvent(false, "Z", false, game) end
        if _G.SpamX then vim:SendKeyEvent(true, "X", false, game); task.wait(0.05); vim:SendKeyEvent(false, "X", false, game) end
        task.wait(0.1)
    end
end)

player.Idled:Connect(function()
    vim:CaptureController(); vim:ClickButton2(Vector2.new())
end)

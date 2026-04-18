-- EXSULIA AFK v21: STATUS TAB + DRAGGABLE CIRCLE + ALL FEATURES
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("ExsuliaMenu") then
    CoreGui:FindFirstChild("ExsuliaMenu"):Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ExsuliaMenu"
ScreenGui.Parent = CoreGui

-- KHUNG MENU CHÍNH (Tăng chiều cao để chứa Status Tab)
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 230, 0, 520) 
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
local UICorner = Instance.new("UICorner", OpenBtn)
UICorner.CornerRadius = UDim.new(1, 0)

-- NÚT MINIMIZE (-)
local MinBtn = Instance.new("TextButton", MainFrame)
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(0.85, 0, 0.01, 0)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 30
MinBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false; OpenBtn.Visible = true end)
OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = true; OpenBtn.Visible = false end)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0.08, 0)
Title.Text = "EXSULIA AFK V21"
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18

-- Biến hệ thống
_G.Anchor = false; _G.AnchorPos = nil; _G.Flying = false
_G.SpamV = false; _G.SpamC = false; _G.SpamZ = false; _G.SpamX = false
_G.AutoM1 = false; _G.LowFPS = false; _G.AutoConq = false
local startTime = os.time()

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
createBtn("FLY: OFF", UDim2.new(0.05, 0, 0.1, 0), UDim2.new(0.42, 0, 0.07, 0), function(b) 
    _G.Flying = not _G.Flying 
    b.Text = _G.Flying and "FLY: ON" or "FLY: OFF"
    b.TextColor3 = _G.Flying and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

createBtn("ANC: OFF", UDim2.new(0.53, 0, 0.1, 0), UDim2.new(0.42, 0, 0.07, 0), function(b)
    _G.Anchor = not _G.Anchor
    _G.AnchorPos = _G.Anchor and game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame or nil
    b.Text = _G.Anchor and "ANC: ON" or "ANC: OFF"
    b.TextColor3 = _G.Anchor and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- 2. Skills
createBtn("SPAM V", UDim2.new(0.05, 0, 0.19, 0), UDim2.new(0.42, 0, 0.06, 0), function(b) _G.SpamV = not _G.SpamV b.BackgroundColor3 = _G.SpamV and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)
createBtn("SPAM C", UDim2.new(0.53, 0, 0.19, 0), UDim2.new(0.42, 0, 0.06, 0), function(b) _G.SpamC = not _G.SpamC b.BackgroundColor3 = _G.SpamC and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)
createBtn("SPAM Z", UDim2.new(0.05, 0, 0.27, 0), UDim2.new(0.42, 0, 0.06, 0), function(b) _G.SpamZ = not _G.SpamZ b.BackgroundColor3 = _G.SpamZ and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)
createBtn("SPAM X", UDim2.new(0.53, 0, 0.27, 0), UDim2.new(0.42, 0, 0.06, 0), function(b) _G.SpamX = not _G.SpamX b.BackgroundColor3 = _G.SpamX and Color3.fromRGB(0, 100, 0) or Color3.fromRGB(35, 35, 35) end)

-- 3. Auto Conq & FPS
createBtn("AUTO CONQ (J): OFF", UDim2.new(0.05, 0, 0.36, 0), UDim2.new(0.9, 0, 0.07, 0), function(b)
    _G.AutoConq = not _G.AutoConq
    b.Text = _G.AutoConq and "AUTO CONQ (J): ON" or "AUTO CONQ (J): OFF"
    b.TextColor3 = _G.AutoConq and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(255, 255, 255)
end)

createBtn("FPS: NORMAL (60)", UDim2.new(0.05, 0, 0.45, 0), UDim2.new(0.9, 0, 0.07, 0), function(b)
    _G.LowFPS = not _G.LowFPS
    setfpscap(_G.LowFPS and 1 or 60)
    b.Text = _G.LowFPS and "FPS: ULTRA LOW (1)" or "FPS: NORMAL (60)"
end)

-- 4. STATUS TAB (PHẦN MỚI)
local StatusTab = Instance.new("Frame", MainFrame)
StatusTab.Size = UDim2.new(0.9, 0, 0.22, 0)
StatusTab.Position = UDim2.new(0.05, 0, 0.55)
StatusTab.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
StatusTab.BorderSizePixel = 0

local StatusTitle = Instance.new("TextLabel", StatusTab)
StatusTitle.Size = UDim2.new(1, 0, 0.3, 0)
StatusTitle.Text = "── STATUS TAB ──"
StatusTitle.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusTitle.BackgroundTransparency = 1
StatusTitle.TextSize = 14

local TimeLabel = Instance.new("TextLabel", StatusTab)
TimeLabel.Size = UDim2.new(1, 0, 0.3, 0); TimeLabel.Position = UDim2.new(0, 0, 0.3)
TimeLabel.Text = "Time: 00:00:00"; TimeLabel.TextColor3 = Color3.fromRGB(255, 255, 255); TimeLabel.BackgroundTransparency = 1

local FPSLabel = Instance.new("TextLabel", StatusTab)
FPSLabel.Size = UDim2.new(1, 0, 0.3, 0); FPSLabel.Position = UDim2.new(0, 0, 0.6)
FPSLabel.Text = "Real FPS: ..."; FPSLabel.TextColor3 = Color3.fromRGB(0, 255, 0); FPSLabel.BackgroundTransparency = 1

-- Auto M1 Display
local M1S = Instance.new("TextLabel", MainFrame)
M1S.Size = UDim2.new(0.9, 0, 0.08, 0); M1S.Position = UDim2.new(0.05, 0, 0.8)
M1S.Text = "M1: OFF [Key K]"; M1S.TextColor3 = Color3.fromRGB(200, 200, 200); M1S.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

-- Logic cập nhật Status
task.spawn(function()
    while true do
        local diff = os.time() - startTime
        local hours = math.floor(diff / 3600)
        local mins = math.floor((diff % 3600) / 60)
        local secs = diff % 60
        TimeLabel.Text = string.format("Time AFK: %02d:%02d:%02d", hours, mins, secs)
        
        -- Tính FPS thực tế
        local fps = math.floor(1 / game:GetService("RunService").RenderStepped:Wait())
        FPSLabel.Text = "Real FPS: " .. tostring(fps)
        task.wait(1)
    end
end)

-- Các vòng lặp chức năng (Giữ nguyên v20)
local vim = game:GetService("VirtualInputManager")
local uis = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

uis.InputBegan:Connect(function(i, g)
    if not g and i.KeyCode == Enum.KeyCode.K then
        _G.AutoM1 = not _G.AutoM1
        M1S.Text = _G.AutoM1 and "M1: ON [Key K]" or "M1: OFF [Key K]"
        M1S.TextColor3 = _G.AutoM1 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(200, 200, 200)
    end
end)

task.spawn(function()
    while true do
        if _G.AutoM1 then
            vim:SendMouseButtonEvent(0, 0, 0, true, game, 0); task.wait(0.02); vim:SendMouseButtonEvent(0, 0, 0, false, game, 0)
        end
        task.wait(0.1)
    end
end)

task.spawn(function()
    while true do
        if _G.AutoConq then
            vim:SendKeyEvent(true, Enum.KeyCode.J, false, game); task.wait(0.05); vim:SendKeyEvent(false, Enum.KeyCode.J, false, game)
        end
        task.wait(0.5)
    end
end)

task.spawn(function()
    while true do
        if _G.Flying then
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                local hum = char.Humanoid
                local moveDir = hum.MoveDirection * 50
                local upVel = uis:IsKeyDown(Enum.KeyCode.Space) and 50 or 0
                hrp.Velocity = Vector3.new(moveDir.X, upVel, moveDir.Z)
            end
        end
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

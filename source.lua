-- M7nk Ultimate Pro Hub | Fixed Dragging
local P = game.Players.LocalPlayer
local ScreenGui = Instance.new("ScreenGui", P:WaitForChild("PlayerGui"))
ScreenGui.Name = "M7nkGui"

-- [1] الترحيب
local WelcomeLabel = Instance.new("TextLabel", ScreenGui)
WelcomeLabel.Size = UDim2.new(0, 400, 0, 80); WelcomeLabel.Position = UDim2.new(0.5, -200, 0.1, 0)
WelcomeLabel.Text = "أهلاً بك يا M7nk في M7nk Hub!"
WelcomeLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0); WelcomeLabel.TextColor3 = Color3.new(1, 1, 1)
WelcomeLabel.Font = Enum.Font.SourceSansBold; WelcomeLabel.TextSize = 24
Instance.new("UICorner", WelcomeLabel)
task.spawn(function() task.wait(4); WelcomeLabel:Destroy() end)

-- [2] الزر العائم (قابل للتحريك)
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 100, 0, 40); ToggleBtn.Position = UDim2.new(0.02, 0, 0.5, 0)
ToggleBtn.Text = "M7nk"; ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0); ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
ToggleBtn.Draggable = true; Instance.new("UICorner", ToggleBtn)

-- [3] القائمة الرئيسية (قابلة للتحريك)
local Frame = Instance.new("Frame", ScreenGui); Frame.Visible = false
Frame.Size = UDim2.new(0, 200, 0, 350); Frame.Position = UDim2.new(0.15, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30); Frame.Draggable = true -- [تم تفعيل التحريك هنا]
ToggleBtn.MouseButton1Click:Connect(function() Frame.Visible = not Frame.Visible end)

-- [4] الميزات
local function AddBtn(text, func)
    local B = Instance.new("TextButton", Frame); B.Size = UDim2.new(0.9, 0, 0.12, 0)
    B.Parent = Frame; B.Text = text; B.BackgroundColor3 = Color3.fromRGB(60, 60, 60); B.TextColor3 = Color3.new(1, 1, 1)
    B.MouseButton1Click:Connect(func)
end

AddBtn("Auto Hit", function() end) -- (المنطق في المحرك)
AddBtn("Auto Chest", function() end)
AddBtn("Find Fruit", function()
    for _, v in pairs(workspace:GetDescendants()) do
        if v.Name:find("Fruit") and v:FindFirstChild("Handle") then
            P.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
            break
        end
    end
end)
AddBtn("Speed: 250", function() P.Character.Humanoid.WalkSpeed = 250 end)

-- [5] المحرك
game:GetService("RunService").Heartbeat:Connect(function()
    -- (المنطق هنا)
end)

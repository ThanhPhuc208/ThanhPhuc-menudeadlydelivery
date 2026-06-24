local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local isGodMode = false
local isBringItems = false
local isAutoKill = false
local isGiant = false

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ThanhPhucDeadlyGui"
ScreenGui.ResetOnSpawn = false
if getgui then ScreenGui.Parent = getgui()
elseif syn and syn.protect_gui then syn.protect_gui(ScreenGui); ScreenGui.Parent = CoreGui
else ScreenGui.Parent = CoreGui or player:WaitForChild("PlayerGui") end

local Bubble = Instance.new("TextButton")
Bubble.Name = "BubbleButton"
Bubble.Size = UDim2.new(0, 50, 0, 50)
Bubble.Position = UDim2.new(0.05, 0, 0.2, 0)
Bubble.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Bubble.Text = "P"
Bubble.TextColor3 = Color3.fromRGB(255, 255, 255)
Bubble.TextSize = 22
Bubble.Font = Enum.Font.SourceSansBold
Bubble.Active = true
Bubble.Draggable = true
Bubble.Parent = ScreenGui

local UICornerBubble = Instance.new("UICorner")
UICornerBubble.CornerRadius = UDim.new(1, 0)
UICornerBubble.Parent = Bubble

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 280)
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICornerMain = Instance.new("UICorner")
UICornerMain.CornerRadius = UDim.new(0, 10)
UICornerMain.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Title.Text = "ThanhPhuc Deadly Delivery Menu"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 15
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local UICornerTitle = Instance.new("UICorner")
UICornerTitle.CornerRadius = UDim.new(0, 10)
UICornerTitle.Parent = Title

Bubble.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

local function createDeadlyBtn(text, posy, callback)
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(0.9, 0, 0, 38)
	Button.Position = UDim2.new(0.05, 0, 0, posy)
	Button.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
	Button.Text = text
	Button.TextColor3 = Color3.fromRGB(255, 255, 255)
	Button.TextSize = 13
	Button.Font = Enum.Font.SourceSansSemibold
	Button.Parent = MainFrame
	local UICornerBtn = Instance.new("UICorner")
	UICornerBtn.CornerRadius = UDim.new(0, 6)
	UICornerBtn.Parent = Button
	Button.MouseButton1Click:Connect(function() callback(Button) end)
	return Button
end

createDeadlyBtn("God Mode (Anti-Monster): OFF", 50, function(btn)
	isGodMode = not isGodMode
	if isGodMode then btn.Text = "God Mode (Anti-Monster): ON" btn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
	else btn.Text = "God Mode (Anti-Monster): OFF" btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45) end
end)

createDeadlyBtn("Auto Bring All Items: OFF", 95, function(btn)
	isBringItems = not isBringItems
	if isBringItems then btn.Text = "Auto Bring All Items: ON" btn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
	else btn.Text = "Auto Bring All Items: OFF" btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45) end
end)

createDeadlyBtn("Auto Kill All Monsters: OFF", 140, function(btn)
	isAutoKill = not isAutoKill
	if isAutoKill then btn.Text = "Auto Kill All Monsters: ON" btn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
	else btn.Text = "Auto Kill All Monsters: OFF" btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45) end
end)

createDeadlyBtn("Giant Mode (Anti-Bully): OFF", 185, function(btn)
	isGiant = not isGiant
	if isGiant then btn.Text = "Giant Mode (Anti-Bully): ON" btn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
	else btn.Text = "Giant Mode (Anti-Bully): OFF" btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45) end
end)

createDeadlyBtn("Troll Dance Emote", 230, function()
	local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		local anim = Instance.new("Animation")
		anim.AnimationId = "rbxassetid://3333499508"
		local load = humanoid:LoadAnimation(anim)
		load:Play()
	end
end)

RunService.Stepped:Connect(function()
	local character = player.Character
	if character then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local root = character:FindFirstChild("HumanoidRootPart")
		
		if humanoid then
			if isGodMode then
				humanoid.MaxHealth = math.huge
				humanoid.Health = math.huge
			end
			if isGiant then
				pcall(function()
					humanoid:WaitForChild("BodyHeightScale").Value = 3
					humanoid:WaitForChild("BodyWidthScale").Value = 3
					humanoid:WaitForChild("BodyDepthScale").Value = 3
					humanoid:WaitForChild("HeadScale").Value = 3
				end)
			end
		end
		
		if isBringItems and root then
			for _, item in pairs(workspace:GetDescendants()) do
				if item:IsA("Tool") or (item:IsA("BasePart") and (item.Name:lower():find("food") or item.Name:lower():find("item") or item.Name:lower():find("delivery"))) then
					if item:IsA("BasePart") then item.CFrame = root.CFrame
					elseif item:FindFirstChild("Handle") then item.Handle.CFrame = root.CFrame end
				end
			end
		end
		
		if isAutoKill then
			for _, m in pairs(workspace:GetDescendants()) do
				if m:IsA("Model") and (m.Name:lower():find("monster") or m.Name:lower():find("zombie") or m.Name:lower():find("enemy")) then
					local mr = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildOfClass("BasePart")
					if mr and root and (mr.Position - root.Position).Magnitude < 60 then
						mr.CFrame = root.CFrame + Vector3.new(0, -60, 0)
					end
				end
			end
		end
	end
end)


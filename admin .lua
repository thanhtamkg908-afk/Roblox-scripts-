-- Menu Admin cho Roblox (Co nut bat/tat UI cho dien thoai)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Tao giao dien (GUI)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Nut noi Bat/Tat UI (goc tren ben trai)
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleUIButton"
toggleBtn.Size = UDim2.new(0, 75, 0, 32)
toggleBtn.Position = UDim2.new(0.02, 0, 0.15, 0)
toggleBtn.Text = "ADMIN"
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 15
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleBtn

-- Khung menu chinh
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 190, 0, 285)
frame.Position = UDim2.new(0.05, 0, 0.25, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 2
frame.Active = true
frame.Draggable = true
frame.Visible = true -- Mac dinh mo san (doi thanh false neu muon an luc moi vao)
frame.Parent = screenGui

-- Su kien bam nut Bat/Tat UI
toggleBtn.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- Tieu de
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "ADMIN MENU"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18
title.Parent = frame

-- Nut X de dong nhanh menu
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -30, 0, 0)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.TextSize = 16
closeBtn.Parent = title

closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
end)

-- Ham tao nut nhanh
local function createButton(text, posY, color, onClick)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.9, 0, 0, 32)
	btn.Position = UDim2.new(0.05, 0, 0, posY)
	btn.Text = text
	btn.BackgroundColor3 = color or Color3.fromRGB(60, 60, 60)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.SourceSansBold
	btn.TextSize = 15
	btn.Parent = frame
	btn.MouseButton1Click:Connect(onClick)
end

-- Nut 1: Chay nhanh
createButton("Chay Nhanh (50)", 40, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.WalkSpeed = 50
	end
end)

-- Nut 2: Nhay cao
createButton("Nhay Cao (100)", 80, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.UseJumpPower = true
		char.Humanoid.JumpPower = 100
	end
end)

-- Nut 3: HP 1.000.000
createButton("HP 1.000.000", 120, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.MaxHealth = 1000000
		char.Humanoid.Health = 1000000
	end
end)

-- Nut 4: Mac dinh
createButton("Dat Lai Binh Thuong", 160, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.WalkSpeed = 16
		char.Humanoid.JumpPower = 50
		char.Humanoid.MaxHealth = 100
		char.Humanoid.Health = 100
	end
end)

-- O nhap ten nguoi choi can Ban
local targetBox = Instance.new("TextBox")
targetBox.Size = UDim2.new(0.9, 0, 0, 32)
targetBox.Position = UDim2.new(0.05, 0, 0, 200)
targetBox.PlaceholderText = "Nhap ten player..."
targetBox.Text = ""
targetBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
targetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
targetBox.Font = Enum.Font.SourceSans
targetBox.TextSize = 14
targetBox.Parent = frame

-- Nut 5: Ban Player
createButton("Ban Player", 240, Color3.fromRGB(180, 40, 40), function()
	local targetName = targetBox.Text
	if targetName == "" then return end

	local banEvent = ReplicatedStorage:FindFirstChild("AdminBanEvent")
	if banEvent then
		banEvent:FireServer(targetName)
		targetBox.Text = ""
	else
		local target = Players:FindFirstChild(targetName)
		if target then
			warn("Da bam Ban: " .. target.Name .. " (Can Server Script de kick/ban that)")
		else
			warn("Khong tim thay player: " .. targetName)
		end
	end
end)

-- Menu Admin cho Roblox (Co nut bat/tat UI cho dien thoai)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Tao giao dien (GUI)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Nut noi Bat/Tat UI (goc tren ben trai)
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleUIButton"
toggleBtn.Size = UDim2.new(0, 75, 0, 32)
toggleBtn.Position = UDim2.new(0.02, 0, 0.15, 0)
toggleBtn.Text = "ADMIN"
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 15
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleBtn

-- Khung menu chinh
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 190, 0, 285)
frame.Position = UDim2.new(0.05, 0, 0.25, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 2
frame.Active = true
frame.Draggable = true
frame.Visible = true -- Mac dinh mo san (doi thanh false neu muon an luc moi vao)
frame.Parent = screenGui

-- Su kien bam nut Bat/Tat UI
toggleBtn.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- Tieu de
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "ADMIN MENU"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18
title.Parent = frame

-- Nut X de dong nhanh menu
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -30, 0, 0)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.TextSize = 16
closeBtn.Parent = title

closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
end)

-- Ham tao nut nhanh
local function createButton(text, posY, color, onClick)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.9, 0, 0, 32)
	btn.Position = UDim2.new(0.05, 0, 0, posY)
	btn.Text = text
	btn.BackgroundColor3 = color or Color3.fromRGB(60, 60, 60)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.SourceSansBold
	btn.TextSize = 15
	btn.Parent = frame
	btn.MouseButton1Click:Connect(onClick)
end

-- Nut 1: Chay nhanh
createButton("Chay Nhanh (50)", 40, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.WalkSpeed = 50
	end
end)

-- Nut 2: Nhay cao
createButton("Nhay Cao (100)", 80, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.UseJumpPower = true
		char.Humanoid.JumpPower = 100
	end
end)

-- Nut 3: HP 1.000.000
createButton("HP 1.000.000", 120, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.MaxHealth = 1000000
		char.Humanoid.Health = 1000000
	end
end)

-- Nut 4: Mac dinh
createButton("Dat Lai Binh Thuong", 160, nil, function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.WalkSpeed = 16
		char.Humanoid.JumpPower = 50
		char.Humanoid.MaxHealth = 100
		char.Humanoid.Health = 100
	end
end)

-- O nhap ten nguoi choi can Ban
local targetBox = Instance.new("TextBox")
targetBox.Size = UDim2.new(0.9, 0, 0, 32)
targetBox.Position = UDim2.new(0.05, 0, 0, 200)
targetBox.PlaceholderText = "Nhap ten player..."
targetBox.Text = ""
targetBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
targetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
targetBox.Font = Enum.Font.SourceSans
targetBox.TextSize = 14
targetBox.Parent = frame

-- Nut 5: Ban Player
createButton("Ban Player", 240, Color3.fromRGB(180, 40, 40), function()
	local targetName = targetBox.Text
	if targetName == "" then return end

	local banEvent = ReplicatedStorage:FindFirstChild("AdminBanEvent")
	if banEvent then
		banEvent:FireServer(targetName)
		targetBox.Text = ""
	else
		local target = Players:FindFirstChild(targetName)
		if target then
			warn("Da bam Ban: " .. target.Name .. " (Can Server Script de kick/ban that)")
		else
			warn("Khong tim thay player: " .. targetName)
		end
	end
end)

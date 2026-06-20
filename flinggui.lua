--[[
    SCRIPT BY: DTEX
    FEATURES: Premium Fling GUI, Anti-Anti-Fling Bypass, Custom Power Slider
--]]

local Players = game:Service("Players")
local RunService = game:Service("RunService")
local TweenService = game:Service("TweenService")
local LocalPlayer = Players.LocalPlayer

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DtexFlingGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- 1. BUTTON TOGGLE GUI (Nút bấm ẩn/hiện Main Frame)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 120, 0, 40)
ToggleButton.Position = UDim2.new(0, 20, 0.5, -20)
ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleButton.Text = "Mở/Tắt Fling"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 16
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleButton

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(0, 0, 0)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleButton

-- 2. MAIN FRAME BACKGROUND
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 220)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Visible = false -- Mặc định ẩn
MainFrame.Active = true
MainFrame.Draggable = true -- Có thể kéo di chuyển trên màn hình
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(0, 0, 0)
MainStroke.Thickness = 3 -- Viền đen dày VIP
MainStroke.Parent = MainFrame

-- 3. TEXT LABEL (Script by dtex)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "script by dtex"
TitleLabel.TextColor3 = Color3.fromRGB(255, 165, 0) -- Màu cam nổi bật
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.Parent = MainFrame

-- 4. BUTTON TOGGLE FLING STATE (Bật/Tắt Fling)
local FlingButton = Instance.new("TextButton")
FlingButton.Size = UDim2.new(0, 260, 0, 50)
FlingButton.Position = UDim2.new(0.5, -130, 0, 55)
FlingButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50) -- Mặc định màu đỏ
FlingButton.Text = "fling off"
FlingButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FlingButton.TextSize = 20
FlingButton.Font = Enum.Font.GothamBold
FlingButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = FlingButton

local ButtonStroke = Instance.new("UIStroke")
ButtonStroke.Color = Color3.fromRGB(0, 0, 0)
ButtonStroke.Thickness = 2
ButtonStroke.Parent = FlingButton

-- 5. SLIDER (Thanh chỉnh sức mạnh)
local SliderBackground = Instance.new("Frame")
SliderBackground.Size = UDim2.new(0, 260, 0, 10)
SliderBackground.Position = UDim2.new(0.5, -130, 0, 140)
SliderBackground.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SliderBackground.Parent = MainFrame

local SliderCorner = Instance.new("UICorner")
SliderCorner.Parent = SliderBackground

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0.5, 0, 1, 0) -- Mặc định 50% (Power = 5000)
SliderFill.BackgroundColor3 = Color3.fromRGB(0, 255, 128)
SliderFill.Parent = SliderBackground

local SliderFillCorner = Instance.new("UICorner")
SliderFillCorner.Parent = SliderFill

local SliderButton = Instance.new("ImageButton")
SliderButton.Size = UDim2.new(0, 20, 0, 20)
SliderButton.Position = UDim2.new(0.5, -10, 0.5, -10)
SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderButton.Parent = SliderBackground

local SliderBtnCorner = Instance.new("UICorner")
SliderBtnCorner.CornerRadius = UDim.new(1, 0)
SliderBtnCorner.Parent = SliderButton

local PowerLabel = Instance.new("TextLabel")
PowerLabel.Size = UDim2.new(1, 0, 0, 20)
PowerLabel.Position = UDim2.new(0, 0, 0, 165)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Text = "Power: 5000"
PowerLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
PowerLabel.TextSize = 14
PowerLabel.Font = Enum.Font.Gotham
PowerLabel.Parent = MainFrame


----------------------------------------------------
-- LOGIC & CHỨC NĂNG SCRIPT
----------------------------------------------------

local flingEnabled = false
local flingPower = 5000
local maxPower = 10000

-- Hàm xử lý Slider (Kéo chỉnh sức mạnh)
local dragging = false
SliderButton.MouseButton1Down:Connect(function()
	dragging = true
end)

UserInputService = game:GetService("UserInputService")
UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local mousePos = input.Position.X
		local sliderPos = SliderBackground.AbsolutePosition.X
		local sliderWidth = SliderBackground.AbsoluteSize.X
		
		local percentage = math.clamp((mousePos - sliderPos) / sliderWidth, 0, 1)
		SliderButton.Position = UDim2.new(percentage, -10, 0.5, -10)
		SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
		
		flingPower = math.round(percentage * maxPower)
		if flingPower >= 9900 then
			PowerLabel.Text = "Power: VĨNH VIỄN (BAY MÃI)"
		else
			PowerLabel.Text = "Power: " .. tostring(flingPower)
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

-- Hàm bật tắt Main Frame
ToggleButton.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
	-- Yêu cầu: Nếu tắt GUI thì tắt luôn Fling
	if not MainFrame.Visible and flingEnabled then
		FlingButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
		FlingButton.Text = "fling off"
		flingEnabled = false
	end
end)

-- Hàm bật tắt trạng thái Fling
FlingButton.MouseButton1Click:Connect(function()
	flingEnabled = not flingEnabled
	if flingEnabled then
		TweenService:Create(FlingButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 255, 50)}):Play()
		FlingButton.Text = "fling on"
	else
		TweenService:Create(FlingButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 50, 50)}):Play()
		FlingButton.Text = "fling off"
	end
end)

-- VÒNG LẶP FLING (Bypass Anti-Fling, Xuyên Người & Đập Tan Đối Thủ)
RunService.Stepped:Connect(function()
	if not flingEnabled then return end
	
	local character = LocalPlayer.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	
	if hrp and humanoid then
		-- Tự động đi xuyên Player khác để cọ xát dễ hơn
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
		
		-- Tạo lực xoay siêu tốc đập tan Anti-Fling
		local currentPower = flingPower
		if flingPower >= 9900 then
			currentPower = 9999999 -- Lực vô hạn để bay vĩnh viễn
		end
		
		-- Áp dụng vận tốc ảo liên tục vào HumanoidRootPart để tạo lực Fling khi chạm
		hrp.Velocity = Vector3.new(0, currentPower, 0)
		hrp.RotVelocity = Vector3.new(currentPower, currentPower, currentPower)
		
		-- Kiểm tra va chạm xung quanh để kích hoạt đẩy
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
				local targetHrp = player.Character.HumanoidRootPart
				local distance = (hrp.Position - targetHrp.Position).Magnitude
				
				-- Khoảng cách cọ xát gần (dưới 4 studs)
				if distance < 4 then
					-- Ép lực trực tiếp lên đối thủ, bypass cơ chế chống thông thường
					targetHrp.Velocity = (targetHrp.Position - hrp.Position).Unit * (currentPower * 1.5)
				end
			end
		end
	end
end)

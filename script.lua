-- 🛡️ Area Protection | Arabic & English | Optimized Mobile | Delta

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- States
local autoBarrier = false
local savedCFrame = nil
local guiVisible = true
local settingsOpen = false
local wallHack = false
local currentLang = "AR" -- AR / EN

-- ===== Language Table =====
local TEXT = {
	AR = {
		title = "🛡️ حماية منطقتي",
		barrierOn = "🛡️ الحاجز التلقائي : يعمل",
		barrierOff = "🛡️ الحاجز التلقائي : متوقف",
		save = "📌 حفظ موقعي",
		tp = "📍 الرجوع إلى منطقتي",
		settings = "⚙️ الإعدادات",
		lang = "🌐 اللغة",
		langAR = "العربية",
		langEN = "English",
		wallOn = "🧱 اختراق الجدران : يعمل",
		wallOff = "🧱 اختراق الجدران : متوقف"
	},
	EN = {
		title = "🛡️ Area Protection",
		barrierOn = "🛡️ Auto Barrier : ON",
		barrierOff = "🛡️ Auto Barrier : OFF",
		save = "📌 Save Position",
		tp = "📍 TP To My Area",
		settings = "⚙️ Settings",
		lang = "🌐 Language",
		langAR = "Arabic",
		langEN = "English",
		wallOn = "🧱 Wall Hack : ON",
		wallOff = "🧱 Wall Hack : OFF"
	}
}

-- ===== GUI =====
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "AreaProtectionGUI"

-- Main Frame
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 250, 0, 205)
frame.Position = UDim2.new(0.05, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(22,22,22)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 16)

-- Animation helper
local function tween(obj, prop, val, t)
	TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		[prop] = val
	}):Play()
end

-- Title
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, -40, 0, 38)
title.TextColor3 = Color3.fromRGB(235,235,235)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- Settings Button
local settingsBtn = Instance.new("TextButton", frame)
settingsBtn.Size = UDim2.new(0, 30, 0, 30)
settingsBtn.Position = UDim2.new(1, -35, 0, 4)
settingsBtn.Text = "⚙️"
settingsBtn.BackgroundTransparency = 1
settingsBtn.TextColor3 = Color3.new(1,1,1)

-- Button creator
local function makeBtn(y)
	local b = Instance.new("TextButton", frame)
	b.Size = UDim2.new(0, 220, 0, 38)
	b.Position = UDim2.new(0, 15, 0, y)
	b.TextSize = 15
	b.Font = Enum.Font.Gotham
	b.BackgroundColor3 = Color3.fromRGB(45,45,45)
	b.TextColor3 = Color3.fromRGB(240,240,240)
	b.BorderSizePixel = 0
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
	return b
end

local barrierBtn = makeBtn(45)
local saveBtn    = makeBtn(90)
local tpBtn      = makeBtn(135)
local wallBtn    = makeBtn(180)

-- ===== Settings Panel =====
local settingsFrame = Instance.new("Frame", gui)
settingsFrame.Size = UDim2.new(0, 220, 0, 150)
settingsFrame.Position = frame.Position
settingsFrame.BackgroundColor3 = Color3.fromRGB(18,18,18)
settingsFrame.Visible = false
settingsFrame.Active = true
settingsFrame.Draggable = true
Instance.new("UICorner", settingsFrame).CornerRadius = UDim.new(0, 14)

local stitle = Instance.new("TextLabel", settingsFrame)
stitle.Size = UDim2.new(1, 0, 0, 32)
stitle.TextColor3 = Color3.new(1,1,1)
stitle.BackgroundTransparency = 1
stitle.Font = Enum.Font.GothamBold
stitle.TextSize = 17

local langBtn = Instance.new("TextButton", settingsFrame)
langBtn.Size = UDim2.new(0, 190, 0, 35)
langBtn.Position = UDim2.new(0, 15, 0, 50)
langBtn.BackgroundColor3 = Color3.fromRGB(55,55,55)
langBtn.TextColor3 = Color3.new(1,1,1)
langBtn.Font = Enum.Font.Gotham
langBtn.TextSize = 14
Instance.new("UICorner", langBtn).CornerRadius = UDim.new(0, 8)

-- ===== Language Apply =====
local function applyLanguage()
	local L = TEXT[currentLang]
	title.Text = L.title
	barrierBtn.Text = autoBarrier and L.barrierOn or L.barrierOff
	saveBtn.Text = L.save
	tpBtn.Text = L.tp
	wallBtn.Text = wallHack and L.wallOn or L.wallOff
	stitle.Text = L.settings
	langBtn.Text = L.lang .. " : " .. (currentLang == "AR" and L.langAR or L.langEN)
end

-- ===== Logic =====
barrierBtn.MouseButton1Click:Connect(function()
	autoBarrier = not autoBarrier
	applyLanguage()
end)

saveBtn.MouseButton1Click:Connect(function()
	local c = player.Character
	if c and c:FindFirstChild("HumanoidRootPart") then
		savedCFrame = c.HumanoidRootPart.CFrame
	end
end)

tpBtn.MouseButton1Click:Connect(function()
	if savedCFrame then
		local c = player.Character
		if c and c:FindFirstChild("HumanoidRootPart") then
			c.HumanoidRootPart.CFrame = savedCFrame
		end
	end
end)

wallBtn.MouseButton1Click:Connect(function()
	wallHack = not wallHack
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("BasePart") and not v.Parent:FindFirstChild("Humanoid") then
			if wallHack then
				v:SetAttribute("OT", v.Transparency)
				v.Transparency = 0.6
			else
				if v:GetAttribute("OT") then
					v.Transparency = v:GetAttribute("OT")
				end
			end
		end
	end
	applyLanguage()
end)

settingsBtn.MouseButton1Click:Connect(function()
	settingsOpen = not settingsOpen
	settingsFrame.Visible = settingsOpen
	frame.Visible = not settingsOpen
end)

langBtn.MouseButton1Click:Connect(function()
	currentLang = (currentLang == "AR") and "EN" or "AR"
	applyLanguage()
end)

-- ===== Auto Barrier (UI click only) =====
local function activateBarrier()
	local pg = player:FindFirstChild("PlayerGui")
	if not pg then return end
	for _,v in pairs(pg:GetDescendants()) do
		if v:IsA("TextButton") then
			local t = string.lower(v.Text)
			if t:find("barrier") or t:find("shield") or t:find("حاجز") then
				pcall(function()
					v:Activate()
					v:MouseButton1Click:Fire()
				end)
			end
		end
	end
end

RunService.RenderStepped:Connect(function()
	if autoBarrier then
		activateBarrier()
	end
end)

-- Init
applyLanguage()

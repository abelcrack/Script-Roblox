script (mi script roblox)
--// SERVICIOS
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local camera = workspace.CurrentCamera

--// HUMANOID
local function humanoid()
	local char = player.Character or player.CharacterAdded:Wait()
	return char:WaitForChild("Humanoid")
end

--// GUI (COREGUI)
local gui = Instance.new("ScreenGui")
gui.Name = "UniversalTopGui"
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.ResetOnSpawn = false
gui.Parent = CoreGui

--// FRAME PRINCIPAL
local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.fromOffset(320, 250)
main.Position = UDim2.fromOffset(100, 100)
main.BackgroundColor3 = Color3.fromRGB(25,25,25)
main.BorderSizePixel = 0
main.ZIndex = 1000

--// DRAG
local function dragify(frame)
	local dragging, startPos, startInput

	frame.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			startInput = i.Position
			startPos = frame.Position
		end
	end)

	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)

	UIS.InputChanged:Connect(function(i)
		if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = i.Position - startInput
			frame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)
end

dragify(main)

--// TITULO
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, -80, 0, 30)
title.Position = UDim2.fromOffset(10, 0)
title.Text = "Control Panel"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 1001

--// BOTONES SUPERIORES
local close = Instance.new("TextButton", main)
close.Size = UDim2.fromOffset(30,30)
close.Position = UDim2.new(1,-35,0,5)
close.Text = "X"
close.TextScaled = true
close.BackgroundColor3 = Color3.fromRGB(180,0,0)
close.TextColor3 = Color3.new(1,1,1)
close.ZIndex = 1002

local minimize = Instance.new("TextButton", main)
minimize.Size = UDim2.fromOffset(30,30)
minimize.Position = UDim2.new(1,-70,0,5)
minimize.Text = "-"
minimize.TextScaled = true
minimize.BackgroundColor3 = Color3.fromRGB(90,90,90)
minimize.TextColor3 = Color3.new(1,1,1)
minimize.ZIndex = 1002

--// CIRCULO FLOTANTE
local circle = Instance.new("TextButton", gui)
circle.Size = UDim2.fromOffset(50,50)
circle.Position = UDim2.fromOffset(200,200)
circle.Text = "●"
circle.Visible = false
circle.BackgroundColor3 = Color3.fromRGB(40,40,40)
circle.TextColor3 = Color3.new(1,1,1)
circle.ZIndex = 1000000

Instance.new("UICorner", circle).CornerRadius = UDim.new(1,0)
dragify(circle)

--// CERRAR / MINIMIZAR
close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

minimize.MouseButton1Click:Connect(function()
	main.Visible = false
	circle.Visible = true
end)

circle.MouseButton1Click:Connect(function()
	main.Visible = true
	circle.Visible = false
end)

--// VELOCIDAD
local speedLabel = Instance.new("TextLabel", main)
speedLabel.Position = UDim2.fromOffset(10, 40)
speedLabel.Size = UDim2.fromOffset(300, 20)
speedLabel.Text = "Velocidad: 16"
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.BackgroundTransparency = 1
speedLabel.ZIndex = 1001

local bar = Instance.new("Frame", main)
bar.Position = UDim2.fromOffset(10, 65)
bar.Size = UDim2.fromOffset(300, 10)
bar.BackgroundColor3 = Color3.fromRGB(70,70,70)
bar.ZIndex = 1001

local fill = Instance.new("Frame", bar)
fill.BackgroundColor3 = Color3.fromRGB(0,170,255)
fill.Size = UDim2.new(16/200,0,1,0)
fill.ZIndex = 1002

local draggingBar = false

bar.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		draggingBar = true
	end
end)

UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		draggingBar = false
	end
end)

RunService.RenderStepped:Connect(function()
	if draggingBar then
		local x = math.clamp((mouse.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		fill.Size = UDim2.new(x,0,1,0)
		local speed = math.floor(x * 200)
		speedLabel.Text = "Velocidad: "..speed
		humanoid().WalkSpeed = speed
	end
end)

--// SALTO INFINITO
local infJump = false
local jumpBtn = Instance.new("TextButton", main)
jumpBtn.Position = UDim2.fromOffset(10, 90)
jumpBtn.Size = UDim2.fromOffset(300, 30)
jumpBtn.Text = "Salto infinito: OFF"
jumpBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
jumpBtn.TextColor3 = Color3.new(1,1,1)
jumpBtn.ZIndex = 1001

jumpBtn.MouseButton1Click:Connect(function()
	infJump = not infJump
	jumpBtn.Text = "Salto infinito: "..(infJump and "ON" or "OFF")
end)

UIS.JumpRequest:Connect(function()
	if infJump then
		humanoid():ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

--// AIMBOT (tal como lo enviaste)
--// AIMBOT LOCK (BOTÓN + LÓGICA)
--// AIMBOT LOCK (BOTÓN + LÓGICA)
local aimbot = false
local lockedTarget = nil

-- BOTÓN AIMBOT (AJUSTADO PARA QUE SE VEA)
local aimBtn = Instance.new("TextButton", main)
aimBtn.Position = UDim2.fromOffset(10, 170) -- ⬅️ POSICIÓN CORRECTA
aimBtn.Size = UDim2.fromOffset(300, 30)
aimBtn.Text = "Aimbot: OFF"
aimBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
aimBtn.TextColor3 = Color3.new(1,1,1)
aimBtn.ZIndex = 1005
aimBtn.Visible = true

-- ACTIVAR / DESACTIVAR
aimBtn.MouseButton1Click:Connect(function()
	aimbot = not aimbot
	lockedTarget = nil
	aimBtn.Text = "Aimbot: "..(aimbot and "ON" or "OFF")
end)

-- CLICK EN CUALQUIER PARTE → FIJA OBJETIVO
mouse.Button1Down:Connect(function()
	if not aimbot then return end

	local closest, dist = nil, math.huge

	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character and plr.Character:FindFirstChild("Head") then
			local head = plr.Character.Head
			local d = (camera.CFrame.Position - head.Position).Magnitude
			if d < dist then
				dist = d
				closest = head
			end
		end
	end

	lockedTarget = closest
end)

-- SEGUIMIENTO CONSTANTE (AIM LOCK REAL)
RunService.RenderStepped:Connect(function()
	if aimbot and lockedTarget and lockedTarget.Parent then
		local camPos = camera.CFrame.Position
		camera.CFrame = CFrame.lookAt(camPos, lockedTarget.Position)
	end
end)

--// ANTI RAGDOLL
local antiRagdoll = false

local antiBtn = Instance.new("TextButton", main)
antiBtn.Position = UDim2.fromOffset(10, 210)
antiBtn.Size = UDim2.fromOffset(300, 30)
antiBtn.Text = "Anti-Ragdoll: OFF"
antiBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
antiBtn.TextColor3 = Color3.new(1,1,1)
antiBtn.ZIndex = 1005
antiBtn.Visible = true

antiBtn.MouseButton1Click:Connect(function()
	antiRagdoll = not antiRagdoll
	antiBtn.Text = "Anti-Ragdoll: "..(antiRagdoll and "ON" or "OFF")

	local char = player.Character
	if char and char:FindFirstChild("Humanoid") and char:FindFirstChild("HumanoidRootPart") then
		local hum = char.Humanoid
		local hrp = char.HumanoidRootPart

		if antiRagdoll then
			hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
			hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
			hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
			hum.PlatformStand = false
			hrp.Anchored = true -- 🔒 no te mueves
		else
			hrp.Anchored = false
		end
	end
end)

--// INMORTALIDAD
local godmode = false

local godBtn = Instance.new("TextButton", main)
godBtn.Position = UDim2.fromOffset(10, 250)
godBtn.Size = UDim2.fromOffset(300, 30)
godBtn.Text = "Inmortalidad: OFF"
godBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
godBtn.TextColor3 = Color3.new(1,1,1)
godBtn.ZIndex = 1005
godBtn.Visible = true

local godConn

godBtn.MouseButton1Click:Connect(function()
	godmode = not godmode
	godBtn.Text = "Inmortalidad: "..(godmode and "ON" or "OFF")

	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		local hum = char.Humanoid
		hum.BreakJointsOnDeath = false

		if godmode then
			hum.Health = hum.MaxHealth

			if godConn then godConn:Disconnect() end
			godConn = hum.HealthChanged:Connect(function()
				if godmode and hum.Health < hum.MaxHealth then
					hum.Health = hum.MaxHealth
				end
			end)
		else
			if godConn then
				godConn:Disconnect()
				godConn = nil
			end
		end
	end
end)

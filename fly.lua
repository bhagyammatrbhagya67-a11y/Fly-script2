local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

local flying = false
local speed = 60
local bodyVelocity

local gui = Instance.new("ScreenGui")
gui.Name = "FlyGui"
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 120, 0, 50)
button.Position = UDim2.new(0.8, 0, 0.8, 0)
button.Text = "Fly OFF"
button.TextScaled = true
button.Parent = gui

local function toggleFly()
	flying = not flying

	if flying then
		button.Text = "Fly ON"

		bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
		bodyVelocity.Velocity = Vector3.zero
		bodyVelocity.Parent = root
	else
		button.Text = "Fly OFF"

		if bodyVelocity then
			bodyVelocity:Destroy()
			bodyVelocity = nil
		end
	end
end

button.MouseButton1Click:Connect(toggleFly)

RunService.RenderStepped:Connect(function()
	if flying and bodyVelocity then
		local camera = workspace.CurrentCamera
		bodyVelocity.Velocity = camera.CFrame.LookVector * speed
	end
end)

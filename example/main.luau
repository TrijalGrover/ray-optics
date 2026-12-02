-- services
local rs = game:GetService("RunService")
local uis = game:GetService("UserInputService")

-- modules
local rays = require("@self/RayOptics")

-- vars
local camera = workspace.Camera
local ray: ray.ray

-- main
rs.RenderStepped:Connect(function(dt: number)
	if not ray then return end
	ray:update(dt)
end)

uis.InputBegan:Connect(function(input: InputObject, gp: boolean)
	if gp then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		ray = rays.emit(camera.CFrame.Position, camera.CFrame.LookVector, workspace.wv.Value) 
	end
end)

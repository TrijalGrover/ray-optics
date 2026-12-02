--!strict

local handler = {}
handler.__index = handler

-- services
local deb = game:GetService("Debris")

-- modules
local indices = require("@self/Indices")
local raycaster = require("./Raycaster")

-- vars
local level = workspace.Level
local c = 29.9792458

local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = {level.Characters}

-- types
export type ray = {
	position: Vector3,
	velocity: Vector3,
	color: Color3,
	
	wavelength: number,
	n1: number,
	n2: number,
	
	r1: RaycastResult?,
	r2: RaycastResult?,
	
	media: {BasePart},
	medium: Instance?,
	
	obj: Part & {
		Trail: Trail
	},
	
	update: (ray, dt: number) -> (),
	reflect: (ray) -> (),
	refract: (ray) -> (),
}

-- main
function toColor(wavelength: number): Color3
	if wavelength >= 380 and wavelength < 440 then
		return Color3.new( -(wavelength - 440) / (440 - 380), 0, 1 )
	elseif wavelength >= 440 and wavelength < 490 then
		return Color3.new(0, (wavelength - 440) / (490-440), 1 )
	elseif wavelength >= 490 and wavelength < 510 then
		return Color3.new(0, 1, -(wavelength - 510) / (510 - 490) )
	elseif wavelength >= 510 and wavelength < 580 then
		return Color3.new( (wavelength - 510) / (580 - 510) , 1, 0 )
	elseif wavelength >= 580 and wavelength < 645 then
		return Color3.new(1, -(wavelength - 645) / (645 - 580), 0 )
	elseif wavelength >= 645 and wavelength <= 780 then
		return Color3.new(1, 0, 0)
	else
		return Color3.new(0, 0, 0)
	end
end

function handler.emit(origin: Vector3, direction: Vector3, wavelength: number)
	local ray = {
		position = origin,
		velocity = c * direction,
		color = toColor(wavelength),
		
		obj = script.Ray.Ray:Clone(),
		medium = nil,
		media = {},
		
		wavelength = wavelength,
		n1 = 1,
		n2 = 1
	} :: ray
	ray.obj.Parent = level.Rays
	ray.obj.Trail.Color = ColorSequence.new(ray.color)
	
	return setmetatable(ray :: ray, handler)
end

function handler.reflect(ray: ray)
	if not ray.r2 then return end
	ray.velocity = ray.velocity - 2 * ( ray.velocity:Dot(ray.r2.Normal) ) * ray.r2.Normal
end

function handler.refract(ray: ray)
	if not ray.r2 then return end
	
	local n = ray.n1 / ray.n2
	
	local i = ray.velocity.Unit
	local N = ray.r2.Normal
	
	local d = N:Dot(i)
	
	if d > 0 then
		N, d = -N, -d
	end
	
	local k = 1 - n^2 * (1 - d^2)
	
	if k < 0 then
		ray:reflect()
		return
	end
	
	local r = n * i + (n * d - math.sqrt(k)) * N
	ray.velocity = (c / ray.n2) * r
end

function handler.update(ray: ray, dt: number)
	local x = ray.position + ray.velocity * dt
	
	local r = raycaster.cast(ray.position, x - ray.position, params)
	if r and r.Instance then
		local hit = r.Instance :: MeshPart
		ray.r1, ray.r2 = ray.r2, r
		
		if hit.Transparency <= 0.2 then
			ray:reflect()
		else
			local entering = ray.velocity:Dot(r.Normal) < 0
			local matIndex = indices[hit.Material] or 1

			if entering then
				ray.n1 = if #ray.media > 0
					then indices[ray.media[#ray.media].Material] or 1
					else 1

				ray.n2 = matIndex
				table.insert(ray.media, hit)
			else
				ray.n1 = matIndex
				
				local i = table.find(ray.media, hit)
				if i then
					table.remove(ray.media, i)
				end
				
				ray.n2 = if #ray.media > 0
					then indices[ray.media[#ray.media].Material] or 1
					else 1
			end
			
			ray.medium = ray.media[#ray.media]
			ray:refract()
		end
		
		x = r.Position + ray.velocity.Unit * 0.001
	end
	
	ray.position = x
	ray.obj.Position = ray.position
end

return handler	

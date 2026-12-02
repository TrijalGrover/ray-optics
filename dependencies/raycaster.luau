local raycaster = {}

function raycaster.cast(origin: Vector3, direction: Vector3, params: RaycastParams?): RaycastResult?
	return workspace:Raycast(origin, direction, params)
end

return raycaster
-- Executar manualmente em Edit. Não inclui código no jogo.
local world = workspace.World
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Include
params.FilterDescendantsInstances = {world.Perimeter}
params.RespectCanCollide = true
local probes, gaps = 0, {}
local function edge(x, z, dx, dz, steps, outward)
	for i = 0, steps do
		local u, v = x+i*dx, z+i*dz
		local y = if v <= -274 then 8 elseif v <= -242 then (-v-242)/4
			elseif v > -122 and v < -90 then -1.3 else 0
		local start = Vector3.new(u,y+2,v) - outward*29
		local hit = workspace:Raycast(start, outward*40, params)
		probes += 1
		if not hit or hit.Distance > 28 then table.insert(gaps, Vector3.new(u,y,v)) end
	end
end
edge(-150,-422,1,0,300,-Vector3.zAxis)
edge(-90,90,1,0,180,Vector3.zAxis)
for _, sign in {-1,1} do
	edge(150*sign,-422,0,1,332,Vector3.xAxis*sign)
	edge(90*sign,-90,0,1,180,Vector3.xAxis*sign)
	edge(90*sign,-90,sign,0,60,Vector3.zAxis)
end

local families, hulls, bad = {}, {}, {}
local meshes = 0
for _, obj in world:GetDescendants() do
	if obj:IsA("MeshPart") then
		meshes += 1
		families[obj.Name] = (families[obj.Name] or 0)+1
		if obj.CanCollide or obj.CanTouch or obj.CanQuery or not obj.Anchored then
			table.insert(bad,obj:GetFullName())
		end
	elseif obj:IsA("BasePart") and obj.Name:match("^Hull_") then
		local name = obj.Name:match("^Hull_([^_]+)")
		hulls[name] = (hulls[name] or 0)+1
		if not obj.CanCollide or not obj.CanQuery or obj.CanTouch or not obj.Anchored
			or obj.CollisionGroup ~= "Default" or obj.Transparency ~= 1 then
			table.insert(bad,obj:GetFullName())
		end
	end
end
return {probes=probes,gaps=gaps,meshes=meshes,families=families,hulls=hulls,bad=bad}

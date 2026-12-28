-- Executar no cliente Studio com a saída JSON de uma família do experimento Blender.
assert(game.RunService:IsStudio() and game.RunService:IsClient() and game.RunService:IsRunning())
local data=game.HttpService:JSONDecode([==[PAYLOAD]==])
assert(not game.ReplicatedStorage:FindFirstChild("QALOD_"..data.name))
local service=game:GetService("AssetService")
local mesh=assert(service:CreateEditableMesh())
local v={}
for i,point in data.points do v[i]=mesh:AddVertex(Vector3.new(table.unpack(point))) end
local uvs={}
local function uv(x,y)
    local coord=Vector2.new(x,y)
    if not uvs[coord] then uvs[coord]=mesh:AddUV(coord) end
    return uvs[coord]
end
for _,f in data.faces do
    local a,b,c=v[1+f[1]],v[1+f[2]],v[1+f[3]]
    local normal=(mesh:GetPosition(b)-mesh:GetPosition(a)):Cross(mesh:GetPosition(c)-mesh:GetPosition(a))
    if normal.Magnitude<1e-8 then continue end
    local id=mesh:AddTriangle(a,b,c)
    local n=mesh:AddNormal(normal.Unit)
    mesh:SetFaceNormals(id,{n,n,n})
    mesh:SetFaceUVs(id,{uv(f[4],f[5]),uv(f[6],f[7]),uv(f[8],f[9])})
end
mesh:RemoveUnused()
local template=service:CreateMeshPartAsync(Content.fromObject(mesh),{CollisionFidelity=Enum.CollisionFidelity.Box})
template.Name="QALOD_"..data.name
template.TextureContent=workspace.World:FindFirstChild(data.name,true).TextureContent
template.CanCollide=false
template.CanQuery=false
template.CanTouch=false
template.Anchored=true
template.Parent=game.ReplicatedStorage
return {template.Name,template.MeshSize,#mesh:GetFaces()}

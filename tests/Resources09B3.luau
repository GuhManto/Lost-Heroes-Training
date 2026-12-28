-- Edit, somente referências já presentes.
local cp=game:GetService("ContentProvider")
local ids,seen,bad={},{},{}
local representatives={}
for _,root in {workspace.World,game.ServerStorage} do
    for _,m in root:GetDescendants() do
        if not m:IsA("MeshPart") then continue end
        if not seen[m.MeshId] then table.insert(representatives,m) end
        for _,id in {m.MeshId,m.TextureID} do
            if #id>0 and not seen[id] then seen[id]=true table.insert(ids,id) end
        end
    end
end
local success=0
local statusById={}
cp:PreloadAsync(representatives,function(id,status)
    statusById[id]=status
end)
for _,id in ids do
    local status=statusById[id] or cp:GetAssetFetchStatus(id)
    if status==Enum.AssetFetchStatus.Success then success+=1 else table.insert(bad,id.." "..status.Name) end
end
return {total=#ids,success=success,bad=bad}

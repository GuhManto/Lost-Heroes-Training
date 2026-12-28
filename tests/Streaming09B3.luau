-- Cliente solo em Play, herói equipado. Pontos apenas para ensaio.
local p=game.Players.LocalPlayer
assert(game.RunService:IsStudio() and p and #game.Players:GetPlayers()==1 and workspace.StreamingEnabled)
local c=p.Character
local g=p.PlayerGui
local hero=assert(workspace.ActiveHeroes:GetChildren()[1])
local results={}
local w=workspace.World
local ray=RaycastParams.new()
ray.FilterType=Enum.RaycastFilterType.Include
ray.FilterDescendantsInstances={w}
ray.RespectCanCollide=true
local moving=false
for _,v in {{"Plaza",0,4,9},{"Summon",-51,4,-28},{"Training",52,4,-19},{"Bridge",0,5,-106},
    {"ForestGate",0,4,-126},{"RaiderGlade",-30,4,-174},{"ForgottenShrine",112,4,-194},
    {"EchoLookout",-21,12,-279},{"BrokenCourt",-73,12,-304},{"IronGlade",39,12,-303},
    {"DungeonReserve",-25,12,-381},{"Bridge",0,5,-106},{"Plaza",0,4,9}} do
    local pos=Vector3.new(v[2],v[3],v[4])
    c:PivotTo(CFrame.new(pos))
    task.wait(.9)
    local hit=workspace:Raycast(pos+Vector3.yAxis*2,-Vector3.yAxis*14,ray)
    local id=v[1]
    if id=="Bridge" then
        local water=workspace:FindFirstChild("LocalWater")
        local part=water and water:FindFirstChildWhichIsA("BasePart")
        local old=part and part.CFrame
        task.wait(.25)
        if part and part.CFrame~=old then moving=true end
    end
    local deadline=os.clock()+4
    repeat task.wait(.15)
    until (hero.Parent and (hero:GetPivot().Position-c:GetPivot().Position).Magnitude<14) or os.clock()>deadline
    table.insert(results,{id,g:GetAttribute("CurrentRegion") or "-",g:GetAttribute("Visited_"..id)==true,
        hit~=nil,hero.Parent and math.round((hero:GetPivot().Position-c:GetPivot().Position).Magnitude) or -1,#w:GetDescendants()})
end
return game.HttpService:JSONEncode({visits=results,water=moving})

-- Play solo, cliente, Kael equipado, sem alvo. Execute blocos independentes.
local first,last=1,2
assert(game.RunService:IsStudio() and game.RunService:IsClient() and #game.Players:GetPlayers()==1)
local p=game.Players.LocalPlayer
assert(not p:GetAttribute("CombatTarget"))
local c=assert(p.Character)
local hero=assert(workspace.ActiveHeroes:GetChildren()[1])
assert(hero:GetAttribute("OwnerUserId")==p.UserId)
local cases={{0,9,0},{0,9,90},{0,9,180},{0,9,270},{-8,13,0},
    {6,4,180},{-8,-9,270},{-12,6,0},{-15,-15,90},{-32,6,180},{-36,-16,0},{-43,-8,90}}
local ray=RaycastParams.new()
ray.FilterType=Enum.RaycastFilterType.Include
ray.FilterDescendantsInstances={workspace.World}
ray.RespectCanCollide=true
local rows={}
local function distance() return (hero:GetPivot().Position-c:GetPivot().Position).Magnitude end
local function idle() return hero:GetAttribute("State")=="Idle" and distance()<14 end
for i=first,last do
    local x,z,yaw=table.unpack(cases[i])
    c:PivotTo(CFrame.new(x,4,z)*CFrame.Angles(0,math.rad(yaw),0))
    local setup=os.clock()
    repeat task.wait(.15) until (os.clock()-setup>.7 and idle()) or os.clock()-setup>12
    if not idle() then table.insert(rows,{i,"setup",math.round(distance())}) continue end
    local goal=Vector3.new(-51,4,-28)
    local start=hero:GetPivot().Position
    local hit=workspace:Raycast(start,goal-start,ray)
    local t=os.clock()
    c:PivotTo(CFrame.new(goal))
    local near,rec,peak,at4=nil,false,0,nil
    local prev=start
    repeat
        task.wait(.1)
        local now=os.clock()-t
        local cur=hero:GetPivot().Position
        peak=math.max(peak,(cur-prev).Magnitude)
        prev=cur
        if now>=4 and not at4 then at4=math.round(distance()) end
        if hero:GetAttribute("State")=="Recovering" then rec=true end
        if distance()<14 and not near then near=math.round(now*10)/10 end
    until idle() or os.clock()-t>=12
    table.insert(rows,{i,hit and hit.Instance.Name or "-",math.round((start-goal).Magnitude),
        near or -1,at4 or 0,math.round((os.clock()-t)*10)/10,idle(),rec,math.round(peak),math.round(distance())})
end
return game.HttpService:JSONEncode(rows)

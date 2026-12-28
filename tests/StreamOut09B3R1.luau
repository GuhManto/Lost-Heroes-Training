-- Cliente solo com herói equipado. Exige raio alvo temporário de 128 em Edit.
assert(game.RunService:IsStudio() and game.RunService:IsClient() and workspace.StreamingEnabled)
local p=game.Players.LocalPlayer
assert(workspace.StreamingTargetRadius==128 and workspace.StreamOutBehavior==Enum.StreamOutBehavior.Opportunistic)
local world=workspace.World
local log={}
local events={out=0,back=0}
local function tracked(m)
    return m:IsA("MeshPart") and m.Name=="Piazza"
end
local function event(kind)
    return function(m)
        if tracked(m) then events[kind]+=1 end
    end
end
local out=world.DescendantRemoving:Connect(event("out"))
local back=world.DescendantAdded:Connect(event("back"))
local function check(tag)
    local model=workspace.ActiveHeroes:FindFirstChildWhichIsA("Model")
    local enemy=workspace.Enemies:FindFirstChild("Brute")
    local piazza=world:FindFirstChild("Piazza",true)
    local distance=-1
    if model and model.PrimaryPart then
        distance=math.round((model.PrimaryPart.Position-p.Character:GetPivot().Position).Magnitude)
    end
    table.insert(log,{tag,#world:GetDescendants(),piazza~=nil,enemy and enemy.PrimaryPart~=nil or false,
        events.out,events.back,distance,p.PlayerGui:GetAttribute("CurrentRegion") or "-",
        math.round(game.Stats:GetTotalMemoryUsageMb()),enemy and enemy:FindFirstChild("SelectEnemy")~=nil or false})
end
local function move(x,y,z)
    p.Character:PivotTo(CFrame.new(x,y,z))
end
local function awaitChange(key,prev)
    local untilTime=os.clock()+16
    repeat task.wait(.3) until events[key]>prev or os.clock()>untilTime
    task.wait(1.5)
end
local function exercise()
    assert(world:FindFirstChild("Piazza",true),"A praça deve estar carregada")
    check("spawn")
    for cycle=1,2 do
        local before=events.out
        move(0,5,-106)
        task.wait(.65)
        move(39,12,-303)
        task.wait(.4)
        check("fast"..cycle)
        awaitChange("out",before)
        check("forest"..cycle)
        local returns=events.back
        move(0,4,9)
        awaitChange("back",returns)
        check("village"..cycle)
    end
end
local ok,err=pcall(exercise)
out:Disconnect()
back:Disconnect()
assert(ok,err)
return game.HttpService:JSONEncode(log)

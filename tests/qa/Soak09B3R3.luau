-- Cliente de Play solo. Execute uma vez com Kael R2 equipado na QA em Memory.
local quick = false -- true valida a coleta em um ciclo de 60 s, sem homologar estabilidade
local cycles, period = quick and 1 or 10, quick and 60 or 120
local players = game.Players
local p = players.LocalPlayer
assert(game.RunService:IsStudio() and p and #players:GetPlayers()==1)
assert(game.GameId==10796703459 and game.PlaceId==102104030378842 and p.UserId==game.CreatorId)
local heroes = workspace.ActiveHeroes
local first = assert(heroes:GetChildren()[1])
assert(first:GetAttribute("FinishRevision")=="R2" and #heroes:GetChildren()==1)
local id = first:GetAttribute("HeroId")
local gui = p.PlayerGui
assert(not p:FindFirstChild("SoakR3"))
local report = Instance.new("Folder")
report.Name = "SoakR3"
report.Parent = p
local request = game.ReplicatedStorage.Heroes.Request
local world = workspace.World
local http = game.HttpService
local removed, added = 0,0
local connections = {
    world.DescendantRemoving:Connect(function() removed+=1 end),
    world.DescendantAdded:Connect(function() added+=1 end),
}
local function waitFor(check, seconds)
    local deadline=os.clock()+seconds
    repeat
        if check() then return true end
        task.wait(.2)
    until os.clock()>deadline
    return false
end
local function ready()
    local list=heroes:GetChildren()
    return #list==1 and list[1]:GetAttribute("HeroId")==id
        and list[1]:GetAttribute("OwnerUserId")==p.UserId
end
local sampling=true
local function run()
    local start=os.clock()
    task.spawn(function()
        for i=0,cycles*period/10-1 do
            if not sampling or not report.Parent then return end
            report:SetAttribute("mb"..i,math.round(game.Stats:GetTotalMemoryUsageMb()))
            task.wait(math.max(0,start+(i+1)*10-os.clock()))
        end
    end)
    local function mark(key)
        report:SetAttribute(key,http:JSONEncode({math.round(os.clock()-start),
            math.round(game.Stats:GetTotalMemoryUsageMb()),#heroes:GetChildren(),removed,added}))
    end
    mark("start")
    for i=1,cycles do
        assert(#players:GetPlayers()==1 and ready(),"pré-condição")
        local old = p.Character
        local previous = heroes:GetChildren()[1]
        old.Humanoid.Health=0
        assert(waitFor(function()
            return p.Character and p.Character~=old and p.Character:FindFirstChild("HumanoidRootPart")
                and not previous.Parent and ready()
        end,25),"renascimento")
        request:InvokeServer("Unequip",id)
        assert(waitFor(function() return #heroes:GetChildren()==0 end,8),"remoção")
        request:InvokeServer("Equip",id)
        assert(waitFor(ready,8),"equipamento")
        local c = p.Character
        local visits=0
        for _,v in {{"Summon",-51,4,-28},{"Training",52,4,-19},{"Bridge",0,5,-106},
            {"ForestGate",0,4,-126},{"ForgottenShrine",112,4,-194},{"EchoLookout",-21,12,-279},
            {"BrokenCourt",-73,12,-304},{"IronGlade",39,12,-303},{"DungeonReserve",-25,12,-381},
            {"RaiderGlade",-30,4,-174}} do
            c:PivotTo(CFrame.new(v[2],v[3],v[4]))
            task.wait(2)
            if gui:GetAttribute("Visited_"..v[1])==true then visits+=1 end
        end
        task.wait(4)
        local hit=false
        for _,enemy in workspace:GetDescendants() do
            if enemy:GetAttribute("DefinitionId")=="Raider" and enemy:GetAttribute("EnemyId") then
                local hp=enemy:GetAttribute("HP")
                if not hp or hp<=0 then continue end
                request:InvokeServer("Target",enemy:GetAttribute("EnemyId"))
                hit=waitFor(function() return (enemy:GetAttribute("HP") or hp)<hp end,14)
                break
            end
        end
        task.wait(12)
        c:PivotTo(CFrame.new(0,4,9))
        task.wait(5)
        if gui:GetAttribute("Visited_Plaza")==true then visits+=1 end
        report:SetAttribute("cycle"..i,http:JSONEncode({visits,hit,ready()}))
        mark("active"..i)
        task.wait(math.max(0,start+i*period-os.clock()))
        mark("rest"..i)
    end
end
task.spawn(function()
    local ok,err=pcall(run)
    sampling=false
    for _,conn in connections do conn:Disconnect() end
    report:SetAttribute("endState",ok and "finished" or tostring(err))
end)
return "SoakR3 iniciado. Consulte LocalPlayer.SoakR3:GetAttributes() e confira cada ciclo."

-- QA, Play solo. Teste isolado do seletor e das juntas, sem renderização.
local p=game.Players.LocalPlayer
assert(game.RunService:IsStudio() and p and #game.Players:GetPlayers()==1)
assert(game.GameId==10796703459 and game.PlaceId==102104030378842 and p.UserId==game.CreatorId)
local pose=require(p.PlayerScripts.KaelPose)
local source=assert(workspace.ActiveHeroes:FindFirstChild("Kael"))
assert(source:GetAttribute("FinishRevision")=="R2")
local results={}
for _,case in {
    {"Idle","Idle",0},{"Walk","Following",8},{"Run","Following",16},
    {"Attack","Attacking",0},{"CombatIdle","Attacking",0},
    {"HitReaction","Idle",0},{"Defeat","Defeated",0},
} do
    local model=source:Clone()
    local ok,err=pcall(function()
        model:SetAttribute("State",case[2])
        model:SetAttribute("LastStrike",case[1]=="Attack" and 100 or nil)
        model:SetAttribute("HP",100)
        local rig=assert(pose.bind(model))
        assert(#rig.j==7)
        rig.root={AssemblyLinearVelocity=Vector3.new(case[3],0,0)}
        if case[1]=="HitReaction" then model:SetAttribute("HP",80) end
        local key=pose.step(rig,1/60,100)
        assert(key==case[1],key)
        local start={}
        for i,j in rig.j do start[i]=j.Transform end
        for n=1,60 do pose.step(rig,1/60,100+n/60) end
        local changed=0
        for i,j in rig.j do
            if start[i]~=j.Transform then changed+=1 end
            for _,v in {j.Transform:GetComponents()} do assert(math.abs(v)<math.huge) end
        end
        assert(changed>0,key.." sem variação")
        results[key]=changed
    end)
    model:Destroy()
    assert(ok,err)
end
return game.HttpService:JSONEncode(results)

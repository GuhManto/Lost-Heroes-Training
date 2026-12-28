-- Servidor em Play. Dublês sem parentesco com o mapa, sem alterar o catálogo.
assert(game.RunService:IsStudio() and game.RunService:IsServer())
local P = require(game.ServerScriptService.Heroes.Combat.PassiveService)
local entries = require(game.ReplicatedStorage.Heroes.SubclassCatalog).Entries
local results = {}
for key, spec in entries do
    local model = {Parent=true, SetAttribute=function() end}
    local unit = {model=model, humanoid={Parent=model}, root={Parent=model,Position=Vector3.zero},
        baseSpeed=10, specialization=key, spec=spec}
    local life = {hp=50,maximum=100,nextHit=0}
    local target = {stats={Defense=100},vitals={hp=20,maximum=100}}
    local owner = {units={a=unit},vitals={a=life},profile={Team={"a"}},target=target}
    local actor = {unit=unit,id="a",owner=owner,vitals=life,stats={Range=10,Attack=100}}
    P.start(unit,target,0)
    local function attack() return P.beforeAttack(actor,target,10,0,function() return false end) end
    local ok = false
    if key=="Marksman" then ok=attack()==125
    elseif key=="Assassin" then ok=attack()==130
    elseif key=="Executioner" then
        local hit=attack()
        target.vitals.hp=30
        ok=hit==135 and attack()==100
    elseif key=="Armored" then ok=P.beforeDamage(actor,100)==80
    elseif key=="Regenerator" then P.step(actor,5) ok=life.hp==53
    elseif key=="Retaliator" then ok=P.retaliation(actor,100)==20
    elseif key=="Healer" then
        for i=1,4 do P.hit(actor,target,i,1) end
        ok=life.hp==60
    elseif key=="Amplifier" then
        local other=table.clone(actor)
        other.unit=table.clone(unit)
        ok=attack()==100 and P.beforeAttack(other,target,10,0)==115
    elseif key=="Weakener" then
        P.hit(actor,target,0,1)
        ok=select(2,attack())==80 and select(2,P.beforeAttack(actor,target,10,5))==100
    elseif key=="Frenzied" then
        for i=1,7 do P.hit(actor,target,i,1) end
        ok=unit.effects.count==6
        P.step(actor,10)
        ok=ok and unit.effects.count==0
    elseif key=="Evasive" then
        for i=1,4 do assert(P.beforeDamage(actor,10)==10) end
        ok=P.beforeDamage(actor,10)==nil
    elseif key=="Pursuer" then ok=P.speed(unit,true)==13.5 and P.speed(unit,false)==10 end
    P.finish(unit,life)
    assert(ok and not unit.effects and unit.humanoid.WalkSpeed==10,key)
    table.insert(results,key)
end
assert(#results==12)
table.sort(results)
return table.concat(results,", ")

-- Play solo, servidor. Usa somente bancos descartáveis privados.
assert(game.RunService:IsStudio() and game.RunService:IsServer() and game.RunService:IsRunning())
local h = game.ServerScriptService.Heroes
local p = h.Persistence
assert(require(p.DataConfig).StudioMode == "Memory")
local S, Schema = require(p.ProfileStore), require(p.ProfileSchema)
local rewards = require(h.Economy.RewardService)
local db = require(p.MemoryAdapter).new()
local function open(id, adapter)
    local s = S.new(adapter or db, id, function() end)
    S.load(s)
    return s
end
local a = open(901)
local data = assert(S.read(a))
assert(data.SchemaVersion == 4 and data.Gold == 0 and data.Tickets == 10)
assert(not S.apply(a,"Choose","hero_001"))
local id = next(data.Inventory)
assert(S.apply(a,"Choose","hero_002") and S.apply(a,"Equip","missing"))
assert(not S.apply(a,"Equip",id) and data.Team[1] == id)
assert(S.grantXP(a,id,100) and data.Inventory[id].Level > 1)
for version = 1,4 do
    local old = assert(Schema.copy(data,901))
    old.SchemaVersion = version
    if version < 4 then old.Gold = nil end
    if version < 3 then
        old.Tickets,old.RaiderKills = nil,nil
        old.Inventory[id].Origin = nil
    end
    local migrated = assert(Schema.copy(old,901),version)
    assert(migrated.SchemaVersion == 4 and migrated.Team[1] == id and migrated.Inventory[id].Level == data.Inventory[id].Level)
end
assert(not Schema.copy(data,902))
db.update("Player_903",903,function() return {SchemaVersion=99} end)
assert(not S.read(open(903)))
db.update("Player_903",903,function(raw) assert(raw.SchemaVersion == 99) end)
assert(S.save(a) and not S.read(open(901)))
local token = a.drawToken
local function draw() return S.summon(a,"dev_elements_v1",token) end
local original = db.update
local calls = 0
db.update = function(...)
    calls += 1
    local result = original(...)
    if calls == 1 then error("simulação de confirmação perdida") end
    return result
end
local hero = assert(draw())
assert(calls == 2 and data.Tickets == 9 and hero ~= id and data.Inventory[hero].XP == 0)
db.update = original
assert(select(2,draw()) == "StaleDraw")
local owner = {readProfile=function() return S.read(a) end,profile=data,player={UserId=901},
    victory=function(kind,cycle) return S.victory(a,kind,cycle) end}
for i=1,5 do
    local enemy = {id=game.HttpService:GenerateGUID(false),kind="Raider",removedAt=1,vitals={hp=0}}
    assert(not S.victory(a,"Raider",enemy.id))
    rewards.dispatch(owner,enemy)
    rewards.dispatch(owner,enemy)
    task.wait()
    assert(data.Gold == i*20)
end
local quest = assert(data.QuestRewardId)
assert(data.Inventory[quest] and #data.RaiderKills == 3)
local exchange = a.exchangeToken
assert(not S.exchange(a,exchange) and data.Gold == 0 and data.Tickets == 10)
assert(S.exchange(a,exchange) == "StaleExchange")
S.close(a)
a = open(901)
data = assert(S.read(a))
assert(data.Team[1] == id and data.QuestRewardId == quest and data.Inventory[hero] and data.Tickets == 10)
assert(not S.apply(a,"Unequip",id))
local gate = Instance.new("BindableEvent")
db.update = function(...)
    gate.Event:Wait()
    return original(...)
end
task.spawn(S.save,a)
assert(a.busy and not S.save(a))
assert(S.grantXP(a,id,1))
gate:Fire()
task.wait()
gate:Destroy()
assert(not a.busy and a.revision > a.savedRevision)
db.update = function() error("falha injetada") end
assert(not S.save(a) and a.revision > a.savedRevision)
db.update = original
a.nextSave = 0
S.tick(a)
assert(a.savedRevision == a.revision)
original(a.key,901,function(raw) raw.Lock.Token = game.HttpService:GenerateGUID(false) return raw end)
assert(not S.save(a) and not S.read(a))
local b = open(902)
b.expiresAt = os.time()
assert(not S.read(b) and not S.save(b))
-- Banco independente para falhas de abertura, término e saldo.
local blocked = {update=function() error("sem orçamento simulado") end}
assert(open(904,blocked).status=="LoadFailed")
local d = open(905)
assert(not S.apply(d,"Choose","hero_001"))
task.wait()
assert(not S.summon(d,"inexistente",d.drawToken))
for i=1,10 do assert(S.summon(d,"dev_elements_v1",d.drawToken)) end
local profile = assert(S.read(d))
assert(profile.Tickets==0 and select(2,S.summon(d,"dev_elements_v1",d.drawToken))=="NoTickets")
local count=0
for _ in profile.Inventory do count+=1 end
assert(count==11 and not profile.QuestRewardId)
local attempts=0
db.update=function(...)
    attempts+=1
    local result=original(...)
    if attempts==1 then error("liberação confirmada sem resposta") end
    return result
end
S.close(d)
db.update=original
assert(attempts==2 and d.closed)
local again=open(905)
assert(S.read(again).Tickets==0)
S.close(again)
return "OK v1-4, inventário, XP, lock, gravação concorrente, falha, retry, missão, economia, replay, reconexão"

-- Temporário, somente em Edit para StudioTestService. Remover antes de salvar.
local svc=game:GetService("StudioTestService")
local players=game.Players
assert(game.RunService:IsStudio() and require(game.ServerScriptService.Heroes.Persistence.DataConfig).StudioMode=="Memory")
local n=svc:GetTestArgs()
if type(n)~="number" then return end
local started=os.clock()
local function ms() return math.round((os.clock()-started)*1000) end
local boot,arrival,fight={},{},{}
local function sample(p)
    local function pos(model)
        local part=model and model.PrimaryPart
        if not part then return "-" end
        local v=part.Position
        return string.format("%.1f,%.1f,%.1f",v.X,v.Y,v.Z)
    end
    local hero
    local folder=workspace:FindFirstChild("ActiveHeroes")
    if folder then
        for _,m in folder:GetChildren() do
            if m:GetAttribute("OwnerUserId")==p.UserId then hero=m break end
        end
    end
    local enemies=workspace:FindFirstChild("Enemies")
    local target=enemies and enemies:FindFirstChild("Raider")
    return {player=pos(p.Character),hero=pos(hero),state=hero and hero:GetAttribute("State") or "-",
        enemy=pos(target),targeted=p:GetAttribute("CombatTarget")~=nil,
        memoryMB=math.round(game.Stats:GetTotalMemoryUsageMb()),
        world=#workspace.World:GetDescendants(),loaded=game:IsLoaded(),streaming=workspace.StreamingEnabled}
end

local sent=false
local function finish(v)
 if sent then return end
 sent=true
 svc:EndTest(game.HttpService:JSONEncode(v))
end
task.delay(360,function() finish({error="timeout",players=#players:GetPlayers()}) end)
local report=Instance.new("RemoteEvent")
report.Name="QAReport"
local rows,ready={},{}
local positions={}
report.OnServerEvent:Connect(function(p,k,v)
 if k=="boot" then boot[p]=ms() return end
 if k=="fight" then fight[p]=sample(p) return end
 if k=="position" then
    arrival[p]=sample(p)
    arrival[p].pingMs=math.round(p:GetNetworkPing()*1000)
 end
 if k=="ready" then ready[p]=v elseif k=="position" then positions[p]=v else rows[p]=v end
end)
report.Parent=game.ReplicatedStorage
local function count(t) local a=0 for _ in t do a+=1 end return a end
local function waitUntil(fn,limit)
 local start=os.clock()
 repeat task.wait(.2) until fn() or os.clock()-start>limit
end
-- Iniciar com um cliente. As entradas graduais evitam picos de inicialização.
for i=1,n do
    waitUntil(function() return count(boot)>=i end,60)
    if count(boot)<i then finish({error="boot",joined=#players:GetPlayers(),loaded=count(boot)}) return end
    if i<n and #players:GetPlayers()==i then
        task.wait(2)
        svc:AddPlayers(1)
    end
end
local all=players:GetPlayers()
local enemy=workspace.Enemies:WaitForChild('Raider'):GetAttribute('EnemyId')
for i,p in all do p:SetAttribute('QAEnemy',enemy) p:SetAttribute("QAIndex",i) end
waitUntil(function() return count(ready)==n end,65)
local heroes=workspace:WaitForChild("ActiveHeroes")
local function owned(p)
 local c=0 for _,m in heroes:GetChildren() do if m:GetAttribute("OwnerUserId")==p.UserId then c+=1 end end return c
end
local result={players=#all,ready=count(ready),details={},entities=#heroes:GetChildren(),isolation=true}
for i,p in all do
 if not ready[p] then result.isolation=false end
 for other,uid in ready do if p~=other and ready[p]==uid then result.isolation=false end end
 local nextP=all[i%#all+1]
 p:SetAttribute("QAForeign",ready[nextP] or "missing")
end
waitUntil(function() return count(positions)==n end,24)
for _,p in all do
 local pos=positions[p]
 if pos then
  local root=p.Character and p.Character.PrimaryPart
  for _,m in heroes:GetChildren() do
   if root and m:GetAttribute("OwnerUserId")==p.UserId then
    pos.serverFollow=math.round((m:GetPivot().Position-root.Position).Magnitude)
    pos.serverArrival=math.round((root.Position-Vector3.new(-30,4,-174)).Magnitude)
   end
  end
 end
 p:SetAttribute("QAStart",true)
end
waitUntil(function() return count(rows)==n end,30)
for i,p in all do
 local row=rows[p] or {missing=true}
 row.owned=owned(p)
 row.position=positions[p]
 row.bootMs=boot[p]
 row.server=arrival[p]
 row.battle=fight[p]
 if not row.unique or ready[p]==ready[all[i%#all+1]] then result.isolation=false end
 table.insert(result.details,row)
end
if all[1] then
 all[1]:LoadCharacterAsync()
 task.wait(2)
 result.respawn=owned(all[1])
 result.discoveryKept=all[1].PlayerGui:GetAttribute("Visited_Summon")
 all[1]:SetAttribute("QALeave",true)
 waitUntil(function() return #players:GetPlayers()<n end,4)
 task.wait(.7)
 result.left=n-#players:GetPlayers()
 result.orphans=owned(all[1])
 result.remaining=#heroes:GetChildren()
end
result.elapsedMs=ms()
finish(result)

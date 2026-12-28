-- Exclusivo do teste local com LocalServer.server.luau. Não instalar no jogo.
local p=game.Players.LocalPlayer
local r=game.ReplicatedStorage:WaitForChild("QAReport",20)
if not r then return end
local f=game.ReplicatedStorage.Heroes.Request
repeat task.wait(.12) until p:GetAttribute("QAIndex") and p:GetAttribute("HeroDataState")=="Ready" and p.Character
assert(p:GetAttribute("HeroStorageMode")=="Memory")
local i=p:GetAttribute("QAIndex")
local q,err,v=f:InvokeServer("Choose","hero_001")
local id=next(q.Inventory)
task.wait(.3)
local drawn,e=f:InvokeServer("Summon",v.Banner.Id,v.Token)
local _,stale=f:InvokeServer("Summon",v.Banner.Id,v.Token)
local eq=f:InvokeServer("Equip",id)
local function go(x,z) p.Character:PivotTo(CFrame.new(x,4,z)) task.wait(1.8) end
go(if i%2==1 then -51 else 52,if i%2==1 then -28 else -19)
local g=p.PlayerGui
local waitEnd=os.clock()+8
repeat task.wait(.2) until g:GetAttribute(if i%2==1 then "Visited_Summon" else "Visited_Training") or os.clock()>waitEnd
local row={unique=q.UserId==p.UserId and eq.Team[1]==id,draw=drawn and drawn.Tickets==9 and stale=="StaleDraw",visits=g:GetAttribute(if i%2==1 then "Visited_Summon" else "Visited_Training")==true and not g:GetAttribute(if i%2==1 then "Visited_Training" else "Visited_Summon")}
local raider=p:GetAttribute("QAEnemy")
local ok=f:InvokeServer("Target",raider) row.safe=ok==false
r:FireServer("ready",id)
repeat task.wait(.1) until p:GetAttribute("QAForeign")
local _,bad=f:InvokeServer("Equip",p:GetAttribute("QAForeign"))
local _,fake=f:InvokeServer("Grant","hero_001",100)
row.protected=bad=="NotOwned" and fake=="BadRequest"
go(-31+i*1.6,-174)
local hero
workspace:WaitForChild('ActiveHeroes')
local deadline=os.clock()+5
repeat
 task.wait(.1)
 for _,m in workspace.ActiveHeroes:GetChildren() do if m:GetAttribute("OwnerUserId")==p.UserId then hero=m end end
until (hero and (hero:GetPivot().Position-p.Character:GetPivot().Position).Magnitude<20) or os.clock()>deadline
row.follow=hero and (hero:GetPivot().Position-p.Character:GetPivot().Position).Magnitude<20
row.stream=workspace.Enemies:FindFirstChild("Raider")~=nil
r:FireServer("position",{clientDistance=hero and math.round((hero:GetPivot().Position-p.Character:GetPivot().Position).Magnitude) or -1})
repeat task.wait(.1) until p:GetAttribute("QAStart")
row.streamAtStart=workspace.Enemies:FindFirstChild("Raider")~=nil
if i<=2 then row.target=f:InvokeServer("Target",raider) end
task.wait(7)
local a=f:InvokeServer("Read")
row.gold=a.Gold row.xp=a.Inventory[id].XP row.kills=#a.RaiderKills
local limited=0
for j=1,12 do
 local _,problem=f:InvokeServer("Read")
 if problem=="RateLimited" then limited+=1 end
end
row.limited=limited
r:FireServer("done",row)
repeat task.wait(.1) until p:GetAttribute("QALeave")
game:GetService("StudioTestService"):LeaveTest()

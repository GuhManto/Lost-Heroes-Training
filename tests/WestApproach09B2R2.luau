-- Executar manualmente no cliente em Play local com um herói equipado.
-- Não instalar como LocalScript. Comece uma rodada por vez.
local RunService = game:GetService("RunService")
assert(RunService:IsStudio() and RunService:IsClient() and RunService:IsRunning())
local player = game.Players.LocalPlayer
local avatar = assert(player.Character)
local request = game.ReplicatedStorage.Heroes.Request
local hero = assert(workspace.ActiveHeroes:GetChildren()[1])
assert(#game.Players:GetPlayers() == 1 and hero:GetAttribute("OwnerUserId") == player.UserId)
assert(not player:GetAttribute("CombatTarget") and hero:GetAttribute("HP") > 0)

local cases = {
	west = {12, -338, -90},
	column = {11, -329, 180},
	east = {74, -314, 0},
}
local scenario = "west"
local x, z, yaw = table.unpack(cases[scenario])
-- Separe as partidas para não selecionar durante o retorno do percurso anterior.
avatar:PivotTo(CFrame.new(0, 4, -109))
task.wait(2)
avatar:PivotTo(CFrame.new(x, 11.4, z) * CFrame.Angles(0, math.rad(yaw), 0))
task.wait(2.4)
local enemy = assert(workspace.Enemies:FindFirstChild("Brute"))
local origin = enemy:GetAttribute("Origin")
local hp = enemy:GetAttribute("HP")
local start = hero.PrimaryPart.Position
assert((start-avatar:GetPivot().Position).Magnitude < 12, "Aguarde a recuperação e repita")
if scenario == "east" then assert(start.X > 74, "Partida fora do tronco leste") end
if scenario == "west" then assert(start.X < 9 and start.Z < -332, "Partida fora do tronco oeste") end
local last = start
local walked, jumps, farthest = 0, 0, 0
local selected, reason = request:InvokeServer("Target", enemy:GetAttribute("EnemyId"))
assert(selected, tostring(reason))
local began = os.clock()
local connection = hero.Humanoid.StateChanged:Connect(function(_, state)
	if state == Enum.HumanoidStateType.Jumping then jumps += 1 end
end)
repeat
	RunService.Heartbeat:Wait()
	if not hero.PrimaryPart or not enemy.PrimaryPart then break end
	local pos = hero.PrimaryPart.Position
	walked += (pos - last).Magnitude
	last = pos
	farthest = math.max(farthest, (enemy.PrimaryPart.Position - origin).Magnitude)
until enemy:GetAttribute("HP") < hp or os.clock() - began > 10
	or (os.clock() - began > 0.5 and not player:GetAttribute("CombatTarget"))
connection:Disconnect()
local elapsed = os.clock() - began
local damage = hp - enemy:GetAttribute("HP")
if player:GetAttribute("CombatTarget") then request:InvokeServer("Cancel") end
return {
	start = start, finish = last, walked = walked, seconds = elapsed,
	damage = damage, jumps = jumps, maxObservedDistance = farthest,
}

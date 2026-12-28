-- Client, Play solo, antes da escolha. Restaura qualidade e câmera.
local settingsR=settings().Rendering
local initial=settingsR.QualityLevel
local cam=workspace.CurrentCamera
local oldType,oldView,oldFov=cam.CameraType,cam.CFrame,cam.FieldOfView
local s=game.Stats
local rs=game:GetService("RunService")
local p=game.Players.LocalPlayer
local results={}
local function measure()
 settingsR.QualityLevel=Enum.QualityLevel.Level10
 cam.CameraType=Enum.CameraType.Scriptable
 cam.FieldOfView=65
 local V=Vector3.new
 for _,v in {{"Plaza",V(0,10,58),V(0,5,0)},{"Shrine",V(86,12,-196),V(123,4,-199)},{"Lookout",V(-21,15,-282),V(0,5,-130)},{"Camp",V(-28,10,-188),V(-54,2,-172)}} do
  p:RequestStreamAroundAsync(v[2],3)
  cam.CFrame=CFrame.lookAt(v[2],v[3])
  task.wait(2)
  local count=#workspace.World:GetDescendants()
  for i=1,6 do task.wait(.4) local n=#workspace.World:GetDescendants() if n==count then break end count=n end
  local dt={} local cpu,gpu,physics,draw,tris=0,0,0,0,0
  for i=1,120 do
   dt[i]=rs.RenderStepped:Wait()*1000
   cpu+=s.RenderCPUFrameTime gpu+=s.RenderGPUFrameTime physics+=s.PhysicsStepTime
   draw+=s.SceneDrawcallCount tris+=s.SceneTriangleCount
  end
  table.sort(dt)
  local function mean(n) return math.round(n*100000/120)/100 end
  local scene=game:GetService("SceneAnalysisService"):GetTriangleCompositionAsync()
  table.insert(results,{v[1],count,math.round(dt[60]*100)/100,math.round(dt[114]*100)/100,mean(cpu),mean(gpu),mean(physics),math.round(draw/120),math.round(tris/120),math.round(s:GetTotalMemoryUsageMb()),scene.Sizes.Drawcalls,scene.Sizes.Triangles})
 end
end
local ok,err=pcall(measure)
settingsR.QualityLevel=initial
cam.FieldOfView=oldFov cam.CameraType=oldType cam.CFrame=oldView
assert(ok,err)
return game.HttpService:JSONEncode(results)

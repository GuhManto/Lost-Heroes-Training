-- Cliente em Play solo após entrada, antes de selecionar. Uma vista por execução.
local view="Plaza"
local V=Vector3.new
local views={
    Plaza={V(0,10,58),V(0,5,0)},
    Lookout={V(-21,15,-282),V(0,5,-130)},
    Near={V(-28,10,-188),V(-54,2,-172)},
}
local cam=workspace.CurrentCamera
local p=game.Players.LocalPlayer
assert(game.RunService:IsStudio() and p and #game.Players:GetPlayers()==1)
local render=settings().Rendering
local previous=render.QualityLevel
local fov,mode,frame=cam.FieldOfView,cam.CameraType,cam.CFrame
local foliage={Birch=true,Fir=true,Linden=true,Elder=true,Grass=true,Fern=true,Bloom=true,Verge=true}
local originals={}
local templates=game.ReplicatedStorage
local function switch(row,source)
    local m=row[1]
    local size=m.Size
    m:ApplyMesh(source)
    m.Size=size
    assert(not m.CanCollide and not m.CanTouch and not m.CanQuery and m.Anchored)
end
local data={}
local function restore()
    for _,row in originals do
        local m=row[1]
        if row[5] then switch(row,row[5]) row[5]:Destroy() row[5]=nil end
        if m.RenderFidelity~=row[2] then m.RenderFidelity=row[2] end
        if m.CastShadow~=row[3] then m.CastShadow=row[3] end
    end
end
local function run()
    render.QualityLevel=Enum.QualityLevel.Level10
    cam.CameraType=Enum.CameraType.Scriptable
    cam.FieldOfView=65
    local at,focus=table.unpack(views[view])
    p:RequestStreamAroundAsync(at,3)
    cam.CFrame=CFrame.lookAt(at,focus)
    task.wait(2)
    for _,m in workspace.World:GetDescendants() do
        if m:IsA("MeshPart") and foliage[m.Name] then
            table.insert(originals,{m,m.RenderFidelity,m.CastShadow,(at-m.Position).Magnitude})
        end
    end
    assert(#originals==896 and render.QualityLevel==Enum.QualityLevel.Level10,"Carga ou qualidade divergente")
    local s=game.Stats
    local hasLOD=templates:FindFirstChild("QALOD_Birch")~=nil
    local variants=if hasLOD then {"Auto","Blender","Auto2"} else {"Auto","Performance","Sombras","Auto2"}
    for _,variant in variants do
        restore()
        local n=0
        for _,row in originals do
            local m=row[1]
            if variant=="Performance" then
                m.RenderFidelity=Enum.RenderFidelity.Performance
                n+=1
            elseif variant=="Sombras" and row[4]>180 and row[3] then
                m.CastShadow=false
                n+=1
            elseif variant=="Blender" and row[4]>180 then
                row[5]=m:Clone()
                switch(row,assert(templates:FindFirstChild("QALOD_"..m.Name)))
                n+=1
            end
        end
        task.wait(2.5)
        assert(#workspace.World:GetDescendants()==3044)
        local frames={}
        local cpu,gpu,phys,draw,tris=0,0,0,0,0
        for i=1,120 do
            frames[i]=game.RunService.RenderStepped:Wait()*1000
            cpu+=s.RenderCPUFrameTime
            gpu+=s.RenderGPUFrameTime
            phys+=s.PhysicsStepTime
            draw+=s.SceneDrawcallCount
            tris+=s.SceneTriangleCount
        end
        table.sort(frames)
        local function mean(t) return math.round(t*100000/120)/100 end
        local scene=game:GetService("SceneAnalysisService"):GetTriangleCompositionAsync()
        table.insert(data,{variant,n,math.round(tris/120),math.round(draw/120),mean(cpu),mean(gpu),
            math.round(frames[114]*100)/100,math.round(s:GetTotalMemoryUsageMb()),mean(phys),
            scene.Sizes.Triangles,scene.Sizes.Drawcalls})
    end
end
local ok,err=pcall(run)
restore()
render.QualityLevel=previous
cam.CameraType=mode
cam.CFrame=frame
cam.FieldOfView=fov
assert(ok,err)
return game.HttpService:JSONEncode({view=view,size=tostring(cam.ViewportSize),rows=data})

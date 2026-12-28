# Blender 5.3. Executar em background com Vale.blend aberto para leitura.
import bpy,json
assert bpy.app.background and bpy.data.filepath.endswith('Vale.blend')
from mathutils import Vector
from pathlib import Path
import sys
def capture(o):
    deps=bpy.context.evaluated_depsgraph_get()
    obj=o.evaluated_get(deps)
    mesh=obj.data
    mesh.calc_loop_triangles()
    uv=mesh.uv_layers.active.data
    coords=[obj.matrix_world@v.co for v in mesh.vertices]
    lo=[min(v[i] for v in coords) for i in range(3)]
    hi=[max(v[i] for v in coords) for i in range(3)]
    mid=Vector([(l+h)/2 for l,h in zip(lo,hi)])
    def vec(p):return [round(x,5) for x in (p.x,p.z,-p.y)]
    points=[vec(v-mid) for v in coords]
    faces=[]
    for tri in mesh.loop_triangles:
        corners=[uv[i].uv for i in tri.loops]
        faces.append(list(tri.vertices)+[coord for u,v in corners for coord in (round(u,6),round(1-v,6))])
    return dict(size=vec(Vector(hi)-Vector(lo)),points=points,faces=faces)
data={}
for name in ["Birch","Fir","Linden","Elder","Grass","Verge","Bloom","Fern"]:
    o=bpy.data.objects[name]
    before=capture(o)
    m=o.modifiers.new("QA_LOD","DECIMATE")
    m.ratio=0.55
    m.use_collapse_triangulate=True
    bpy.context.view_layer.update()
    after=capture(o)
    print("LOD",name,len(before["faces"]),len(after["faces"]),before["size"],after["size"])
    data[name]=after
    o.modifiers.remove(m)
# Pasta nova fora do repositório. Nenhum salvamento do .blend ou upload.
destination=Path(sys.argv[sys.argv.index("--")+1]).resolve()
destination.mkdir(parents=True, exist_ok=False)
template=Path(__file__).with_name("VegetationMesh09B3R1.luau").read_text(encoding="utf-8")
for name,item in data.items():
    payload=json.dumps(dict(name=name,**item),separators=(",",":"))
    (destination/(name+".luau")).write_text(template.replace("PAYLOAD",payload),encoding="utf-8")

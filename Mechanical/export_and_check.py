import bpy, json
from pathlib import Path
from mathutils import Vector
OUT=Path('/home/ubuntu/VESTRA/Mechanical/Blender/STL'); OUT.mkdir(parents=True,exist_ok=True)

def bounds(obj):
    pts=[obj.matrix_world @ Vector(c) for c in obj.bound_box]
    return (min(p.x for p in pts),min(p.y for p in pts),min(p.z for p in pts)),(max(p.x for p in pts),max(p.y for p in pts),max(p.z for p in pts))
def overlap(a,b,eps=1e-6):
    (a0,a1),(b0,b1)=bounds(a),bounds(b)
    return all(a0[i] < b1[i]-eps and b0[i] < a1[i]-eps for i in range(3))
def gap(a,b):
    (a0,a1),(b0,b1)=bounds(a),bounds(b)
    vals=[]
    for i in range(3):
        vals.append(max(0,b0[i]-a1[i],a0[i]-b1[i]))
    positive=[v for v in vals if v > 1e-6]
    return min(positive) if positive else 0
# export every mesh object separately
for o in bpy.context.scene.objects:
    o.select_set(False)
meshes=[o for o in bpy.context.scene.objects if o.type=='MESH']
for o in meshes:
    for m in meshes:m.select_set(False)
    o.select_set(True); bpy.context.view_layer.objects.active=o
    bpy.ops.export_mesh.stl(filepath=str(OUT/(o.name+'.stl')), use_selection=True, ascii=False)
# full printable/visual assembly
for m in meshes:m.select_set(True)
bpy.context.view_layer.objects.active=meshes[0]
bpy.ops.export_mesh.stl(filepath=str(OUT/'VESTRA_Assembly.stl'), use_selection=True, ascii=False)
# clearance checks
pairs=[('DisplayScreen','LeftSide'),('DisplayScreen','RightSide'),('DisplayBezel','LeftSide'),('DisplayBezel','RightSide'),('DisplayScreen','BackPanel'),('PCB','BackPanel'),('PCB','LeftSide'),('PCB','RightSide'),('PCB','DisplayShelf'),('PCB','ControlPanel')]
results=[]
for a,b in pairs:
    oa,ob=bpy.data.objects[a],bpy.data.objects[b]
    results.append({'a':a,'b':b,'intersects':overlap(oa,ob),'gap_m':round(gap(oa,ob),6)})
Path('/home/ubuntu/VESTRA/Mechanical/Blender/clearance_report.json').write_text(json.dumps({'status':'PASS' if not any(x['intersects'] for x in results) else 'FAIL','checks':results},indent=2))
print(json.dumps({'status':'PASS' if not any(x['intersects'] for x in results) else 'FAIL','checks':results},indent=2))

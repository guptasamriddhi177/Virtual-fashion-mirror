import FreeCAD as App
import Part
from pathlib import Path
OUT=Path('/home/ubuntu/VESTRA/Mechanical/FreeCAD'); OUT.mkdir(parents=True,exist_ok=True)
doc=App.newDocument('VESTRA_Assembly')

def box(name, x,y,z, sx,sy,sz, color=(0.2,0.2,0.2)):
    o=doc.addObject('Part::Feature',name); o.Shape=Part.makeBox(sx,sy,sz,App.Vector(x,y,z)); return o
# dimensions in millimetres; x width, y depth, z height
parts=[]
parts += [box('Base',-600,-275,0,1200,550,100)]
parts += [box('LeftSide',-600,-275,100,100,550,1850), box('RightSide',500,-275,100,100,550,1850), box('BackPanel',-600,180,100,1200,80,1750)]
parts += [box('DisplayShelf',-525,-260,590,1050,480,60,(0.04,0.18,0.65))]
parts += [box('DisplayBezel',-480,78,1020,960,45,640), box('DisplayScreen',-430,60,1070,860,12,540,(0.03,0.05,0.12))]
parts += [box('WebcamArm',-80,-50,1730,160,80,50,(0.4,0.4,0.4)), box('USB_Webcam',-60,-115,1735,120,60,70)]
for x in (-477,422): parts.append(box('LED_Frame',x,-310,325,55,40,1450,(0.4,0.4,0.4))); parts.append(box('LED_Diffuser',x+12,-325,410,32,12,1280,(0.9,0.95,1.0)))
parts += [box('Top_LED_Frame',-475,-310,1722,950,40,55,(0.4,0.4,0.4)), box('Top_LED_Diffuser',-430,-325,1730,860,12,32,(0.9,0.95,1.0))]
# PCB is moved forward to y=-80 mm, clear of the back panel
parts += [box('PCB',-460,-250,241,920,340,18,(0.02,0.22,0.08)), box('ESP32_DevKit',-140,-160,286,280,160,28,(0.45,0.45,0.45)), box('ControlPanel',-325,-310,260,650,80,180,(0.04,0.18,0.65))]
# assembly compound for STEP export
compound=Part.makeCompound([p.Shape for p in parts])
assy=doc.addObject('Part::Feature','VESTRA_Assembly_Solid'); assy.Shape=compound
doc.recompute()
doc.saveAs(str(OUT/'VESTRA_Assembly.FCStd'))
Part.export([assy],str(OUT/'VESTRA_Assembly.step'))
print('Wrote',OUT/'VESTRA_Assembly.FCStd')
print('Wrote',OUT/'VESTRA_Assembly.step')

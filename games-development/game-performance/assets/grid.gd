extends RefCounted
# Rebuild per simulation tick. Finite positions, nonnegative radii.
var cell_size: float
var cells := {}
func _init(width:float=4.0):
    cell_size = width if is_finite(width) and width>0 else 4.0
func clear():
    cells.clear()
func _cell(v:Vector2) -> Vector2i:
    return Vector2i((v/cell_size).floor())
func insert(id:int, a:Vector2, b:Vector2, radius:float):
    var lo=_cell(a.min(b)-Vector2.ONE*radius)
    var hi=_cell(a.max(b)+Vector2.ONE*radius)
    for y in range(lo.y,hi.y+1):
        for x in range(lo.x,hi.x+1):
            var key=Vector2i(x,y)
            if not cells.has(key):
                cells[key]=[]
            cells[key].append(id)
func query(a:Vector2,b:Vector2,radius:float)->Array:
    var lo=_cell(a.min(b)-Vector2.ONE*radius)
    var hi=_cell(a.max(b)+Vector2.ONE*radius)
    var unique={}
    for y in range(lo.y,hi.y+1):
        for x in range(lo.x,hi.x+1):
            var key=Vector2i(x,y)
            if cells.has(key):
                for id in cells[key]:
                    unique[id]=true
    var ids=unique.keys()
    ids.sort()
    return ids

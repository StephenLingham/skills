extends RefCounted
static func weight(dt:float, half_life:float)->float:
    if dt<=0.0: return 0.0
    if half_life<=0.0: return 1.0
    return 1.0-pow(0.5,dt/half_life)

static func track(current:Vector3,target:Vector3,dt:float,half_life:float,snap:bool=false)->Vector3:
    return target if snap else current.lerp(target,weight(dt,half_life))

static func distance(current:float,desired:float,clearance:float,dt:float,half_life:float,snap:bool=false)->float:
    var limit=maxf(0.0,minf(desired,clearance))
    if snap or current>=limit: return limit
    return clampf(lerpf(current,limit,weight(dt,half_life)),0.0,limit)

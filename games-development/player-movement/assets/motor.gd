extends RefCounted
var grace_ticks := 5
var buffer_ticks := 5
var _grace := 0
var _buffer := 0

func reset():
    _grace=0
    _buffer=0

func jump(grounded:bool, pressed:bool)->bool:
    if grounded:
        _grace=maxi(0,grace_ticks)+1
    if pressed:
        _buffer=maxi(0,buffer_ticks)+1
    if _buffer>0 and _grace>0:
        reset()
        return true
    _grace=maxi(0,_grace-1)
    _buffer=maxi(0,_buffer-1)
    return false

static func planar(v:Vector2, stick:Vector2, speed:float, accel:float, brake:float, dt:float)->Vector2:
    if not v.is_finite() or not stick.is_finite():
        return Vector2.ZERO
    var target=stick.limit_length(1.0)*maxf(speed,0.0)
    var rate=brake if target.is_zero_approx() else accel
    return v.move_toward(target,maxf(rate,0.0)*maxf(dt,0.0))

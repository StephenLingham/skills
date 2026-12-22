extends RefCounted
## Deterministic admission for bounded one-shots. One instance per listener mix.
## Group by cue family before selecting a sample. No playback or scene writes.
var _slots: Array[Dictionary] = []
var _reserve: int
var _clock := -1
var _cooldowns := {}
var _serial := 0

func _init(total: int = 16, reserve: int = 2) -> void:
    for i in range(maxi(total,0)):
        _slots.append({})
    _reserve = clampi(reserve,0,_slots.size())

func _reject(reason: String) -> Dictionary:
    return {"accepted":false,"voice":-1,"reason":reason,"stolen":"","serial":-1}

func release(voice: int, serial: int) -> bool:
    if voice<0 or voice>=_slots.size() or _slots[voice].get("serial",-1)!=serial or serial<1:
        return false
    _slots[voice]={}
    return true

func request(now_ms: int, cue: String, priority: int, duration_ms: int, cooldown_ms: int = 0, group_cap: int = 0) -> Dictionary:
    if now_ms<0 or now_ms<_clock or cue.strip_edges().is_empty() or priority<0 or priority>3 or duration_ms<=0 or cooldown_ms<0 or group_cap<0:
        return _reject("invalid")
    _clock=now_ms
    if now_ms<_cooldowns.get(cue,0):
        return _reject("cooldown")
    var free := -1
    var candidate := -1
    var same := 0
    var ordinary := 0
    for i in _slots.size():
        var s := _slots[i]
        if s.is_empty() or s.end<=now_ms:
            if free<0:
                free=i
            continue
        if s.cue==cue:
            same+=1
        if s.priority<3:
            ordinary+=1
        if s.priority>=priority:
            continue
        if candidate==-1 or s.priority<_slots[candidate].priority or (s.priority==_slots[candidate].priority and s.serial<_slots[candidate].serial):
            candidate=i
    if group_cap>0 and same>=group_cap:
        return _reject("group_cap")
    var reserved := priority<3 and ordinary>=_slots.size()-_reserve
    var slot := candidate if reserved or free<0 else free
    if slot<0:
        return _reject("reserve" if reserved else "capacity")
    var stolen := "" if slot==free else str(_slots[slot].cue)
    _serial+=1
    _slots[slot]={"cue":cue,"priority":priority,"end":now_ms+duration_ms,"serial":_serial}
    _cooldowns[cue]=now_ms+cooldown_ms
    return {"accepted":true,"voice":slot,"serial":_serial,"stolen":stolen,"reason":"play" if stolen.is_empty() else "steal"}

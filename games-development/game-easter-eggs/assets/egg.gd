extends RefCounted
# Match a contiguous sequence of relevant tokens, retaining overlapping prefixes.
var _pattern: Array = []
var _recent: Array = []
var _last := -1
var discovered := false

func _init(tokens: Array, previously_found: bool = false):
    discovered = previously_found
    for token in tokens:
        if not token is String or token.is_empty():
            _pattern.clear()
            return
        _pattern.append(token)

func interrupt() -> void:
    _recent.clear()

func progress() -> int:
    return _recent.size()

func feed(serial: int, token: String) -> bool:
    if discovered or _pattern.is_empty() or serial <= _last:
        return false
    _last = serial
    _recent.append(token)
    while not _recent.is_empty() and _recent != _pattern.slice(0,_recent.size()):
        _recent.pop_front()
    discovered = _recent == _pattern
    return discovered

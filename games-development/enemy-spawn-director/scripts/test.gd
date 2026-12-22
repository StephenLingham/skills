extends SceneTree
const Director = preload("../assets/director.gd")

func _initialize() -> void:
	var cards := [{"id":"light","cost":1,"weight":6.0},{"id":"heavy","cost":6,"weight":1.0}]
	var yes := func(_card): return true
	var no := func(_card): return false
	var d = Director.new(19)
	assert(d.advance(0.5,0,0,cards,no).is_empty())
	assert(d.credits == 2.0)
	assert(d.advance(0.5,0,0,cards,yes).size() == 3)
	assert(d.credits == 1.0)
	assert(d.advance(100,18,0,cards,yes).is_empty())
	assert(d.credits == 16.0)
	assert(d.advance(1,0,24,cards,yes).is_empty())
	assert(d.advance(1,0,23,cards,yes) == ["light"])
	assert(d.advance(1,17,0,cards,yes).size() == 1)
	var a = Director.new(9)
	var b = Director.new(9)
	for i in 100:
		assert(a.advance(2,0,0,cards,yes) == b.advance(2,0,0,cards,yes))
	print("director checks passed")
	quit()

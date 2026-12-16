class Robot:
	var name = null
	var _rng: RandomNumberGenerator

	func _init(rng: RandomNumberGenerator):
		_rng = rng
		reset()

	func _randl(): return char(_rng.randi_range(ord("A"), ord("Z")))

	func reset():
		name = "%s%s%s" % [_randl(), _randl(), randi_range(100, 999)]

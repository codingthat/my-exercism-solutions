class CircularBuffer:
	var b = []
	var cap = 0
	var oldest = -1
	var next = 0

	func _init(capacity):
		cap = capacity
		b.clear()
		b.resize(cap)
		oldest = -1
		next = 0

	func write(value):
		if next == oldest: return false
		if oldest == -1: oldest = next
		b[next] = value
		next += 1
		if next == cap: next = 0
		return true

	func read():
		var removed = b[oldest]
		b[oldest] = null
		oldest += 1
		if oldest == cap: oldest = 0
		if b[oldest] == null: oldest = -1
		return removed

	func overwrite(value):
		if b[next] == null:
			write(value)
			return
		if oldest == -1: oldest = next
		b[oldest] = value
		oldest += 1
		if oldest == cap: oldest = 0

	func clear():
		_init(cap)

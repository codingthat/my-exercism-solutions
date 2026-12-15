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

	func write(value):
		if next == oldest: return false
		if oldest == -1: oldest = next
		b[next] = value
		next = (next + 1) % cap
		return true

	func read():
		var removed = b[oldest]
		b[oldest] = null
		oldest = (oldest + 1) % cap
		if b[oldest] == null: oldest = -1
		return removed

	func overwrite(value):
		if b[next] == null:
			write(value)
			return
		if oldest == -1: oldest = next
		b[oldest] = value
		oldest = (oldest + 1) % cap

	func clear():
		_init(cap)

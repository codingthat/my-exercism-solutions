class Set:
	var s = {}

	func _init(elements = []):
		for e in elements: s[e] = 1

	func empty():
		return s == {}

	func contains(element):
		return s.has(element)

	func subset(other):
		if other.s.size() < s.size(): return false
		for e in s.keys(): if !other.s.has(e): return false
		return true

	func disjoint(other):
		for e in other.s.keys(): if s.has(e): return false
		return true

	func equal(other):
		return s == other.s

	func add(element):
		s[element] = 1
		return self

	func intersection(other):
		var out = Set.new()
		for e in other.s.keys(): if s.has(e): out.add(e)
		return out

	func difference(other):
		var out = Set.new()
		for e in s.keys(): if !other.s.has(e): out.add(e)
		return out

	func union(other):
		var out = Set.new()
		for e in s.keys(): out.add(e)
		for e in other.s.keys(): out.add(e)
		return out

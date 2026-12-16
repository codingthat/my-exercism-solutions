class LinkedList:
	class LLNode:
		var next: LLNode
		var value: int
		func _init(val: int): value = val
	var _count = 0
	var _head: LLNode

	func _init(values: Array):
		var prev = null
		while values:
			var v = values.pop_back()
			var n = LLNode.new(v)
			if prev: prev.next = n
			else: _head = n
			prev = n
			_count += 1

	func count():
		return _count

	func push(value):
		var n = LLNode.new(value)
		if _head:
			n.next = _head
			_head = n
		else: _head = n
		_count += 1

	func peek():
		if _head: return _head.value
		return null

	func pop():
		var out = null
		if _head:
			out = _head.value
			if _head.next: _head = _head.next
			_count -= 1
		return out

	func to_list():
		var out = []
		var cur = _head
		while cur:
			out.append(cur.value)
			cur = cur.next
		out.reverse()
		return out

	func reverse():
		if not _head: return
		var a = null
		var b = _head
		while b:
			var c = b.next
			b.next = a
			if c:
				a = b
				b = c
			else:
				_head = b
				b = null

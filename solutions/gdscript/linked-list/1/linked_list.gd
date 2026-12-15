class LinkedList:
	var head
	var tail

	func node(value): return {"value": value, "prev": null, "next": null}

	func push(value):
		var n = node(value)
		if head == null:
			head = n
			tail = head
		else:
			n.prev = tail
			tail.next = n
			tail = n

	func unshift(value):
		var n = node(value)
		if head == null: push(value)
		else:
			n.next = head
			head.prev = n
			head = n

	func delete(value):
		var cur = head
		printt("cur", "head", "")
		while cur != null:
			if cur.value == value:
				if cur.prev != null: cur.prev.next = cur.next
				else: head = cur.next
				if cur.next != null: cur.next.prev = cur.prev
				else: tail = cur.prev
				break
			cur = cur.next

	func pop():
		var out = tail.value
		if tail == head:
			head = null
			tail = null
		else:
			tail.prev.next = null
			tail = tail.prev
		return out
		

	func shift():
		if tail == head: return pop()
		var out = head.value
		head.next.prev = null
		head = head.next
		return out

	func count():
		var out = 0
		var cur = head
		while cur != null:
			out += 1
			cur = cur.next
		return out

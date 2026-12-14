class Cipher:
	const ORD_A = ord("a")
	const ORD_Z = ord("z")
	var key = ""
	var forward_nums = []
	var reverse_nums = []

	func _init(new_key = null):
		if new_key == null:
			for i in range(100):
				var new_num = randi_range(ORD_A, ORD_Z)
				key += char(new_num)
		else:
			key = new_key
		forward_nums = Array(key.split("")).map(ord).map(func(num): return num - ORD_A)
		reverse_nums = forward_nums.map(func(num): return 26 - num)

	func add(text: String, reverse: bool):
		var out = ""
		var key_pos = 0
		for c in text:
			var maybe = ord(c) + (reverse_nums if reverse else forward_nums)[key_pos]
			if maybe > ORD_Z: out += char(maybe - 26)
			else: out += char(maybe)
			key_pos += 1
			if key_pos == forward_nums.size(): key_pos = 0
		return out

	func encode(plaintext): return add(plaintext, false)
	func decode(ciphertext): return add(ciphertext, true)

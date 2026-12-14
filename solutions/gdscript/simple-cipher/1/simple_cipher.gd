class Cipher:
	var key = ""
	var key_ords = []

	func _init(new_key = null):
		if new_key == null:
			for i in range(100):
				var new_ord = randi_range(97, 122)
				key_ords.append(new_ord)
				key += char(new_ord)
		else:
			key = new_key
			key_ords = Array(new_key.split("")).map(ord)

	func add(text: String, reverse: bool):
		var out = ""
		var key_pos = 0
		for c in text:
			var letnum = ord(c) - 97
			if reverse:
				var maybe = letnum - (key_ords[key_pos] - 97)
				if maybe < 0: out += char(maybe + 123)
				else: out += char(maybe + 97)
			else:
				var maybe = letnum + key_ords[key_pos]
				if maybe > 122: out += char(maybe - 26)
				else: out += char(maybe)
			key_pos += 1
			if key_pos == key_ords.size(): key_pos = 0
		return out

	func encode(plaintext):
		return add(plaintext, false)

	func decode(ciphertext):
		return add(ciphertext, true)

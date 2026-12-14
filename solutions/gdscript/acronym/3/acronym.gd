func abbreviate(phrase: String) -> String:
	var out = ""
	var take_next = true
	for c in phrase:
		var ord_c = ord(c)
		if take_next:
			if ord_c >= 65 and ord_c <= 90:
				out += c
				take_next = false
			elif ord_c >= 97 and ord_c <= 122:
				out += String.chr(ord_c - 32)
				take_next = false
		elif c == " " or c == "-":
			take_next = true
	return out

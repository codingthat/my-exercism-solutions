func abbreviate(phrase: String) -> String:
	print(ord("a"), ord("z"))
	var out = ""
	var take_next = true
	for c in phrase:
		var ord_c = ord(c)
		if ord_c >= 65 and ord_c <= 90:
			out += c
	return out

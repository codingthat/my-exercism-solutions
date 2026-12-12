func clean(number: String):
	var out = ""
	for c in number:
		if ord(c) >= 48 and ord(c) <= 57:
			if out.length() in [0, 3]:
				if ord(c) >= 50: out += c
			else: out += c
	if out.length() != 10: return null
	return out

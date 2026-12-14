func abbreviate(phrase: String) -> String:
	var out = ""
	var words = phrase.to_upper().replace_char(ord("-"), ord(" ")).split(" ")
	for word in words:
		for c in word:
			if ord(c) >= 65 and ord(c) <= 90:
				out += c
				break
	return out

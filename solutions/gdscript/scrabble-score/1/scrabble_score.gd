func score(word: String):
	var out = 0
	for c in word.to_upper():
		match c:
			"A", "E", "I", "O", "U", "L", "N", "R", "S", "T": out += 1
			"D", "G": out += 2
			"B", "C", "M", "P": out += 3
			"F", "H", "V", "W", "Y": out += 4
			"K": out += 5
			"J", "X": out += 8
			"Q", "Z": out += 10
	return out
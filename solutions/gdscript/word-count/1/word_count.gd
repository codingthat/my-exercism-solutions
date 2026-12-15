func count_words(sentence: String):
	var out: Dictionary[String, int] = {}
	var word = ""
	var add_word = func(word: String) -> void:
		if word.right(1) == "'": word = word.left(-1)
		if word == "": return
		word = word.to_lower()
		if out.has(word): out[word] += 1
		else: out[word] = 1
	const ORD_LA = ord("a")
	const ORD_LZ = ord("z")
	const ORD_A = ord("A")
	const ORD_Z = ord("Z")
	const ORD_0 = ord("0")
	const ORD_9 = ord("9")
	for c in sentence:
		var ord_c = ord(c)
		if (ORD_LA <= ord_c and ord_c <= ORD_LZ) or \
			(ORD_A <= ord_c and ord_c <= ORD_Z) or \
			(ORD_0 <= ord_c and ord_c <= ORD_9):
				word += c
		elif word == "":
			continue
		else:
			if c == "'":
				word += c
			else:
				add_word.call(word)
				word = ""
	add_word.call(word)
	return out

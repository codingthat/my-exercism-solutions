func verse(n: int) -> String:
	const animals = [
		["fly", ""],
		["spider", "It wriggled and jiggled and tickled inside her.\n"],
		["bird", "How absurd to swallow a bird!\n"],
		["cat", "Imagine that, to swallow a cat!\n"],
		["dog", "What a hog, to swallow a dog!\n"],
		["goat", "Just opened her throat and swallowed a goat!\n"],
		["cow", "I don't know how she swallowed a cow!\n"],
		["horse", ""]
	]
	var out = "I know an old lady who swallowed a %s.\n" % [animals[n - 1][0]]
	out += animals[n - 1][1]
	if n > 1 and n < 8:
		if n > 3:
			for i in range(n - 3):
				out += "She swallowed the %s to catch the %s.\n" % [animals[n - 1 - i][0], animals[n - 2 - i][0]]
		if n > 2:
			out += "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.\n"
		out += "She swallowed the spider to catch the fly.\n"
	if n < 8: out += "I don't know why she swallowed the fly. Perhaps she'll die."
	else: out += "She's dead, of course!"
	return out

func recite(start_verse: int, end_verse: int) -> String:
	var out: Array[String] = []
	for i in range(end_verse - start_verse + 1):
		out.append(verse(start_verse + i))
	return "\n\n".join(out)

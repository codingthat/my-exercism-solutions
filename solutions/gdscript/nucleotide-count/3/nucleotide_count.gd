func nucleotide_counts(strand):
	var out: Dictionary[String, int] = {"A": 0, "C": 0, "G": 0, "T": 0}
	for letter in strand:
		if letter not in out: return null
		out[letter] += 1
	return out
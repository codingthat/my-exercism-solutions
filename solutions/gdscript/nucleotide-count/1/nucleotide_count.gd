func nucleotide_counts(strand):
	var out: Dictionary[String, int] = {"A": 0, "C": 0, "G": 0, "T": 0}
	for letter in strand:
		if letter in ["A", "C", "G", "T"]: out[letter.to_lower()] += 1
		else: return null
	return out
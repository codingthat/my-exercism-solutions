func find_anagram(word, candidates):
	var out: Array[String] = []
	var word_counts: Dictionary[String, int] = {}
	for i in range(word.length()):
		word[i] = word[i].to_lower()
		word_counts[word[i]] = word_counts.get(word[i], 0) + 1

	for candidate in candidates:
		if candidate.length() != word.length(): continue
		var is_identical = true
		var candidate_counts: Dictionary[String, int] = {}
		for i in range(word.length()):
			var lower = candidate[i].to_lower()
			if word[i] != lower: is_identical = false
			candidate_counts[lower] = candidate_counts.get(lower, 0) + 1
		if word_counts == candidate_counts and not is_identical:
			out.push_back(candidate)
	return out
func distance(strand1: String, strand2: String) -> int:
	if strand1.length() != strand2.length(): return ERR_INVALID_PARAMETER
	var total: int = 0
	for i in range(strand1.length()):
		if strand1[i] != strand2[i]: total += 1
	return total
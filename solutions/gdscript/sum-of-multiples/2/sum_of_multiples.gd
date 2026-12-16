func sum(factors: Array, limit: int):
	var out = 0
	var include = {}
	for f in factors:
		for m in range(f, limit, f): include[m] = true
	for k in include.keys(): out += k
	return out
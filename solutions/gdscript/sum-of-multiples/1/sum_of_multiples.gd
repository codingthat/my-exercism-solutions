func sum(factors: Array, limit: int):
	var out = 0
	var include = []
	include.resize(limit)
	include.fill(false)
	for f in factors:
		if f == 0: continue
		var m = f
		while m < limit:
			include[m] = true
			m += f
	for i in range(limit):
		if include[i]: out += i
	return out
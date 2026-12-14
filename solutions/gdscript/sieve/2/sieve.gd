func primes(limit: int):
	var out: Array[int] = []
	for n in range(2, limit + 1):
		out.append(n)
	for i in out:
		if i > int(sqrt(limit)) + 1: break
		if i == -1: continue
		var mult = i + i
		while mult <= limit:
			out[mult - 2] = -1
			mult += i
	return out.filter(func(i): return i != -1)

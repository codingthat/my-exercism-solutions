func combinations(sum, size, exclude):
	var out = []
	var include = []
	for i in range(1, 10):
		if i > sum: break
		if i in exclude: continue
		include.append(i)
	var n = 2 ** size - 1
	var last_n = 2 ** include.size() - 2 ** (include.size() - size)
	while n <= last_n:
		var sum_from_n = 0
		var combination = []
		for i in range(include.size()):
			if (n >> i) & 1:
				combination.append(include[i])
				sum_from_n += include[i]
		if sum_from_n == sum: out.append(combination)
		# use Gosper's hack to generate the next bitstring with the same popcount
		var c = n & -n
		var r = n + c
		n = (((r ^ n) >> 2) / c) | r
	return out

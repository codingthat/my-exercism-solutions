func triplets_with_sum(number):
	var out = []
	for m in range(2, 200):
		if 2 * m * (m + 1) > number: break
		for n in range(1, m):
			var a = m * m - n * n
			var b = 2 * m * n
			var c = m * m + n * n
			var sum = a + b + c
			if not number % sum:
				var k = number / sum
				a *= k
				b *= k
				c *= k
				var candidate = [a, b, c]
				candidate.sort()
				if candidate not in out: out.append(candidate)
	out.sort()
	return out

func factors(number: int) -> Array:
	var acc: Array[int] = []
	var remaining = number
	var cur = 2
	while remaining > 1:
		if remaining % cur == 0:
			acc.append(cur)
			remaining /= cur
		else:
			cur += 1
	return acc

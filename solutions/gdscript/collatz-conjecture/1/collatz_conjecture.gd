func steps(number: int):
	if number < 1: return ERR_INVALID_PARAMETER
	var i = 0
	var cur = number
	while cur > 1:
		i += 1
		if cur % 2 == 0: cur >>= 1
		else: cur = cur * 3 + 1
	return i
func square_root(number: int):
	var lower = 1
	var upper = number / 2 + 1
	while lower != upper - 1:
		var mid = (lower + upper) / 2
		var sq = mid * mid
		if sq == number: return mid
		if sq < number: lower = mid
		else: upper = mid
	return lower
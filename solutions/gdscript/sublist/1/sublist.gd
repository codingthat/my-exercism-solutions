func sublist(list_one: Array, list_two: Array) -> String:
	var one_size = list_one.size()
	var two_size = list_two.size()
	if one_size == two_size:
		for i in range(one_size):
			if list_one[i] != list_two[i]: return "unequal"
		return "equal"
	else:
		if one_size > two_size:
			if superlist(list_one, list_two): return "superlist"
		else:
			if superlist(list_two, list_one): return "sublist"
		return "unequal"

func superlist(bigger: Array, smaller: Array) -> bool:
	var smaller_size = smaller.size()
	if smaller_size == 0: return true
	var bigger_size = bigger.size()
	var match_size = 0
	for i in range(bigger_size):
		for j in range(smaller_size):
			if bigger[i + j] != smaller[j]: break
			match_size = j + 1
		if match_size == smaller_size: return true
	return false
func classify(number: int):
	if number < 1: return null
	if number == 1: return "deficient"
	var aliquot = 1;
	var root = sqrt(number)
	for n in range(2, int(root) + 1):
		if number % n == 0:
			aliquot += n + (number / n if n != root else 0)
			if aliquot > number: return "abundant"
		if n == int(number / 2):
			if aliquot == 1: return "deficient"
	if aliquot == number: return "perfect"
	return "deficient"

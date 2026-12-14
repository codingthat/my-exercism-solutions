func classify(number: int):
	if number < 1: return null
	if number == 1: return "deficient"
	var aliquot = 1;
	for n in range(2, number):
		if number % n == 0:
			aliquot += n
			if aliquot > number: return "abundant"
		if n == int(number / 2):
			if aliquot == 1: return "deficient"
	if aliquot == number: return "perfect"
	return "deficient"

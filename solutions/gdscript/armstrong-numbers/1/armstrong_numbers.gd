func is_armstrong_number(number):
	var sum = 0
	var chars = str(number)
	var digit_count = chars.length()	
	for c in chars:
		var d = int(c)
		sum += d ** digit_count
	return sum == number

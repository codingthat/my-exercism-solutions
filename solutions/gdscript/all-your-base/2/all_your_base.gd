func rebase(input_base, digits: Array, output_base):
	if input_base < 2 or output_base < 2: return null
	var dec = 0
	if input_base == 10: dec = int("".join(digits))
	else:
		for i in range(digits.size()):
			var d = int(digits.pop_back())
			if d < 0 or d >= input_base: return null
			dec = dec * input_base + d
	if output_base == 10: return Array(str(dec).split("")).map(func(s): return int(s))
	if dec == 0: return [0]
	var out: Array[int] = []
	var e = 1
	while dec > 0:
		var rem = dec % (output_base ** e)
		out.append(rem)
		dec /= output_base
	out.reverse()
	return out
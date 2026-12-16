func decode(string):
	var out = ""
	var num = ""
	const ORD_0 = ord("0")
	const ORD_9 = ord("9")
	for c in string:
		var ord_c = ord(c)
		if ORD_0 <= ord_c and ord_c <= ORD_9:
			if num == "": num = c
			else: num += c
		else:
			if num == "": out += c
			else:
				out += c.repeat(int(num))
				num = ""
	return out

func encode(string):
	var out = ""
	var num = 0
	var prev = ""
	for c in string:
		if c == prev:
			num += 1
		elif prev != "":
			if num:
				out += str(num + 1)
				num = 0
			out += prev
		prev = c
	if num: out += str(num + 1)
	return out + prev

func encode(numbers: Array):
	var out = []
	for n in numbers:
		var bin = String.num_uint64(n, 2)
		var v = []
		while bin:
			var byte = bin.right(7)
			bin = bin.left(-7)
			byte = byte.lpad(7, "0")
			byte = byte.insert(0, "1" if v else "0")
			v.append(byte.bin_to_int())
		v.reverse()
		out.append_array(v)
	return out

func decode(encoded: Array):
	var out = []
	var n = []
	for e in encoded:
		if e > 127:
			n.append(String.num_uint64(e - 128, 2).lpad(7, "0"))
			continue
		n.append(String.num_uint64(e, 2).lpad(7, "0"))
		out.append("".join(n).bin_to_int())
		n = []
	if n: return null
	return out

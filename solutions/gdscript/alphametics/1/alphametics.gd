func solve(puzzle):
	const ORD_A = ord("A")
	const ORD_Z = ord("Z")
	var out: Dictionary[String, int] = {}
	var leading: Dictionary[String, bool] = {}
	var terms: Dictionary[String, int] = {}
	var next_term = ""
	for c in puzzle:
		if ord(c) >= ORD_A and ord(c) <= ORD_Z:
			next_term += c
		elif c in "+=" and next_term != "":
			if not terms.has(next_term): terms[next_term] = 1
			else: terms[next_term] += 1
			next_term = ""
	terms[next_term] = -1
	for term in terms:
		if term.length() > 1: leading[term[0]] = true
	var all = "".join(terms.keys())
	for c in all:
		if not leading.has(c):
			out[c] = 0 # ensure valid first guess
			break
	for c in all:
		if not out.has(c): out[c] = out.size()
	if out.size() > 10: return null
	var keys = out.keys()
	var used = []
	while true:
		var sum_of_terms = 0
		for term in terms.keys():
			var term_value = 0
			var term_length = term.length()
			for i in range(term_length): term_value += out[term[i]] * 10 ** (term_length - i - 1)
			sum_of_terms += terms[term] * term_value
		if sum_of_terms == 0: break
		var got_next = false
		for i in range(keys.size() - 1, -1, -1):
			used = []
			used.resize(10)
			used.fill(false)
			for j in range(i):
				used[out[keys[j]]] = true
			for digit in range(out[keys[i]] + 1, 10):
				if used[digit]:
					continue
				out[keys[i]] = digit
				used[digit] = true
				for j in range(i + 1, keys.size()):
					for d in range(1 if leading.has(keys[j]) else 0, 10):
						if not used[d]:
							out[keys[j]] = d
							used[d] = true
							break
				got_next = true
				break
			if got_next:
				break
		if not got_next:
			return null
	return out

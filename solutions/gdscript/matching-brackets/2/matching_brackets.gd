func is_paired(data: String) -> bool:
	const END_TO_START = {"]": "[", "}": "{", ")": "("}
	var stack: Array[String] = []
	for c in data:
		if c in END_TO_START.values():
			stack.push_back(c)
		elif c in END_TO_START:
			if not stack or END_TO_START[c] != stack.pop_back(): return false
	return not stack
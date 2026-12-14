func is_paired(data: String) -> bool:
	const END_TO_START = {"]": "[", "}": "{", ")": "("}
	var stack: Array[String] = []
	for c in data:
		if c in "[{(":
			stack.push_back(c)
			continue
		if c in END_TO_START:
			if stack.size() == 0: return false
			if END_TO_START[c] == stack[stack.size() - 1]:
				stack.pop_back()
				continue
			return false
	return stack.size() == 0
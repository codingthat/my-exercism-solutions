func measure(one: int, two: int, goal: int, start: String):
	if goal > one and goal > two: return null
	var state = ["fill_" + "a" if start == "one" else "b", 0, 0]
	if start == "one": state[1] = one
	else: state[2] = two
	var history = [state]
	var forward = true
	var moves = {
		"pour_a": func(a, b): return [max(0, b + a - two), min(b + a, two)],
		"pour_b": func(a, b): return [min(a + b, one), max(0, a + b - one)],
		"empty_a": func(_a, b): return [0, b],
		"empty_b": func(a, _b): return [a, 0],
		"fill_a": func(_a, b): return [one, b],
		"fill_b": func(a, _b): return [a, two],
	}
	var valid = func(s):
		if not s[1] and not s[2]: return false
		if s[1] > one or s[2] > two: return false
		if start == "one" and s[1] == 0 and s[2] == two: return false
		if start == "two" and s[2] == 0 and s[1] == one: return false
		for h in history:
			if h[1] == s[1] and h[2] == s[2]: return false
		return true
	while goal not in [state[1], state[2]] and history.size() < 30:
		if forward:
			forward = false
			var options = []
			for move in moves.keys():
				var attempt = moves[move].call(state[1], state[2])
				var new_hist = [move, attempt[0], attempt[1]]
				if attempt != state.slice(1) and valid.call(new_hist):
					if goal in new_hist:
						options = [new_hist]
						break
					options.append(new_hist)
			if options:
				state = options[0]
				history.append(options[0])
				forward = true
		else:
			var redoing = history.pop_back()
			while redoing and redoing[0] == "fill_b": redoing = history.pop_back()
			if history.size() < 2: return null
			state = redoing
			var passed = false
			var options = []
			for move in moves.keys():
				if move == redoing[0]:
					passed = true
				elif passed:
					var attempt = moves[move].call(state[1], state[2])
					var new_hist = [move, attempt[0], attempt[1]]
					if attempt != state.slice(1) and valid.call(new_hist):
						if goal in new_hist:
							options = [new_hist]
							break
						options.append(new_hist)
			if options:
				state = options[0]
				history.append(options[0])
				forward = true
	return {
		"moves": history.size(),
		"goal_bucket": "one" if goal == state[1] else "two",
		"other_bucket": state[1] if goal == state[2] else state[2],
	}

func annotate(garden: Array) -> Array:
	var out = garden.duplicate()
	var rows = garden.size()
	var cols = garden[0].length() if rows else 0
	var at = func(r, c): return out[r].substr(c, 1)
	var inc = func(r, c):
		var prev = at.call(r, c)
		if prev == '*': return
		out[r] = out[r].left(c) + str(int(prev) + 1) + out[r].right(cols - c - 1)
	for r in range(rows):
		for c in range(cols):
			if at.call(r, c) == '*':
				if r > 0:
					if c > 0: inc.call(r - 1, c - 1)
					inc.call(r - 1, c)
					if c < cols - 1: inc.call(r - 1, c + 1)
				if c > 0: inc.call(r, c - 1)
				if c < cols - 1: inc.call(r, c + 1)
				if r < rows - 1:
					if c > 0: inc.call(r + 1, c - 1)
					inc.call(r + 1, c)
					if c < cols - 1: inc.call(r + 1, c + 1)
	return out

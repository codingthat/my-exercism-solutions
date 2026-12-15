func tick(matrix) -> Array[Array]:
	if matrix == []: return []
	var out: Array[Array] = []
	var rows = matrix.size()
	for i in matrix: out.append([])
	var cols = matrix[0].size()
	for r in range(rows):
		for c in range(cols):
			var neighbours = 0
			var checked = 0
			while checked < 8 and neighbours < 4:
				match checked:
					0 when r > 0 and c > 0 and matrix[r - 1][c - 1]: neighbours += 1
					1 when r > 0 and matrix[r - 1][c]: neighbours += 1
					2 when r > 0 and c < cols - 1 and matrix[r - 1][c + 1]: neighbours += 1
					3 when c > 0 and matrix[r][c - 1]: neighbours += 1
					4 when c < cols - 1 and matrix[r][c + 1]: neighbours += 1
					5 when r < rows - 1 and c > 0 and matrix[r + 1][c - 1]: neighbours += 1
					6 when r < rows - 1 and matrix[r + 1][c]: neighbours += 1
					7 when r < rows - 1 and c < cols - 1 and matrix[r + 1][c + 1]: neighbours += 1
				checked += 1
			if neighbours == 3 or matrix[r][c] and neighbours == 2:
				out[r].append(1)
			else: out[r].append(0)
	return out

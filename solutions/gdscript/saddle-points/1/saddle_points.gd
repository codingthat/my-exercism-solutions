func saddle_points(matrix) -> Array[Array]:
	var out: Array[Array] = []
	var row_count = matrix.size()
	var col_count = matrix[0].size()
	var col_mins = []
	col_mins.resize(col_count)
	for row_num in range(row_count):
		var row = matrix[row_num]
		var row_max = row.max()
		for col_num in range(col_count):
			if row[col_num] != row_max: continue
			if col_mins[col_num] == null: # then calc + cache:
				var col_min = row_max
				for r in matrix:
					if r[col_num] < col_min:
						col_min = r[col_num]
				col_mins[col_num] = col_min
			if row_max > col_mins[col_num]: continue
			out.append([row_num + 1, col_num + 1])
	return out

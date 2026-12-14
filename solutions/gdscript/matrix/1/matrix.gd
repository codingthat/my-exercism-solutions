class Matrix:
	var rows: Array[Array] = [];
	func _init(string):
		var row_strings = string.split("\n")
		for row_string in row_strings:
			var cell_strings = row_string.split(" ")
			var r: Array[int] = []
			for cell_string in cell_strings:
				r.append(cell_string.to_int())
			rows.append(r)

	func row(number):
		return rows[number - 1]

	func column(number):
		var out: Array[int] = []
		for r in rows:
			out.append(r[number - 1])
		return out

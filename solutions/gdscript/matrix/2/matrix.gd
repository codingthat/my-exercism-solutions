class Matrix:
	var rows = []; # can't type as Array[Array] because map() returns an untyped Array
	func _init(string):
		rows = Array(string.split("\n")).map(func(row_string: String) -> Array[int]:
			return Array(row_string.split(" ")).map(func(cell_string: String) -> int:
				return int(cell_string)
			)
		)

	func row(number):
		return rows[number - 1]

	func column(number):
		var out: Array[int] = []
		for r in rows:
			out.append(r[number - 1])
		return out

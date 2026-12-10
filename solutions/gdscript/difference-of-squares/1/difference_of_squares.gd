func sum_of_squares(num: int) -> int:
	return (2 * num ** 3 + 3 * num * num + num) / 6


func square_of_sum(num: int) -> int:
	return (num * (num + 1) / 2) ** 2


func difference_of_squares(num: int) -> int:
	return num * (num - 1) * (num + 1) * (3 * num + 2) / 12

func square(num: int):
	if num < 1 or num > 63: return null
	return 2 ** (num - 1)

func total():
	return 9223372036854775807
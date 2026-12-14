func commands(number: int) -> Array[String]:
	var out: Array[String] = []
	if number % 2 == 1: out.append("wink")
	if (number >> 1) % 2 == 1: out.append("double blink")
	if (number >> 2) % 2 == 1: out.append("close your eyes")
	if (number >> 3) % 2 == 1: out.append("jump")
	if (number >> 4) % 2 == 1: out.reverse()
	return out

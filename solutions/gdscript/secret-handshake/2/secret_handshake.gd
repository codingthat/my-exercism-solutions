func commands(number: int) -> Array[String]:
	const COMMANDS = ["wink", "double blink", "close your eyes", "jump"]
	var out: Array[String] = []
	var total = COMMANDS.size()
	for c in range(total): if number & 2 ** c: out.append(COMMANDS[c])
	if number & 2 ** total: out.reverse()
	return out

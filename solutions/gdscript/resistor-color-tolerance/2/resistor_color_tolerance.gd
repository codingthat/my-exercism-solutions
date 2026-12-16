func label_decoder(colors):
	if colors == ["black"]: return "0 ohms"
	const MAPPING = {
		"black": 0,
		"brown": 1,
		"red": 2,
		"orange": 3,
		"yellow": 4,
		"green": 5,
		"blue": 6,
		"violet": 7,
		"grey": 8,
		"white": 9,
	}
	const PREFIXES = [
		"",
		"kilo",
		"mega",
		"giga",
	]
	const TOLERANCES = {
		"grey": 0.05,
		"violet": 0.10,
		"blue": 0.25,
		"green": 0.5,
		"brown": 1,
		"red": 2,
		"gold": 5,
		"silver": 10,
	}

	var ohms: float = \
		(MAPPING[colors[0]] * 10 + MAPPING[colors[1]]) * 10 ** MAPPING[colors[2]] \
			if colors.size() == 4 \
			else \
		(MAPPING[colors[0]] * 100 + MAPPING[colors[1]] * 10 + MAPPING[colors[2]]) \
																									 * 10 ** MAPPING[colors[3]]

	var kilolevel = 0
	while ohms >= 1000:
		kilolevel += 1
		ohms = ohms / 1000

	var out = str(int(ohms)) if roundf(ohms) == ohms else str(ohms)
	return "%s %sohms ±%s%%" % [out, PREFIXES[kilolevel], TOLERANCES[colors.back()]]

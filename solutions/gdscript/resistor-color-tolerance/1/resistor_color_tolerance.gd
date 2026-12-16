func label_decoder(colors):
	if colors == ["black"]: return "0 ohms"
	const mapping = {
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
	const prefixes = [
		"",
		"kilo",
		"mega",
		"giga",
	]
	const tolerances = {
		"grey": 0.05,
		"violet": 0.10,
		"blue": 0.25,
		"green": 0.5,
		"brown": 1,
		"red": 2,
		"gold": 5,
		"silver": 10,
	}

	var ohms: float = (mapping[colors[0]] * 10 + mapping[colors[1]]) * 10 ** mapping[colors[2]] \
		if colors.size() == 4 \
		else (mapping[colors[0]] * 100 + mapping[colors[1]] * 10 + mapping[colors[2]]) * 10 ** mapping[colors[3]]

	var kilolevel = 0
	while ohms >= 1000:
		kilolevel += 1
		ohms = ohms / 1000

	var out = str(int(ohms)) if roundf(ohms) == ohms else str(ohms)
	return "%s %sohms ±%s%%" % [out, prefixes[kilolevel], tolerances[colors.back()]]

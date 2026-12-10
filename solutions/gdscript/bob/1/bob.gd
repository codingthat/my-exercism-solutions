func response(message: String) -> String:
	var silence = true
	var only_caps = true
	var only_lc = true
	var last_char = ""
	for c in message:
		if c not in [" ", "\t", "\n", "\r"]:
			silence = false
			last_char = c
		var code = c.unicode_at(0)
		if code >= 65 and code <= 90:
			only_lc = false
		if code >= 97 and code <= 122:
			only_caps = false
	if silence: return "Fine. Be that way!"
	var yelling = only_caps and not only_lc
	if last_char == "?":
		if yelling: return "Calm down, I know what I'm doing!"
		else: return "Sure."
	elif yelling: return "Whoa, chill out!"
	return "Whatever."
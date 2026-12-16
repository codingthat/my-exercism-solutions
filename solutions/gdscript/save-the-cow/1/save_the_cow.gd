class SaveTheCow:
	var w = ""
	var state = "Ongoing"
	var error = null
	var masked_word = ""
	var remaining_failures = 9
	func _init(word):
		w = word
		masked_word = "_".repeat(w.length())

	func guess(letter):
		if state == "Lose":
			error = "cannot guess after the game is lost"
			return
		if state == "Win":
			error = "cannot guess after the game is won"
			return
		var fail = true
		var win = true
		for i in range(w.length()):
			if letter == w[i] and masked_word[i] != letter:
				masked_word[i] = letter
				fail = false
			if masked_word[i] == "_": win = false
		if win:
			state = "Win"
			return
		if fail: remaining_failures -= 1
		if remaining_failures < 0:
			state = "Lose"
			remaining_failures = 0

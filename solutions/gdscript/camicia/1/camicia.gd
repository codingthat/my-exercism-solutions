func simulate_game(player_a: Array, player_b: Array) -> Dictionary:
	var out = {"status": "", "cards": 0, "tricks": 0}
	var normalize_card = func(c): return "n" if c not in "JQKA" else c
	player_a = player_a.map(normalize_card)
	player_b = player_b.map(normalize_card)
	var normalize_status = func(): return "".join(player_a) + "|" + "".join(player_b)
	var statuses: Array[String] = []
	var pile: Array[String] = []
	var penalty = 0
	const penalties = {"J": 1, "Q": 2, "K": 3, "A": 4}
	var t = {"a": true}
	var deck = func(): return player_a if t.a else player_b
	var trick = func():
		out.tricks += 1
		t.a = !t.a
		deck.call().append_array(pile)
		pile.clear()
	var card = func():
		out.cards += 1
		var next_card = deck.call().pop_front()
		pile.append(next_card)
		return next_card
			
	while out.status == "":
		statuses.append(normalize_status.call())
		if deck.call() == []:
			trick.call()
			out.status = "finished"
		else:
			var next_card = card.call()
			if next_card in "JQKA":
				penalty = penalties[next_card]
				t.a = !t.a
			else:
				if penalty > 0:
					penalty -= 1
					if penalty == 0:
						if deck.call() == []: out.status = "finished"
						trick.call()
						if normalize_status.call() in statuses: out.status = "loop"
				else: t.a = !t.a
	return out

enum {
	YACHT,
	ONES,
	TWOS,
	THREES,
	FOURS,
	FIVES,
	SIXES,
	FULL_HOUSE,
	FOUR_OF_A_KIND,
	LITTLE_STRAIGHT,
	BIG_STRAIGHT,
	CHOICE
}

func sum(dice: Array) -> int: return dice.reduce(func(d, a): return d + a, 0)
func score(dice: Array, category):
	match category:
		ONES, TWOS, THREES, FOURS, FIVES, SIXES: return dice.count(category) * category
		FULL_HOUSE:
			for maybe_three in dice:
				if dice.count(maybe_three) == 3:
					var other = dice[dice.find_custom(func(d): return d != maybe_three)]
					if dice.count(other) != 2: return 0
					return sum(dice)
			return 0
		FOUR_OF_A_KIND:
			for maybe_four in dice:
				if dice.count(maybe_four) >= 4: return 4 * maybe_four
			return 0
		LITTLE_STRAIGHT:
			dice.sort()
			return 30 if dice == range(1, 6) else 0
		BIG_STRAIGHT:
			dice.sort()
			return 30 if dice == range(2, 7) else 0
		CHOICE: return sum(dice)
		YACHT: return 50 if dice.count(dice[0]) == 5 else 0

func gamestate(board):
	var whole = "".join(board)
	var oc = whole.count("O")
	var xc = whole.count("X")
	if oc > xc or xc > oc + 1: return null
	if "XXX" in board:
		if xc == oc + 1 and "OOO" not in board: return "win"
		return null
	if "OOO" in board:
		if oc == xc: return "win"
		return null
	for i in range(3):
		if whole[i] != " " and whole[i] == whole[i + 3] and whole[i] == whole[i + 6]: return "win"
	if whole[0] != " " and whole[0] == whole[4] and whole[0] == whole[8]: return "win"
	if whole[2] != " " and whole[2] == whole[4] and whole[2] == whole[6]: return "win"
	if " " not in whole: return "draw"
	return "ongoing"

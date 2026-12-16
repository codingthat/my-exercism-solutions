func find_sequence(position: Vector2, angle: float, prisms: Array):
	var out = []
	var cur_pos = position
	var cur_angle = angle
	while true:
		var found = []
		for prism in prisms:
			if out and out.back() == prism[0]: continue
			if abs(angle_difference(deg_to_rad(cur_angle), cur_pos.angle_to_point(prism[1]))) <= 0.0001:
				found.append([prism, cur_pos.distance_to(prism[1])])
		if !found: break
		var smallest = null
		for candidate in found:
			if smallest == null or candidate[1] < smallest[1]:
				smallest = candidate
		out.append(smallest[0][0])
		cur_pos = smallest[0][1]
		cur_angle = cur_angle + smallest[0][2]
	return out

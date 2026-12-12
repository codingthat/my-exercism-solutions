func transform(legacy: Dictionary) -> Dictionary:
	var updated: Dictionary
	for point_value in legacy:
		for cap in legacy[point_value]:
			updated[cap.to_lower()] = point_value
	return updated
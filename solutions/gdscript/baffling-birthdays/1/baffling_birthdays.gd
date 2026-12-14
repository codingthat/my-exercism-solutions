func shared_birthday(birthdates: Array) -> bool:
	var found: Dictionary[String, bool] = {}
	var discard_year = func(birthdate: String) -> String:
		return birthdate.substr(5)
	for birthday in birthdates.map(discard_year):
		if found.has(birthday): return true
		found[birthday] = true
	return false


func random_birthdates(count: int) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for i in range(count):
		var unix_time = Time.get_unix_time_from_datetime_dict({
			"year": 1800 + randi_range(0, 110) * 2 + 1, # not truly random but years don't matter much here anyway
		}) + randi_range(0, 364) * 86400
		out.append(Time.get_date_dict_from_unix_time(unix_time))
	return out


func estimated_probability_of_shared_birthday(count):
	return 100 - (0.997260274) ** (count * (count - 1) / 2) * 100

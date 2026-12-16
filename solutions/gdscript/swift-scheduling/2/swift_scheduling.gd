func delivery_date(start: String, description: String):
	var seconds = 0
	var t = Time.get_datetime_dict_from_datetime_string(start, true)
	var recalc = func(t, s = 0):
		return Time.get_datetime_dict_from_unix_time(Time.get_unix_time_from_datetime_dict(t) - s)
	if description == "NOW":
		seconds = 7200
	elif description == "ASAP":
		t.minute = 0
		if t.hour < 13:
			t.hour = 17
		else:
			t.hour = 13
			seconds = 3600 * 24
	elif description == "EOW":
		t.minute = 0
		if t.weekday in [1, 2, 3]:
			t.hour = 17
			seconds = 3600 * 24 * (5 - t.weekday)
		else:
			t.hour = 20
			seconds = 3600 * 24 * (7 - t.weekday)
	elif description.right(1) == "M":
		var m = int(description)
		t.minute = 0
		t.hour = 8
		t.day = 1
		if t.month >= m:
			t.month = m
			t.year += 1
		else: t.month = m
		t = recalc.call(t)
		while t.weekday not in range(1, 6):
			t.day += 1
			t = recalc.call(t)
	elif description.left(1) == "Q":
		var q = int(description)
		t.minute = 0
		t.hour = 8
		t.day = 1
		if t.month <= q * 3:
			if q == 4:
				t.year += 1
				t.month = 1
			else:
				t.month = q * 3 + 1
		else:
			if q == 4:
				t.year += 2
				t.month = 1
			else:
				t.year += 1
				t.month = q * 3 + 1
		t = recalc.call(t, 3600 * 24)
		while t.weekday not in range(1, 6):
			t.day -= 1
			t = recalc.call(t)
	return Time.get_datetime_string_from_unix_time(\
		Time.get_unix_time_from_datetime_dict(t) + seconds, false)

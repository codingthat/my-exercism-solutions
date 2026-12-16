func slices(series: String, slice_length: int):
	if !series or slice_length < 1 or slice_length > series.length(): return null
	var out = []
	for i in range(series.length() - slice_length + 1):
		out.append(series.substr(i, slice_length))
	return out

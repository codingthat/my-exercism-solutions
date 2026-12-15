func prime(nth):
	if nth < 1: return null
	const SMALL = [2, 3, 5, 7, 11]
	if nth <= SMALL.size(): return SMALL[nth - 1]
	return primes_up_to_segmented(estimate_upper_bound(nth))[nth - 1]

func estimate_upper_bound(n):
	return ceili(n * (log(n) + log(log(n))))

func primes_up_to_segmented(n):
	if n < 11: return [2, 3, 5, 7].filter(func(c): return c < n)
	var segsize = ceili(sqrt(n))

	# first run a simple sieve on [2..segsize)
	var is_prime = []
	is_prime.resize(segsize)
	is_prime.fill(true)
	is_prime[0] = false
	is_prime[1] = false
	var max_i = floori(sqrt(segsize - 1))
	if max_i >= 2:
		for i in range(2, max_i):
			if is_prime[i]:
				# mark multiples of i
				for j in range(i * i, segsize - 1, i):
					is_prime[j] = false
	var out = range(2, segsize - 1).filter(func(b): return is_prime[b])

	# now sieve each subsequent segment [segstart, segstart+segsize)
	var segstart = segsize
	while segstart < n:
		out.append_array(sieve_segment(segstart, segsize, n, out))
		segstart += segsize
	return out

# sieve a single segment [segstart, segstart+segsize)
func sieve_segment(segstart, segsize, n, base_primes):
	# boolean list for this segment
	var seg = []
	seg.resize(segsize)
	seg.fill(true)

	var limit = segstart + segsize
	for bp in base_primes:
		# find first multiple of bp in [segstart..)
		var next = segstart
		var rem = segstart % bp
		if rem: next += bp - rem
		# mark off all multiples in this window
		while next < limit:
			seg[next - segstart] = false
			next += bp

	# collect the primes in this segment: odd only, < n
	var out = []
	for i in range(segsize):
		var num = segstart + i
		if num < n and num % 2 and seg[i]: out.append(num)
	return out

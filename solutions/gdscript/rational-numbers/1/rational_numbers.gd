class Rational:
	@export var numer: int
	@export var denom: int

	func _init(n, d):
		numer = n
		denom = d

	func add(other):
		return Rational.new(numer * other.denom + denom * other.numer, denom * other.denom).reduce()

	func sub(other):
		return Rational.new(numer * other.denom - denom * other.numer, denom * other.denom).reduce()

	func mul(other):
		return Rational.new(numer * other.numer, denom * other.denom).reduce()

	func div(other):
		return Rational.new(numer * other.denom, denom * other.numer).reduce()

	func abs():
		return Rational.new(abs(numer), abs(denom))

	func exprational(power):
		if power < 0: return Rational.new(denom ** -power, numer ** -power).reduce()
		return Rational.new(numer ** power, denom ** power).reduce()

	func expreal(base):
		return base ** (float(numer) / denom)

	func reduce():
		if numer == 0:
			denom = 1
			return self
		if numer == denom:
			numer = 1
			denom = 1
			return self
		if denom < 0:
			numer = - numer
			denom = - denom
		var gcd = abs(numer)
		var b = denom
		while b != 0:
			var rem = gcd % b
			gcd = b
			b = rem
		numer /= gcd
		denom /= gcd
		return self

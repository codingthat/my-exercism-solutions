func proteins(strand):
	var out: Array[String] = []
	for i in range(ceil(strand.length() / 3.0)):
		match strand.substr(i * 3, 3):
			"AUG": out.append("Methionine")
			"UUU", "UUC": out.append("Phenylalanine")
			"UUA", "UUG": out.append("Leucine")
			"UCU", "UCC", "UCA", "UCG": out.append("Serine")
			"UAU", "UAC": out.append("Tyrosine")
			"UGU", "UGC": out.append("Cysteine")
			"UGG": out.append("Tryptophan")
			"UAA", "UAG", "UGA": break
			_: return null
	return out

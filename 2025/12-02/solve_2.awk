BEGIN{
	RS = ","
	FS = "-"
	acc = 0
}
{
	for (id = $1 ; id <= $2 ; id += 1) {
		id_length = length(id)
		valid = 1
		for (pattern_length = 1 ; pattern_length < id_length ; pattern_length += 1) {
			if (id_length%pattern_length != 0) {
				continue
			}
			equal = 1
			pattern = substr(id,1,pattern_length)
			for (offset = pattern_length+1 ; offset <= id_length; offset += pattern_length) {
				if (pattern != substr(id,offset,pattern_length)) {
					equal = 0
				}
			}
			if (equal == 1) {
				valid = 0
			}
		}
		if (valid == 0) {
			acc += id
		}
	}
}
END{
	print(acc)
}

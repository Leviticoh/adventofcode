BEGIN{
	RS = ","
	FS = "-"
	acc = 0
}
{
	for (id = $1 ; id <= $2 ; id += 1) {
		id_length = length(id)
		if (id_length%2 != 0) {
			continue
		}
		pattern_length = int(id_length/2)
		if (substr(id,1,pattern_length) == substr(id,pattern_length+1,pattern_length)) {
			acc += id
		}
	}
}
END{
	print(acc)
}

BEGIN{
	acc = 50
	zeros = 0
}
{
#	print("prima eseguita sempre")
	n = $0
	sub("[LR]","",n)
	cycles = int(n/100)
	n = n%100
	zeros += cycles
}
/^L[0-9]*$/{
	accp = acc
	acc -= n
	if (acc < 0) {
		if (accp != 0) {
			zeros += 1
		}
		acc += 100
	}
	if (acc == 0 && accp != 0) {
		zeros += 1
	}
}
/^R[0-9]*$/{
	acc += n
	if (acc >= 100) {
		zeros += 1
		acc -= 100
	}
}
END{
	print(zeros)
}

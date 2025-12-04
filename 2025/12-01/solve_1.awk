BEGIN{
	acc = 50
	zeros = 0
}
{
#	print("prima eseguita sempre")
	n = $0
	sub("[LR]","",n)
}
/^L[0-9]*$/{
#	print("trovata una L")
	acc = (acc-n+100)%100
}
/^R[0-9]*$/{
#	print("trovata una R")
	acc = (acc+n+100)%100
}
{
#	print("seconda eseguita sempre")
	if (acc == 0) {
		zeros += 1
	}
}
END{
	print(zeros)
}

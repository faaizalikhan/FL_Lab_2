scanner: scanner.c main.c
	gcc -o scanner scanner.c main.c -lfl

scanner.c: scanner.l
	flex -o scanner.c scanner.l

clean:
	rm -f scanner scanner.c

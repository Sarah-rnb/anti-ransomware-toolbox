all: cipher decipher findkey

cipher: cipher.o
	gcc cipher.o -o cipher

decipher: decipher.o
	gcc decipher.o -o decipher

findkey: findkey.o
	gcc findkey.o -o findkey

cipher.o: cipher.c
	gcc -c cipher.c

decipher.o: decipher.c
	gcc -c decipher.c

findkey.o: findkey.c
	gcc -c findkey.c

clean:
	rm -f *.o cipher decipher findkey

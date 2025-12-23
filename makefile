all: p352

encrypt.o: encrypt.c
	clang -c encrypt.c -o encrypt.o
checksum.o: checksum.c
	clang -c checksum.c -o checksum.o

libhfsecurity.a: encrypt.o checksum.o
	ar -rcs libhfsecurity.a encrypt.o checksum.o

# .代表當前目錄
p352: p352.c libhfsecurity.a
	clang p352.c -I. -L. -lhfsecurity -o p352
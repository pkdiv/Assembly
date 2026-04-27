as -o program.o program.s
ld -o program.bin program.o
./program.bin
echo $?
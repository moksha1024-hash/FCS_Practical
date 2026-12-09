#!/bin/bash
# Practical 1: GCC stages, time stamps (stat/touch) and make
# Run from inside the Practical_1 folder.

gcc --version

# Compile and run hello program
gcc Practical_1.c -o hello && ./hello; echo

# The four stages one by one
gcc -E Practical_1.c -o hello.i
gcc -S Practical_1.c
gcc -c Practical_1.c
gcc Practical_1.o -o hello2
gcc -Wall Practical_1.c -o hello
ls -l hello.i Practical_1.s Practical_1.o hello2

# Time stamps
echo "time stamp demo" > File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt

# Makefile demo
cd makefile_demo
make
make            # second run: nothing to do
touch add.c
make            # rebuilds only add.o and relinks
./test.exe
make clean

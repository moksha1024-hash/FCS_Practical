#!/bin/bash
# Practical 6: memory status commands (C programs are in the .c files of this folder)
free -h
free -m
vmstat
vmstat 1 3

# Compile the three C programs
gcc -Wall Practical_6.c        -o sbrk_demo   && ./sbrk_demo
gcc -Wall Practical_6_malloc.c -o malloc_demo && ./malloc_demo
gcc -Wall Practical_6_mem.c    -o mem_demo
# For mem_demo run ./mem_demo in one terminal and, in another terminal, at each pause:
#   grep -E 'VmSize|VmRSS' /proc/<PID>/status

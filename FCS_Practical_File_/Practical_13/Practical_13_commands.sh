#!/bin/bash
# Practical 13: System performance monitoring
# top and htop are interactive: press q (top) or F10 (htop) to quit.
# top
# htop        (sudo apt install htop   if missing)
vmstat
vmstat 2 5         # 5 reports, one every 2 seconds
iostat             # sudo apt install sysstat   if missing
iostat 2 3
free -h
top -b -n 1 | head -15     # non-interactive snapshot of top

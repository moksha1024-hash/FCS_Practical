#!/bin/bash
# Practical 3: pwd, cd, mkdir, rmdir
cd ~
mkdir -pvm 755 dir_lab/app/build/logs/2026
ls -R dir_lab
ls -ld dir_lab/app

# pwd -L (logical) and pwd -P (physical) with a symbolic link
ln -sfn /usr/share/doc dir_lab/link_dir
cd dir_lab/link_dir
pwd -L
pwd -P
cd ~

# rmdir fails on a non-empty directory, -p removes the empty chain
rmdir dir_lab/app || echo "rmdir failed: directory not empty (as expected)"
cd dir_lab
rmdir -pv app/build/logs/2026
cd ~
rm -r dir_lab

#!/bin/bash
# Practical 2: Basic Linux commands (navigation, file manipulation, viewing)
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab
echo "Hello Linux" > sample.txt
echo "Second line" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v docs/sample_backup.txt docs/primary.txt
cat -n docs/primary.txt
head /etc/passwd
whereis ls
whatis ls
ls -lah ~/linux_lab
cd ~
rm -r ~/linux_lab

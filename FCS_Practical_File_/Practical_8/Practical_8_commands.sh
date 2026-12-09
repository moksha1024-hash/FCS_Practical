#!/bin/bash
# Practical 8: Basic Linux command line operations
pwd
ls
ls -l
ls -la
cd /tmp && pwd
cd ~

mkdir -p ~/cli_lab/notes ~/cli_lab/data
touch ~/cli_lab/notes/day1.txt ~/cli_lab/notes/day2.txt
ls -R ~/cli_lab

echo "Day 1 notes" > ~/cli_lab/notes/day1.txt
echo "Day 2 notes" > ~/cli_lab/notes/day2.txt
cp ~/cli_lab/notes/day1.txt ~/cli_lab/notes/day1_backup.txt
mv ~/cli_lab/notes/day1_backup.txt ~/cli_lab/data/
mv ~/cli_lab/notes/day2.txt ~/cli_lab/notes/day2_archived.txt
ls -R ~/cli_lab

cat ~/cli_lab/notes/day1.txt
cat -n ~/cli_lab/notes/day2_archived.txt
head -n 5 /etc/passwd
tail -n 5 /etc/passwd
cp --help | head -20
whatis ls

rm ~/cli_lab/notes/*.txt ~/cli_lab/data/*.txt
rmdir ~/cli_lab/data
rm -r ~/cli_lab

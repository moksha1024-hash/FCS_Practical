#!/bin/bash
# Practical 11: commands run on the Google Cloud VM "cloud-lab-vm" (via the SSH button)
pwd
ls
mkdir cloudlab
cd cloudlab
echo "Cloud Computing Lab" > test.txt
cat test.txt
whoami
free -h
df -h
uname -a

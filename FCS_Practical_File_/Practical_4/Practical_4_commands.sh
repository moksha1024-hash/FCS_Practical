#!/bin/bash
# Practical 4: Basic and user status commands
whoami
id
id -un
who -H
tty
uname -a
uname -r
uptime
uptime -p
free -h
hostname
date
date +"%Y-%m-%d %H:%M:%S"
cal
cal -3
help pwd
man -f ls
history 5
# Commands studied but not run in the script (they change the session/system):
#   su - username      (switch user)      sudo -l          (list allowed commands)
#   clear              (clear screen)     sudo reboot      (restart the system)

#!/bin/bash
# Practical 9: GitHub repository and remote synchronisation
# Replace REMOTE_URL with your GitHub repository URL, e.g. https://github.com/username/github-sync-demo.git
# (for a local test: git init --bare ~/remote  and  REMOTE_URL=~/remote)
REMOTE_URL="https://github.com/username/github-sync-demo.git"

# Local repository
mkdir -p ~/github-sync-demo && cd ~/github-sync-demo
git init
echo "# GitHub Sync Demo" > README.md
echo "console.log('sync');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin "$REMOTE_URL"
git remote -v
git push -u origin main        # enter the Personal Access Token when asked for a password

# Clone a second copy, change it and push
cd ~
git clone "$REMOTE_URL" cloned_project
cd cloned_project
git log --oneline
echo "Line added from the clone" >> README.md
git add .
git commit -m "docs: update README from clone"
git push

# Pull the change into the original repository
cd ~/github-sync-demo
git fetch origin
git pull origin main
cat README.md
git log --oneline

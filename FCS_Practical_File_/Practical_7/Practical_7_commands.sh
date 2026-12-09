#!/bin/bash
# Practical 7: Basic Git operations
git --version
# One-time configuration (change to your own name and e-mail)
git config --global user.name "Moksha Jain"
git config --global user.email "your_email@example.com"
git config --global init.defaultBranch main

mkdir -p ~/git_demo && cd ~/git_demo
git init
echo "# Git Demo" > README.md
echo "console.log('Hello');" > app.js
git status
git add README.md
git add .
git status
git commit -m "Initial commit: add README and app.js"
git status
echo "Second line added" >> README.md
git diff
git add .
git commit -m "Update README"
git log
git log --oneline
git log --stat

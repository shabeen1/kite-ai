#!/bin/bash

# 1. Initialize git if needed
if [ ! -d ".git" ]; then
  git init
  git add .
  git commit -m "Initial commit - Kite Quiz"
fi

# 2. Create GitHub repo
echo "Enter your GitHub username:"
read GH_USER
echo "Enter repo name (example: kite-quiz):"
read REPO_NAME

gh repo create $GH_USER/$REPO_NAME --public --source=. --remote=origin --push

# 3. Deploy on Vercel
vercel --prod --confirm

echo "Deployment complete! Your quiz is live."

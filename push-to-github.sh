#!/usr/bin/env bash
# Push "Security AI analyst" to your GitHub as a new public repo.
# 1. Create a new EMPTY public repo on GitHub (no README, no .gitignore).
# 2. Set your handle and repo name below, then run: bash push-to-github.sh

GITHUB_HANDLE="YOUR_GITHUB_USERNAME"   # <-- put your GitHub username here
REPO_NAME="security-ai-analyst"        # <-- change if you want a different repo name

set -e
cd "$(dirname "$0")"

if [[ "$GITHUB_HANDLE" == "YOUR_GITHUB_USERNAME" ]]; then
  echo "Edit this script and set GITHUB_HANDLE to your GitHub username."
  exit 1
fi

if [[ -d .git ]]; then
  echo "This folder already has a .git. Using it."
else
  git init
  git branch -M main
fi

git add .
git status

read -p "Commit and push to https://github.com/${GITHUB_HANDLE}/${REPO_NAME}.git? [y/N] " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
  echo "Aborted."
  exit 0
fi

git commit -m "Add Semantic Firewall prototype (LLM-driven WAF)"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${GITHUB_HANDLE}/${REPO_NAME}.git"
git push -u origin main

echo "Done. Repo: https://github.com/${GITHUB_HANDLE}/${REPO_NAME}"

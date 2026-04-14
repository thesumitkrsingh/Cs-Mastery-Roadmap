#!/bin/bash
# Run this script ONCE after creating the GitHub repo
# Usage: chmod +x setup.sh && ./setup.sh

echo "🚀 Setting up CS Mastery Roadmap repo..."

# Initialize git
git init

# Add all files
git add .

# First commit
git commit -m "🎉 Initial commit: CS Mastery Roadmap (DSA + Patterns + System Design + Core CS + GenAI)"

# Add your remote — replace with your actual repo URL
echo ""
echo "👆 Now run these two commands:"
echo ""
echo "  git remote add origin https://github.com/thesumitkrsingh/cs-mastery-roadmap.git"
echo "  git push -u origin main"
echo ""
echo "✅ Done! Your repo will be live on GitHub."

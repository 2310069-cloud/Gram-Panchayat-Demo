#!/bin/bash
# Vercel Deployment Setup Script
# Run this to prepare for Vercel deployment

echo "🚀 Preparing for Vercel Deployment..."
echo ""

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📦 Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit: Gram Panchayat Portal - Ready for Vercel"
else
    echo "✅ Git repository already initialized"
fi

echo ""
echo "📝 Next steps to deploy:"
echo ""
echo "1. Create a GitHub repository at: https://github.com/new"
echo ""
echo "2. Push your code to GitHub:"
echo "   git remote add origin https://github.com/YOUR_USERNAME/gram-panchayat.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. Go to https://vercel.com and sign up (or log in)"
echo ""
echo "4. Click 'New Project' → 'Import Git Repository'"
echo ""
echo "5. Select your 'gram-panchayat' repository"
echo ""
echo "6. Vercel will auto-detect the configuration"
echo ""
echo "7. Click 'Deploy' and wait"
echo ""
echo "8. Your app will be live at: https://your-project-name.vercel.app"
echo ""
echo "✅ Deployment Complete!"
echo ""

@echo off
REM Vercel Deployment Setup Script for Windows
REM Run this to prepare for Vercel deployment

echo 🚀 Preparing for Vercel Deployment...
echo.

REM Check if git is initialized
if exist ".git" (
    echo ✅ Git repository already initialized
) else (
    echo 📦 Initializing Git repository...
    git init
    git add .
    git commit -m "Initial commit: Gram Panchayat Portal - Ready for Vercel"
)

echo.
echo 📝 Next steps to deploy:
echo.
echo 1. Create a GitHub repository at: https://github.com/new
echo.
echo 2. Push your code to GitHub:
echo    git remote add origin https://github.com/YOUR_USERNAME/gram-panchayat.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3. Go to https://vercel.com and sign up (or log in)
echo.
echo 4. Click 'New Project' then 'Import Git Repository'
echo.
echo 5. Select your 'gram-panchayat' repository
echo.
echo 6. Vercel will auto-detect the configuration
echo.
echo 7. Click 'Deploy' and wait for completion
echo.
echo 8. Your app will be live at: https://your-project-name.vercel.app
echo.
echo ✅ Deployment Ready!
echo.
pause

# How to Put Your Game on GitHub - Complete Guide

## Step 1: Install Git

1. **Download Git for Windows**: https://git-scm.com/download/win
2. **Run the installer** - just click "Next" through all options (defaults are fine)
3. **Restart your computer** (or at least close and reopen your terminal/IDE)

## Step 2: Create a GitHub Account

1. Go to https://github.com
2. Click "Sign up"
3. Follow the steps to create your free account

## Step 3: Create a New Repository

1. **Log into GitHub**
2. **Click the "+" icon** in the top right corner
3. **Select "New repository"**
4. **Fill in the details**:
   - Repository name: `3d-multiplayer-game` (or whatever you want)
   - Description: "A 3D online multiplayer game"
   - Make it **Public** (so you can deploy for free)
   - **DON'T** check "Add a README" (we already have one)
   - Click "Create repository"

5. **Copy your repository URL** - it looks like:
   ```
   https://github.com/YOUR_USERNAME/3d-multiplayer-game.git
   ```

## Step 4: Upload Your Code

### Option A: Use the Batch File (Easiest)

1. **Open `upload-to-github.bat`** (I created this for you)
2. **Edit line 8** - Replace `YOUR_USERNAME/YOUR_REPO` with your actual GitHub info
3. **Save the file**
4. **Double-click `upload-to-github.bat`**
5. **Enter your GitHub credentials** when prompted
6. Done! ✅

### Option B: Manual Commands

Open PowerShell or Command Prompt in your game folder and run:

```bash
# Initialize git repository
git init

# Add all files
git add .

# Create first commit
git commit -m "Initial commit - 3D multiplayer game"

# Rename branch to main
git branch -M main

# Connect to GitHub (replace with YOUR URL)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git

# Push to GitHub
git push -u origin main
```

**If it asks for credentials:**
- Username: Your GitHub username
- Password: You need a **Personal Access Token** (not your password!)
  - Go to: https://github.com/settings/tokens
  - Click "Generate new token (classic)"
  - Give it a name, check "repo" scope
  - Copy the token and use it as your password

## Step 5: Verify It Worked

1. Go to your GitHub repository in your browser
2. Refresh the page
3. You should see all your game files! 🎉

## Step 6: Deploy to Render (Get Your Domain!)

1. Go to https://render.com
2. Click "Get Started for Free"
3. **Sign up with GitHub** (easiest way)
4. Click "New +" → "Web Service"
5. **Connect your repository** (find your game repo)
6. Render will auto-detect everything from `render.yaml`
7. Click "Create Web Service"
8. **Wait 2-3 minutes** for deployment
9. Your game will be live at: `https://YOUR-APP-NAME.onrender.com` 🚀

## Troubleshooting

### "git is not recognized"
- You need to install Git (Step 1)
- After installing, restart your computer

### "Permission denied"
- Use a Personal Access Token instead of your password
- Generate one at: https://github.com/settings/tokens

### "Repository not found"
- Make sure your repository URL is correct
- Make sure the repository is created on GitHub first

### "Failed to push"
- Make sure you've created the repository on GitHub
- Check that you're using the correct URL
- Try using HTTPS URL instead of SSH

## Need More Help?

- GitHub Docs: https://docs.github.com/en/get-started
- Git Tutorial: https://www.youtube.com/watch?v=RGOj5yH7evk
- Ask me for help! 😊

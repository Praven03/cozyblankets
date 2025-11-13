# Push to GitHub - Step by Step Guide

## Quick Setup Instructions

### Step 1: Configure Git (First Time Only)

Open PowerShell in this folder and run:

```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Replace with your actual name and email.

### Step 2: Create GitHub Repository

1. Go to https://github.com and sign in
2. Click the **"+"** icon in the top right → **"New repository"**
3. Repository name: `cozyblankets` (or any name you like)
4. Description: "E-commerce website for selling blankets"
5. Choose **Public** or **Private**
6. **IMPORTANT:** Do NOT check "Add a README file", "Add .gitignore", or "Choose a license"
7. Click **"Create repository"**

### Step 3: Push Your Code

After creating the repository, GitHub will show you commands. Use these instead:

**Option A: Using the PowerShell Script (Easiest)**
```powershell
.\push-to-github.ps1
```
Follow the prompts!

**Option B: Manual Commands**

Run these commands in PowerShell (replace YOUR-USERNAME and REPO-NAME):

```powershell
# Make sure you're in the Projects folder
cd "C:\Users\User\Desktop\Demo\Projects"

# Create initial commit (if not done already)
git commit -m "Initial commit: CozyBlankets e-commerce website"

# Add remote (replace with your actual repo URL)
git remote add origin https://github.com/YOUR-USERNAME/REPO-NAME.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

### Step 4: Enable GitHub Pages (Optional - To Host Your Site)

1. Go to your repository on GitHub
2. Click **Settings** tab
3. Scroll to **Pages** section (left sidebar)
4. Under **Source**, select **main** branch
5. Click **Save**
6. Your site will be live at: `https://YOUR-USERNAME.github.io/REPO-NAME`

Wait 1-2 minutes for GitHub to build your site!

---

## Troubleshooting

### "Repository not found" error
- Make sure the repository URL is correct
- Verify you have access to the repository
- Check that the repository exists on GitHub

### "Authentication failed" error
- GitHub no longer accepts passwords for Git operations
- You need to use a Personal Access Token:
  1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
  2. Generate new token with `repo` permissions
  3. Use the token as your password when pushing

### "Permission denied" error
- Make sure you're logged into GitHub
- Check repository permissions

---

## What's Next?

After pushing to GitHub:
- ✅ Your code is backed up on GitHub
- ✅ You can enable GitHub Pages for free hosting
- ✅ You can share your repository with others
- ✅ You can deploy to Netlify/Vercel easily

---

## Need Help?

- GitHub Docs: https://docs.github.com
- Git Tutorial: https://git-scm.com/docs


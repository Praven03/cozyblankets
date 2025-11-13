# Deployment Guide - CozyBlankets Website

## 🎯 Choose Your Deployment Method

### Method 1: Netlify (Recommended - Easiest)

**Step 1: Create Netlify Account**
- Visit https://www.netlify.com
- Click "Sign up" (free account)

**Step 2: Deploy Your Site**

**Option A: Drag & Drop (Fastest)**
1. Log into Netlify
2. Drag your entire project folder onto the Netlify dashboard
3. Wait 30 seconds
4. Your site is live! You'll get a URL like `random-name-123.netlify.app`

**Option B: Git Integration (Best for updates)**
1. Push your code to GitHub
2. In Netlify, click "Add new site" → "Import an existing project"
3. Connect your GitHub account
4. Select your repository
5. Click "Deploy site"
6. Netlify will auto-deploy on every git push

**Custom Domain (Optional)**
- In Netlify dashboard, go to "Domain settings"
- Click "Add custom domain"
- Follow the instructions

---

### Method 2: GitHub Pages

**Step 1: Create GitHub Repository**
1. Go to https://github.com
2. Click "New repository"
3. Name it (e.g., "cozyblankets")
4. Make it public
5. Click "Create repository"

**Step 2: Upload Files**
```bash
# If you have Git installed:
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPO.git
git push -u origin main
```

**Or use GitHub Desktop:**
1. Download GitHub Desktop
2. File → Add Local Repository
3. Select your project folder
4. Publish repository

**Step 3: Enable GitHub Pages**
1. Go to your repository on GitHub
2. Click "Settings" tab
3. Scroll to "Pages" section
4. Under "Source", select "main" branch
5. Click "Save"
6. Your site will be at: `YOUR-USERNAME.github.io/YOUR-REPO-NAME`

---

### Method 3: Vercel

**Step 1: Create Vercel Account**
- Visit https://vercel.com
- Sign up with GitHub (recommended)

**Step 2: Deploy**
1. Click "Add New Project"
2. Import your GitHub repository
3. Click "Deploy"
4. Your site is live in seconds!

**Or use Vercel CLI:**
```bash
npm install -g vercel
cd your-project-folder
vercel
```

---

### Method 4: Surge.sh (Command Line)

**Step 1: Install Surge**
```bash
npm install -g surge
```

**Step 2: Deploy**
```bash
cd your-project-folder
surge
```
- Enter your email
- Choose a domain name (e.g., `cozyblankets.surge.sh`)
- Done! Your site is live.

---

## 🔗 Quick Links

- **Netlify**: https://www.netlify.com
- **GitHub Pages**: https://pages.github.com
- **Vercel**: https://vercel.com
- **Surge**: https://surge.sh

---

## ✅ After Deployment

1. **Test your site** - Visit the provided URL
2. **Share the link** - Your site is now accessible worldwide!
3. **Update anytime** - Just push changes to trigger auto-deployment

---

## 🆘 Troubleshooting

**Images/Videos not loading?**
- Make sure external URLs are accessible
- Consider hosting images locally or on a CDN

**Styling not working?**
- Check that `styles.css` is in the same folder as `index.html`
- Verify file paths are correct

**Cart not working?**
- Open browser console (F12) to check for JavaScript errors
- Ensure `script.js` is properly linked in HTML

---

## 📝 Next Steps

1. Replace placeholder images with your actual product photos
2. Update product information and prices
3. Add your own videos or replace video URLs
4. Customize colors and branding
5. Set up a custom domain (optional)

---

**Need help?** All these platforms have excellent documentation and support!


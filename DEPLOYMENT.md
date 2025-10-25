# Deployment Guide - Get Your Game on a Real Domain

## Option 1: Render.com (Recommended - Free & Easy)

### Steps:
1. **Create a GitHub account** (if you don't have one): https://github.com
2. **Create a new repository** and upload your game files
3. **Sign up for Render**: https://render.com (use GitHub to sign in)
4. **Create New Web Service**:
   - Connect your GitHub repository
   - Render will auto-detect the settings from `render.yaml`
   - Click "Create Web Service"
5. **Your game will be live at**: `https://your-app-name.onrender.com`

### Custom Domain (Optional):
- Go to your service settings in Render
- Click "Custom Domain"
- Add your domain (you need to buy one from Namecheap, GoDaddy, etc.)
- Update DNS records as instructed

**Free Tier Notes**:
- Free apps sleep after 15 minutes of inactivity
- Takes ~30 seconds to wake up when someone visits
- Upgrade to paid ($7/month) for always-on service

---

## Option 2: Railway.app (Alternative - Free Trial)

### Steps:
1. **Sign up**: https://railway.app
2. **New Project** → **Deploy from GitHub repo**
3. **Add variables** (if needed): Railway auto-detects Node.js
4. **Deploy** - Your game will be at: `https://your-app.railway.app`

### Custom Domain:
- Settings → Domains → Add custom domain
- Update your DNS records

**Free Tier**: $5 free credit per month

---

## Option 3: Fly.io (Advanced)

### Steps:
1. **Install Fly CLI**: https://fly.io/docs/hands-on/install-flyctl/
2. **Sign up**: `flyctl auth signup`
3. **Deploy**:
   ```bash
   flyctl launch
   flyctl deploy
   ```
4. **Your game will be at**: `https://your-app.fly.dev`

### Custom Domain:
```bash
flyctl certs add yourdomain.com
```

---

## Option 4: Vercel (Serverless)

**Note**: Vercel is great for static sites but requires some modifications for WebSocket support (Socket.io). Not recommended for this game.

---

## Getting a Custom Domain

If you want your own domain like `mygame.com`:

1. **Buy a domain** from:
   - Namecheap: https://www.namecheap.com (~$10/year)
   - Google Domains: https://domains.google
   - Cloudflare: https://www.cloudflare.com/products/registrar/

2. **Connect to your hosting**:
   - Follow the DNS instructions from Render/Railway/Fly
   - Usually involves adding A or CNAME records

---

## Recommended Path for Beginners

1. ✅ Push code to GitHub
2. ✅ Deploy to Render.com (free)
3. ✅ Get URL like: `https://my-3d-game.onrender.com`
4. ✅ (Optional) Buy domain and connect it later

---

## Need Help?

### Push to GitHub:
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

### Test Locally First:
```bash
npm install
npm start
```

Then visit `http://localhost:3000` to make sure everything works!

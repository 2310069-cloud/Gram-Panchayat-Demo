# 🚀 Deploy to Vercel - Complete Guide

This project is now ready to be hosted on **Vercel** with both frontend and backend!

## Prerequisites

1. **GitHub Account** - https://github.com (required for Vercel)
2. **Vercel Account** - https://vercel.com (free tier available)
3. **Git installed** - https://git-scm.com

## Step-by-Step Deployment

### Step 1: Prepare Your Code

1. Push your code to GitHub:
```bash
git init
git add .
git commit -m "Initial commit: Gram Panchayat Portal"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/gram-panchayat.git
git push -u origin main
```

### Step 2: Connect to Vercel

1. Go to https://vercel.com
2. Click **"New Project"**
3. Click **"Import Git Repository"**
4. Search for and select your `gram-panchayat` repository
5. Click **Import**

### Step 3: Configure Vercel

Vercel should automatically detect your setup. Verify:

**Build Settings:**
- **Framework Preset**: Other
- **Build Command**: `npm install`
- **Output Directory**: `.` (root)
- **Install Command**: `npm install`

**Environment Variables** (Optional):
- No environment variables needed for basic setup
- Add if using database later

### Step 4: Deploy!

1. Click **Deploy**
2. Wait for the build to complete (usually 1-2 minutes)
3. Your site will be live at: `https://your-project-name.vercel.app`

✅ **Success!** Your app is now hosted on Vercel.

---

## Project Structure on Vercel

```
root/
├── api/                 ← Serverless functions
│   ├── citizens.js
│   ├── citizens/[id].js
│   ├── documents.js
│   ├── documents/[id].js
│   ├── admin_users.js
│   └── activity_logs.js
├── js/                  ← Frontend JavaScript
│   └── config.js        ← Auto-detects local vs Vercel
├── css/                 ← Styling
├── *.html               ← Frontend pages
├── package.json
└── vercel.json          ← Vercel configuration
```

---

## API URLs on Vercel

Your API is automatically available at:

```
https://your-project-name.vercel.app/api/citizens
https://your-project-name.vercel.app/api/documents
https://your-project-name.vercel.app/api/admin_users
https://your-project-name.vercel.app/api/activity_logs
```

The frontend automatically detects and uses these URLs!

---

## Features on Vercel

✅ **Serverless Backend**: API runs on Vercel's infrastructure
✅ **Static Frontend**: HTML/CSS/JS served instantly
✅ **Auto HTTPS**: Secure by default
✅ **Global CDN**: Fast access worldwide
✅ **Free Tier**: Generous free limits
✅ **Auto Deployment**: Push to GitHub → Auto deploy

---

## Testing After Deployment

1. **Copy your Vercel URL** (e.g., `https://my-app.vercel.app`)
2. **Open in browser**
3. **Test Admin Login**:
   - Username: `admin`
   - Password: `admin123`
4. **Register a citizen** and verify it works

---

## Data Storage on Vercel

⚠️ **Important**: The current setup uses **in-memory storage**. This means:
- ✅ Data persists during the current deployment
- ❌ Data is lost when the server restarts
- ❌ Data is NOT shared across multiple instances

### For Production Persistence

For production, upgrade to a persistent database:

#### Option 1: Neon PostgreSQL (Recommended)
```
1. Go to https://neon.tech (free tier)
2. Create a PostgreSQL database
3. Get connection string
4. Add to Vercel environment variables:
   DATABASE_URL=postgresql://user:pass@host/db
5. Update API files to use the database
```

#### Option 2: MongoDB Atlas
```
1. Go to https://www.mongodb.com/cloud/atlas
2. Create free tier database
3. Get connection string
4. Use mongoDB client in API functions
```

#### Option 3: Vercel KV (Redis)
```
1. Already integrated with Vercel
2. Click "Storage" → "Requests"
3. Select your project
4. Add KV store
```

---

## Troubleshooting

### Issue: API returns 405 errors

**Solution**: Check your fetch URLs use `/api/` prefix:
```javascript
// ❌ Wrong
fetch('/tables/citizens')

// ✅ Correct for Vercel  
fetch('/api/citizens')
```

The frontend's `config.js` handles this automatically!

### Issue: CORS errors

**Solution**: Already configured in `vercel.json`. If still issues:
1. Check browser console (F12)
2. Verify API URLs in Network tab
3. Refresh browser (Ctrl+Shift+R)

### Issue: Data disappeared after deployment

**Solution**: This is expected with in-memory storage. Upgrade to persistent database (see above).

### Issue: Build fails

**Solution**: Check Vercel logs:
1. Go to your project in Vercel dashboard
2. Click "Deployments"
3. Click latest deployment
4. View build logs for errors

---

## Custom Domain

To use your own domain:

1. Go to your Vercel project settings
2. Click "Domains"
3. Add your custom domain
4. Follow DNS configuration instructions
5. Wait for DNS to propagate (5-48 hours)

Example:
```
yourdomainname.com → will route to your Vercel app
```

---

## Environment Variables

Add secrets in Vercel dashboard without showing in code:

1. Go to "Settings" → "Environment Variables"
2. Add variable (e.g., `API_KEY`)
3. Available in your functions via `process.env.API_KEY`

---

## Monitoring & Logs

Monitor your deployment:

1. **Deployments**: See build history
2. **Analytics**: View request metrics
3. **Real-time Logs**: Click "Functions" → view logs
4. **Activity**: All changes and deployments

---

## Rollback (Undo Deployment)

To revert to previous version:

1. Go to "Deployments" in Vercel
2. Find previous working deployment
3. Click the three dots
4. Select "Promote to Production"

---

## Migration from Localhost

### Before Deployment

1. ✅ Test locally: `npm start` in backend, open frontend
2. ✅ Verify login works (admin/admin123)
3. ✅ Test register function
4. ✅ Check admin dashboard features

### After Deployment

1. ✅ Update all URLs from `localhost:3000` to your Vercel URL
2. ✅ Test all features again on live site
3. ✅ Share link with users

---

## Cost

**Vercel Free Tier Includes**:
- 100 Serverless Function invocations per day (generous!)
- Unlimited static site deployments
- 50GB bandwidth per month
- Git integration
- HTTPS
- Global CDN

**Upgrade if needed**:
- Pro: $20/month for more functions
- Enterprise: Custom pricing

---

## Useful Vercel Links

- **Dashboard**: https://vercel.com/dashboard
- **Documentation**: https://vercel.com/docs
- **GitHub Integration**: https://vercel.com/docs/concepts/git
- **Environment Variables**: https://vercel.com/docs/concepts/projects/environment-variables
- **API Reference**: https://vercel.com/docs/concepts/functions/serverless-functions

---

## Next Steps

1. Deploy to Vercel ✅
2. Share link with your team
3. **For production**: Set up persistent database
4. Add custom domain
5. Monitor performance
6. Celebrate! 🎉

---

## Support

Having issues? Check:
1. Browser console (F12) for errors
2. Vercel deployment logs
3. This guide's troubleshooting section
4. [Vercel Documentation](https://vercel.com/docs)

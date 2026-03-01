# 🎯 Complete Deployment Steps - Start to Finish

## 📋 Overview

**Total Time**: 20 minutes
**Steps**: 3 main steps
**Result**: Live e-commerce website

---

## 🔧 STEP 1: Install Git (5 minutes)

### Quick Install:

1. **Download Git**:
   ```
   Website: https://git-scm.com/download/win
   File: Git-2.xx.x-64-bit.exe
   Size: ~50 MB
   ```

2. **Install**:
   - Run the downloaded file
   - Click "Next" through all screens
   - Keep all default settings
   - Click "Install"
   - Click "Finish"

3. **Verify**:
   - Open Command Prompt (Windows + R, type `cmd`)
   - Type: `git --version`
   - Should show: `git version 2.xx.x` ✅

4. **Configure** (First time only):
   ```bash
   git config --global user.name "Sneha Nayak"
   git config --global user.email "your-email@example.com"
   ```

**✅ Git Installed!**

---

## 📤 STEP 2: Push to GitHub (5 minutes)

### A. Open Command Prompt

Press `Windows + R`, type `cmd`, press Enter

### B. Navigate to Project

```bash
cd C:\Users\PRATIKSHA\Downloads\shopping-cart-spring-boot-main\shopping-cart-spring-boot-main
```

### C. Initialize Git & Push

Copy and paste these commands **one by one**:

```bash
# 1. Initialize Git
git init

# 2. Add all files
git add .

# 3. Commit
git commit -m "Initial commit - E-commerce application ready"

# 4. Connect to GitHub
git remote add origin https://github.com/SnehaNayak2180/E-commerce-Website-.git

# 5. Set branch name
git branch -M main

# 6. Push to GitHub
git push -u origin main
```

### D. Authentication

When asked for credentials:
- **Username**: SnehaNayak2180
- **Password**: Use Personal Access Token (not your GitHub password)

**How to get Personal Access Token**:
1. Go to: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Name: "Deployment"
4. Check: "repo" (all checkboxes under repo)
5. Click "Generate token"
6. **COPY THE TOKEN** (you won't see it again!)
7. Use this as password

### E. Verify Upload

1. Go to: https://github.com/SnehaNayak2180/E-commerce-Website-
2. Refresh the page
3. You should see all your files! ✅

**✅ Code on GitHub!**

---

## 🚀 STEP 3: Deploy to Render.com (10 minutes)

### A. Create Render Account (2 min)

1. Go to: **https://render.com**
2. Click: **"Get Started"**
3. Click: **"Sign up with GitHub"**
4. Authorize Render
5. **✅ Account Created!**

### B. Create Web Service (2 min)

1. Click: **"New +"** (top right)
2. Select: **"Web Service"**
3. Click: **"Connect GitHub"**
4. Find and select: **"E-commerce-Website-"**
5. Click: **"Connect"**

### C. Configure Service (3 min)

**Basic Settings**:
```
Name: shopping-cart-ecommerce
Region: Oregon (US West) or closest to you
Branch: main
Root Directory: (leave blank)
Environment: Java
```

**Build & Start**:
```
Build Command: ./mvnw clean package -DskipTests
Start Command: java -Dserver.port=$PORT -Dspring.profiles.active=prod -jar target/*.jar
```

**Instance Type**:
```
Select: Free
```

### D. Add Environment Variables (3 min) ⚠️ IMPORTANT!

Click **"Advanced"** → Scroll down to **"Environment Variables"**

Click **"Add Environment Variable"** and add these **5 variables**:

**Variable 1**:
```
Key: SPRING_PROFILES_ACTIVE
Value: prod
```

**Variable 2**:
```
Key: DATABASE_URL
Value: jdbc:postgresql://ep-flat-field-ai5zu3ey-pooler.c-4.us-east-1.aws.neon.tech/neondb?sslmode=require
```

**Variable 3**:
```
Key: DATABASE_USERNAME
Value: neondb_owner
```

**Variable 4**:
```
Key: DATABASE_PASSWORD
Value: npg_AOncW47hdVFX
```

**Variable 5**:
```
Key: JAVA_TOOL_OPTIONS
Value: -Xmx512m -Xms256m
```

### E. Deploy! (5-10 min)

1. Click: **"Create Web Service"** (bottom of page)
2. Wait for deployment (5-10 minutes)
3. Watch the logs - you'll see:
   - "Build started"
   - "Downloading dependencies"
   - "Compiling"
   - "Build successful"
   - "Deploy started"
   - "Your service is live" ✅

**✅ App is Live!**

Your app URL: `https://shopping-cart-ecommerce.onrender.com`

---

## 🎉 STEP 4: Create Admin User (2 minutes)

### A. Register a User

1. Go to your deployed app
2. Click "Register"
3. Fill in details:
   - Name: Your name
   - Email: your-email@example.com
   - Password: (create a password)
4. Click "Register"

### B. Make User Admin

1. Go to: **https://console.neon.tech**
2. Login to your Neon account
3. Select your project
4. Click: **"SQL Editor"**
5. Copy and paste this query:

```sql
UPDATE user_dtls 
SET role = 'ROLE_ADMIN', 
    is_enable = true,
    account_non_locked = true
WHERE email = 'your-email@example.com';
```

6. Click: **"Run"**
7. Should show: "UPDATE 1" ✅

### C. Login as Admin

1. Go to: `https://shopping-cart-ecommerce.onrender.com/admin/`
2. Login with your credentials
3. You should see the Admin Dashboard! ✅

**✅ Admin Access Ready!**

---

## 🎨 STEP 5: Add Your First Product (5 minutes)

### A. Add Category

1. In Admin Dashboard, click: **"Add Category"**
2. Fill in:
   - Category Name: "Electronics"
   - Upload Image: (optional)
   - Status: Active
3. Click: **"Save"**

### B. Add Product

1. Click: **"Add Product"**
2. Fill in:
   - Title: "Laptop"
   - Description: "High-performance laptop"
   - Category: "Electronics"
   - Price: 50000
   - Stock: 10
   - Discount: 10
   - Upload Image: (optional)
   - Status: Active
3. Click: **"Save"**

### C. View Your Store

1. Go to homepage: `https://shopping-cart-ecommerce.onrender.com`
2. You should see your product! ✅

**✅ Store is Ready!**

---

## 📊 Complete Checklist

### Installation:
- [ ] Git downloaded
- [ ] Git installed
- [ ] Git configured

### GitHub:
- [ ] Repository initialized
- [ ] Files committed
- [ ] Pushed to GitHub
- [ ] Files visible on GitHub

### Deployment:
- [ ] Render account created
- [ ] Web service created
- [ ] Environment variables added
- [ ] Deployment successful
- [ ] App is accessible

### Setup:
- [ ] User registered
- [ ] Admin user created
- [ ] Admin login works
- [ ] Category added
- [ ] Product added
- [ ] Store is live

---

## 🌐 Your Live URLs

After deployment, you'll have:

**Homepage**:
```
https://shopping-cart-ecommerce.onrender.com
```

**Admin Panel**:
```
https://shopping-cart-ecommerce.onrender.com/admin/
```

**Health Check**:
```
https://shopping-cart-ecommerce.onrender.com/actuator/health
```

**Neon Database**:
```
https://console.neon.tech
```

---

## 🐛 Troubleshooting

### Git Issues:

**"git is not recognized"**
- Close and reopen Command Prompt
- Or restart computer

**"Authentication failed"**
- Use Personal Access Token, not password
- Get token from: https://github.com/settings/tokens

### Deployment Issues:

**"Build failed"**
- Check environment variables are correct
- Check all 5 variables are added

**"Database connection error"**
- Verify DATABASE_URL is correct
- Check DATABASE_USERNAME and PASSWORD

**"App is slow"**
- Normal on free tier
- First request after 15 min takes longer

---

## 💡 Important Notes

1. **Free Tier**: App sleeps after 15 min of inactivity
2. **First Load**: May take 30-60 seconds to wake up
3. **Logs**: Check Render dashboard for any errors
4. **Updates**: Push to GitHub → Auto-deploys
5. **Database**: Neon provides 3GB free storage

---

## 🎯 What You've Accomplished

✅ Installed Git
✅ Pushed code to GitHub
✅ Deployed to Render.com
✅ Connected to Neon PostgreSQL
✅ Created admin user
✅ Added products
✅ Live e-commerce website!

---

## 📞 Support

**Need Help?**
- Git: https://git-scm.com/doc
- GitHub: https://docs.github.com
- Render: https://render.com/docs
- Neon: https://neon.tech/docs

**Documentation in Your Project**:
- `GIT-INSTALL-GUIDE.md` - Git installation
- `QUICK-START.md` - Quick deployment
- `DEPLOY-GUIDE-DIRECT.md` - Detailed guide
- `DEPLOYMENT.md` - Complete documentation

---

## 🎉 Congratulations!

Your e-commerce application is now **LIVE** on the internet!

**Share your URL**: `https://shopping-cart-ecommerce.onrender.com`

**Time Taken**: ~20 minutes
**Cost**: $0 (Free tier)
**Features**: Full e-commerce platform

**You did it! 🚀**

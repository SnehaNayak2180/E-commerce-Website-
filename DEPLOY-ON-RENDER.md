# 🚀 Deploy on Render.com - Step by Step

## ✅ Code Successfully Pushed to GitHub!

Your repository: https://github.com/SnehaNayak2180/E-commerce-Website-

---

## 🎯 Deploy to Render.com (10 minutes)

### Step 1: Create Render Account (2 minutes)

1. **Go to Render**:
   - Open: https://render.com

2. **Sign Up**:
   - Click: **"Get Started"**
   - Click: **"Sign up with GitHub"** (recommended)
   - Authorize Render to access your GitHub

3. **Account Created!** ✅

---

### Step 2: Create Web Service (2 minutes)

1. **New Service**:
   - Click: **"New +"** (top right corner)
   - Select: **"Web Service"**

2. **Connect Repository**:
   - Click: **"Connect GitHub"**
   - Find: **"E-commerce-Website-"**
   - Click: **"Connect"**

---

### Step 3: Configure Service (3 minutes)

Fill in these details:

#### Basic Settings:
```
Name: shopping-cart-ecommerce
(or any name you like)

Region: Oregon (US West)
(or choose closest to you)

Branch: main

Root Directory: (leave blank)

Environment: Java
```

#### Build & Deploy:
```
Build Command: 
./mvnw clean package -DskipTests

Start Command:
java -Dserver.port=$PORT -Dspring.profiles.active=prod -jar target/*.jar
```

#### Instance Type:
```
Select: Free
```

---

### Step 4: Add Environment Variables (3 minutes) ⚠️ CRITICAL!

Scroll down to **"Environment Variables"** section

Click **"Add Environment Variable"** and add these **5 variables**:

#### Variable 1:
```
Key: SPRING_PROFILES_ACTIVE
Value: prod
```

#### Variable 2:
```
Key: DATABASE_URL
Value: jdbc:postgresql://ep-flat-field-ai5zu3ey-pooler.c-4.us-east-1.aws.neon.tech/neondb?sslmode=require
```

#### Variable 3:
```
Key: DATABASE_USERNAME
Value: neondb_owner
```

#### Variable 4:
```
Key: DATABASE_PASSWORD
Value: npg_AOncW47hdVFX
```

#### Variable 5:
```
Key: JAVA_TOOL_OPTIONS
Value: -Xmx512m -Xms256m
```

---

### Step 5: Deploy! (5-10 minutes)

1. **Start Deployment**:
   - Scroll to bottom
   - Click: **"Create Web Service"**

2. **Watch Build Process**:
   - You'll see logs in real-time
   - Build process:
     - ✅ Downloading dependencies
     - ✅ Compiling Java code
     - ✅ Creating JAR file
     - ✅ Starting application
     - ✅ Connecting to database

3. **Wait for Success**:
   - Takes 5-10 minutes
   - You'll see: **"Your service is live"** ✅

4. **Get Your URL**:
   - Top of page shows your URL
   - Example: `https://shopping-cart-ecommerce.onrender.com`

---

## 🎉 Your App is Live!

### Access Your Application:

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

---

## 👤 Create Admin User (2 minutes)

### Step 1: Register a User

1. Go to your deployed app
2. Click **"Register"**
3. Fill in:
   - Name: Your name
   - Email: your-email@example.com
   - Mobile: Your number
   - Address: Your address
   - Password: Create a password
4. Click **"Register"**

### Step 2: Make User Admin

1. **Go to Neon Console**:
   - Open: https://console.neon.tech
   - Login to your account

2. **Open SQL Editor**:
   - Select your project
   - Click: **"SQL Editor"**

3. **Run This Query**:
```sql
UPDATE user_dtls 
SET role = 'ROLE_ADMIN', 
    is_enable = true,
    account_non_locked = true
WHERE email = 'your-email@example.com';
```

4. **Click "Run"**
   - Should show: "UPDATE 1" ✅

### Step 3: Login as Admin

1. Go to: `https://your-app.onrender.com/admin/`
2. Login with your credentials
3. You should see Admin Dashboard! ✅

---

## 🎨 Add Your First Product

### 1. Add Category

1. In Admin Dashboard, click: **"Add Category"**
2. Fill in:
   - Category Name: "Electronics"
   - Upload Image (optional)
   - Status: Active
3. Click: **"Save"**

### 2. Add Product

1. Click: **"Add Product"**
2. Fill in:
   - Title: "Laptop"
   - Description: "High-performance laptop"
   - Category: "Electronics"
   - Price: 50000
   - Stock: 10
   - Discount: 10%
   - Upload Image (optional)
   - Status: Active
3. Click: **"Save"**

### 3. View Your Store

1. Go to homepage
2. You should see your product! ✅

---

## 📊 Monitor Your Application

### Render Dashboard:

**View Logs**:
- Dashboard → Your Service → Logs
- See real-time application logs

**View Metrics**:
- Dashboard → Your Service → Metrics
- CPU, Memory, Request stats

**View Events**:
- Dashboard → Your Service → Events
- Deployment history

### Neon Database:

**Monitor Database**:
- https://console.neon.tech
- Project → Monitoring
- See connections, queries, storage

---

## 🐛 Troubleshooting

### Issue 1: Build Failed

**Check**:
- Environment variables are correct
- All 5 variables are added
- No typos in values

**Solution**:
- Go to Settings → Environment
- Verify all variables
- Click "Manual Deploy" → "Deploy latest commit"

### Issue 2: Application Error

**Check Logs**:
- Dashboard → Logs
- Look for error messages

**Common Issues**:
- Database connection error → Check DATABASE_URL
- Port error → Render sets PORT automatically
- Memory error → Already set JAVA_TOOL_OPTIONS

### Issue 3: App is Slow

**Normal Behavior**:
- Free tier sleeps after 15 min inactivity
- First request takes 30-60 seconds to wake up
- Subsequent requests are fast

**Solution**:
- Upgrade to paid plan for always-on
- Or accept the wake-up time

### Issue 4: Can't Access Admin

**Check**:
- Did you run the SQL query?
- Email in query matches registered email?
- Try logging out and in again

---

## 🔄 Update Your Application

### When You Make Changes:

1. **Commit Changes**:
```bash
git add .
git commit -m "Your update message"
git push origin main
```

2. **Auto-Deploy**:
   - Render automatically detects changes
   - Rebuilds and redeploys
   - Takes 5-10 minutes

3. **Manual Deploy** (if needed):
   - Dashboard → Your Service
   - Click "Manual Deploy"
   - Select "Deploy latest commit"

---

## 💰 Free Tier Limits

**Render Free Tier**:
- ✅ 750 hours/month (enough for 1 app)
- ✅ 512 MB RAM
- ✅ Shared CPU
- ✅ Free SSL certificate
- ✅ Custom domain support
- ⚠️ Sleeps after 15 min inactivity

**Neon Free Tier**:
- ✅ 3 GB storage
- ✅ 191.9 compute hours/month
- ✅ 10 branches
- ✅ Automatic backups

**Perfect for**:
- Development
- Testing
- Demo
- Small projects

---

## 🎯 Next Steps

### 1. Test Everything

- [ ] User registration
- [ ] User login
- [ ] Browse products
- [ ] Add to cart
- [ ] Checkout
- [ ] Admin login
- [ ] Add categories
- [ ] Add products
- [ ] Manage orders

### 2. Customize

- [ ] Update email settings
- [ ] Add your branding
- [ ] Upload product images
- [ ] Set up categories
- [ ] Add products

### 3. Share

- [ ] Share your URL
- [ ] Get feedback
- [ ] Make improvements

---

## 📞 Support

**Render Support**:
- Docs: https://render.com/docs
- Community: https://community.render.com

**Neon Support**:
- Docs: https://neon.tech/docs
- Discord: https://discord.gg/neon

**Application Issues**:
- Check logs in Render dashboard
- Check database in Neon console
- Review error messages

---

## ✅ Deployment Checklist

- [x] Code pushed to GitHub
- [ ] Render account created
- [ ] Web service created
- [ ] Environment variables added
- [ ] Deployment successful
- [ ] Application accessible
- [ ] Admin user created
- [ ] Products added
- [ ] Everything tested

---

## 🎊 Congratulations!

Your e-commerce application is now **LIVE** on the internet!

**Your URL**: `https://shopping-cart-ecommerce.onrender.com`

**Time Taken**: ~10 minutes
**Cost**: Free
**Features**: Full e-commerce platform

**Share your app and start selling! 🚀**

# Deployment Guide - E-Commerce Shopping Cart

## 🚀 Deploying to Production with Neon PostgreSQL

### Prerequisites
- Neon PostgreSQL account (https://neon.tech)
- Deployment platform account (Render/Railway/Heroku)
- Git installed
- Java 17+ installed locally

---

## Step 1: Setup Neon PostgreSQL Database

### 1.1 Create Neon Account
1. Go to https://neon.tech
2. Sign up for a free account
3. Create a new project

### 1.2 Create Database
1. In Neon dashboard, create a new database named: `ecommerce_db`
2. Note down the connection details:
   - **Host**: `your-project.neon.tech`
   - **Database**: `ecommerce_db`
   - **Username**: (provided by Neon)
   - **Password**: (provided by Neon)
   - **Connection String**: (copy the JDBC URL)

### 1.3 Get Connection String
Your Neon connection string will look like:
```
postgresql://username:password@your-project.neon.tech/ecommerce_db?sslmode=require
```

Convert it to JDBC format:
```
jdbc:postgresql://your-project.neon.tech/ecommerce_db?sslmode=require
```

---

## Step 2: Configure Application for Production

### 2.1 Update Environment Variables
Create a `.env` file (copy from `.env.example`):

```properties
SPRING_PROFILES_ACTIVE=prod
DATABASE_URL=jdbc:postgresql://your-project.neon.tech/ecommerce_db?sslmode=require
DATABASE_USERNAME=your_neon_username
DATABASE_PASSWORD=your_neon_password
PORT=8080
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-app-password
```

### 2.2 Test Locally with Neon Database
```bash
# Set environment variables
set SPRING_PROFILES_ACTIVE=prod
set DATABASE_URL=jdbc:postgresql://your-project.neon.tech/ecommerce_db?sslmode=require
set DATABASE_USERNAME=your_username
set DATABASE_PASSWORD=your_password

# Run application
mvnw.cmd spring-boot:run
```

---

## Step 3: Deployment Options

### Option A: Deploy to Render.com (Recommended)

#### 3.1 Prepare for Deployment
1. Initialize Git repository:
```bash
git init
git add .
git commit -m "Initial commit"
```

2. Push to GitHub:
```bash
git remote add origin https://github.com/yourusername/shopping-cart.git
git push -u origin main
```

#### 3.2 Deploy on Render
1. Go to https://render.com
2. Sign up/Login
3. Click "New +" → "Web Service"
4. Connect your GitHub repository
5. Configure:
   - **Name**: `shopping-cart-app`
   - **Environment**: `Java`
   - **Build Command**: `./mvnw clean package -DskipTests`
   - **Start Command**: `java -Dserver.port=$PORT -Dspring.profiles.active=prod -jar target/*.jar`
   - **Instance Type**: Free

#### 3.3 Add Environment Variables in Render
Go to Environment tab and add:
```
SPRING_PROFILES_ACTIVE=prod
DATABASE_URL=jdbc:postgresql://your-project.neon.tech/ecommerce_db?sslmode=require
DATABASE_USERNAME=your_neon_username
DATABASE_PASSWORD=your_neon_password
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-app-password
```

#### 3.4 Deploy
Click "Create Web Service" and wait for deployment to complete.

---

### Option B: Deploy to Railway.app

#### 3.1 Install Railway CLI
```bash
npm install -g @railway/cli
```

#### 3.2 Login and Initialize
```bash
railway login
railway init
```

#### 3.3 Add Environment Variables
```bash
railway variables set SPRING_PROFILES_ACTIVE=prod
railway variables set DATABASE_URL="jdbc:postgresql://your-project.neon.tech/ecommerce_db?sslmode=require"
railway variables set DATABASE_USERNAME="your_username"
railway variables set DATABASE_PASSWORD="your_password"
```

#### 3.4 Deploy
```bash
railway up
```

---

### Option C: Deploy to Heroku

#### 3.1 Install Heroku CLI
Download from: https://devcenter.heroku.com/articles/heroku-cli

#### 3.2 Login and Create App
```bash
heroku login
heroku create shopping-cart-app
```

#### 3.3 Set Environment Variables
```bash
heroku config:set SPRING_PROFILES_ACTIVE=prod
heroku config:set DATABASE_URL="jdbc:postgresql://your-project.neon.tech/ecommerce_db?sslmode=require"
heroku config:set DATABASE_USERNAME="your_username"
heroku config:set DATABASE_PASSWORD="your_password"
heroku config:set MAIL_USERNAME="your-email@gmail.com"
heroku config:set MAIL_PASSWORD="your-app-password"
```

#### 3.4 Deploy
```bash
git push heroku main
```

---

## Step 4: Post-Deployment Setup

### 4.1 Verify Database Connection
Check application logs to ensure database connection is successful:
```bash
# Render
Check logs in Render dashboard

# Railway
railway logs

# Heroku
heroku logs --tail
```

### 4.2 Create Admin User
1. Register a normal user through the application
2. Connect to Neon database using their SQL Editor
3. Run this SQL to make user an admin:
```sql
UPDATE user_dtls 
SET role = 'ROLE_ADMIN', is_enable = true 
WHERE email = 'your-admin-email@example.com';
```

### 4.3 Test Application
1. Visit your deployed URL
2. Test user registration
3. Test login
4. Test product browsing
5. Test cart functionality
6. Login as admin and test admin features

---

## Step 5: Configure Custom Domain (Optional)

### For Render:
1. Go to Settings → Custom Domain
2. Add your domain
3. Update DNS records as instructed

### For Railway:
1. Go to Settings → Domains
2. Add custom domain
3. Update DNS records

### For Heroku:
```bash
heroku domains:add www.yourdomain.com
```

---

## 🔒 Security Checklist

- [ ] Change default email credentials
- [ ] Use strong database password
- [ ] Enable HTTPS (automatic on most platforms)
- [ ] Set secure session timeout
- [ ] Configure CORS if needed
- [ ] Review and update security configurations
- [ ] Set up database backups in Neon
- [ ] Monitor application logs

---

## 📊 Monitoring

### Neon Database Monitoring
- Check database usage in Neon dashboard
- Monitor connection pool
- Set up alerts for high usage

### Application Monitoring
- Use platform-provided monitoring (Render/Railway/Heroku)
- Check application logs regularly
- Monitor response times
- Track error rates

---

## 🐛 Troubleshooting

### Database Connection Issues
```
Error: Connection refused
```
**Solution**: Verify DATABASE_URL, username, and password are correct

### Application Won't Start
```
Error: Port already in use
```
**Solution**: Ensure PORT environment variable is set correctly

### Lombok Errors
```
Error: Cannot find symbol
```
**Solution**: Ensure annotation processing is enabled in build configuration

### File Upload Issues
```
Error: File size exceeds limit
```
**Solution**: Check multipart file size limits in application.properties

---

## 📝 Environment Variables Reference

| Variable | Description | Example |
|----------|-------------|---------|
| `SPRING_PROFILES_ACTIVE` | Active profile | `prod` |
| `DATABASE_URL` | Neon PostgreSQL JDBC URL | `jdbc:postgresql://...` |
| `DATABASE_USERNAME` | Database username | `neon_user` |
| `DATABASE_PASSWORD` | Database password | `secure_password` |
| `PORT` | Server port | `8080` |
| `MAIL_USERNAME` | Email for notifications | `app@gmail.com` |
| `MAIL_PASSWORD` | Email app password | `xxxx xxxx xxxx xxxx` |

---

## 🎯 Production Best Practices

1. **Database Backups**: Enable automatic backups in Neon
2. **Logging**: Use centralized logging service
3. **Monitoring**: Set up uptime monitoring
4. **SSL**: Ensure HTTPS is enabled
5. **Environment Variables**: Never commit sensitive data
6. **Version Control**: Use Git tags for releases
7. **Testing**: Test thoroughly before deployment
8. **Documentation**: Keep deployment docs updated

---

## 📞 Support

For issues:
- Neon Support: https://neon.tech/docs
- Render Support: https://render.com/docs
- Railway Support: https://docs.railway.app
- Heroku Support: https://devcenter.heroku.com

---

**Happy Deploying! 🚀**

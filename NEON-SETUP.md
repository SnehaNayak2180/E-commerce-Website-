# Quick Neon PostgreSQL Setup Guide

## 🎯 Step-by-Step Neon Database Configuration

### Step 1: Create Neon Account (2 minutes)

1. Visit: https://neon.tech
2. Click "Sign Up" (free tier available)
3. Sign up with GitHub, Google, or Email
4. Verify your email

### Step 2: Create New Project (1 minute)

1. After login, click "Create Project"
2. Fill in details:
   - **Project Name**: `shopping-cart-ecommerce`
   - **Region**: Choose closest to your deployment region
   - **PostgreSQL Version**: 15 or 16 (recommended)
3. Click "Create Project"

### Step 3: Get Database Credentials (1 minute)

After project creation, you'll see the connection details:

```
Host: ep-xxx-xxx.us-east-2.aws.neon.tech
Database: neondb
User: your_username
Password: your_password
```

### Step 4: Create Application Database (Optional)

You can use the default `neondb` or create a new database:

1. Go to SQL Editor in Neon dashboard
2. Run:
```sql
CREATE DATABASE ecommerce_db;
```

### Step 5: Get Connection String

Neon provides connection strings in different formats. For this application, use:

**Format 1: Connection Parameters**
```
Host: ep-xxx-xxx.us-east-2.aws.neon.tech
Database: neondb (or ecommerce_db if you created it)
User: your_username
Password: your_password
Port: 5432
```

**Format 2: JDBC URL** (Recommended for Spring Boot)
```
jdbc:postgresql://ep-xxx-xxx.us-east-2.aws.neon.tech/neondb?sslmode=require
```

### Step 6: Configure Application

#### Option A: Using .env file (Local Testing)

1. Copy `.env.example` to `.env`:
```bash
copy .env.example .env
```

2. Edit `.env` file:
```properties
SPRING_PROFILES_ACTIVE=prod
DATABASE_URL=jdbc:postgresql://ep-xxx-xxx.us-east-2.aws.neon.tech/neondb?sslmode=require
DATABASE_USERNAME=your_username
DATABASE_PASSWORD=your_password
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-app-password
```

#### Option B: Direct Configuration (application-prod.properties)

Edit `src/main/resources/application-prod.properties`:

```properties
spring.datasource.url=jdbc:postgresql://ep-xxx-xxx.us-east-2.aws.neon.tech/neondb?sslmode=require
spring.datasource.username=your_username
spring.datasource.password=your_password
```

### Step 7: Test Connection Locally

Run with production profile:
```bash
run-prod.bat
```

Or manually:
```bash
set SPRING_PROFILES_ACTIVE=prod
set DATABASE_URL=jdbc:postgresql://your-host.neon.tech/neondb?sslmode=require
set DATABASE_USERNAME=your_username
set DATABASE_PASSWORD=your_password
mvnw.cmd spring-boot:run
```

### Step 8: Verify Database Connection

1. Check application logs for:
```
HikariPool-1 - Starting...
HikariPool-1 - Start completed.
```

2. Visit: http://localhost:8080/actuator/health
   - Should show: `{"status":"UP"}`

3. Check Neon dashboard → Monitoring
   - You should see active connections

### Step 9: Initialize Database

On first run, Hibernate will automatically create tables based on your entities.

To verify:
1. Go to Neon SQL Editor
2. Run:
```sql
\dt
```
You should see tables like:
- user_dtls
- product
- category
- cart
- product_order
- order_address

### Step 10: Create Admin User

1. Register a user through the application
2. In Neon SQL Editor, run:
```sql
UPDATE user_dtls 
SET role = 'ROLE_ADMIN', 
    is_enable = true,
    account_non_locked = true
WHERE email = 'your-admin-email@example.com';
```

---

## 🔧 Neon Dashboard Features

### Connection Pooling
- Neon automatically handles connection pooling
- Default: 100 connections per branch
- Monitor in: Dashboard → Monitoring

### Branching (Optional)
Create separate databases for dev/staging:
```bash
# Create a branch for staging
neon branches create --name staging
```

### Backups
- Automatic backups enabled by default
- Point-in-time recovery available
- Retention: 7 days (free tier)

### Monitoring
Track in real-time:
- Active connections
- Query performance
- Storage usage
- CPU usage

---

## 🚀 Deployment with Neon

### For Render.com

Environment Variables:
```
DATABASE_URL=jdbc:postgresql://your-host.neon.tech/neondb?sslmode=require
DATABASE_USERNAME=your_username
DATABASE_PASSWORD=your_password
SPRING_PROFILES_ACTIVE=prod
```

### For Railway.app

```bash
railway variables set DATABASE_URL="jdbc:postgresql://your-host.neon.tech/neondb?sslmode=require"
railway variables set DATABASE_USERNAME="your_username"
railway variables set DATABASE_PASSWORD="your_password"
railway variables set SPRING_PROFILES_ACTIVE="prod"
```

### For Heroku

```bash
heroku config:set DATABASE_URL="jdbc:postgresql://your-host.neon.tech/neondb?sslmode=require"
heroku config:set DATABASE_USERNAME="your_username"
heroku config:set DATABASE_PASSWORD="your_password"
heroku config:set SPRING_PROFILES_ACTIVE="prod"
```

---

## 📊 Neon Free Tier Limits

- **Storage**: 3 GB
- **Compute**: 191.9 hours/month
- **Branches**: 10
- **Projects**: Unlimited
- **Connections**: 100 per branch

Perfect for development and small production apps!

---

## 🐛 Troubleshooting

### Connection Timeout
```
Error: Connection timeout
```
**Solution**: 
- Check if `sslmode=require` is in connection string
- Verify firewall allows outbound connections to port 5432

### Authentication Failed
```
Error: password authentication failed
```
**Solution**:
- Double-check username and password
- Regenerate password in Neon dashboard if needed

### SSL Error
```
Error: SSL connection required
```
**Solution**:
- Ensure connection string includes `?sslmode=require`

### Database Not Found
```
Error: database "ecommerce_db" does not exist
```
**Solution**:
- Use default database name `neondb`
- Or create database using SQL Editor

---

## 📞 Neon Support

- Documentation: https://neon.tech/docs
- Discord Community: https://discord.gg/neon
- GitHub: https://github.com/neondatabase
- Email: support@neon.tech

---

## ✅ Checklist

- [ ] Neon account created
- [ ] Project created
- [ ] Connectio
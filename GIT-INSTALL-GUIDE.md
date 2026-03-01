# 📥 Git Installation Guide for Windows

## Quick Install (5 minutes)

### Step 1: Download Git

1. **Go to Git website**:
   - Open browser
   - Visit: https://git-scm.com/download/win
   - Download will start automatically
   - File name: `Git-2.xx.x-64-bit.exe` (around 50 MB)

### Step 2: Install Git

1. **Run the installer**:
   - Double-click the downloaded file
   - Click "Yes" if Windows asks for permission

2. **Installation Steps** (Just click "Next" for most):
   
   **Screen 1**: License
   - Click "Next"
   
   **Screen 2**: Installation Location
   - Keep default: `C:\Program Files\Git`
   - Click "Next"
   
   **Screen 3**: Select Components
   - Keep all defaults checked
   - Click "Next"
   
   **Screen 4**: Start Menu Folder
   - Keep default
   - Click "Next"
   
   **Screen 5**: Default Editor
   - Select "Use Visual Studio Code as Git's default editor" (if you have VS Code)
   - Or keep "Use Vim" (default)
   - Click "Next"
   
   **Screen 6**: Initial Branch Name
   - Select "Override the default branch name for new repositories"
   - Type: `main`
   - Click "Next"
   
   **Screen 7**: PATH Environment
   - Select "Git from the command line and also from 3rd-party software" (recommended)
   - Click "Next"
   
   **Screen 8**: SSH Executable
   - Keep default "Use bundled OpenSSH"
   - Click "Next"
   
   **Screen 9**: HTTPS Transport
   - Keep default "Use the OpenSSL library"
   - Click "Next"
   
   **Screen 10**: Line Ending Conversions
   - Keep default "Checkout Windows-style, commit Unix-style"
   - Click "Next"
   
   **Screen 11**: Terminal Emulator
   - Keep default "Use MinTTY"
   - Click "Next"
   
   **Screen 12**: Git Pull Behavior
   - Keep default "Default (fast-forward or merge)"
   - Click "Next"
   
   **Screen 13**: Credential Helper
   - Keep default "Git Credential Manager"
   - Click "Next"
   
   **Screen 14**: Extra Options
   - Keep defaults checked
   - Click "Next"
   
   **Screen 15**: Experimental Options
   - Leave unchecked
   - Click "Install"

3. **Wait for Installation**:
   - Takes 1-2 minutes
   - Click "Finish" when done

### Step 3: Verify Installation

1. **Open Command Prompt**:
   - Press `Windows + R`
   - Type: `cmd`
   - Press Enter

2. **Check Git Version**:
   ```bash
   git --version
   ```
   - Should show: `git version 2.xx.x`
   - If you see this, Git is installed! ✅

### Step 4: Configure Git (First Time Only)

```bash
# Set your name
git config --global user.name "Your Name"

# Set your email (use your GitHub email)
git config --global user.email "your.email@example.com"

# Verify configuration
git config --list
```

---

## 🚀 Now Push to GitHub

### Step 1: Initialize Git Repository

```bash
# Navigate to your project
cd C:\Users\PRATIKSHA\Downloads\shopping-cart-spring-boot-main\shopping-cart-spring-boot-main

# Initialize Git
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - E-commerce application ready for deployment"
```

### Step 2: Connect to GitHub

```bash
# Add remote repository
git remote add origin https://github.com/SnehaNayak2180/E-commerce-Website-.git

# Set branch name to main
git branch -M main

# Push to GitHub
git push -u origin main
```

**Note**: GitHub will ask for authentication:
- Username: Your GitHub username
- Password: Use Personal Access Token (not your password)

### Step 3: Create Personal Access Token (If Needed)

If GitHub asks for password:

1. Go to: https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Name: "Deployment Token"
4. Select scopes: Check "repo" (all)
5. Click "Generate token"
6. **Copy the token** (you won't see it again!)
7. Use this token as password when pushing

---

## 📋 Complete Command Sequence

Copy and paste these commands one by one:

```bash
# 1. Navigate to project
cd C:\Users\PRATIKSHA\Downloads\shopping-cart-spring-boot-main\shopping-cart-spring-boot-main

# 2. Configure Git (first time only)
git config --global user.name "Sneha Nayak"
git config --global user.email "your-email@example.com"

# 3. Initialize repository
git init

# 4. Add all files
git add .

# 5. Commit
git commit -m "Initial commit - E-commerce application with Neon PostgreSQL"

# 6. Add remote
git remote add origin https://github.com/SnehaNayak2180/E-commerce-Website-.git

# 7. Set branch
git branch -M main

# 8. Push to GitHub
git push -u origin main
```

---

## 🐛 Common Issues & Solutions

### Issue 1: "git is not recognized"
**Solution**: 
- Close and reopen Command Prompt
- Or restart your computer
- Git needs to be in PATH

### Issue 2: Authentication Failed
**Solution**:
- Use Personal Access Token instead of password
- Follow "Create Personal Access Token" steps above

### Issue 3: Repository Already Exists
**Solution**:
```bash
# Remove existing .git folder
rmdir /s .git

# Start fresh
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/SnehaNayak2180/E-commerce-Website-.git
git branch -M main
git push -u origin main
```

### Issue 4: Files Too Large
**Solution**:
```bash
# Make sure target folder is not included
# Check .gitignore file has:
target/
.env
```

---

## ✅ Verification Checklist

After pushing to GitHub, verify:

- [ ] Go to: https://github.com/SnehaNayak2180/E-commerce-Website-
- [ ] You should see all your files
- [ ] Check these files are present:
  - [ ] `pom.xml`
  - [ ] `src/` folder
  - [ ] `render.yaml`
  - [ ] `Procfile`
  - [ ] `README.md`
- [ ] Check these files are NOT present:
  - [ ] `target/` folder
  - [ ] `.env` file

---

## 🎯 Next Steps After Git Push

1. **Verify Upload**: Check GitHub repository
2. **Deploy**: Follow `QUICK-START.md` for deployment
3. **Platform**: Choose Render.com or Railway.app
4. **Go Live**: Your app will be live in 10 minutes!

---

## 💡 Quick Tips

1. **First Time**: Git installation takes 5 minutes
2. **Configuration**: Only needed once
3. **Token**: Save your Personal Access Token securely
4. **Updates**: After first push, just use:
   ```bash
   git add .
   git commit -m "Update message"
   git push
   ```

---

## 📞 Need Help?

**Git Documentation**: https://git-scm.com/doc
**GitHub Help**: https://docs.github.com

---

**Installation Time**: 5 minutes
**Difficulty**: Easy
**One-time Setup**: Yes

**Let's install Git and deploy! 🚀**

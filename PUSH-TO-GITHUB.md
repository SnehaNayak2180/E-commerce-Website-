# 🔐 Push to GitHub - Authentication Required

## ⚠️ Current Issue: Permission Denied

You need to authenticate with GitHub to push code.

---

## ✅ Solution: Use Personal Access Token

### Step 1: Create Personal Access Token (2 minutes)

1. **Go to GitHub Settings**:
   - Open: https://github.com/settings/tokens
   - Or: GitHub → Click your profile → Settings → Developer settings → Personal access tokens → Tokens (classic)

2. **Generate New Token**:
   - Click: **"Generate new token"** → **"Generate new token (classic)"**
   
3. **Configure Token**:
   - **Note**: "E-commerce Deployment Token"
   - **Expiration**: 90 days (or No expiration)
   - **Select scopes**: Check **"repo"** (this will check all boxes under repo)
   
4. **Generate**:
   - Click: **"Generate token"** (bottom of page)
   - **IMPORTANT**: Copy the token NOW! You won't see it again!
   - Token looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

---

### Step 2: Push with Token

Open Command Prompt and run:

```bash
cd C:\Users\PRATIKSHA\Downloads\shopping-cart-spring-boot-main\shopping-cart-spring-boot-main

git push -u origin main
```

**When prompted**:
- **Username**: `SnehaNayak2180`
- **Password**: Paste your Personal Access Token (not your GitHub password!)

---

## 🔄 Alternative: Use GitHub Desktop (Easier)

### Option 1: GitHub Desktop (No Command Line)

1. **Download GitHub Desktop**:
   - Go to: https://desktop.github.com
   - Download and install

2. **Login**:
   - Open GitHub Desktop
   - File → Options → Accounts → Sign in to GitHub.com
   - Login with your GitHub account

3. **Add Repository**:
   - File → Add local repository
   - Choose folder: `C:\Users\PRATIKSHA\Downloads\shopping-cart-spring-boot-main\shopping-cart-spring-boot-main`
   - Click "Add repository"

4. **Publish**:
   - Click "Publish repository"
   - Uncheck "Keep this code private" (if you want it public)
   - Repository name: `E-commerce-Website-`
   - Click "Publish repository"

**Done!** ✅

---

## 🌐 Alternative: Upload via Web (No Git Required)

### Option 2: GitHub Web Interface

1. **Go to Your Repository**:
   - Open: https://github.com/SnehaNayak2180/E-commerce-Website-

2. **Upload Files**:
   - Click: **"Add file"** → **"Upload files"**
   
3. **Select Files**:
   - Open folder: `C:\Users\PRATIKSHA\Downloads\shopping-cart-spring-boot-main\shopping-cart-spring-boot-main`
   - Select ALL files and folders
   - **EXCEPT**: Don't select `target/` folder and `.env` file
   - Drag and drop to GitHub

4. **Commit**:
   - Commit message: "Initial commit - E-commerce application"
   - Click: **"Commit changes"**

**Done!** ✅

---

## 📋 Quick Command Reference

### If you have Personal Access Token:

```bash
# Navigate to project
cd C:\Users\PRATIKSHA\Downloads\shopping-cart-spring-boot-main\shopping-cart-spring-boot-main

# Push (will ask for username and token)
git push -u origin main

# Enter:
# Username: SnehaNayak2180
# Password: [Your Personal Access Token]
```

### Save Token (Optional - for future pushes):

```bash
# Store credentials
git config --global credential.helper store

# Next time you push, it will save your token
git push -u origin main
```

---

## ✅ Verify Upload

After successful push:

1. Go to: https://github.com/SnehaNayak2180/E-commerce-Website-
2. Refresh the page
3. You should see all your files! ✅

**Check these files are present**:
- ✅ `pom.xml`
- ✅ `src/` folder
- ✅ `render.yaml`
- ✅ `Procfile`
- ✅ `README.md`
- ✅ All documentation files

---

## 🎯 Recommended Approach

**For Beginners**: Use **GitHub Desktop** (Option 1)
- Easiest
- No command line
- Visual interface

**For Quick Upload**: Use **Web Interface** (Option 2)
- No installation needed
- Just drag and drop

**For Developers**: Use **Personal Access Token** (Command Line)
- Professional approach
- Faster for updates

---

## 🚀 After Successful Push

Once your code is on GitHub:

1. **Verify**: Check repository has all files
2. **Deploy**: Follow `QUICK-START.md` to deploy on Render
3. **Go Live**: Your app will be live in 10 minutes!

---

## 💡 Important Notes

1. **Never commit `.env` file** - Contains passwords (already in .gitignore)
2. **Token is like password** - Keep it secure
3. **Token expires** - Set expiration date when creating
4. **Save token** - You can't see it again after creation

---

## 📞 Need Help?

**GitHub Token Guide**: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-a-personal-access-token

**GitHub Desktop**: https://desktop.github.com

---

**Choose your method and push your code! 🚀**

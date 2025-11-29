# Push to GitHub - Quick Guide

## Step 1: Create Repository on GitHub

1. Go to https://github.com/new
2. **Repository name**: Choose a name (e.g., `dbt-snowflake-project`)
3. **Description**: "DBT project for Snowflake data transformation"
4. **Visibility**: Choose Public or Private
5. **IMPORTANT**: Do NOT initialize with README, .gitignore, or license
6. Click **"Create repository"**

## Step 2: Push Your Code

After creating the repository, GitHub will show you commands. Use these:

```powershell
# Add remote (replace YOUR_USERNAME and YOUR_REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# Verify remote was added
git remote -v

# Push to GitHub
git push -u origin main
```

## Step 3: Authentication

If prompted for credentials:
- **Username**: Your GitHub username
- **Password**: Use a Personal Access Token (PAT), not your GitHub password
  - Create PAT at: https://github.com/settings/tokens
  - Select scope: `repo` (full control of private repositories)
  - Copy the token and use it as your password

## Alternative: Using the Setup Script

You can also use the automated script:

```powershell
.\setup-github.ps1 -RepoName "your-repo-name" -GitHubUsername "your-username"
```

---

✅ **Your repository is clean and ready to push!**
- No credentials found
- No sensitive data
- All security issues resolved


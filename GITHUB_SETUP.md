# GitHub Repository Setup Guide

## Quick Setup (Recommended)

### Option 1: Using the PowerShell Script

1. **Create the repository on GitHub:**
   - Go to https://github.com/new
   - Choose a repository name (e.g., `dbt-snowflake-project`)
   - Select Public or Private
   - **DO NOT** initialize with README, .gitignore, or license
   - Click "Create repository"

2. **Run the setup script:**
   ```powershell
   .\setup-github.ps1 -RepoName "your-repo-name" -GitHubUsername "your-username"
   ```

   For a private repository:
   ```powershell
   .\setup-github.ps1 -RepoName "your-repo-name" -GitHubUsername "your-username" -Private
   ```

### Option 2: Manual Setup

1. **Create the repository on GitHub:**
   - Go to https://github.com/new
   - Repository name: `dbt-snowflake-project` (or your preferred name)
   - Choose visibility (Public/Private)
   - **DO NOT** initialize with README, .gitignore, or license
   - Click "Create repository"

2. **Add the remote and push:**
   ```powershell
   # Add remote (replace with your username and repo name)
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

   # Verify the remote was added
   git remote -v

   # Push to GitHub
   git push -u origin main
   ```

3. **If you need to authenticate:**
   - GitHub may prompt for credentials
   - Use a Personal Access Token (PAT) as your password
   - Create one at: https://github.com/settings/tokens
   - Required scope: `repo`

## Verification

After pushing, verify your repository:
- Visit: `https://github.com/YOUR_USERNAME/YOUR_REPO_NAME`
- Check that all files are present
- Verify the README displays correctly

## Troubleshooting

### Authentication Issues
If you encounter authentication errors:
1. Use a Personal Access Token instead of password
2. Enable 2FA on GitHub and use a PAT
3. Consider using GitHub Desktop or SSH keys

### Branch Name Issues
If your default branch is `master` instead of `main`:
```powershell
git branch -M main
git push -u origin main
```

### Remote Already Exists
If you need to change the remote URL:
```powershell
git remote set-url origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
```

## Next Steps

After successfully pushing:
1. ✅ Add repository description on GitHub
2. ✅ Add topics/tags (e.g., `dbt`, `snowflake`, `data-engineering`)
3. ✅ Set up branch protection rules (optional)
4. ✅ Add collaborators (if working in a team)
5. ✅ Configure GitHub Actions for CI/CD (optional)


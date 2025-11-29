# GitHub Repository Setup Script
# This script helps you set up and push to a new GitHub repository

param(
    [Parameter(Mandatory=$true)]
    [string]$RepoName,
    
    [Parameter(Mandatory=$false)]
    [string]$GitHubUsername = "",
    
    [Parameter(Mandatory=$false)]
    [switch]$Private = $false
)

Write-Host "🚀 Setting up GitHub repository..." -ForegroundColor Cyan

# Check if repo name is provided
if ([string]::IsNullOrWhiteSpace($RepoName)) {
    Write-Host "❌ Error: Repository name is required" -ForegroundColor Red
    Write-Host "Usage: .\setup-github.ps1 -RepoName 'your-repo-name' [-GitHubUsername 'your-username'] [-Private]" -ForegroundColor Yellow
    exit 1
}

# Check if remote already exists
$existingRemote = git remote get-url origin 2>$null
if ($existingRemote) {
    Write-Host "⚠️  Remote 'origin' already exists: $existingRemote" -ForegroundColor Yellow
    $response = Read-Host "Do you want to remove it and add a new one? (y/n)"
    if ($response -eq 'y' -or $response -eq 'Y') {
        git remote remove origin
    } else {
        Write-Host "Aborted." -ForegroundColor Red
        exit 1
    }
}

# Construct repository URL
if ([string]::IsNullOrWhiteSpace($GitHubUsername)) {
    $GitHubUsername = Read-Host "Enter your GitHub username"
}

$repoUrl = "https://github.com/$GitHubUsername/$RepoName.git"

Write-Host ""
Write-Host "📋 Repository Details:" -ForegroundColor Cyan
Write-Host "   Name: $RepoName"
Write-Host "   URL: $repoUrl"
Write-Host "   Visibility: $(if ($Private) { 'Private' } else { 'Public' })"
Write-Host ""

Write-Host "⚠️  IMPORTANT: Create the repository on GitHub first!" -ForegroundColor Yellow
Write-Host "   1. Go to https://github.com/new" -ForegroundColor White
Write-Host "   2. Repository name: $RepoName" -ForegroundColor White
Write-Host "   3. Choose $(if ($Private) { 'Private' } else { 'Public' }) visibility" -ForegroundColor White
Write-Host "   4. DO NOT initialize with README, .gitignore, or license" -ForegroundColor White
Write-Host "   5. Click 'Create repository'" -ForegroundColor White
Write-Host ""

$continue = Read-Host "Have you created the repository on GitHub? (y/n)"
if ($continue -ne 'y' -and $continue -ne 'Y') {
    Write-Host "Please create the repository first, then run this script again." -ForegroundColor Yellow
    exit 1
}

# Add remote
Write-Host "🔗 Adding remote 'origin'..." -ForegroundColor Cyan
git remote add origin $repoUrl

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to add remote" -ForegroundColor Red
    exit 1
}

# Verify remote
Write-Host "✅ Remote added successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "📤 Pushing to GitHub..." -ForegroundColor Cyan

# Push to main branch
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host "🌐 View your repository at: https://github.com/$GitHubUsername/$RepoName" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "❌ Push failed. Please check:" -ForegroundColor Red
    Write-Host "   1. Repository exists on GitHub" -ForegroundColor Yellow
    Write-Host "   2. You have push access" -ForegroundColor Yellow
    Write-Host "   3. Your credentials are correct" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "You can manually push using:" -ForegroundColor White
    Write-Host "   git push -u origin main" -ForegroundColor Gray
}


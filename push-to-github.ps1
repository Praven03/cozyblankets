# Script to push CozyBlankets website to GitHub
# Run this script after creating a GitHub repository

Write-Host "=== CozyBlankets GitHub Push Script ===" -ForegroundColor Cyan
Write-Host ""

# Check if git is configured
$gitName = git config --global user.name
$gitEmail = git config --global user.email

if (-not $gitName -or -not $gitEmail) {
    Write-Host "Git user information not configured." -ForegroundColor Yellow
    Write-Host ""
    $name = Read-Host "Enter your name (for Git commits)"
    $email = Read-Host "Enter your email (for Git commits)"
    
    git config --global user.name "$name"
    git config --global user.email "$email"
    Write-Host "Git configured successfully!" -ForegroundColor Green
    Write-Host ""
}

# Get GitHub repository URL
Write-Host "To push to GitHub, you need to:" -ForegroundColor Cyan
Write-Host "1. Go to https://github.com and create a new repository" -ForegroundColor White
Write-Host "2. Name it (e.g., 'cozyblankets' or 'blanket-ecommerce')" -ForegroundColor White
Write-Host "3. DO NOT initialize with README, .gitignore, or license" -ForegroundColor Yellow
Write-Host ""
$repoUrl = Read-Host "Enter your GitHub repository URL (e.g., https://github.com/username/repo-name.git)"

if ($repoUrl) {
    Write-Host ""
    Write-Host "Setting up remote and pushing..." -ForegroundColor Cyan
    
    # Check if remote already exists
    $remoteExists = git remote get-url origin 2>$null
    if ($remoteExists) {
        Write-Host "Remote 'origin' already exists. Updating..." -ForegroundColor Yellow
        git remote set-url origin $repoUrl
    } else {
        git remote add origin $repoUrl
    }
    
    # Check if we have commits
    $hasCommits = git log --oneline 2>$null
    if (-not $hasCommits) {
        Write-Host "Creating initial commit..." -ForegroundColor Cyan
        git commit -m "Initial commit: CozyBlankets e-commerce website"
    }
    
    # Push to GitHub
    Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
    git branch -M main
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✓ Successfully pushed to GitHub!" -ForegroundColor Green
        Write-Host "Your website is now on GitHub!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Next steps:" -ForegroundColor Cyan
        Write-Host "- Enable GitHub Pages in repository Settings → Pages" -ForegroundColor White
        Write-Host "- Your site will be live at: https://YOUR-USERNAME.github.io/REPO-NAME" -ForegroundColor White
    } else {
        Write-Host ""
        Write-Host "Error pushing to GitHub. Please check:" -ForegroundColor Red
        Write-Host "- Repository URL is correct" -ForegroundColor Yellow
        Write-Host "- You have access to the repository" -ForegroundColor Yellow
        Write-Host "- Repository exists on GitHub" -ForegroundColor Yellow
    }
} else {
    Write-Host "No repository URL provided. Exiting." -ForegroundColor Red
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")


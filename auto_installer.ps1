Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "StudentFlow Autonomous Installer" -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "Installing Chocolatey Package Manager..." -ForegroundColor Yellow

Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

Write-Host "`nInstalling Dependencies (Node.js, Git, pnpm, Docker)..." -ForegroundColor Yellow
choco install nodejs-lts git pnpm docker-desktop -y

Write-Host "`n=======================================================" -ForegroundColor Cyan
Write-Host "✅ Installation Tasks Completed!" -ForegroundColor Green
Write-Host "If this is your first time installing Docker, your computer MAY REQUIRE A RESTART." -ForegroundColor Red
Write-Host "Press any key to close this window..." -ForegroundColor Cyan
$Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown") | Out-Null

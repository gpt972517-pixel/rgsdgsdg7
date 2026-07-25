# ==============================================================================
# StudentFlow Enterprise Platform - Setup Script (Windows)
# Description: Automates the installation and local deployment of the monorepo.
# ==============================================================================

Write-Host "🚀 Starting StudentFlow Enterprise Platform Setup..." -ForegroundColor Cyan
Write-Host "======================================================" -ForegroundColor Cyan

# 1. Check Dependencies
Write-Host "🔍 Checking dependencies..."
if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Error "❌ Node.js is not installed. Please install Node.js v18+."
    exit 1
}
if (!(Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Error "❌ NPM is not installed."
    exit 1
}
if (!(Get-Command supabase -ErrorAction SilentlyContinue)) {
    Write-Host "⚠️ Supabase CLI is not installed. Local database testing will be limited." -ForegroundColor Yellow
    Write-Host "👉 Recommended: npm install -g supabase" -ForegroundColor Yellow
}

# 2. Install Monorepo Dependencies
Write-Host "📦 Installing Monorepo dependencies..."
npm install

# 3. Environment Variables
Write-Host "⚙️ Setting up environment variables..."
if (!(Test-Path .env)) {
    Copy-Item .env.example .env
    Write-Host "✅ Created .env file from .env.example" -ForegroundColor Green
} else {
    Write-Host "✅ .env file already exists" -ForegroundColor Green
}

# 4. Start Supabase (if available)
if (Get-Command supabase -ErrorAction SilentlyContinue) {
    Write-Host "🐳 Starting local Supabase instance..."
    supabase start
    
    Write-Host "🌱 Seeding database..."
    supabase db reset
}

# 5. Start Development Servers
Write-Host "🚀 Starting Turborepo Development Servers..." -ForegroundColor Cyan
Write-Host "======================================================" -ForegroundColor Cyan
Write-Host "👩‍🏫 Teacher Portal will be available at: http://localhost:5173"
Write-Host "👨‍👩‍👧‍👦 Parent Portal will be available at: http://localhost:5174"
Write-Host "🛡️  Admin Portal will be available at: http://localhost:5175"
Write-Host "======================================================" -ForegroundColor Cyan

npx turbo run dev

Write-Host "✅ Setup Complete!" -ForegroundColor Green

#!/bin/bash

# ==============================================================================
# StudentFlow Enterprise Platform - Setup Script
# Description: Automates the installation and local deployment of the monorepo.
# ==============================================================================

set -e

echo "🚀 Starting StudentFlow Enterprise Platform Setup..."
echo "======================================================"

# 1. Check Dependencies
echo "🔍 Checking dependencies..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js v18+."
    exit 1
fi
if ! command -v npm &> /dev/null; then
    echo "❌ NPM is not installed."
    exit 1
fi
if ! command -v supabase &> /dev/null; then
    echo "⚠️ Supabase CLI is not installed. Local database testing will be limited."
    echo "👉 Recommended: npm install -g supabase"
fi

# 2. Install Monorepo Dependencies
echo "📦 Installing Monorepo dependencies..."
npm install

# 3. Environment Variables
echo "⚙️ Setting up environment variables..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "✅ Created .env file from .env.example"
else
    echo "✅ .env file already exists"
fi

# 4. Start Supabase (if available)
if command -v supabase &> /dev/null; then
    echo "🐳 Starting local Supabase instance..."
    supabase start
    
    echo "🌱 Seeding database..."
    supabase db reset
fi

# 5. Start Development Servers
echo "🚀 Starting Turborepo Development Servers..."
echo "======================================================"
echo "👩‍🏫 Teacher Portal will be available at: http://localhost:5173"
echo "👨‍👩‍👧‍👦 Parent Portal will be available at: http://localhost:5174"
echo "🛡️  Admin Portal will be available at: http://localhost:5175"
echo "======================================================"
npx turbo run dev

echo "✅ Setup Complete!"

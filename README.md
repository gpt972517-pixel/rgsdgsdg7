# StudentFlow Enterprise Platform

An enterprise-grade educational management platform serving Teachers, Assistants, Parents, and Students. Built with a modern, scalable Serverless architecture.

## 🏗 Architecture Overview

- **Frontend:** React + Vite (Turborepo Monorepo)
- **Styling:** Tailwind CSS (RTL/Arabic default for Teacher/Parent, LTR for Admin)
- **State Management:** TanStack Query + Zustand
- **Backend/BaaS:** Supabase (PostgreSQL, GoTrue Auth, Storage)
- **Serverless:** Deno Edge Functions
- **Offline Support:** VitePWA + Workbox Service Workers

## 📂 Workspace Structure

```text
├── apps/
│   ├── public-site/       # Marketing landing page
│   ├── admin-portal/      # LTR Super Admin console for global tenant/billing management
│   ├── teacher-portal/    # PWA for Teachers & Assistants (Dashboards, Exams, Finances)
│   └── parent-portal/     # PWA for Parents & Students (Grades, Exams, Fees)
├── packages/
│   ├── types/             # Shared TypeScript domain models
│   ├── hooks/             # Shared React hooks (auth, offline status)
│   ├── ui/                # Shared React components
│   └── config/            # Shared Tailwind & ESLint configs
├── supabase/
│   ├── migrations/        # PostgreSQL schemas, RLS policies, and triggers
│   ├── functions/         # Deno Edge Functions (WhatsApp, Fees, PDF generation)
│   └── tests/             # pgTAP Database security tests
└── setup.sh / setup.ps1   # Automated environment bootstrapping scripts
```

## 🚀 Getting Started

### Automated Setup (Recommended)
If you have Node.js (v18+) and npm installed, simply run the setup script for your OS. It will install dependencies, configure environment variables, and boot the development servers.

- **Mac / Linux:** `./setup.sh`
- **Windows:** `.\setup.ps1`

### Manual Setup

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Environment Variables**
   ```bash
   cp .env.example .env
   ```

3. **Start Local Supabase Backend (Requires Docker & Supabase CLI)**
   ```bash
   supabase start
   supabase db reset
   ```

4. **Start Frontend Development Servers**
   ```bash
   npx turbo run dev
   ```
   - Teacher Portal: `http://localhost:5173`
   - Parent Portal: `http://localhost:5174`
   - Admin Portal: `http://localhost:5175`

### Running Tests
- **Frontend Unit Tests (Vitest):** `npx vitest`
- **E2E Tests (Playwright):** `npx playwright test`
- **Database Tests (pgTAP):** `supabase test db`

## 🛡 Security & Multi-Tenancy

Data isolation is guaranteed at the database level. We utilize PostgreSQL **Row Level Security (RLS)** in conjunction with custom JWT claims (`auth.jwt_tenant_id()` and `auth.jwt_role()`) to ensure that users can only ever query or mutate data belonging to their specific Center/Tenant. Assistants are restricted from financial routes via Frontend RBAC.

---
*Generated based on the StudentFlow Enterprise Architecture Documentation.*

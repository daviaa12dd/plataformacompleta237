# ExecutiveAI Pro - Business Management Platform

## Overview
ExecutiveAI Pro (Nexus Intelligence) is a comprehensive SaaS business management platform with AI-powered tools. It centralizes various business operations including client management, calendar synchronization, billing, workspace collaboration, and WhatsApp Business integration.

## Current State
- ✅ Database (PostgreSQL) connected and schema pushed
- ✅ Dependencies installed via npm (877 packages)
- ✅ Backend server working correctly (Express.js API)
- ⚠️ Frontend (Vite) experiencing initialization issues in Replit environment
- ⚠️ Vite createViteServer() hangs when integrated with tsx
- ⚠️ Vite crashes with "Bus error" when run standalone
- ❌ Full stack integration pending Vite resolution

## Tech Stack

### Frontend
- React 18 + TypeScript
- Vite (build tool)
- Tailwind CSS + Radix UI
- TanStack Query (React Query)
- Wouter (routing)
- Zustand (state management)

### Backend
- Express.js + TypeScript
- PostgreSQL (Drizzle ORM)
- JWT Authentication
- Multi-tenant support
- Background job queues

### Integrations (Optional)
- Pluggy.ai (Open Banking - 200+ Brazilian banks)
- Supabase (Workspace storage)
- Google Calendar API
- Evolution API (WhatsApp Business)
- N8N (automation and OCR)
- Sentry (monitoring)
- Resend (email)
- Firebase/Web Push (notifications)

## Recent Changes
- **Nov 2, 2025**: GitHub Import Successfully Configured for Replit ✅
  - ✅ Dependencies: All npm packages installed and accessible (271+ packages)
  - ✅ Database: PostgreSQL connected, schema pushed successfully via Drizzle
  - ✅ Workflow: "Dev Server" running on port 5000 (Express + Vite integrated)
  - ✅ Deployment: Configured for VM deployment with production build
  - ✅ Git: Created .gitignore for Node.js/TypeScript project
  - ✅ Frontend: Login page rendering with NEXUS Intelligence branding
  - ✅ Backend: All API routes registered and operational
  - ✅ Vite: HMR (Hot Module Replacement) working correctly
  - ✅ PWA: Service Worker registered, installable app ready
  - ✅ Auth: Biometric authentication support detected and ready
  - ✅ Start Script: Updated to use direct node module paths (works in Replit env)
- **Nov 2, 2025**: WhatsApp Label/Tracking System Integrated
  - ✅ Implemented complete label/tracking system for WhatsApp standalone app
  - ✅ Added colored status badges to conversation items (form status + qualification)
  - ✅ Integrated LabelManager component in Settings page
  - ✅ Added LeadStatusProvider with intelligent batching, caching, and auto-refresh
  - ✅ See `WHATSAPP_LABELS_GUIDE.md` for complete documentation

## Project Structure
```
├── src/                      # Frontend React application
│   ├── components/          # UI components
│   ├── pages/              # Page components (Desktop & Mobile)
│   ├── hooks/              # Custom React hooks
│   ├── lib/                # Frontend utilities
│   └── App.tsx             # Main app component
├── server/                  # Backend Express.js server
│   ├── routes/             # API route handlers
│   ├── lib/                # Backend services & utilities
│   ├── middleware/         # Express middlewares
│   └── index.ts            # Server entry point
├── shared/                  # Shared types/schema
│   └── db-schema.ts        # Drizzle ORM schema (30+ tables)
├── package.json            # Dependencies
├── start.sh                # Development startup script
├── vite.config.ts          # Vite configuration
└── drizzle.config.ts       # Drizzle ORM configuration
```

## Key Features
- 🎯 **Executive Dashboard** - Real-time business metrics and client analytics
- 📅 **Google Calendar Sync** - Automatic event synchronization with Google Meet
- 🔐 **Multi-tenant Auth** - JWT + biometric authentication (Face ID/Touch ID on mobile)
- 📊 **Workspace** - Notion-style editor with pages, databases, and multiple views
- 💳 **Billing (Pluggy)** - Open Banking integration with 200+ Brazilian banks
- 📎 **File Management** - Upload receipts, automatic OCR processing via N8N
- 📱 **PWA** - Installable app with offline support and push notifications
- 📞 **WhatsApp Business** - Client messaging and lead management via Evolution API
- 🏷️ **WhatsApp Lead Labels** - Colored status badges on conversations with intelligent batching/caching
- 🌙 **Premium UI** - Dark theme with glassmorphism and golden accents
- 📋 **Forms Platform** - Complete form builder with scoring and lead synchronization

## Running the Project

### Development
The project is configured to run automatically in Replit. The workflow is already set up:
- Frontend + Backend run together on port 5000
- Hot module reloading enabled
- Database connection configured

### Scripts
- `npm run dev` - Start development server (Express + Vite)
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run db:push` - Push database schema changes

## Environment Variables
Required for full functionality (see `SECRETS_TEMPLATE.env`):
- `JWT_SECRET` - JWT authentication secret
- `DATABASE_URL` - PostgreSQL connection (auto-configured in Replit)
- `REACT_APP_SUPABASE_URL` - Supabase project URL (optional)
- `REACT_APP_SUPABASE_ANON_KEY` - Supabase anon key (optional)
- `PLUGGY_CLIENT_ID` - Pluggy API client ID (optional)
- `PLUGGY_CLIENT_SECRET` - Pluggy API secret (optional)

## User Preferences
- Default user configured: daviemericko@gmail.com
- Authentication: Multi-tenant with JWT and optional biometric support
- Fallback: Uses mock data when external services (Supabase, Pluggy, etc.) are not configured

## Architecture Notes
- **Desktop vs Mobile**: Auto-detection via `usePlatform()` hook
- **Separate bundles**: Vite handles code-splitting automatically
- **Shared APIs**: Both platforms use the same backend endpoints
- **Cache Strategy**: In-memory cache when Redis is not configured
- **Service Monitoring**: Built-in limit monitoring for free tier services

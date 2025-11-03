# ExecutiveAI Pro - Business Management Platform

## Overview
ExecutiveAI Pro (Nexus Intelligence) is a comprehensive SaaS business management platform designed to centralize and optimize various business operations. It provides AI-powered tools for client management, calendar synchronization, billing, workspace collaboration, and WhatsApp Business integration. The platform aims to offer a complete solution for businesses to manage their operations efficiently, enhance client interactions, and drive growth.

## User Preferences
- Default user configured: daviemericko@gmail.com
- Authentication: Multi-tenant with JWT and optional biometric support
- Fallback: Uses mock data when external services (Supabase, Pluggy, etc.) are not configured

## System Architecture
The platform utilizes a modern full-stack architecture with a React 18 + TypeScript frontend and an Express.js + TypeScript backend.

**UI/UX Decisions:**
- **Premium UI:** Features a dark theme with glassmorphism effects and golden accents for a sophisticated look.
- **Responsive Design:** Auto-detection for desktop vs. mobile platforms via a `usePlatform()` hook.
- **PWA Features:** Installable as a Progressive Web App with offline support and push notifications.

**Technical Implementations:**
- **Frontend:** Built with Vite for fast development and optimized builds, Tailwind CSS for styling, Radix UI for accessible components, TanStack Query for data fetching, Wouter for routing, and Zustand for state management.
- **Backend:** Express.js server with PostgreSQL as the database, managed by Drizzle ORM. Implements JWT authentication and supports multi-tenancy. Includes background job queues.
- **Workspace:** A Notion-style editor supporting pages, databases, and multiple views.
- **Billing:** Open Banking integration for financial operations.
- **File Management:** Supports receipt uploads with automatic OCR processing.
- **WhatsApp Integration:** Client messaging and lead management with colored status badges on conversation items, intelligent batching, caching, and auto-refresh for lead status.
- **Forms Platform:** A complete form builder with scoring and lead synchronization capabilities.
- **Authentication:** Supports JWT and biometric authentication (Face ID/Touch ID on mobile).

**System Design Choices:**
- **Code Structure:** Organized into `src/` for frontend, `server/` for backend, and `shared/` for common types and schemas.
- **Development Workflow:** Configured for automatic execution in Replit, with integrated frontend and backend on port 5000 and hot module reloading.
- **Cache Strategy:** Employs an in-memory cache when a Redis instance is not configured.
- **Service Monitoring:** Includes built-in limit monitoring for free-tier external services.

## External Dependencies
- **PostgreSQL:** Primary database, managed via Drizzle ORM.
- **Supabase:** Used for workspace storage.
- **Google Calendar API:** For automatic event synchronization.
- **Evolution API:** For WhatsApp Business integration, client messaging, and lead management.
- **Pluggy.ai:** For Open Banking integration with 200+ Brazilian banks.
- **N8N:** Used for automation and OCR processing of uploaded receipts.
- **Sentry:** For application monitoring.
- **Resend:** For email services.
- **Firebase/Web Push:** For push notifications.
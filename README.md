<div align="center">

<img src="mobile/assets/images/logo.png" alt="Quick+ PhishGuard" width="110" height="110" style="border-radius: 28px;" />

# Quick+ PhishGuard

**AI-Powered Phishing Detection & Community Defense Platform**

*Protecting Indian users from SMS scams, phishing URLs, and social engineering attacks*
*with on-device ML + cloud intelligence — built for 1.4 billion potential targets.*

<br/>

[![Python](https://img.shields.io/badge/Python-3.11-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.109-009688?style=for-the-badge&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Next.js](https://img.shields.io/badge/Next.js-14-000000?style=for-the-badge&logo=nextdotjs&logoColor=white)](https://nextjs.org)

[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)](https://postgresql.org)
[![Redis](https://img.shields.io/badge/Redis-7-DC382D?style=for-the-badge&logo=redis&logoColor=white)](https://redis.io)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://docker.com)
[![License](https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge)](LICENSE)

[![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20DDD-7c3aed?style=for-the-badge)](#architecture)
[![Auth](https://img.shields.io/badge/Auth-JWT%20RS256-f59e0b?style=for-the-badge)](#security)
[![ML](https://img.shields.io/badge/ML-TFLite%20%2B%20Cloud-ef4444?style=for-the-badge)](#ml-pipeline)
[![CI/CD](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-2563eb?style=for-the-badge&logo=githubactions&logoColor=white)](#cicd)

</div>

---

## Table of Contents

- [The Problem](#-the-problem)
- [What Quick+ Solves](#-what-quick-solves)
- [Architecture](#-architecture)
- [ML Pipeline](#-ml-pipeline)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Features](#-features)
- [Security Model](#-security-model)
- [API Reference](#-api-reference)
- [Database Schema](#-database-schema)
- [Getting Started](#-getting-started)
- [Environment Variables](#-environment-variables)
- [Deployment](#-deployment)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🚨 The Problem

India sees **over 1.2 million cyber fraud cases per year**. The most common attack vector? Your SMS inbox.

```
"Dear Customer, Your KYC is incomplete. Your account will be blocked.
 Click here to verify: bit.ly/verify-sbi-now"
```

- ✗ Built-in SMS apps have **zero phishing detection**
- ✗ Existing tools are trained on **English/Western patterns**, missing Indian scam vocabulary
- ✗ No platform harnesses **crowdsourced Indian threat intelligence**
- ✗ Privacy-invasive solutions upload **all your messages** to the cloud

---

## 💡 What Quick+ Solves

**Quick+ PhishGuard** is a full-stack anti-phishing platform purpose-built for India's digital ecosystem.

| Capability | How |
|---|---|
| **Instant detection** | TFLite model runs fully on-device — zero latency, zero privacy risk |
| **Deep analysis** | Cloud FastAPI backend applies pattern matching + URL reputation + ML |
| **Community defense** | Users report scams → community votes → patterns promoted to global shield |
| **India-aware** | Trained on real KYC, UPI, TRAI, OTP, and banking fraud patterns |
| **Native protection** | Kotlin PhishGuard overlay surfaces alerts without leaving the current app |

---

## 🏗️ Architecture

```
╔══════════════════════════════════════════════════════════════════════════╗
║                         Quick+ PhishGuard Platform                       ║
╠═══════════════════╦══════════════════════╦═══════════════════════════════╣
║   📱 MOBILE APP   ║    🖥️  BACKEND API    ║       🌐 LANDING PAGE         ║
║   Flutter 3.x     ║    FastAPI + Python   ║       Next.js 14              ║
╠═══════════════════╬══════════════════════╬═══════════════════════════════╣
║                   ║                      ║                               ║
║  ┌─────────────┐  ║  ┌────────────────┐  ║  ┌───────────────────────┐    ║
║  │ On-Device   │  ║  │   API Layer    │  ║  │   Marketing Site      │    ║
║  │ TFLite ML   │──╬─▶│  /api/v1/      │  ║  │   + Download Portal   │    ║
║  │ (offline)   │  ║  ├────────────────┤  ║  │   + Live Demo         │    ║
║  └─────────────┘  ║  │  Application   │  ║  └───────────────────────┘    ║
║                   ║  │  Services      │  ║                               ║
║  ┌─────────────┐  ║  ├────────────────┤  ║                               ║
║  │ Community   │──╬─▶│  Domain        │  ║                               ║
║  │ Shield      │  ║  │  Models        │  ║                               ║
║  └─────────────┘  ║  ├────────────────┤  ║                               ║
║                   ║  │ Infrastructure │  ║                               ║
║  ┌─────────────┐  ║  │ DB│Cache│Jobs  │  ║                               ║
║  │ Clipboard   │──╬─▶│ Auth│Events│ML │  ║                               ║
║  │ Monitor     │  ║  └────────────────┘  ║                               ║
║  └─────────────┘  ║                      ║                               ║
╚═══════════════════╩══════════════════════╩═══════════════════════════════╝
                              │
              ┌───────────────┼───────────────┐
              │               │               │
       ┌──────▼──────┐ ┌──────▼──────┐ ┌─────▼──────┐
       │ PostgreSQL  │ │    Redis    │ │   Celery   │
       │     16      │ │      7      │ │  Workers   │
       └─────────────┘ └─────────────┘ └────────────┘
```

### Clean Architecture Layers

The backend is structured following **Clean Architecture + Domain-Driven Design** — zero business logic leaks into routes or infrastructure:

| Layer | Responsibility | Path |
|---|---|---|
| **API** | HTTP endpoints, request/response serialization, OpenAPI schema | `backend/api/v1/` |
| **Application** | Business orchestration, use-case services, transaction boundaries | `backend/application/` |
| **Domain** | Entities, value objects, domain interfaces, business rules | `backend/domain/` |
| **Infrastructure** | DB, cache, auth, email, events, jobs, middleware, resilience | `backend/infrastructure/` |

> **Dependency rule strictly enforced:** Domain has zero external imports. Infrastructure implements domain interfaces. Application orchestrates. API calls application only.

---

## 🤖 ML Pipeline

Quick+ uses a **two-tier detection pipeline** — privacy-first, latency-optimised:

```
Incoming SMS / URL / Clipboard content
        │
        ▼
┌───────────────────────────────────────┐
│         TIER 1 — ON-DEVICE            │
│  TensorFlow Lite (Dart FFI)           │
│  • Runs fully offline                 │
│  • <50ms inference                    │
│  • No data leaves the device          │
│  • Verdict: SAFE / SUSPICIOUS / PHISH │
└──────────────┬────────────────────────┘
               │ SUSPICIOUS or PHISH?
               ▼
┌───────────────────────────────────────┐
│         TIER 2 — CLOUD ANALYSIS       │
│  FastAPI ML Service                   │
│  • Pattern regex (India-specific)     │
│  • URL reputation check               │
│  • Community-reported threat DB       │
│  • Confidence scoring + indicators    │
└───────────────────────────────────────┘
               │
               ▼
        Final Verdict + Confidence Score
        Stored in ScanHistory (encrypted)
```

**India-Specific Pattern Categories Detected:**
- 🏦 Banking fraud (SBI, HDFC, ICICI impersonation)
- 📱 UPI scam messages (PhonePe, GPay, Paytm lures)
- 🏛️ TRAI/DoT suspension threats
- 🆔 KYC fraud (Aadhaar, PAN linkage scams)
- 🔐 OTP harvesting attacks
- 🎁 Lottery / prize scams targeting rural users

---

## 🛠️ Tech Stack

### Backend
| Package | Version | Role |
|---|---|---|
| `fastapi` | 0.109.2 | Async REST API framework |
| `uvicorn[standard]` | 0.27.1 | ASGI server (libuv loop) |
| `pydantic` + `pydantic-settings` | 2.6.1 | Schema validation + typed settings |
| `prisma` (Python) | 0.15.0 | Type-safe ORM + Postgres client |
| `pyjwt[crypto]` | 2.8.0 | RS256 asymmetric JWT |
| `passlib[bcrypt]` | 1.7.4 | Password hashing |
| `cryptography` | 42.0.2 | Key management |
| `redis[hiredis]` | 5.0.1 | Cache + Celery broker (C-extension) |
| `celery[redis]` | 5.3.6 | Distributed task queue |
| `slowapi` | 0.1.9 | Per-endpoint rate limiting |
| `structlog` | 24.1.0 | Structured JSON logging |
| `httpx` | 0.27.0 | Async HTTP client (URL reputation) |
| `pytest` + `pytest-asyncio` | 7.4.4 | Test suite |
| `gunicorn` | 21.2.0 | Process manager (production) |

### Mobile (Flutter)
| Package | Version | Role |
|---|---|---|
| `flutter_riverpod` | ^2.5.1 | Reactive state management |
| `go_router` | ^14.2.0 | Declarative navigation |
| `dio` | ^5.7.0 | HTTP client + interceptors |
| `hive_flutter` + `hive` | ^1.1.0 | Local NoSQL storage |
| `flutter_secure_storage` | ^9.2.2 | Encrypted token storage |
| `google_fonts` | ^6.2.1 | Typography |
| `connectivity_plus` | ^6.0.5 | Network state detection |
| `shimmer` | ^3.0.0 | Skeleton loading states |
| `share_plus` | ^10.0.2 | Share scam reports |

### Infrastructure
| Tool | Purpose |
|---|---|
| **PostgreSQL 16** | Primary database |
| **Redis 7** | Cache, rate limit store, Celery broker |
| **Nginx** | Reverse proxy, TLS termination |
| **Docker + Compose** | Dev + production containerisation |
| **GitHub Actions** | CI/CD: lint → test → build → deploy |
| **Railway** | Cloud backend hosting |
| **Next.js 14** | Landing page + download portal |

---

## 📁 Project Structure

```
Quick+/
├── backend/                         # 🖥️  FastAPI Backend (Clean Architecture)
│   ├── api/v1/
│   │   ├── endpoints/               # Route handlers — auth, scanner, community, admin
│   │   ├── responses.py             # Standardised API response envelope
│   │   └── router.py                # v1 router aggregator
│   │
│   ├── application/                 # Business logic layer (use cases)
│   │   ├── admin/                   # Admin management
│   │   ├── auth/                    # Authentication flows
│   │   ├── community/               # Community Shield service
│   │   ├── ml/                      # ML model lifecycle management
│   │   ├── scanner/                 # Phishing scan orchestration
│   │   └── users/                   # User profile management
│   │
│   ├── domain/                      # Pure domain layer — no external deps
│   │   ├── auth/                    # Auth entities + value objects
│   │   ├── community/               # Community entities
│   │   ├── scanner/                 # Scanner entities + verdict types
│   │   ├── shared/                  # Shared primitives
│   │   └── users/                   # User aggregate root
│   │
│   ├── infrastructure/              # Framework adapters
│   │   ├── cache/                   # Redis caching layer
│   │   ├── concurrency/             # Async utilities + locks
│   │   ├── config/                  # Pydantic settings
│   │   ├── database/                # Prisma client + migrations
│   │   ├── email/                   # Transactional email
│   │   ├── events/                  # Domain event bus + registry
│   │   ├── external/                # Third-party API clients
│   │   ├── i18n/                    # Internationalisation
│   │   ├── jobs/                    # Celery task definitions
│   │   ├── middleware/              # CORS, CSRF, idempotency, rate limit, security headers
│   │   ├── resilience/              # Circuit breaker + retry logic
│   │   └── security/                # JWT, bcrypt, RBAC
│   │
│   ├── tests/                       # Pytest suite (unit + integration + e2e)
│   ├── prisma/                      # DB schema + seed scripts
│   ├── main.py                      # App factory + lifespan hooks
│   ├── Dockerfile                   # Multi-stage production image
│   ├── railway.toml                 # Railway deployment config
│   └── nixpacks.toml                # Nixpacks build config
│
├── mobile/                          # 📱 Flutter Mobile App
│   ├── lib/
│   │   ├── app/                     # App shell, routing (go_router)
│   │   ├── core/
│   │   │   ├── config/              # API base URL, env flags
│   │   │   ├── network/             # Dio client + auth interceptor
│   │   │   ├── services/            # Background SMS listener, clipboard monitor
│   │   │   ├── theme/               # Material Design 3 tokens
│   │   │   └── widgets/             # Shared UI components
│   │   └── features/
│   │       ├── auth/                # Login, register, token refresh
│   │       ├── scanner/             # Scan flow, history, verdict screen
│   │       ├── community/           # Report browser, vote, submit
│   │       ├── onboarding/          # First-launch setup
│   │       └── settings/            # Preferences, about, permissions
│   ├── android/                     # Kotlin — PhishGuard overlay service
│   ├── ios/                         # iOS native config
│   └── pubspec.yaml
│
├── landing/                         # 🌐 Next.js 14 — Marketing + Download Portal
│   └── app/
│       ├── components/              # Animated hero, feature cards, CTA
│       ├── about/                   # About page
│       ├── careers/                 # Careers page
│       └── contact/                 # Contact + support
│
├── docs/                            # 📚 Architecture docs, ADRs, progress tracking
├── scripts/                         # 🔧 deploy.sh, SSL gen, model training, Redis verify
├── nginx/nginx.conf                 # Reverse proxy config
├── .github/workflows/ci.yml         # GitHub Actions pipeline
├── docker-compose.yml               # Local dev stack
└── docker-compose.prod.yml          # Production stack
```

---

## ✨ Features

### 📱 Mobile App

| Feature | Detail |
|---|---|
| **Real-Time SMS Scanning** | Background notification listener auto-scans every incoming message |
| **Clipboard Monitor** | Detects phishing URLs the moment you copy them |
| **On-Device TFLite** | Instant offline detection — sensitive content never leaves your device |
| **PhishGuard Overlay** | Native Android Kotlin overlay shows real-time alerts without app switching |
| **Community Shield** | Submit scam reports, vote on others, directly shaping the global threat DB |
| **Scan History** | Full log of every scan with verdict, confidence score, and indicators |
| **Material Design 3** | Dark mode, dynamic colour, responsive layout |
| **Offline-First** | Hive local cache — core features work with zero connectivity |

### 🖥️ Backend API

| Feature | Detail |
|---|---|
| **JWT RS256 Auth** | Asymmetric key pair; refresh token rotation with family-based reuse detection |
| **Two-Tier ML Pipeline** | On-device TFLite + cloud deep analysis; only suspicious content escalates |
| **Community Shield API** | Submit, browse, vote, and promote scam patterns to the global database |
| **RBAC** | Three roles — User, Moderator, Admin — enforced at service layer |
| **Rate Limiting** | Per-endpoint limits via SlowAPI + Redis; prevents abuse and enumeration |
| **Idempotency Middleware** | Safe mutation retries via `X-Idempotency-Key` header |
| **CSRF Protection** | Double-submit cookie pattern across all state-mutating endpoints |
| **Security Headers** | CSP, HSTS, X-Frame-Options, X-Content-Type-Options on every response |
| **Circuit Breaker** | Resilience layer wraps all external calls; degrades gracefully under failure |
| **Domain Events** | Decoupled event bus triggers async side-effects (email, jobs, audit) |
| **Structured Logging** | `structlog` JSON logs with `request_id` tracing across every request |
| **Audit Trail** | Immutable log of all security-critical events per user |

### 🌐 Landing Page

| Feature | Detail |
|---|---|
| **Animated Hero** | Smooth scroll animations with real product previews |
| **Live Demo** | Interactive phishing detector — test any URL or SMS without installing the app |
| **Download Portal** | Direct APK distribution with version tracking |
| **SEO Optimised** | Server-rendered with Next.js 14 — perfect Core Web Vitals |

---

## 🔒 Security Model

```
Authentication Flow
───────────────────
Client → POST /auth/login
       ← access_token (RS256, 15min TTL)
       ← refresh_token (opaque, 30d TTL, stored in HttpOnly cookie)

Client → POST /auth/refresh  [sends refresh_token cookie]
       ← new access_token + new refresh_token  (rotation)
       ← old refresh_token immediately revoked

Refresh Token Family Detection:
  If a revoked token is reused → entire family invalidated → user forced to re-login
```

| Layer | Control |
|---|---|
| **Transport** | TLS via Nginx, HSTS enforced |
| **Authentication** | JWT RS256 — private key never leaves the server |
| **Password Storage** | bcrypt via Passlib (cost factor 12) |
| **CSRF** | Double-submit cookie on all mutating routes |
| **Rate Limiting** | SlowAPI + Redis — per IP, per endpoint |
| **Input Validation** | Pydantic v2 on every route — no raw `request.body` ever trusted |
| **SQL Injection** | Prisma parameterised queries — raw SQL forbidden |
| **Audit Logging** | `{ userId, action, ip, timestamp, result }` on every auth event |
| **Error Responses** | Standardised envelope — zero stack traces or internal messages to clients |

> **Responsible Disclosure:** If you discover a security vulnerability, **do not open a public issue.** Email the maintainers directly.

---

## 📡 API Reference

Base URL: `/api/v1`

All responses follow a standardised envelope:

```json
// Success
{ "success": true, "data": { ... } }

// Error
{ "success": false, "error": { "code": "NOT_FOUND", "message": "Resource not found" } }
```

| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `POST` | `/auth/register` | ❌ | Create new account |
| `POST` | `/auth/login` | ❌ | Issue JWT access + refresh tokens |
| `POST` | `/auth/refresh` | 🍪 Cookie | Rotate refresh token |
| `POST` | `/auth/logout` | ✅ | Revoke token family |
| `POST` | `/scanner/scan` | ✅ | Submit SMS/URL for analysis |
| `GET` | `/scanner/history` | ✅ | Paginated scan history |
| `POST` | `/community/reports` | ✅ | Submit a scam report |
| `GET` | `/community/reports` | ✅ | Browse community reports |
| `POST` | `/community/reports/:id/vote` | ✅ | Confirm or reject a report |
| `GET` | `/admin/users` | ✅ Admin | User management |
| `GET` | `/health` | ❌ | System health (DB + Redis status) |

> 📖 Full interactive Swagger UI available at `/docs` in development mode.

---

## 🗄️ Database Schema

```mermaid
erDiagram
    User ||--o{ RefreshToken : has
    User ||--o{ ScanHistory : creates
    User ||--o{ ReportedScam : reports
    User ||--o{ ReportVote : votes
    User ||--o{ UserSession : has
    User ||--o{ AuditLog : triggers
    User ||--o{ EmailVerificationToken : has
    User ||--o{ PasswordResetToken : has

    ReportedScam ||--o{ ReportVote : receives
    ReportedScam }o--o| PhishingPattern : promotes_to

    User {
        uuid id PK
        varchar email UK
        varchar username UK
        varchar password_hash
        enum role
        boolean is_active
        boolean is_email_verified
        int version
        timestamp created_at
    }

    ScanHistory {
        uuid id PK
        uuid user_id FK
        text content
        enum content_type
        enum verdict
        float confidence
        enum tier
        enum source
        json indicators
    }

    ReportedScam {
        uuid id PK
        uuid reporter_id FK
        text content
        enum category
        int confirmation_count
        int rejection_count
        boolean is_promoted
    }

    PhishingPattern {
        uuid id PK
        text pattern_value
        enum pattern_type
        enum pattern_source
        int confirmation_count
        boolean is_active
    }
```

**14 models** across 4 bounded contexts: **Auth**, **Scanner**, **Community**, and **Infrastructure**.

---

## 🚀 Getting Started

### Prerequisites

| Tool | Version | Notes |
|---|---|---|
| Python | 3.11+ | Backend runtime |
| Flutter | 3.10+ | Mobile development |
| Node.js | 18+ | Landing page |
| Docker | 24+ | Recommended — spins up Postgres + Redis automatically |

---

### Option A — Docker (Recommended)

The fastest way to run the full stack locally:

```bash
git clone https://github.com/QuickPlus26/QuickPlus.git
cd QuickPlus

# Start API + PostgreSQL + Redis + Celery Worker
docker compose up -d

# API:      http://localhost:8000
# Swagger:  http://localhost:8000/docs
# Health:   http://localhost:8000/health
```

---

### Option B — Local Dev Setup

**1. Clone**
```bash
git clone https://github.com/QuickPlus26/QuickPlus.git
cd QuickPlus
```

**2. Backend**
```bash
cd backend
python -m venv .venv
source .venv/bin/activate       # macOS / Linux
# .venv\Scripts\activate        # Windows

pip install -r requirements.txt
cp .env.example .env            # Fill in DB, Redis, JWT key paths

prisma generate
prisma db push
python prisma/seed.py

uvicorn main:app --reload --port 8000
```

**3. Mobile**
```bash
cd mobile
flutter pub get
flutter run                     # Requires a connected Android/iOS device or emulator
```

**4. Landing Page**
```bash
cd landing
npm install
npm run dev                     # http://localhost:3000
```

---

## 🔑 Environment Variables

Create `backend/.env` from `backend/.env.example`:

| Variable | Description | Required |
|---|---|---|
| `DATABASE_URL` | PostgreSQL connection string (pooled) | ✅ |
| `DIRECT_URL` | Direct DB connection (bypasses PgBouncer) | ✅ |
| `REDIS_URL` | Redis connection string | ✅ |
| `JWT_PRIVATE_KEY_FILE` | Path to RS256 private key `.pem` | ✅ |
| `JWT_PUBLIC_KEY_FILE` | Path to RS256 public key `.pem` | ✅ |
| `ENVIRONMENT` | `development` / `staging` / `production` | ✅ |
| `CORS_ORIGINS` | Allowed CORS origins — JSON array string | ✅ |
| `DEBUG` | Enable debug mode + Swagger in production | ❌ |
| `APP_NAME` | Application display name | ❌ |
| `APP_VERSION` | API version string | ❌ |

Generate RS256 key pair:
```bash
cd backend/secrets
openssl genrsa -out private.pem 2048
openssl rsa -in private.pem -pubout -out public.pem
```

---

## 🚢 Deployment

### Docker Production

```bash
docker compose -f docker-compose.prod.yml up -d
```

Includes: Nginx TLS termination, Gunicorn process manager, Celery worker, health checks.

### Railway

The backend is pre-configured for [Railway](https://railway.app):
- `railway.toml` — build & start commands
- `nixpacks.toml` — build environment (Python 3.11, Prisma generation)
- Automatic `prisma generate` during build phase

### CI/CD Pipeline (GitHub Actions)

`.github/workflows/ci.yml` runs on every push to `main`:

```
1. Lint & Type Check  →  Ruff linting + pyright type checking
2. Backend Tests      →  Pytest with live PostgreSQL + Redis services
3. Docker Build       →  Multi-stage image pushed to GHCR
4. Deploy             →  SSH-based rolling deployment to production
```

---

## 🤝 Contributing

1. **Fork** the repository
2. Create a feature branch — `git checkout -b feat/your-feature`
3. Write your changes following the existing architecture patterns
4. Ensure all tests pass — `pytest backend/tests/`
5. **Open a Pull Request** with a clear description

### Commit Convention ([Conventional Commits](https://www.conventionalcommits.org/))

| Prefix | When |
|---|---|
| `feat:` | New feature |
| `fix:` | Bug fix |
| `docs:` | Documentation only |
| `refactor:` | Code restructuring, no behaviour change |
| `test:` | Adding or fixing tests |
| `chore:` | Maintenance, dependency updates |
| `ci:` | CI/CD pipeline changes |

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**Quick+ PhishGuard** — Built to protect 1.4 billion people, one SMS at a time.

*Built with ❤️ by the Quick+ Team*

</div>

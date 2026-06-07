# FinSight Backend

Spring Boot REST API for the **FinSight** digital banking platform.

## What This App Does

FinSight is a full-stack personal banking demo where users can:

- Register and sign in securely (JWT access + refresh tokens)
- View a financial dashboard with balances, charts, and recent activity
- Manage bank accounts (Savings, Current)
- Deposit, withdraw, and transfer money between accounts
- Chat with **Maya**, an AI banking assistant

This repository contains the **backend API** (Java/Spring Boot). The React frontend lives in [finsight-frontend](https://github.com/mdzeeshan-2/finsight-frontend).

## Live Demo

| | |
|---|---|
| **App URL** | https://mdzeeshan-finsight.vercel.app |
| **Demo email** | `demo@finsight.com` |
| **Demo password** | `password123` |

Open the link above, click **Sign In**, and use the demo credentials to explore the dashboard, accounts, transactions, and AI chat.

## Tech Stack

- Java 21 · Spring Boot 3.2 · PostgreSQL
- JWT (HS256) authentication · OpenAI-compatible API (Maya AI)
- Swagger UI for API exploration

## API Endpoints

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/auth/register` | Public | Register + auto-create Savings account |
| POST | `/api/auth/login` | Public | Login |
| POST | `/api/auth/refresh` | Refresh token | New access token |
| GET | `/api/auth/me` | JWT | Current user profile |
| GET | `/api/dashboard` | JWT | Dashboard stats |
| GET/POST | `/api/accounts` | JWT | List / create accounts |
| POST | `/api/transactions/deposit` | JWT | Deposit money |
| POST | `/api/transactions/withdraw` | JWT | Withdraw money |
| POST | `/api/transactions/transfer` | JWT | Transfer by account number |
| POST | `/api/ai/chat` | JWT | Chat with Maya |

**Swagger UI:** `/swagger-ui.html` · **Health:** `/actuator/health`

## Local Setup

### Prerequisites

- JDK **21** (required — Java 25 breaks Lombok compilation)
- Maven 3.9+
- PostgreSQL 14+ (or Docker)

### 1. Start PostgreSQL

```bash
docker compose up -d
```

### 2. Run the API

```bash
export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
export PATH="$JAVA_HOME/bin:$PATH"
export JWT_SECRET='local-dev-secret-key-minimum-32-characters-long'
export DB_USERNAME='postgres'
export DB_PASSWORD='password'
export DATABASE_URL='jdbc:postgresql://localhost:5432/finsight'
export CORS_ALLOWED_ORIGINS='http://localhost:5173'
chmod +x start-local.sh
./start-local.sh
```

API: http://localhost:8080

## Environment Variables

| Variable | Description |
|----------|-------------|
| `DATABASE_URL` | JDBC PostgreSQL URL |
| `DB_USERNAME` | Database user |
| `DB_PASSWORD` | Database password |
| `JWT_SECRET` | Secret key (min 32 chars) |
| `OPENAI_API_KEY` | OpenAI/Groq key for Maya AI (optional) |
| `CORS_ALLOWED_ORIGINS` | Allowed frontend origins |

See `.env.example` for a template.

## Deployment

Backend is designed for **Railway** (Docker + PostgreSQL). Frontend is on **Vercel**. See the frontend repo `DEPLOYMENT.md` for the full production guide.

## Author

**Md Zeeshan** — [GitHub](https://github.com/mdzeeshan-2)

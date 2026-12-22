# Scalix Cloud Examples

Minimal, production-ready starter templates for deploying web apps, APIs, and Docker containers to **[Scalix Cloud](https://scalix.world)** using **Scalix Build** and **Scalix Run** (scale-to-zero, public HTTPS, automatic SSL, EU sovereign bare metal).

No `render.yaml` or `fly.toml` required — **Scalix Build** auto-detects Node, Python, Go, Rust, and static sites directly from your repo (or builds your `Dockerfile` as-is) in an isolated ephemeral microVM.

## Templates

| Template | Stack | Dockerfile Needed? | Database |
|---|---|---|---|
| [`fastapi-postgres/`](./fastapi-postgres) | Python 3.12 + FastAPI + Uvicorn | No (auto-detected) | ScalixNova Postgres (`DATABASE_URL`) |
| [`nextjs-app/`](./nextjs-app) | Node 22 + Next.js | No (auto-detected) | Optional |
| [`django-postgres/`](./django-postgres) | Python 3.12 + Django + Gunicorn | No (auto-detected) | ScalixNova Postgres (`DATABASE_URL`) |
| [`go-api/`](./go-api) | Go 1.22 net/http | No (auto-detected) | Optional |
| [`rust-axum/`](./rust-axum) | Rust + Axum | No (auto-detected) | Optional |
| [`docker-custom/`](./docker-custom) | Custom `Dockerfile` | Yes | Optional |

## Three Ways to Deploy

### 1. One-Command CLI Deploy
```bash
npm install -g scalix-cloud
scalix-cloud login
scalix-cloud deploy ./fastapi-postgres
```

### 2. Automated Git-Triggered CI/CD (Recommended for Production)
Install the **Scalix GitHub App** in **Console → Project → Settings → Integrations**, then connect your repo so every push to `main` automatically builds and deploys:
```bash
curl -X POST https://api.scalix.world/v1/integrations \
  -H "Authorization: Bearer $SCALIX_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "provider": "github",
    "repo_url": "https://github.com/yourorg/your-app",
    "branch_filter": "main",
    "auto_build": true,
    "auto_deploy": true,
    "service_id": "svc_...",
    "preview_enabled": true
  }'
```

### 3. Deploy from an AI Coding Agent (MCP)
Connect any MCP client (Antigravity, Claude Code, VS Code, Cursor, Codex) to `https://api.scalix.world/v1/mcp` (OAuth 2.1 or API key) and ask it to run `scalix_build_create` → `scalix_run_deploy` → `scalix_domain_add`.

## Docs & Links
- [Scalix Build Docs](https://docs.scalix.world/build)
- [Scalix Run Deployment Docs](https://docs.scalix.world/run/deployments)
- [ScalixNova Serverless Postgres](https://docs.scalix.world/database)
- [Scalix Cloud MCP (`world.scalix/cloud`)](https://github.com/scalixworld/scalix-cloud-mcp)

# Scalix Cloud Examples

Minimal, production-ready starter templates for deploying **16 languages & frameworks + AI agents** to **[Scalix Cloud](https://scalix.world)** using **Scalix Build** and **Scalix Run** (scale-to-zero, public HTTPS, automatic SSL, EU sovereign bare metal).

No `render.yaml` or `fly.toml` required — **Scalix Build** auto-detects Node, Python, Go, Rust, and static sites directly from your repo, and builds any other language from a standard `Dockerfile` in an isolated ephemeral microVM.

## Zero-Dockerfile Templates (Auto-Detected by Scalix Build)

| Template | Stack | Database |
|---|---|---|
| [`fastapi-postgres/`](./fastapi-postgres) | Python 3.12 + FastAPI + Uvicorn | ScalixNova Postgres (`DATABASE_URL`) |
| [`django-postgres/`](./django-postgres) | Python 3.12 + Django + Gunicorn | ScalixNova Postgres (`DATABASE_URL`) |
| [`flask-api/`](./flask-api) | Python 3.12 + Flask + Gunicorn | Optional |
| [`nextjs-app/`](./nextjs-app) | Node 22 + Next.js | Optional |
| [`express-api/`](./express-api) | Node 22 + Express | Optional |
| [`hono-api/`](./hono-api) | Node 22 + Hono | Optional |
| [`astro-site/`](./astro-site) | Astro (static nginx build) | — |
| [`static-site/`](./static-site) | Static HTML/CSS/JS (nginx) | — |
| [`go-api/`](./go-api) | Go 1.22 `net/http` | Optional |
| [`rust-axum/`](./rust-axum) | Rust + Axum | Optional |

## Dockerfile Templates (Any Language on Scalix Run)

| Template | Stack |
|---|---|
| [`bun-api/`](./bun-api) | TypeScript + Bun |
| [`ruby-sinatra/`](./ruby-sinatra) | Ruby 3.3 + Sinatra (Puma) |
| [`php-api/`](./php-api) | PHP 8.3 (Laravel / Native) |
| [`java-spring-boot/`](./java-spring-boot) | Java 21 (JRE Alpine) |
| [`dotnet-minimal-api/`](./dotnet-minimal-api) | C# / .NET 8 ASP.NET Core |
| [`elixir-plug/`](./elixir-plug) | Elixir 1.17 + Bandit / Plug |
| [`docker-custom/`](./docker-custom) | Custom non-root `Dockerfile` |

## AI Agent & MCP Templates

| Template | Description |
|---|---|
| [`gemini-mcp-cloud-agent/`](./gemini-mcp-cloud-agent) | Gemini API (`google-genai`) + Scalix Cloud MCP (`https://api.scalix.world/v1/mcp`) autonomous deployment notebook |

## Four Ways to Deploy

1. **One-Command CLI:** `npm install -g scalix-cloud && scalix-cloud deploy ./fastapi-postgres`
2. **GitHub Actions Marketplace:** `uses: scalixworld/deploy-action@v1` ([Marketplace](https://github.com/marketplace/actions/deploy-to-scalix-cloud))
3. **Automated Git-Triggered CI/CD:** Connect via the **Scalix GitHub App** + `POST /v1/integrations` (`auto_build: true`, `auto_deploy: true`)
4. **AI Coding Agents (MCP):** Connect Antigravity, Claude Code, VS Code, Cursor, or Codex to `https://api.scalix.world/v1/mcp` (`world.scalix/cloud`)

## Links
- [Scalix Build Docs](https://docs.scalix.world/build) · [Scalix Run Docs](https://docs.scalix.world/run/deployments)
- [Terraform Provider (`scalixworld/scalix`)](https://registry.terraform.io/providers/scalixworld/scalix/latest)
- [SDKs: TypeScript, Python & Rust (`crates.io/crates/scalix-sdk`)](https://github.com/scalixworld/scalix-world-sdk)

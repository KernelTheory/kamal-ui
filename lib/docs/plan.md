# kamal-ui — Product Brief
> A free, open-source web UI for Kamal deployments

**Version:** 0.1 — Initial Brief
**Status:** Draft
**Audience:** Contributors, maintainers, early adopters

---

## 1. Why This Exists

Kamal is one of the best deployment tools available — zero-downtime deploys, Docker-based, no lock-in, runs on any server you SSH into. It is built by 37signals and used in production at scale.

The problem is the last mile: Kamal is entirely CLI-driven. Checking container health, streaming logs, auditing proxy routes, and rolling back a bad deploy all require terminal fluency and institutional knowledge of which commands to run and in what order.

Polaris (polaris-deploy.com) charges EUR 20–30 for a native macOS app that wraps exactly these capabilities. It is macOS-only and closed-source.

**kamal-ui** gives everyone the same features, for free, as a self-hosted web application that runs on any OS and in any browser — with zero dependency on the macOS App Store, license servers, or a credit card.

---

## 2. Vision

> **"The terminal optional."**

Any developer on any machine should be able to deploy, monitor, inspect, and roll back a Kamal-managed application without opening a terminal. kamal-ui is the single pane of glass for everything that happens after `git push`.

---

## 3. Target Users

| User | Pain today |
|------|-----------|
| **Solo developer** running a Rails/Node/Go app on a VPS | Has to remember a dozen kamal sub-commands; no visual feedback while deploying |
| **Small team (2–8 engineers)** | No shared view of what's running, who deployed, and whether it is healthy |
| **DevOps-adjacent developer** | Comfortable with Git and Docker but not with SSH gymnastics or reading raw proxy logs |
| **Technical founder** | Wants infrastructure ownership (Kamal) without infrastructure complexity (Kubernetes, managed platforms) |

---

## 4. What Success Looks Like

### 4.1 Day-1 Success (First Deployment)

A developer with an existing `config/deploy.yml` can:

1. Install kamal-ui (single `docker run` or `gem install`)
2. Point it at their project directory
3. Run a full `kamal deploy` from the browser within **5 minutes**
4. See live streaming output in real time — no terminal required

### 4.2 Week-1 Success (Operational Comfort)

- Logs are viewable from any browser without SSHing into a server
- Container health is a glanceable dashboard, not a `kamal details` parse job
- A rollback to a previous commit takes three clicks: pick a version, confirm, done

### 4.3 Team Success (Shared Operations)

- Multiple developers use the same kamal-ui instance; everyone can see the audit trail
- No one needs SSH access or a locally-installed kamal binary to check on production
- kamal-ui replaces the "can you check if the deploy went through?" Slack message

### 4.4 Quantified Success Signals

| Signal | Target |
|--------|--------|
| Time from install to first deploy | < 5 minutes |
| GitHub stars in first 3 months | 500+ |
| Community contributors (PRs merged) | 10+ |
| Issues opened by users (signal of adoption) | 50+ |
| Documented use cases / showcases | 5+ |

---

## 5. Core Feature Set

These features match or exceed what Polaris ships. Each is mapped to the underlying Kamal primitives it wraps.

### 5.1 Project Management

**What it does:** Load and manage one or more Kamal projects from their `config/deploy.yml` (or `deploy.yml`) files.

**User experience:**
- Add a project by pointing to a directory or pasting a config path
- kamal-ui parses the YAML and surfaces: service name, image, roles, server hosts, accessories, SSH settings, and destination environments (staging, production)
- Switch between environments (e.g. staging vs production) from a dropdown — maps to `kamal -d staging`
- All projects listed in a sidebar; active project context persists

**Kamal primitives:** `config/deploy.yml`, `kamal config`, destination flag `-d`

---

### 5.2 Deploy Controls

**What it does:** Trigger and monitor Kamal deployment commands from the browser.

**Actions available from the toolbar:**
- **Deploy** (`kamal deploy`) — full deploy with server bootstrap check
- **Redeploy** (`kamal redeploy`) — faster re-deploy, skips bootstrapping and proxy setup
- **Cancel** — kills the running command process
- **Setup** (`kamal setup`) — first-time server provisioning + deploy

**User experience:**
- Big primary "Deploy" button with a confirmation prompt showing current Git branch and commit SHA
- Output streams in real time in a terminal-style pane (WebSocket-backed)
- Deploy state machine: `idle → queued → running → succeeded / failed`
- Exit code and total elapsed time shown on completion
- Concurrent deploys blocked with a lock indicator (maps to Kamal's deploy lock)

**Kamal primitives:** `kamal deploy`, `kamal redeploy`, `kamal setup`, `kamal lock`

---

### 5.3 Container Inspector

**What it does:** Show the real-time state of every Docker container across all servers in the project, without SSHing into each one.

**Columns per container row:**
- Server host
- Role (web, worker, cron, accessory name)
- Container name
- Image + tag
- Status (running / stopped / missing / warning)
- Ports
- Labels

**User experience:**
- One table view across all hosts; filter by role or host
- Color-coded status: green = running, yellow = warning, red = stopped/missing
- Click a container to open a detail panel (image version, full labels, port bindings)
- Auto-refreshes on a configurable interval (default 30s) or after a deploy completes

**Kamal primitives:** `kamal details`, SSH + `docker ps`, `kamal app details`

---

### 5.4 Live Log Streaming

**What it does:** Follow container logs from any server in real time — no SSH client needed.

**User experience:**
- Select a server + container from a dropdown
- Log lines appear in a scrolling pane with timestamps
- Auto-scroll toggle (pause to inspect, resume)
- Log level highlighting (ERROR in red, WARN in yellow)
- Search/filter within the current log buffer
- "Download logs" button exports the visible buffer as a `.txt` file

**Kamal primitives:** SSH + `docker logs -f`, `kamal app logs`

---

### 5.5 Proxy Dashboard

**What it does:** Visualize the full state of `kamal-proxy` — the reverse proxy that handles routing and TLS for Kamal apps.

**Panels:**
- **Entrypoints** — HTTP/HTTPS ports kamal-proxy is listening on
- **Routes** — host + path → service mapping with active/inactive state
- **Services** — each defined service with its target containers and response timeout config
- **Targets** — specific container IP:port endpoints per service
- **TLS** — certificate source (Let's Encrypt / custom), expiry, coverage per host

**User experience:**
- Read proxy state over SSH in real time
- Color badge: healthy route vs broken/misconfigured
- No proxy state means a banner explaining kamal-proxy hasn't been bootstrapped yet

**Kamal primitives:** SSH + `kamal-proxy status`, `kamal proxy status`

---

### 5.6 Domain Auditor

**What it does:** Pull every routed hostname out of kamal-proxy state and present it as a focused table.

**Columns:**
- Host
- Path
- Mapped service
- Target container
- TLS source
- Route active (yes/no)
- Backed by a running container (yes/no)

**User experience:**
- At-a-glance audit of "what domains does this app serve and are they all healthy?"
- Warning badge if a routed domain has no running container behind it
- Filter by TLS status to spot uncovered domains

**Kamal primitives:** kamal-proxy access log parsing, SSH proxy state

---

### 5.7 Request Traffic Monitor

**What it does:** Parse kamal-proxy access logs into a real-time traffic dashboard.

**Metrics displayed:**
- Requests per second (RPS)
- Status code breakdown (2xx / 3xx / 4xx / 5xx) as counts and percentages
- Error rate (%)
- Average latency (ms)
- P95 latency (ms)
- Slowest request in the current window (path + latency)

**Request table:**
- Recent requests with: timestamp, method, path, status code (color-coded), latency, response size
- Paginated / scrollable; newest at top

**User experience:**
- Live-updating metrics panel above the request table
- Time window selector: last 1 min / 5 min / 15 min / 1 hour
- Click a request row to expand full headers and timing breakdown (if available in logs)

**Kamal primitives:** SSH + reading kamal-proxy retained access logs

---

### 5.8 Rollback

**What it does:** Let you pick a previous version and roll back to it in two clicks.

**User experience:**
- "Rollback" button opens a modal
- Modal lists rollback candidates as cards showing:
  - Git commit subject line
  - Commit SHA (short)
  - Author name
  - Relative time ("3 hours ago")
  - Docker image tag
  - Source (deployed from Kamal container metadata or image registry)
- Select a version → confirmation prompt ("Roll back to abc1234 by @alice?") → confirm
- Rollback command output streams live in the same terminal pane as a regular deploy
- On success, container inspector refreshes automatically

**Kamal primitives:** `kamal rollback [VERSION]`, `kamal app containers`, Git metadata enrichment

---

### 5.9 Server Health Monitor

**What it does:** Show server-level system metrics alongside container state so you can correlate a slow deploy or app issue with host-level resource pressure.

**Metrics per server:**
- CPU usage (%)
- Memory usage (used / total / %)
- Disk usage (used / total / %)
- Load average (1m / 5m / 15m)
- Uptime

**User experience:**
- Per-server cards in a grid layout
- Sparkline graphs for CPU and memory over the last 15 minutes (polled every 30s)
- Color thresholds: green < 70%, yellow 70–90%, red > 90%
- Clicking a server card navigates to that server's containers and logs

**Kamal primitives:** SSH + `top`, `df -h`, `free -m`, `/proc/loadavg`

---

### 5.10 Audit Log & Activity Feed

**What it does:** Surface Kamal's built-in audit log plus kamal-ui's own deployment event history in a unified feed.

**What's shown:**
- Kamal audit output from all servers (`kamal audit`)
- kamal-ui's own log: who triggered what command, when, from which browser session
- Each entry shows: timestamp, user/actor, command, Git branch, commit SHA, exit status, duration
- Full command output accessible by expanding any row

**User experience:**
- Chronological feed, newest first
- Filter by: command type, status (success/failed), date range
- Exportable as CSV

**Kamal primitives:** `kamal audit`, kamal-ui internal event store

---

### 5.11 Config Viewer

**What it does:** Show the parsed, merged configuration for the active project and environment — the same output as `kamal config` but rendered as a readable UI.

**User experience:**
- Syntax-highlighted YAML with collapsible sections
- Side-by-side diff when viewing staging vs production configs
- Secrets redacted by default (toggle to reveal, if the kamal-ui instance has access)
- Links from each config section to the relevant Kamal documentation page

**Kamal primitives:** `kamal config`, `config/deploy.yml` parsing

---

### 5.12 Accessory Manager

**What it does:** View and control accessory services (databases, Redis, search engines) declared in the Kamal config.

**Actions:**
- View accessory status (running / stopped) per host
- Start / stop / restart individual accessories
- View accessory logs
- Boot new accessories with `kamal accessory boot`

**Kamal primitives:** `kamal accessory`, `kamal accessory logs`, `kamal accessory reboot`

---

## 6. Deployment Flows (Step-by-Step)

These are the key user journeys kamal-ui must make frictionless.

---

### Flow 1: First-Time Setup (New Project)

```
User opens kamal-ui → clicks "Add Project"
  └─ Pastes path to deploy.yml OR uploads it
  └─ kamal-ui parses YAML: shows service name, servers, registry, roles
  └─ SSH key verification: tests connection to each listed server
  └─ Environment vars check: prompts for any missing secrets from .kamal/secrets
  └─ Clicks "Run Setup" → streams `kamal setup` output live
  └─ On success: redirects to Container Inspector showing healthy containers
```

**Success definition:** First-time user goes from a fresh project to a running deployment in under 5 minutes with no terminal.

---

### Flow 2: Routine Deploy

```
User opens project dashboard
  └─ Sees current deploy: branch "main", commit "abc1234", 2 hours ago
  └─ Clicks "Deploy"
  └─ Confirmation modal shows: branch, latest commit SHA, commit message, author
  └─ Clicks "Confirm Deploy"
  └─ Output pane streams: build → push → deploy (rolling across hosts)
  └─ Container inspector auto-refreshes after success
  └─ Activity feed gains a new entry for this deploy
```

**Success definition:** A deploy is triggered, monitored, and confirmed healthy without touching a terminal.

---

### Flow 3: Monitoring a Live App

```
User opens project dashboard (passive, no action needed)
  └─ Container Inspector shows all containers: green across the board
  └─ Request Traffic shows: 120 RPS, 99.2% 2xx, P95 = 87ms
  └─ Server Health shows: CPU 34%, Memory 61%, Disk 42%
  └─ Opens Proxy Dashboard: 3 routes, all active, TLS valid
  └─ Spot-checks one container's logs: no errors
```

**Success definition:** Operations team can assess app health in under 60 seconds from dashboard open.

---

### Flow 4: Investigating an Incident

```
Alert / user reports slow responses
  └─ User opens Request Traffic: P95 jumped to 1200ms, error rate 8%
  └─ Filters request table to 5xx: all errors hitting /api/payments
  └─ Opens Server Health: CPU on host-2 at 96%
  └─ Opens Logs: selects web container on host-2, follows live output
  └─ Spots OOM error in logs at 14:32:01
  └─ Decides to rollback
```

**Success definition:** Root cause identified in under 3 minutes using only the kamal-ui dashboard.

---

### Flow 5: Rollback

```
User clicks "Rollback" in toolbar
  └─ Modal opens: 5 rollback candidates shown as cards
     ├─ abc1234 — "Add payment retry logic" — Alice — 2h ago (current)
     ├─ def5678 — "Update invoice template" — Bob — 6h ago
     └─ ghi9012 — "Bump Rails version" — Alice — 1d ago ✓ (last stable)
  └─ User selects ghi9012 (last known good)
  └─ Confirmation: "Roll back to ghi9012? This will replace the running containers."
  └─ Clicks "Confirm Rollback"
  └─ Streams `kamal rollback ghi9012` output
  └─ On success: Container Inspector shows old image tag running
  └─ Request Traffic normalises: P95 back to 90ms
```

**Success definition:** Rollback to a known good version executed in under 2 minutes from decision to confirmed.

---

### Flow 6: Scaling / Multi-Environment

```
User selects "staging" from environment dropdown
  └─ kamal-ui switches context to deploy.staging.yml
  └─ All panels now show staging servers, staging containers, staging proxy
  └─ User triggers a staging deploy to test a branch
  └─ Compares staging container inspector vs production: different image tags confirmed
  └─ Switches back to "production" — context switch is instant
```

**Success definition:** Switching between environments is a single click, not a `kamal -d staging` flag memorisation exercise.

---

## 7. Architecture (High-Level)

kamal-ui is a **self-hosted web application**. It runs where you run it — locally on a laptop, on a cheap VPS, or inside a Docker container alongside the apps it manages.

```
┌─────────────────────────────────────────────────────────────┐
│                        Browser (any OS)                      │
│  Dashboard / Logs / Proxy / Rollback / Traffic / Health      │
└──────────────────────────┬──────────────────────────────────┘
                           │ HTTP + WebSocket
┌──────────────────────────▼──────────────────────────────────┐
│                   kamal-ui Server                            │
│  ┌─────────────────┐  ┌──────────────────┐  ┌───────────┐  │
│  │  Config Parser  │  │  Command Runner  │  │  Log Store│  │
│  │  deploy.yml     │  │  kamal CLI /     │  │  SQLite   │  │
│  │  YAML → structs │  │  SSH executor    │  │  or file  │  │
│  └─────────────────┘  └──────────────────┘  └───────────┘  │
└──────────────────────────┬──────────────────────────────────┘
                           │ SSH
         ┌─────────────────┼──────────────────┐
         │                 │                  │
┌────────▼───┐    ┌────────▼───┐    ┌────────▼───┐
│  Server 1  │    │  Server 2  │    │  Server N  │
│  Docker    │    │  Docker    │    │  Docker    │
│  kamal-    │    │  kamal-    │    │  kamal-    │
│  proxy     │    │  proxy     │    │  proxy     │
└────────────┘    └────────────┘    └────────────┘
```

**Stack options to evaluate:**
- **Option A (Rails):** Ruby on Rails + Hotwire + ActionCable for WebSocket streaming. Natural fit since Kamal is Rails-born.
- **Option B (Node):** Next.js + tRPC + Server-Sent Events. More accessible to JS developers.
- **Option C (Go):** Single binary, zero runtime dependencies. Best for self-hosting simplicity.

**Recommended starting point:** Rails + Hotwire. Kamal was built at 37signals for Rails. The community overlap is highest, and Hotwire's streaming primitives map perfectly to the log-following and deploy-output use cases.

---

## 8. Distribution & Installation

kamal-ui should be installable in as few steps as possible.

### Option A: Docker (recommended for self-hosting)

```bash
docker run -d \
  -p 3000:3000 \
  -v ~/.ssh:/root/.ssh:ro \
  -v /path/to/your/project:/projects/myapp:ro \
  ghcr.io/kamal-ui/kamal-ui:latest
```

Open `http://localhost:3000` and add the project.

### Option B: Deploy with Kamal itself

```yaml
# config/deploy.yml for kamal-ui
service: kamal-ui
image: ghcr.io/kamal-ui/kamal-ui
servers:
  - your-server-ip
```

Kamal deploys kamal-ui. Satisfying recursion.

### Option C: Ruby gem

```bash
gem install kamal-ui
kamal-ui serve --project /path/to/your/app
```

---

## 9. Non-Goals (v1)

These are explicitly out of scope for the first release to keep the surface area manageable.

- **No cloud/SaaS version** — kamal-ui is self-hosted only; no managed offering
- **No Kubernetes support** — kamal-ui is Kamal-specific; not a general container UI
- **No CI/CD pipeline builder** — kamal-ui triggers deploys; CI integration is the user's responsibility
- **No secret management** — secrets are read from `.kamal/secrets`; kamal-ui does not store or manage them
- **No multi-user auth in v1** — kamal-ui assumes a trusted internal network; auth/SSO is a v2 concern
- **No mobile app** — web-responsive is sufficient; no native iOS/Android

---

## 10. Open Source & Community

| Topic | Decision |
|-------|---------|
| License | MIT |
| Repository | GitHub under `kamal-ui/kamal-ui` |
| Contributions | Welcome via Issues + PRs; CONTRIBUTING.md from day one |
| Roadmap | Public GitHub Project board |
| Discussions | GitHub Discussions + Discord channel |
| Versioning | Semantic versioning; changelog in `CHANGELOG.md` |

### Positioning vs Polaris

kamal-ui is **not** a competitive attack on Polaris. It is a community resource. The comparison is simply:

| | Polaris | kamal-ui |
|--|---------|----------|
| Price | EUR 20 | Free |
| Platform | macOS only | Any browser |
| Source | Closed | Open |
| Self-hosted | No | Yes |
| Features | Equivalent | Equivalent + more planned |

---

## 11. Phased Roadmap

### Phase 1 — Foundation (Weeks 1–6)
- [ ] Project loader: parse `deploy.yml`, SSH connectivity check
- [ ] Deploy controls: `kamal deploy`, `kamal redeploy`, live output streaming
- [ ] Container inspector: basic table across all servers
- [ ] Activity feed: local log of triggered commands

### Phase 2 — Observability (Weeks 7–12)
- [ ] Live log streaming per container
- [ ] Server health monitor (CPU, memory, disk, load)
- [ ] Rollback UI with commit-enriched version list

### Phase 3 — Proxy & Traffic (Weeks 13–18)
- [ ] Proxy dashboard (entrypoints, routes, services, TLS)
- [ ] Domain auditor table
- [ ] Request traffic monitor (log parsing, latency percentiles)

### Phase 4 — Polish & Ecosystem (Weeks 19–24)
- [ ] Config viewer with diff
- [ ] Accessory manager
- [ ] Multi-project sidebar
- [ ] Multi-environment switching
- [ ] Docker image, gem distribution
- [ ] Documentation site

---

## 12. Open Questions

1. **Backend language:** Rails vs Go vs Node — the choice affects who can contribute. Rails has the strongest Kamal-community overlap.
2. **SSH key handling:** How does kamal-ui get SSH access? Mounting `~/.ssh` in Docker vs agent forwarding vs a dedicated deploy key per project. Security implications need careful design.
3. **Auth model:** For a team deployment of kamal-ui itself — simple basic auth in v1, or build the stub for SSO from the start?
4. **Name:** `kamal-ui` is descriptive but plain. Alternatives: `kamal-dashboard`, `kamal-web`, `mast` (what sailors climbed to see the horizon), `compass`.
5. **Real-time polling vs WebSocket:** For server metrics and container state, should the UI poll (simpler) or maintain a persistent SSH connection per server (lower latency, higher complexity)?

---

*This document is the starting brief. Implementation details will be resolved in architecture decision records (ADRs) committed alongside the code.*


Future improvements TODOs:
* Support remote urls like github, bitbucket etc.
* install docker and other dependencies if not already install via kamal-ui onboarding
* Always use the localhost for docker image by default, respect the configuration in deploy.yml of the target app
* Instructions to setup SSH for the user, Also notes for Additional security guardrails to be in place
*

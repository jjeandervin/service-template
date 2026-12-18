# service-template

Starter for a new app that runs on Hooviestar. Every new service starts from here so the layout, proxy setup and guardrails are the same each time.

## Start a new app

1. On GitHub, press **Use this template** and create the new repo (public, per the repo rule).
2. Fill in `docs/spec.md`. The spec is the source of truth for what gets built.
3. Replace the placeholders: search the repo for `<app>` and `<App>`.
4. Follow `CLAUDE.md` to build, deploy and wire the app into the proxy.

## What's here

| Path | What it is |
| --- | --- |
| `CLAUDE.md` | Conventions and guardrails for anyone (human or Claude) working on the app and deploying it to Hooviestar. |
| `docs/spec.md` | Spec template. Every section gets filled before building starts. |
| `Dockerfile` | Multi-stage .NET API image, non-root. Swap it out if the app uses another stack. |
| `deploy/compose.yaml` | Goes in the hoovie-star repo as `<app>/compose.yaml` (live at `/srv/docker/<app>/`). |
| `deploy/nginx-lan.conf` | Proxy server block for a LAN-only app at `<app>.hooviestar.com`. |
| `deploy/nginx-public.conf` | Proxy server block for a public app at `<app>.jeandervin.com`. Only with Jeremy's yes. |
| `.env.example` | Every setting the app reads, with no real values. |
| `.github/workflows/secret-scan.yml` | Gitleaks on every push and PR, because these repos are public. |

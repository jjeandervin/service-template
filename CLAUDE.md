# CLAUDE.md

This app runs on Hooviestar, Jeremy's Ubuntu + Docker Compose home server. These are the conventions every app follows and the steps that always wait for Jeremy. Replace `<app>` with the app's short name (lowercase, hyphens).

## Before you build

- `docs/spec.md` is the source of truth. If it's silent on something architectural (stack, data model, auth, storage, exposure), ask Jeremy. Small choices (libraries, folder layout, test framework) are yours; note them in the PR.
- Follow this repo's own guidelines and keep it simple. Prefer the boring, well-trodden option.

## Where things live on Hooviestar

| What | Where |
| --- | --- |
| App source | `/srv/apps/<app>`, a clone of this repo tracking `main` |
| Compose file | `/srv/docker/<app>/compose.yaml`. `/srv/docker` is the checkout of the **hoovie-star** repo, so this file is committed there, from `deploy/compose.yaml` here. |
| Secrets | `/srv/docker/<app>/.env` (chmod 600). hoovie-star's `.gitignore` already ignores `.env`. |
| Database data | `/srv/docker/<app>/postgres-data` (add it to hoovie-star's `.gitignore`) |
| Proxy config | `jeandervin-proxy/nginx/nginx.conf` in the hoovie-star repo |

## Networking

- Every web-facing container joins the external Docker network **`jeandervin`**, which the proxy `jeandervin-proxy` also sits on. Nothing publishes host ports.
- Each app gets its own `<app>-internal` network with `internal: true` for its database.
- Container names are `<app>-api`, `<app>-web`, `<app>-postgres`. The proxy reaches them by name through Docker DNS.
- Proxy upstreams use a variable (`set $upstream http://<app>-api:8080;`) so a stopped app only breaks its own site. Keep that pattern.

## Hostnames

- **LAN-only (the default):** `<app>.hooviestar.com`, port 80, with `include /etc/nginx/lan-only.conf;` (allows 192.168.50.0/24 only). LAN DNS is Technitium on Hooviestar. Use `deploy/nginx-lan.conf`.
- **Public (only with Jeremy's yes):** `<app>.jeandervin.com`, port 443, using the existing certificate at `/etc/letsencrypt/live/jeandervin.com/` (check it covers the new name with `openssl x509 -in /srv/docker/jeandervin-proxy/letsencrypt/live/jeandervin.com/fullchain.pem -noout -ext subjectAltName`). DNS is Route 53, and certbot renews from a systemd timer. Use `deploy/nginx-public.conf`.
- After a proxy change is merged and pulled: `docker exec jeandervin-proxy nginx -t && docker exec jeandervin-proxy nginx -s reload`.

## Deploying

1. Jeremy merges the PR to `main`. Claude never merges.
2. `cd /srv/apps/<app> && git pull`
3. `cd /srv/docker/<app> && docker compose up -d --build`
4. Check: `docker compose ps`, `docker compose logs --tail 100`, then the site itself.
5. Logs reach Grafana/Loki automatically: Alloy collects every container on the box, labelled by `container` and `compose_project`.
6. Add an HTTP monitor in Uptime Kuma (`uptime.hooviestar.com`) for the app's URL, or remind Jeremy to.

The Hooviestar stack updater rebuilds `build:` services only when run with `--build`, so source-built apps redeploy with step 3.

## Secrets

These repos are public. No secret ever goes in git, a PR, a commit message, an issue or a log line.

- Real values live only in `/srv/docker/<app>/.env`. `.env.example` lists every setting with a placeholder.
- Generate passwords and keys on the box (`openssl rand -base64 48`), write them straight into `.env`, and don't print them.
- The secret-scan workflow runs Gitleaks on every push and PR. Treat a finding as a stop: rotate the secret, don't just delete the line.

## Backups

- Databases: nightly `pg_dump` into `/srv/docker/<app>/backups/`, not a raw copy of the data folder.
- Anything the spec calls irreplaceable gets named in the spec's Storage section.

## Always ask Jeremy first

- Merging to `main` (in this repo or hoovie-star).
- Anything public: a `*.jeandervin.com` proxy entry, a DNS record, a router port forward, making a repo public.
- Deleting data: volumes, database tables, files under `/srv/media` or `/srv/hooviestore*`, or anything in another app's folder.
- Changes to an app that's already running (Jellyfin, Plex, HooviePack, Aetheris, the proxy, observability), even small ones.
- Database migrations on an app with real data. Take a `pg_dump` first.
- New sudo rules, users, SSH keys or firewall changes.

Never run `docker system prune`, `docker volume rm` or `docker volume prune`.

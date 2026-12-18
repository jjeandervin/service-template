# <App> spec

Fill every section before building starts. Write "none" rather than leaving one blank, so it's clear it was considered.

## 1. Purpose and users

What the app does, in two or three sentences, and who uses it (just Jeremy, the family, anyone on the internet).

## 2. Stack

The choices already made, e.g. .NET API, Angular or SvelteKit UI, PostgreSQL. Anything not listed here is left to the builder and noted in the PR.

## 3. Data model

Entities, their key fields and how they relate.

| Entity | Key fields | Relationships |
| --- | --- | --- |
| | | |

## 4. API

Endpoints or operations, with request and response shapes.

| Method | Path | Request | Response | Notes |
| --- | --- | --- | --- | --- |
| | | | | |

## 5. Screens and flows

The main screens and what a user does on each, in order.

## 6. Auth

None, LAN-only, or Keycloak (as HooviePack uses). Who can see and change what.

## 7. Storage and backups

Database, files (the shared file-service?), and what is irreplaceable and must be backed up.

## 8. Exposure

LAN-only at `<app>.hooviestar.com` (default), or public at `<app>.jeandervin.com`.

## 9. Acceptance checks

How we'll know the first version works. Each check is something you can do in a browser or with curl.

- [ ]

## 10. Out of scope

What the first version deliberately leaves out.

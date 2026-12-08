# Delivery standard — what every paid install ships with

Every paid install now ships with the same two standard pieces, on top of the thing the client actually bought. The client does not pay extra for them; they exist so the client can see their own system, and so problems get found before the client feels them.

## The two pieces

### Portainer — the client can manage their own containers

Portainer puts a web panel on top of Docker: start/stop containers, read logs, change config, manage images — no command line. It can manage several servers from one panel.

- Source: https://github.com/portainer/portainer (38,982 stars, Zlib, checked 2026-12-08)
- License note: Zlib, permissive. But the free Community Edition is officially positioned for personal / learning / non-production use; the Business Edition (RBAC, audit logs, SSO) is paid. Do not promise Business features on a Community install.
- Install: one `docker run`, browser opens the panel.

Rules for our installs:

- HTTPS + strong password + IP allowlist. The panel is a high-privilege entry point: anyone in can stop the client's services. Treat it like a root password.
- Show the client, on the handover call, how to restart a container and where the logs are. If they never open it, it still did its job the day something breaks and they can.
- Never present Community Edition as the paid Business Edition.

### Prometheus (+ Grafana) — alerts before downtime

Prometheus scrapes CPU, memory, disk, website-up status and other metrics on a schedule, and fires alerts when a threshold is crossed. With Grafana it also makes the dashboard the client looks at.

- Source: https://github.com/prometheus/prometheus (68,328 stars, Apache-2.0, checked 2026-12-08)
- License note: Apache-2.0. Free to install and sell installs of.
- Install: one Docker command; exporters for the metrics, Grafana for the dashboards.

Rules for our installs:

- Ship with at least three alert rules on day one: disk over 80%, the client's main site not answering, and the backup job not completing. An alert nobody configured is not monitoring.
- Agree in writing whose job it is to act on an alert. The install covers "you get told"; acting on it is the upkeep plan, not the install.
- Ship with ready-made dashboards and alert rules. Do not hand over an empty system and call it monitoring.
- Prometheus keeps the metrics; the live status page the client shares with their own customers is Gatus ([gatus.md](gatus.md)). Prometheus alerts us, Gatus shows green to the world.

## What "standard" means in practice

- Added to every new install from 2026-12-08 on. Existing installs get offered as part of the yearly upkeep visit, not retrofitted for free.
- Cost to us is near zero (both are free software, light on RAM). The value is fewer "is it down?" calls and a concrete reason for the upkeep fee: "we watch it, you get told first."
- Both pieces are NOT YET TESTED on our test box. The handbook is from the official docs; a real install of each is still the gate before either is promised to a client. Until then, this page is a plan, not a claim.

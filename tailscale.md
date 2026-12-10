# Tailscale — the private-network layer that keeps every client install off the public internet

Tailscale is a mesh VPN built on WireGuard: install the client on each machine, log in once, and every device gets a stable 100.x.x.x address on a private network (a "tailnet"). No port forwarding, no public ports, no VPN hardware. It also ships Tailscale Serve (publish an internal service on the tailnet with HTTPS), ACLs (per-person, per-service access rules), and exit nodes. The open-source code is the `tailscaled` daemon and the `tailscale` CLI; the coordination server that hands out keys and routes is hosted by Tailscale.

- Source: https://github.com/tailscale/tailscale, 40,692 stars, BSD-3-Clause, checked 2026-12-10
- License note: BSD-3-Clause. Selling installs is fine: we install the unmodified client on the client's own machines. The license is not the trap here — the plan is. The free Personal plan is non-commercial use only, up to 6 users. A business client needs Standard seats ($8/user/month, per the pricing pages found 2026-12-10) or a self-hosted control plane: Headscale (BSD-3-Clause, already in the handbook list from the 2026-12-08 issue) is the zero-cost commercial alternative. Never put a business client on the free Personal plan.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-10

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real two-machine setup has run.

## Why this one matters now

Every client install today ends with the same weak spot: services exposed on public ports behind Nginx Proxy Manager, with certificates and firewall rules doing the guarding. Tailscale closes that hole at the network layer instead — the services simply are not on the public internet at all, and only logged-in devices on the tailnet can reach them. It is the cheapest security story in the whole catalogue: one install command per machine, no GPU, no domain, no waiting for certificates. It also makes remote support safer: the installer can reach a client box over the tailnet instead of asking the client to open SSH to the world. And it is the piece that lets the office stack sell to clients who ask "but is it safe on the internet?" with a one-line answer: it is not on the internet.

## What the official docs say

From the repo README, install is a one-liner per machine (`curl -fsSL https://tailscale.com/install.sh | sh`, then `tailscale up` and follow the login URL). Packages are served at pkgs.tailscale.com for many distros and platforms; the daemon runs on Linux, Windows, macOS, and to varying degrees FreeBSD and OpenBSD, and the iOS/Android apps use this repo's code. The README points to tailscale.com/opensource for which parts are open source and why. What the README does not spell out, and what matters for a paid install: the coordination server is hosted by Tailscale, so the client is trusting a third party for the identity layer — say that plainly in the contract, and offer Headscale for clients who will not accept it. Tailscale Serve and Funnel are the two ways to publish: Serve stays inside the tailnet (what we want), Funnel publishes to the public internet (what we do not want by default — never turn it on without the client asking for it in writing).

## What to check on a real install (before this becomes a paid service)

1. Install on two machines: how long from command to both showing a 100.x.x.x address, and can they ping each other?
2. Close the public ports on the server: is the service still reachable over the tailnet, and unreachable from the public internet?
3. Publish one internal service with Tailscale Serve: does it get HTTPS inside the tailnet, and what does the URL look like?
4. ACLs: can one user be blocked from one service while another user reaches it? (Personal plan has 3 ACL groups; confirm what actually works on the free tier.)
5. Headscale alternative: can the same two machines be joined to a self-hosted Headscale control plane instead, and what breaks (DERP relay, Serve, ACLs)?
6. Exit-node and subnet-router behaviour: does routing a whole LAN through one node work, and what does it cost in latency?
7. What happens when the client's Tailscale account lapses or the login expires — does the tailnet keep working, and how does the client recover?

## If this becomes a paid setup

- Buyer: every client of the three existing services — anyone whose install currently exposes ports — plus home-server and NAS owners who want remote access without port forwarding.
- Sell: as a security add-on to any install ("your services are no longer on the public internet"), priced per install plus per device once the first real setup has run. Price not set until then. The pitch is one line: your server stops being on the internet at all — only your own devices can even see it.

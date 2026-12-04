# Standard Notes: self-hosted sync server without Docker

Tested 2026-12-04 on the CPU-only box (Ubuntu 24.04, Node 24, no Docker).

Result: `@standardnotes/home-server` 1.23.9 starts, logs `Server started on port 3127`, and `GET /healthcheck` answers HTTP 200 `OK`.

The official route is Docker. The npm package is broken out of the box because it pins versions of its own sub-packages that were never published. You can still get it running with npm overrides.

## Steps that worked

```bash
mkdir sn && cd sn
cat > package.json <<'EOF'
{
 "name": "sn-home", "private": true,
 "dependencies": { "@standardnotes/home-server": "1.23.9" },
 "overrides": {
  "@standardnotes/domain-events-infra": "1.23.4",
  "@standardnotes/domain-events": "2.141.1",
  "@standardnotes/grpc": "1.4.2",
  "@standardnotes/security": "1.17.4",
  "@standardnotes/time": "1.19.1",
  "@standardnotes/common": "1.52.4",
  "@standardnotes/predicates": "1.8.2",
  "@standardnotes/sncrypto-node": "1.16.3"
 }
}
EOF
npm install --no-audit --no-fund --force
```

It still needs Redis even in home-server mode (the files server reads `REDIS_URL` unconditionally). No Redis package on my box, so I built it from source:

```bash
curl -LO https://download.redis.io/releases/redis-7.2.7.tar.gz
tar xzf redis-7.2.7.tar.gz && cd redis-7.2.7 && make -j2 MALLOC=libc
src/redis-server --port 6390 --bind 127.0.0.1 --save ''
```

Then create `.env` next to the home-server package (it reads `.env` from the working directory) with random secrets:

```
JWT_SECRET=<random hex>
AUTH_JWT_SECRET=<random hex>
AUTH_SERVER_ENCRYPTION_SERVER_KEY=<random hex>
ENCRYPTION_SERVER_KEY=<random hex>
PSEUDO_KEY_PARAMS_KEY=<random hex>
VALET_TOKEN_SECRET=<random hex>
REDIS_URL=redis://127.0.0.1:6390
ADMIN_KEY=<random hex>
PORT=3127
```

Generate each with `openssl rand -hex 32`. Start it from the package folder:

```bash
cd node_modules/@standardnotes/home-server
node dist/bin/server.js
curl http://127.0.0.1:3127/healthcheck   # OK
```

## Log: what I tried and what happened

| # | Tried | Result |
|---|---|---|
| 1 | `npm install @standardnotes/home-server@1.23.9` | ETARGET: `@standardnotes/domain-events-infra@^1.23.5` does not exist on npm. |
| 2 | Version 1.23.8 | Same kind of failure. |
| 3 | Version 1.23.2 | Failed. |
| 4 | Version 1.22.68 | ETARGET: `@standardnotes/domain-events@2.141.2` does not exist. Older versions don't help, the publish was broken across the range. |
| 5 | 1.23.9 with overrides pointing the two missing packages at the newest published versions | Next missing one showed up: `@standardnotes/grpc@^1.4.3`. |
| 6 | Small script: on each ETARGET, look up the newest published version and add it to overrides | Six more overrides (grpc, security, time, common, predicates, sncrypto-node), then a different error: EBADPLATFORM for `@cbor-extract/cbor-extract-linux-arm64` on x64. |
| 7 | Same install with `--force` | Exit 0, package installed. Engine warning (wants Node < 21) is harmless so far on Node 24. |
| 8 | Started with only JWT_SECRET, AUTH_SERVER_ENCRYPTION_SERVER_KEY, VALET_TOKEN_SECRET | Stops at "Environment variable AUTH_JWT_SECRET not set". Added the missing ones one at a time: AUTH_JWT_SECRET, ENCRYPTION_SERVER_KEY, PSEUDO_KEY_PARAMS_KEY, REDIS_URL. |
| 9 | Ran without a Redis server | Endless ioredis ENOTFOUND errors. Home-server mode still wants Redis for the files service. |
| 10 | Built Redis 7.2.7 from source (2 min), pointed REDIS_URL at it | Server started on port 3127, `/healthcheck` returns 200. |

## Gotchas

- Set ADMIN_KEY or the `/admin` and `/internal` endpoints are open (the server warns about this on start).
- Keep it on 127.0.0.1 and put a TLS reverse proxy in front before you point the apps at it.
- This is a workaround for a broken publish. For anything long-lived, Docker or the source monorepo is the safer route; re-check the overrides whenever you upgrade.

---

Rather not do this yourself? I'll set it up on your machine over a screen share: https://6hn68.gumroad.com/l/zebwbu

# Monica: personal CRM (contacts, notes, reminders) without Docker

Tested 2026-12-04 on the same CPU-only box (Ubuntu 24.04, no Docker), Monica from the main branch, SQLite.

Result: login page answers HTTP 200 (`Auth/Login` Inertia page) on `http://127.0.0.1:8091/login`.

## What you need

- PHP 8.4 (I used a static build; it has pdo_sqlite and gd but no `intl`)
- Composer, Node 24 + npm
- About 1 GB free disk for vendor + node_modules

## Steps that worked

```bash
git clone https://github.com/monicahq/monica.git && cd monica
COMPOSER_MAX_PARALLEL_HTTP=8 composer install --no-dev --no-interaction --prefer-dist --ignore-platform-req=ext-intl
cp .env.example .env
# set in .env: APP_ENV=production, DB_CONNECTION=sqlite, MONICA_SELF_HOSTED=true
touch database/database.sqlite
php artisan key:generate --force
php artisan migrate --force
npm install --no-audit --no-fund --legacy-peer-deps
npx vite build
php artisan serve --host 127.0.0.1 --port 8091
```

`MONICA_SELF_HOSTED=true` matters: without it a self-hosted install shows paid-plan limits (1 vault, billing screens).

## Log: what I tried and what happened

| # | Tried | Result |
|---|---|---|
| 1 | `composer install` with default settings | Failed (exit 100). Many downloads died with `curl error 28 ... Connection timed out after 10000 ms`. My outbound proxy takes 26-36 s per TLS handshake and Composer hard-codes a 10 s connect timeout. |
| 2 | Same, plus `--ignore-platform-req=ext-intl` (my PHP has no intl) | Got past the platform check, still timed out on downloads. |
| 3 | Unpacked composer.phar, raised `CURLOPT_CONNECTTIMEOUT` in `src/Composer/Util/Http/CurlDownloader.php` from 10 to 120, ran with `COMPOSER_MAX_PARALLEL_HTTP=8` | Exit 0, all 162 packages installed in about 13 min. |
| 4 | `.env` from example, SQLite file, `key:generate`, `migrate --force` | All migrations done. |
| 5 | Opened `/login` before building assets | Fails: no `public/build/manifest.json`. You must build the front end. |
| 6 | `npm install --legacy-peer-deps` + `npx vite build` (no yarn installed, project pins yarn 4) | Exit 0, built in 26 s. npm works fine instead of yarn. |
| 7 | `artisan serve` on port 8000 | Port already taken on my box. Moved to 8091. |
| 8 | `curl http://127.0.0.1:8091/login` | HTTP 200, Monica login page. |

## Gotchas

- Slow network: Composer's 10 s connect timeout is the real killer, not the packages.
- Missing `intl` only needs `--ignore-platform-req=ext-intl` for install; for production use a PHP with intl.
- Behind a TLS reverse proxy, set `APP_URL` to the https address and trust the proxy, or DAV and redirects can drop to http.

---

Rather not do this yourself? I'll set it up on your machine over a screen share: https://6hn68.gumroad.com/l/zebwbu

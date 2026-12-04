# Gitea: private code hosting from a single binary

Tested 2026-12-04 with Gitea 28.4.0, SQLite, no Docker.

## Steps

```bash
curl -L -o gitea https://dl.gitea.com/gitea/28.4.0/gitea-28.4.0-linux-amd64 && chmod +x gitea
mkdir -p custom/conf data
cat > custom/conf/app.ini <<CONF
[server]
HTTP_ADDR = 127.0.0.1
HTTP_PORT = 13000
ROOT_URL  = http://127.0.0.1:13000/
DISABLE_SSH = true
[database]
DB_TYPE = sqlite3
PATH = $PWD/data/gitea.db
[security]
INSTALL_LOCK = true
[service]
DISABLE_REGISTRATION = true
CONF
./gitea migrate -c custom/conf/app.ini
./gitea admin user create -c custom/conf/app.ini --username admin --random-password --email you@example.com --admin
./gitea web -c custom/conf/app.ini
```

Then create a repo in the web UI or with the API, push, clone. I did a push and a fresh clone to check it end to end.

## What I measured

- 2 min 38 s from download to a successful push + clone, including the two problems below.

## Gotchas

- Gitea exits with "is not supposed to be run as root". Run it as a normal user (create one, or `setpriv --reuid=<uid> --regid=<gid> --clear-groups`). The data folder must be writable by that user.
- If the environment sets `GIT_CONFIG_GLOBAL` to a path the Gitea user can't write, startup fails with "could not lock config file". Point `GIT_CONFIG_GLOBAL` at a file inside Gitea's own folder.
- For real use: put it behind a reverse proxy with HTTPS, and back up `data/` plus `custom/conf/app.ini` every night. `gitea dump` makes one archive.

---

Rather not do this yourself? I'll set it up on your machine over a screen share: https://6hn68.gumroad.com/l/ooydy

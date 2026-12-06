# Annual health check

A one-page re-check, 12 months after the install. Eight items, all security / backup / update. Price not set yet (DRAFT — needs John's approval before it is sold).

1. Updates: is every installed tool on a version with no known security issue? List anything behind.
2. TLS: is the certificate valid, auto-renewing, and covering every public name?
3. Access: who can log in? Remove accounts that should not exist; confirm no default passwords remain.
4. Backups: is the nightly backup still running? Restore one file from it and confirm it works.
5. Disk: how full is the disk, and what is growing fastest?
6. Logs: any repeated errors in the last 30 days that nobody looked at?
7. Firewall and ports: only the ports that should be open, are open.
8. Secrets: any key, token, or password that has been in place for a year and should be rotated?

Deliverable: one page — green / fix-now per item, with the fix for each red item. If an item cannot be checked without the buyer's passwords, the buyer types them; we keep none.

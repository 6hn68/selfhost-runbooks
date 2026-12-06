# VPS price table — cheapest box per tool

Prices checked 2026-12-06. Prices change; check the vendor page before buying. No affiliate links here.

## The three vendors

| Vendor | Cheapest plan | Specs | Source, checked |
|---|---|---|---|
| BitcoinVPS | A1-1, $3.60/mo | 1 vCPU, 1 GB RAM, 25 GB NVMe | bitcoinvps.cc, guide published 2026-12-03 |
| CheapServ | VPS-1, $3.29/mo | 1 vCPU, 2 GB RAM, 40 GB NVMe Gen4, 4 TB traffic | cheapserv.com, checked 2026-12-06 |
| LuckVM (Frankfurt) | $4.93/mo | 1 vCPU, 512 MB RAM, 5 GB SSD, 250 GB transfer | luckvm.com, checked 2026-12-06 |

## Cheapest fitting box per tool

"Minimum" means what the runbook or handbook states. Where no minimum was ever measured, it says unverified — do not buy the cheapest box on a guess.

| Tool | Minimum (source) | Cheapest of the three that fits | Note |
|---|---|---|---|
| GoatCounter | Not measured; single binary, SQLite (handbook) | Unverified — likely any of the three, but RAM use was never measured | Measure it on a real install before recommending a box |
| Gitea | Not measured; single binary, SQLite (runbook) | Unverified — light, but no minimum RAM was ever measured | Ran on the 4 vCPU / 8 GB test box |
| llama.cpp (0.5B model) | Not measured; ran on the 4 vCPU / 8 GB test box | Unverified — 1 GB boxes were never tried with it | The 0.5B model file alone is 491 MB; 512 MB RAM is almost certainly too small |
| Monica | Not measured; needs PHP, Composer, Node, ~1 GB disk (runbook) | Unverified | Install took ~25 min, mostly downloads |
| Standard Notes | Not measured; needs Node + Redis (runbook) | Unverified | Redis was built from source on the test box |
| Marker | Python 3.10+ and PyTorch, CPU works (handbook) | Unverified | 50-page CPU test in progress, 2026-12-06 |
| Ente | Handbook test target: 2 vCPU / 4 GB | None of the three entry plans (all are 1 vCPU) | Next tier up needed; price not collected yet |
| authentik | Handbook test target: 2 vCPU / 4 GB | None of the three entry plans (all are 1 vCPU) | Next tier up needed; price not collected yet |
| mailcow | Documented minimum: 6 GiB RAM + 1 GiB swap (handbook) | None of the three entry plans | Needs a 6 GB+ box; price not collected yet |
| RAGFlow | Documented minimum: 4 CPU / 16 GB RAM / 50 GB disk (handbook) | None of the three entry plans | Needs a 4 CPU / 16 GB box; price not collected yet |

## Honest summary

The three cheapest boxes ($3.29–$4.93/mo) are only plausible for the light tools (GoatCounter, Gitea, llama.cpp 0.5B), and even there the minimum was never measured — that is the next thing to test. The heavy tools (RAGFlow, mailcow, Ente, authentik) need bigger boxes whose prices are not in this table yet.

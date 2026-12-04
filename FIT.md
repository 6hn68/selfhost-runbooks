# Who this fits, and who it doesn't

Straight answers so you don't buy a setup you don't need. Numbers are from [TIMINGS.md](TIMINGS.md); everything else is a plain rule of thumb.

## Private AI (llama.cpp)

**Fits**
- A small team that can't send certain documents to a hosted AI (client files, contracts, patient or HR data) and wants a chat page plus an OpenAI-style API on its own machine.
- You already own, or will buy, a machine with enough memory for the model you want. The install is the short part: 53 s on my test box with a 0.5B model.

**Doesn't fit**
- You want hosted-model quality on a laptop CPU. On my test box a 0.5B model generates about 6 tokens/s; bigger models on the same CPU are several times slower. Without a GPU or a big unified-memory machine, a paid API will be better and cheaper.
- Your usage is light and nothing is sensitive. Pay per token.

## Gitea office set

**Fits**
- A team of a few developers that wants private repos, issues and a wiki on its own server, with a nightly backup it has actually restored once.
- Gitea itself was up in 2 min 38 s on the test box; the time you pay for is HTTPS, backups and the restore test.

**Doesn't fit**
- You're happy on GitHub/GitLab's hosted plans and have no rule about where code lives.
- You need ONLYOFFICE, Bitwarden Lite or Netdata on a machine without Docker. I haven't measured those here, because they ship as Docker images.

## Standard Notes sync / Monica

**Fits**
- You want your notes or your contacts-and-reminders data on a server you control, and you're fine with a one-time setup that took 15–25 min on the test box, mostly downloads.

**Doesn't fit**
- One person, one device. The official apps and their hosted plans are simpler.

## Before you pay

Email 6hn68@proton.me with what you want to run and on what hardware. If a paid API or the vendor's own hosted plan is cheaper for you, I'll say so.

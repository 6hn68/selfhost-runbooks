# Marker — turn a pile of PDFs into clean Markdown

Marker converts PDF, images, PPTX, DOCX, XLSX, HTML and EPUB into Markdown, JSON or HTML, keeping tables, equations and reading order. Built for feeding documents to LLMs and for building a searchable archive out of scanned paper.

- Source: https://github.com/VikParuchuri/marker (repo now lives at datalab-to/marker, 41,185 stars, checked 2026-12-05)
- Code license: Apache-2.0. Model weights: modified OpenRAIL-M — free for research, personal use and startups under $5M funding/revenue; above that, commercial use of the weights needs Datalab's pricing page. Keep jobs under that line or use the vendor's hosted API.
- Needs Python 3.10+ and PyTorch. CPU works; GPU is faster.

## Status: handbook written from official docs, NOT yet tested on my box

I have not run Marker on this machine. The commands below are copied from the repo README, not from a run. Timings and failure notes get filled in after the first real batch.

## Commands (from the README)

```bash
pip install marker-pdf
marker_single /path/to/file.pdf
```

Batch a folder (one file per call):

```bash
for f in docs/*.pdf; do marker_single "$f" --output_dir out/; done
```

- `marker_single` writes Markdown by default; `--output_format json` or `html` for other formats.
- `--mode fast` runs fully on CPU with no GPU server (about 23 pages/s in the README's benchmarks); `--mode balanced` (default on GPU) routes hard pages to the vision model.
- A built-in viewer app inspects layout block by block: `marker_gui --port 8000`.

## What to check on a real batch (before selling it)

1. One 50-page scanned PDF on CPU: how long, and does the table output stay usable?
2. Chinese documents: does reading order hold up, or does it scramble columns?
3. Output size: Markdown per 100 pages, so a per-page price can be quoted honestly.
4. Where the work runs: on my box the client never uploads anything, or on theirs — say which, in writing, before taking files.

## If this becomes a paid service

- Buyer: researchers, law/consulting shops, anyone sitting on hundreds of PDF reports they want searchable or fed to an AI.
- Sell: per-batch conversion, priced per 100 pages, files returned as Markdown + the originals untouched. Price not set yet — set it after the first real batch, once the per-page time is measured.
- Do not sell it as "AI reads your documents for you" — it converts them; the reading is the buyer's model or their own eyes.

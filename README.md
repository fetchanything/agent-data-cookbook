# Agent Data Cookbook — Pay-Per-Call External Data Recipes for Claude Code, Cursor & Codex

> **Target GitHub Repository**: `https://github.com/fetchanything/agent-data-cookbook` (publish via `fetchanything-team`)
> **Powered by**: [FetchAnything](https://fetchanything.dev) · [MCP Server (`fetchanything-mcp`)](https://github.com/fetchanything/fetchanything-mcp) · [Drop-in `SKILL.md`](https://api.fetchanything.dev/skills/query-api/en/SKILL.md)

Reproducible, penny-scale external data workflows for AI coding agents—with **real CSV outputs**, **exact metered USD cost receipts**, and **copy-paste prompts** that work without `$49–$129/month` data subscriptions.

---

## 30-Second Setup ($1.00 Free Welcome Credit Included)

1. **Authorize your machine** (opens browser sign-in, credits **$1.00 USD** on first Google login, and writes `~/.opentool/token.env` with `0600` permissions):
   ```bash
   curl -fsSL https://fetchanything.dev/setup.sh | sh
   ```
2. **Connect your agent**:
   - **Claude Code / Codex (Zero-Install Skill)**: Paste `https://api.fetchanything.dev/skills/query-api/en/SKILL.md`
   - **Claude Code / Cursor / Windsurf (MCP Server)**:
     ```bash
     claude mcp add fetchanything -- npx -y fetchanything-mcp
     ```

Discovery (`POST /v1/capabilities/discover`) is **always free**. Your agent quotes expected call counts and USD cost before calling `POST /v1/capabilities/execute`, and explicit upstream errors are never billed.

---

## Verified Benchmark Datasets Included in This Repo

| Benchmark | Platforms & Upstream Providers | Calls | Verified Total Cost | Dataset & Script |
| :--- | :--- | :---: | :---: | :--- |
| **01. Claude Code vs. Cursor 30-Day Developer Pulse** (`31` threads/videos + `3` comment trees) | Reddit & YouTube (`TikHub`, `ScrapeCreators`) | `7` | **`$0.0070 USD`** | [`benchmarks/01-ai-coding-agents-pulse`](./benchmarks/01-ai-coding-agents-pulse/) |
| **02. US Google Competitor Keyword Gap (`linear.app` vs `plane.so` & `shortcut.com`) + Owala 3-Platform Brand Audit** (`65` total rows) | Google US Ranked Keywords (`DataForSEO`), TikTok (`ScrapeCreators`), Reddit & YouTube (`TikHub`) | `6` | **`$0.0678 USD`** | [`benchmarks/02-seo-and-brand-audit`](./benchmarks/02-seo-and-brand-audit/) |

---

## 5 Copy-Paste Agent Recipes (Under $0.20 Per Run)

### Recipe 1: Cross-Platform Brand Praise, Complaints & Competitor Switches (`~$0.003 – $0.035`)
- **Live Interactive Template**: [fetchanything.dev/tasks/social-monitoring](https://fetchanything.dev/tasks/social-monitoring)
- **Typical APIs Discovered**: `tiktok.search_videos.scrapecreators` (`$0.001`), `reddit.specific_efb26d3e0dc0.tikhub` (`$0.001`), `youtube.search_videos.tikhub` (`$0.001`)
- **Prompt**:
  ```text
  Using https://api.fetchanything.dev/skills/query-api/en/SKILL.md:
  Check what users on TikTok, Reddit, and YouTube said about [BRAND_OR_PRODUCT] over the past 30 days.
  Quote the estimated API cost first. After confirmation, summarize top praise, recurring complaints, and competitor switches with dated user quotes, links, and a downloadable CSV.
  ```

### Recipe 2: US Google Organic Competitor Keyword-Gap Audit (`~$0.065 – $0.18`)
- **Live Interactive Template**: [fetchanything.dev/tasks/seo-research](https://fetchanything.dev/tasks/seo-research)
- **Typical APIs Discovered**: `business.search.ranked_keywords.dataforseo` (`$0.012/req + $0.00012/row`), `business.search.organic`
- **Prompt**:
  ```text
  Using https://api.fetchanything.dev/skills/query-api/en/SKILL.md:
  My website is [YOUR_DOMAIN]. Compare it against [COMPETITOR_1] and [COMPETITOR_2] in US Google organic search to uncover high-intent, non-branded keywords where a competitor ranks in the Top 10 and my site does not.
  Quote expected API cost before executing, then sort gaps by US monthly search volume and export a CSV with keyword, volume, CPC, competitor rank, and ranking URL.
  ```

### Recipe 3: B2B Domain Decision-Maker & Verified Work Email Enrichment (`~$0.12`)
- **Live Interactive Template**: [fetchanything.dev/tasks/lead-enrichment](https://fetchanything.dev/tasks/lead-enrichment)
- **Typical APIs Discovered**: `Hunter` domain/email lookup & verification + company/people search (`Apify` / `SerpApi`)
- **Prompt**:
  ```text
  Using https://api.fetchanything.dev/skills/query-api/en/SKILL.md:
  Enrich this list of companies: linear.app, resend.com, posthog.com.
  For each domain, summarize what the company sells, find the best contact in head of growth or marketing, and return verified work emails separately from unverified patterns. Quote estimated API cost before running.
  ```

### Recipe 4: Amazon US Review Gap & Product Defect Mining (`~$0.07`)
- **Live Interactive Template**: [fetchanything.dev/tasks/amazon-review-opportunities](https://fetchanything.dev/tasks/amazon-review-opportunities)
- **Typical APIs Discovered**: `ecommerce.amazon.search`, `ecommerce.amazon.detail`, `ecommerce.amazon.reviews` (`Rainforest API` / `Apify`)
- **Prompt**:
  ```text
  Using https://api.fetchanything.dev/skills/query-api/en/SKILL.md:
  Analyze top Amazon US products in [PRODUCT_CATEGORY] and mine recent 1-to-3 star verified buyer reviews to identify recurring hardware, packaging, or usability defects that a new entrant could fix. Quote API cost first and output a cited CSV.
  ```

### Recipe 5: Generative Search (GEO) Brand Recommendation & Citation Audit (`~$0.06`)
- **Live Interactive Template**: [fetchanything.dev/tasks/geo-research](https://fetchanything.dev/tasks/geo-research)
- **Typical APIs Discovered**: `business.search.geo` (`DataForSEO` AI search visibility), `business.search.organic`
- **Prompt**:
  ```text
  Using https://api.fetchanything.dev/skills/query-api/en/SKILL.md:
  Check whether AI search engines recommend [BRAND] for [BUYER_USE_CASE] (for example, "best insulated water bottle for commuting"), which competing brands appear alongside it, and which third-party URLs are cited most often. Quote API cost before executing.
  ```

---

## Full Catalog & Documentation

- **22 Interactive Agent Tasks**: [fetchanything.dev/tasks](https://fetchanything.dev/tasks)
- **API Schema & Per-Call USD Pricing Directory**: [fetchanything.dev/catalog](https://fetchanything.dev/catalog)
- **LLM & Crawler Index**: [fetchanything.dev/llms.txt](https://fetchanything.dev/llms.txt)
- **License**: MIT

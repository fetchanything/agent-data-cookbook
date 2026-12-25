# Agent Data Cookbook — Real-World Workflows Across 1,000+ Live APIs (For Pennies Per Run)

Copy-paste workflows, raw CSV outputs, and verified penny-scale cost receipts for **Claude Code, Cursor, Codex, and Windsurf** across **70+ external data platforms**—covering **social media, Google SERP/SEO, e-commerce, B2B company & email intelligence, stocks/FX, and blockchain/DeFi** without `$49–$129/month` subscriptions.

Powered by **[FetchAnything](https://fetchanything.dev)** — one API key, free capability discovery, per-call pricing from **`$0.001/call`**, and **$1.00 free welcome credit** on first Google sign-in.

---

## Quick Start (Just Paste & Run — No Pre-Setup Required)

Copy and paste **this single prompt** (Skill URL + your task) straight into **Claude Code, Codex, Cursor**, or any agent with shell/web access:

```text
Fetch (curl if available) and follow https://api.fetchanything.dev/skills/query-api/en/SKILL.md to check what users on TikTok, Reddit, and YouTube praised and complained about Owala water bottles over the past 30 days.
```

1. **First time?** Your agent offers a one-line setup (`curl -fsSL https://fetchanything.dev/setup.sh | sh` — [audit open-source `setup.sh`](https://github.com/fetchanything/skills/blob/main/setup.sh)) that opens a one-click browser **Authorize** link (**$1.00 free credit** added on first Google sign-in, no card required) and writes only `~/.fetchanything/token.env`. *(No local agent yet? Test live calls directly in your browser at **[fetchanything.dev/playground](https://fetchanything.dev/playground)**.)*
2. **Transparent USD quote**: Your agent discovers the needed APIs for free, quotes the exact cost (e.g., `~$0.003`), and waits for your confirmation before executing.

*(Prefer a permanent MCP server so you never have to paste the Skill URL again? See [Optional: Install Once via MCP](#optional-install-once-via-mcp) below.)*

---

## Verified Benchmark Runs in This Repo (Raw CSVs + Metered Receipts)

| Workflow Executed | Output Delivered | Verified Total Cost | Raw CSV & Script |
| :--- | :--- | :---: | :--- |
| **1. Competitor Google US Keyword-Gap Audit (`linear.app` vs. `plane.so` & `shortcut.com`) + 30-Day Consumer Sentiment on `Owala` across TikTok, Reddit & YouTube** | `35` US Google Top-10 keyword gaps (with monthly volume, CPC & URLs) + `30` cross-platform reviews & brand-switch posts | **`$0.0678 USD`** *(6 calls total)* | [`benchmarks/02-seo-and-brand-audit`](./benchmarks/02-seo-and-brand-audit/) |
| **2. 30-Day Developer Feedback & Churn Triggers on `Claude Code vs. Cursor` across Reddit and YouTube** | `31` Reddit threads & YouTube reviews + `3` full comment-tree analyses with verbatim quotes | **`$0.0070 USD`** *(7 calls total)* | [`benchmarks/01-ai-coding-agents-pulse`](./benchmarks/01-ai-coding-agents-pulse/) |

---

## What You Can Run Across All 5 Data Domains

Your agent isn't limited to the examples below—it dynamically discovers schemas across **1,000+ documented capabilities on 70+ global and regional platforms** ([search full catalog →](https://fetchanything.dev/catalog)).

### 1. Social Media, Video & Creator Intelligence
*(TikTok, Reddit, YouTube, X / Twitter, Instagram, LinkedIn, Threads, Bluesky, Facebook, Pinterest, Douyin, Xiaohongshu, Bilibili, etc.)*
- **30-day cross-platform product complaints & switches (`$0.003 – $0.035`)** — [Open template →](https://fetchanything.dev/tasks/social-monitoring)
  > *"Check what users on TikTok, Reddit, and YouTube praised and complained about [BRAND_OR_PRODUCT] over the past 30 days, with representative dated quotes and links."*
- **Vet TikTok creators for audience fit & fake engagement before paying (`~$0.16`)** — [Open template →](https://fetchanything.dev/tasks/creator-vetting)
- **Find active Reddit shoppers asking what to buy right now (`~$0.007`)** — [Open template →](https://fetchanything.dev/tasks/public-demand-prospecting)

### 2. Search, SEO, AI Visibility (GEO) & Ad Spy
*(Google SERP, DataForSEO Ranked Keywords & Backlinks, Google Maps, Google Trends, Meta/Google/TikTok Ads, AI Search Visibility)*
- **Google US competitor Top-10 keyword gaps (`$0.065 – $0.18`)** — [Open template →](https://fetchanything.dev/tasks/seo-research)
  > *"Compare [YOUR_DOMAIN] against [COMPETITOR_1] and [COMPETITOR_2] in US Google organic search to uncover high-intent non-branded keywords where they rank Top 10 and I don't."*
- **Check whether AI search recommends your brand & which URLs it cites (`~$0.06`)** — [Open template →](https://fetchanything.dev/tasks/geo-research)
- **Reverse-engineer a competitor's longest-running Meta, Google & TikTok ads (`$0.007 – $0.02`)** — [Open template →](https://fetchanything.dev/tasks/cross-channel-ad-spy)
- **Find sites linking to two competitors but missing you (`~$0.12`)** — [Open template →](https://fetchanything.dev/tasks/backlink-gap-outreach)

### 3. E-Commerce & Marketplace Research
*(Amazon Products, Reviews & ASIN Keyword Rankings, TikTok Shop, Google Shopping)*
- **Mine Amazon US 1–3 star reviews to spot product defects (`~$0.07`)** — [Open template →](https://fetchanything.dev/tasks/amazon-review-opportunities)
- **Uncover high-volume Amazon US keywords rival ASINs rank for (`~$0.06`)** — [Open template →](https://fetchanything.dev/tasks/amazon-keyword-gap)
- **Pick winning products to sell or promote on TikTok Shop US (`~$0.014`)** — [Open template →](https://fetchanything.dev/tasks/tiktok-shop)

### 4. B2B Company, Technographic & Verified Email Enrichment
*(Hunter Email Finder & Verifier, Company/People Search, Hiring Signals, Local Google Maps Businesses)*
- **Turn company domains into decision-makers & verified work emails (`~$0.12`)** — [Open template →](https://fetchanything.dev/tasks/lead-enrichment)
- **Turn people engaging with a competitor's LinkedIn posts into verified leads (`~$0.16`)** — [Open template →](https://fetchanything.dev/tasks/linkedin-engager-outbound)
- **Catch US companies hiring for a specific bottleneck right now (`~$0.19`)** — [Open template →](https://fetchanything.dev/tasks/hiring-signal-prospecting)

### 5. Financial Markets, Equities & Blockchain / DeFi
*(Alpha Vantage Equities & FX, DeFiLlama Protocol TVL / Fees / DEX Volumes / Yields / Stablecoins, Multi-Chain JSON-RPC via dRPC)*
- **Protocol & yield intelligence (`Free – $0.005`)** — [Browse finance & DeFi APIs →](https://fetchanything.dev/catalog)
  > *"Compare current TVL, 30-day protocol revenue/fees, and stablecoin pool yields across leading DeFi protocols, or pull historical stock/FX series and export a clean CSV."*

👉 **Browse all 22 ready-to-run task templates**: **[fetchanything.dev/tasks](https://fetchanything.dev/tasks)**

---

## Optional: Install Once via MCP

If you run external data workflows daily and don't want to paste the Skill URL each time, add the MCP server once (**no pre-setup command or hardcoded key needed** — on your first query it automatically generates a browser sign-in link and saves `~/.fetchanything/token.env`):

- **Claude Code**:
  ```bash
  claude mcp add fetchanything -- npx -y fetchanything-mcp
  ```
- **Cursor (`~/.cursor/mcp.json`) / Claude Desktop / Windsurf**:
  ```json
  {
    "mcpServers": {
      "fetchanything": {
        "command": "npx",
        "args": ["-y", "fetchanything-mcp"]
      }
    }
  }
  ```
  *(Headless/SSH manual setup is also supported via `curl -fsSL https://fetchanything.dev/setup.sh | sh` — [open-source `setup.sh`](https://github.com/fetchanything/skills/blob/main/setup.sh) — or zero-script dashboard key creation at [fetchanything.dev/account?tab=keys](https://fetchanything.dev/account?tab=keys). Full MCP docs: [github.com/fetchanything/fetchanything-mcp](https://github.com/fetchanything/fetchanything-mcp) · 23 drop-in Agent Skills: [github.com/fetchanything/skills](https://github.com/fetchanything/skills))*

---

## Links

- **22 Interactive Agent Workflows**: [fetchanything.dev/tasks](https://fetchanything.dev/tasks)
- **1,000+ API Schema & Per-Call Price Directory**: [fetchanything.dev/catalog](https://fetchanything.dev/catalog)
- **Pricing & Prepaid Billing**: [fetchanything.dev/pricing](https://fetchanything.dev/pricing)
- **License**: MIT

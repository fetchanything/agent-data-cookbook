# Benchmark 02: US Google Competitor Keyword-Gap & Cross-Platform Brand Audit for Under $0.07 (No $99/mo SEO Subscriptions)

- **Executed on**: `2026-12-08` (UTC)
- **Raw datasets**:
  - [`seo-keyword-gaps.csv`](./seo-keyword-gaps.csv) — **35 US Google Top-10 non-branded keyword gaps** where `plane.so` or `shortcut.com` rank in Google US Top 10 while `linear.app` is absent from the sampled Top 10 (`$0.0648` total via DataForSEO)
  - [`brand-sentiment-owala.csv`](./brand-sentiment-owala.csv) — **30 cross-platform brand reviews & competitor-switch posts** for **Owala** across TikTok, Reddit, and YouTube (`$0.0030` total via ScrapeCreators & TikHub)
- **Verified billing ledger**: [`execution-receipt.json`](./execution-receipt.json) (**6 metered API calls · $0.0678 USD combined**)
- **Reproduce**: [`reproduce.sh`](./reproduce.sh)

---

## Cost Comparison: Monthly SaaS Stack vs. Metered Agent Execution

| Data Needed | Typical Standalone Subscription / Minimum | FetchAnything Metered Cost (This Run) |
| :--- | :--- | :--- |
| US Google Organic Ranked Keywords (3 domains × 80 rows) | SEO suite (`$99–$129/mo`) or direct DataForSEO `$50` minimum deposit | **`$0.0648`** (`3` calls × `$0.0216` via `business.search.ranked_keywords.dataforseo`) |
| TikTok + Reddit + YouTube 30-day brand mentions | Social listening tool (`$49–$199/mo`) or 3 separate scraper API keys | **`$0.0030`** (`3` calls × `$0.0010` via ScrapeCreators & TikHub) |
| **Combined Workflow Total** | **`$148+/mo` or `$50+` locked deposit** | **`$0.0678 USD`** *(~14 full runs included in the $1.00 free welcome credit)* |

---

## Part A Findings: US Google Top-10 Non-Branded Keyword Gaps (`linear.app` vs. `plane.so` & `shortcut.com`)

Even though `linear.app` dominates branded searches (`linear`: `90,500` US monthly searches, Rank `#1`; and even ranks `#1` for `add linear mcp to claude code` at `https://linear.app/docs/mcp`), challenger domains capture high-intent commercial and educational queries where Linear has no top-10 landing page in the sampled set:

| Keyword (US Google) | Monthly Volume | Est. CPC (USD) | Competitor in Top 10 | Rank | Ranking URL |
| :--- | :---: | :---: | :--- | :---: | :--- |
| `plan project` | `5,400` | `$10.01` | `plane.so` | `#1` | `https://plane.so/` |
| `priority tasks` | `1,900` | `$9.57` | `plane.so` | `#1` | `https://plane.so/blog/how-to-prioritize-tasks-at-work-effectively-methods-and-process` |
| `dx integrations` | `1,600` | `$15.16` | `shortcut.com` | `#4` | `https://www.shortcut.com/integrations/dx/` |
| `apps height` *(Height app alternatives)* | `880` | `$1.83` | `shortcut.com` | `#4` | `https://www.shortcut.com/blog/alternatives-to-height-app/` |
| `tasks subtasks` | `880` | `$3.68` | `shortcut.com` | `#4` | `https://www.shortcut.com/blog/sub-tasks/` |
| `pivotal tracker` *(migration intent)* | `480` | `$10.34` | `shortcut.com` | `#3` | `https://www.shortcut.com/import/pivotal-tracker/` |
| `project kick off meetings` | `390` | `$4.64` | `plane.so` | `#1` | `https://plane.so/blog/project-kickoff-meeting-agenda-checklist-and-examples` |
| `execution of a project` | `390` | `$7.38` | `plane.so` | `#1` | `https://plane.so/blog/what-is-project-execution` |

*(Full 35-row dataset with competition level and URLs is available in [`seo-keyword-gaps.csv`](./seo-keyword-gaps.csv). Ready-to-run prompt template: [fetchanything.dev/tasks/seo-research](https://fetchanything.dev/tasks/seo-research).)*

---

## Part B Findings: 30-Day Cross-Platform Product Feedback (`Owala` Across TikTok, Reddit & YouTube — $0.0030)

Three `$0.001` API calls surfaced distinct platform-specific buyer signals that single-channel monitoring misses:

1. **TikTok (`tiktok.search_videos.scrapecreators`, `$0.001`) — Active Competitor-Switch Experiments**:
   - High-engagement creator test videos directly pit Owala against flavor-cartridge and insulated rivals (e.g., `@kitan.isawumi`, `24,205` plays / `1,019` likes: *"After months of using my @Owala, I'm FINALLY giving @Cirkul a try... For the next few days, I'm replacing my Owala with Cirkul to see if it's actually worth switching!"*; follow-up `23,070` plays asking viewers which brand beats Owala).
2. **Reddit (`reddit.specific_efb26d3e0dc0.tikhub`, `$0.001`) — Post-Purchase Hardware & Lid Friction**:
   - Threads in `r/Owala` and `r/CleaningTips` cluster around **dent insulation anxiety** (`Will this dent affect the insulation of my owala?`, `10` comments), **lid discoloration & replacement parts** (`Target Owala - replacement lid`, `owala lid tinged yellow`, `Alternative lid for Owala kids 14oz flip?`), and **BrüMate switching comparisons** (`Switching from Owala to Brumate?`, `19` comments).
3. **YouTube (`youtube.search_videos.tikhub`, `$0.001`) — Long-Form Pre-Purchase Sizing & 24H Cold Tests**:
   - High-intent buyer queries focus on `24 oz vs 30 oz vs 32 oz` cup-holder fit and 24-hour ice retention (`Owala FreeSip 32 oz Review 2026 – Sip or Swig? 24H Cold Tested`, `Watch BEFORE Buying The Owala 30 or 24 oz. Water Bottle!`).

*(Ready-to-run prompt template: [fetchanything.dev/tasks/social-monitoring](https://fetchanything.dev/tasks/social-monitoring).)*

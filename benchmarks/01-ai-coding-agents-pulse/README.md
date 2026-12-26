# Benchmark 01: What Developers Are Actually Saying About Claude Code vs. Cursor (31-Source Cross-Platform Dataset for $0.007)

- **Executed on**: `2026-12-08` (UTC)
- **Raw dataset**: [`dataset.csv`](./dataset.csv) (31 deduplicated Reddit threads & YouTube videos)
- **Verified billing ledger**: [`execution-receipt.json`](./execution-receipt.json) (**7 metered API calls · $0.0070 USD total**)
- **Reproduce in 60 seconds**: [`reproduce.sh`](./reproduce.sh)

---

## Why We Ran This Benchmark

If you ask an AI coding agent to scrape Reddit and YouTube directly using generic web-fetch tools, most requests either fail with `403 Blocked` or burn tens of thousands of tokens parsing raw HTML noise. Conversely, subscribing separately to social scraping SaaS platforms typically costs **$29–$99/month per platform**.

Using FetchAnything's unified `discover` → `execute` API (`https://api.fetchanything.dev`), we ran a repeatable 7-call retrieval pipeline across **Reddit search**, **Reddit thread comment trees**, and **YouTube video search** for **less than one US cent ($0.0070)**.

---

## Metered API Cost Breakdown

| Step | FetchAnything API Alias | Upstream Provider | Calls | Billed USD |
| :--- | :--- | :--- | :---: | :---: |
| 1 | `reddit.specific_efb26d3e0dc0.tikhub` (`"Claude Code" Cursor`, Top / 30d) | TikHub | 1 | `$0.0010` |
| 2 | `reddit.specific_efb26d3e0dc0.tikhub` (`pricing OR expensive OR switched OR limits`, 30d) | TikHub | 1 | `$0.0010` |
| 3 | `reddit.specific_efb26d3e0dc0.tikhub` (`subreddit:ClaudeAI OR subreddit:cursor`, Top / 30d) | TikHub | 1 | `$0.0010` |
| 4 | `youtube.search_videos.tikhub` (`Claude Code vs Cursor`, US / EN) | TikHub | 1 | `$0.0010` |
| 5–7 | `reddit.specific_8d8df404b13c.scrapecreators.v1_reddit_post_comments` (3 high-velocity threads) | ScrapeCreators | 3 | `$0.0030` |
| **Total** | **capability discovery (`POST /v1/capabilities/discover`) is $0.00** | **2 Providers** | **7** | **`$0.0070`** |

*(With the **$1.00 free welcome credit** added on first sign-in at [fetchanything.dev](https://fetchanything.dev), a developer can run an equivalent 7-call multi-platform pulse check **~142 times** before spending a dollar.)*

---

## Key Empirical Takeaways From the 30-Day Dataset

### 1. Silent Prompt-Cache Expiry Is the #1 Usage-Limit Complaint in `r/ClaudeAI`
- **Source thread**: [*Why Claude Code can cost you 2x to 10x of usage limits*](https://www.reddit.com/r/ClaudeAI/comments/1xyi3xo/why_claude_code_can_cost_you_2x_to_10x_of_usage/) (`r/ClaudeAI`, score `584`, `90` comments).
- **Finding**: Developers are rarely angry about baseline reasoning quality; frustration spikes when taking short breaks causes the prompt cache TTL to expire silently, re-billing full context tokens on the next turn.
- **Top-voted developer comment** (`u/Original-League-6094`, score `179`):
  > *"I wish there was a UI indicator that warned when a cache has expired."*

### 2. Heavy Agentic Builders Are Migrating From Mid/High-Tier IDE Plans to Terminal-First Orchestration—While Expecting Pay-As-You-Go Pricing Long Term
- **Source threads**:
  - [*After Switching to Claude Code, I can't believe I spent 10 months on Cursor*](https://www.reddit.com/r/cursor/comments/1y602ud/after_switching_to_claude_code_i_cant_believe_i/) (`r/cursor`, score `287`, `111` comments)
  - [*Switched from Cursor Ultra to Claude Code, and I'm not looking back*](https://www.reddit.com/r/cursor/comments/1xut7fx/switched_from_cursor_ultra_to_claude_code_and_im/) (`r/cursor`, score `83`, `37` comments)
- **Finding**: Users running long multi-file refactors or parallel subagents report higher perceived value per dollar on terminal-native agents, while IDE-centric developers who never hit monthly caps still prefer Cursor's inline UX (`u/vacationbread`: *"so far I can't stand the CC app or vscode plugin. I never really maxed out my Cursor usage though"*).
- **Notable pricing skepticism** (`u/snarleyWhisper`, score `13`):
  > *"How long do you think Claude code will be a better value? It’s heavily subsidized now, but this could change in a few months as well? Worth considering that any pay as you [go] plan is probably the long term sustainable way to budget."*

### 3. Open-Source Skills & Multi-Agent Harnesses Dominate High-Upvote Showcases
- Across both Reddit (`r/ClaudeAI`) and YouTube (`Cursor Engineer's Fastest Growing Repo Is The Best Claude Code System`, `59,285` views; `Codex vs Claude Code in 2026 - Honest Comparison`, `49,031` views), the fastest-spreading posts are **drop-in Skills, sandboxes, and cross-agent coordination tools**:
  - [*I can run 50 sandboxed Linux desktops at once on my 24 GB MacBook so Claude can use computers in parallel*](https://www.reddit.com/r/ClaudeAI/comments/1y7gwr0/i_can_run_50_sandboxed_linux_desktops_at_once_on/) (score `633`)
  - [*I built a free, local chat room so Claude Code can coordinate with Codex, Gemini, and Cursor*](https://www.reddit.com/r/ClaudeAI/comments/1yez16v/i_built_a_free_local_chat_room_so_claude_code_can/) (score `542`)
  - [*Heads up: Claude Code's "don't ask again" has been leaking secrets into public repos*](https://www.reddit.com/r/ClaudeAI/comments/1xtx4ik/heads_up_claude_codes_dont_ask_again_has_been/) (score `419` — strong reminder to store tokens in `~/.fetchanything/token.env` outside git working trees!).

---

## How to Run This Yourself

1. **Configure your local token (0 dependencies, Sigstore Provenance verified; includes $1.00 free credit on first Google sign-in)**:
   ```bash
   npx -y fetchanything-mcp@latest setup
   ```
2. **Run the reproduction script** (or paste `https://raw.githubusercontent.com/fetchanything/skills/main/skills/query-api/SKILL.md` into Claude Code / Codex / Cursor and ask in plain English):
   ```bash
   bash reproduce.sh
   ```

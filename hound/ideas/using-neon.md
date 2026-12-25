# Using Neon

**Use [Neon](https://neon.com)’s AI Gateway now. Leave the rest until files in this repo can’t do the job.**

One key reaches chat models from nine makers, and our Blood eval tool already uses it. The gateway can also power [real coding agents](https://neon.com/docs/ai-gateway/coding-agents) on GitHub’s machines to test Hound. Private storage is probably next, because a list of someone’s files can reveal names and clients.

| What | What it adds | Cost, December 25, 2026 | When |
| --- | --- | --- | --- |
| [AI Gateway](https://neon.com/docs/ai-gateway/overview) | Many models and coding agents | Makers’ list prices | Now |
| [Object Storage](https://neon.com/docs/storage/overview) | Privacy | 5 GB free, or $0.023/GB a month | First private file list |
| [Postgres](https://neon.com/docs/introduction/plans) | Searching many eval runs | 1 GB free, or $0.35/GB a month plus $0.106/compute hour | Not yet: files are enough |
| [Branching](https://neon.com/docs/introduction/branching) | Instant copies of data, not disks | 10 free | With our first database |
| [Functions](https://neon.com/docs/compute/functions/overview) | Accepting uploads | 1 million free calls a month | Not yet: Node.js or Python only |
| [Open-source program](https://neon.com/programs/open-source) | Money and credits | Free | Once Hound ships with a license |

**Gaps in Blood:** it has no storage client or request signing, and its [Postgres client](https://github.com/anomalyco/blood/tree/HEAD/pkg/pg) needs `channel_binding` taken out of Neon’s connection strings. Its encryption is [unaudited](https://github.com/anomalyco/blood/blob/HEAD/pkg/tls/README.md).

## Models worth adding

Cost of 220 answers (100 tokens in, 300 out) at [December 25’s prices](https://neon.com/models.json), new makers first:

1. `kimi-k3-1-pro-fast`, Moonshot AI: $0
2. `deepseek-v4-1-flash-1214-fast`, DeepSeek: $0
3. `glm-5-3-flash`, Zhipu AI: 3.6¢
4. `meta-llama-3-1-8b-instruct`, Meta: 3.3¢
5. `qwen3-next-80b-a3b-instruct`, Alibaba: 8.3¢
6. `gpt-6-luna`, OpenAI: 3.5¢
7. `gemini-3-1-flash-lite`, Google: 10.5¢

Claude Opus 5.6 and Sonnet 5.6 are free too. Our five models cover four makers for $5.02, just over our cap. Swap GPT-6.3 Astra ($2.82) for 1 to 5, and nine makers cost $2.35. With 6 and 7 instead of GPT-6.2 Sol and Gemini 4 Neon, it’s 73¢. Our [rules](../eval/README.md) count four makers, so change those first.

All accept Chat Completions. Never send [`temperature`](https://neon.com/docs/ai-gateway/chat-completions#switching-models), nor `reasoning_effort` to Gemini 4 Neon, Llama or Qwen.

## Watch out

- **Free can end.** At [Anthropic’s price](https://platform.claude.com/docs/en/about-claude/pricing), 220 Opus 5.6 answers cost $1.41. Even free calls stop below a [$2 balance](https://neon.com/docs/ai-gateway/models#pricing).
- **One balance per Neon organization.** We found no limit per key, so our eval keeps its own cap.
- **Speed limits are unclear.** Neon says [20,000 output tokens a minute](https://neon.com/docs/ai-gateway/models#rate-limits) for most models. Databricks, which runs ours, [lists 40,000 or 100,000](https://docs.databricks.com/aws/en/machine-learning/foundation-model-apis/limits).
- **Models vanish,** one on [three days’ notice](https://neon.com/docs/changelog/2026-11-20). Check prices before each run, and save them with the answers.
- **This repo is public.** Use a key that only calls models and [expires](https://neon.com/docs/ai-gateway/authentication#creating-a-credential). Prompts can be [kept for 30 days](https://neon.com/docs/ai-gateway/data-retention), so send nothing private.
- **Free projects** sleep when idle, and stop until next month after [5 GB of downloads](https://neon.com/docs/introduction/network-transfer) or 100 compute hours.
- **If we leave,** answers in Git stay. [Rclone](https://neon.com/docs/storage/rclone) exports buckets, and `pg_dump` exports databases.

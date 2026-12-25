# Getting Hound to agents and people

**Build every release in public on GitHub, then put that same file on npm for cloud agents and in our own Homebrew tap for Macs. Never ask anyone to paste a `curl` command.**

Looked up on December 25, 2026. We also asked 60 Claude Opus agents what they’d do, knowing only that Hound cleans up disks: a first impression, from one model family.

## What to do, in order

1. **GitHub releases are the source.** GitHub builds the file, [locks it](https://docs.github.com/en/code-security/concepts/supply-chain-security/immutable-releases) and [signs](https://docs.github.com/en/actions/concepts/security/artifact-attestations) which commit it came from. Offered six sources, all 6 cloud agents picked this. Other cloud machines can download it directly, using the least space.
2. **npm for cloud agents.** GitHub submits each version. A person checks it against the GitHub file and [approves it](https://docs.npmjs.com/staged-publishing/) with two-factor login. No tokens, no install script.
3. **Our own Homebrew tap for Macs.** All 12 Mac agents would search Homebrew. A tap, a package list we run, [installs in one line](https://docs.brew.sh/Tap-Trust).
4. **Homebrew’s main list later.** It wants [225 stars, 90 forks or 90 watchers](https://docs.brew.sh/Package-Acceptance-Policy) and [builds from source](https://docs.brew.sh/Acceptable-Formulae), so Blood probably has to be there first. [Mole](https://formulae.brew.sh/formula/mole), a Mac cleaner, got 61,000 installs there in 30 days.

PyPI, apt and containers can wait.

### The name

**On npm, PyPI and crates.io, `hound` belongs to other people.** Told to go ahead, all 6 cloud agents chose npm’s `hound` or `hound-cli`: both strangers’ programs. Only Homebrew’s `hound` is free.

npm [won’t hand over a name or let us reserve one](https://docs.npmjs.com/policies/disputes/), and PyPI [won’t take one from an owner it can reach](https://docs.pypi.org/project-management/name-retention/). So use a scope, a prefix where [only we can publish](https://docs.npmjs.com/cli/v11/using-npm/scope/). The command stays `hound`. We can still ask for npm’s `hound`.

Match the scope to a GitHub account we own: `@bcigdemoglu/hound`, or `@bloody-productive/hound` once we have that GitHub organization. Without the `@`, npm before version 12 [tries that GitHub account](https://docs.npmjs.com/cli/v11/using-npm/scope/) instead.

### What it must show at first glance

Before installing something that deletes files, all 6 agents we asked would check:

- **The right Hound.** Agents search for “hound disk cleanup”, so put those words in the package’s and repo’s descriptions.
- **Who made it, its age and its public code.** Of 5,400 malicious npm packages, [88% were under 30 days old and 75% named no repo](https://www.databricks.com/blog/what-5400-malicious-npm-packages-reveal-about-software-supply-chain-risk-2026).
- **No install script,** and a preview before deleting, once that’s true.

Three would read the deletion code. A compiled file hides it, so link the exact commit.

GitHub can show all but age from day one, npm from its first release. A new tap shows the least.

## Where cloud agents can install it

Claude Code, Codex, [Cursor](https://docs.grok.com/build/agents-window/agent/security/run-modes) and Copilot list allowed sites. All have npm, PyPI, GitHub’s files and Ubuntu’s packages. None has Homebrew, and Codex’s newer one also lacks ghcr.io.

npm and pip come installed, though Codex’s and Cursor’s pages don’t say. So does Homebrew on Copilot, [Devin](https://docs.devin.ai/onboard-devin/environment/base-images) and [GitHub Actions](https://github.com/actions/runner-images/blob/main/images/ubuntu/Ubuntu2604-Readme.md).

| Platform | Internet while the agent works | Where the install line goes |
| --- | --- | --- |
| [Claude Code](https://code.claude.com/docs/en/cloud-environments) | Its list | Setup script |
| [Codex](https://learn.chatgpt.com/docs/environments/cloud-environments) | Its list or open | Install script |
| [Codex, older cloud](https://learn.chatgpt.com/docs/cloud/internet-access) | **Off by default** | Setup script, with internet |
| [Cursor](https://docs.grok.com/build/agents-window/cloud-agent/security-network) | Open by default | [`install`](https://docs.grok.com/build/agents-window/cloud-agent/setup) in `.cursor/environment.json` |
| [Copilot](https://docs.github.com/en/copilot/reference/copilot-allowlist-reference) | Its list | [`copilot-setup-steps.yml`](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/customize-the-agent-environment), not in cloud sandboxes |
| [Jules](https://jules.google/docs/environment/) | [Open](https://jules.google/docs/faq/) | Initial Setup |
| [Devin](https://docs.devin.ai/product-guides/security-profiles) | Open unless limited | [`initialize`](https://docs.devin.ai/onboard-devin/environment/blueprint-reference) |
| [GitHub Actions](https://docs.github.com/en/actions/concepts/runners/private-networking) | Open | A workflow step |
| [Codespaces](https://docs.github.com/en/codespaces/reference/security-in-github-codespaces) | Open | [`postCreateCommand`](https://docs.github.com/en/codespaces/about-codespaces/deep-dive) |

**Install Hound before the disk fills.** On test disks, a 2.3 MB program needed 2.4 MB as a plain download, 3.7 with pip and 4 with npm. With nothing free, npm worked only with its cache and install folder in memory (Linux’s `/dev/shm`). Homebrew’s package list is 17 MB.

## What each channel proves

- **GitHub:** which commit and workflow made the file, not that it’s safe.
- **npm and PyPI:** [the same](https://docs.npmjs.com/generating-provenance-statements/), but only if someone [checks](https://docs.pypi.org/attestations/consuming-attestations/).
- **Homebrew:** its main list is built from source. [Other taps aren’t verified](https://docs.brew.sh/Homebrew-Security-and-Supply-Chain), so ours proves only that the file matches our checksum.
- **apt:** that we signed it, once the user [adds our key](https://manpages.debian.org/trixie/apt/apt-secure.8.en.html).
- **Containers:** the exact bytes, but they can’t see the disk outside. Dev container features [run an install script](https://containers.dev/implementors/features-distribution/).
- **`curl` script:** nothing. All 12 agents ruled it out, and [malware](https://www.huntress.com/blog/amos-stealer-chatgpt-grok-ai-trust) awaits people who search “clear disk space on macOS” and paste a command.

**Anyone could check our file.** Blood’s own disk tool, built twice on one machine, came out identical. For Linux, use the build that needs no system library.

**No install script is normal.** Biome, Oxlint and OpenAI’s Codex ship one npm package per platform. It breaks when someone [skips optional packages](https://esbuild.github.io/getting-started/). Microsoft’s [ripgrep package](https://www.npmjs.com/package/@vscode/ripgrep) dropped its downloading script in May. npm 12 [turned scripts off](https://github.blog/changelog/2026-07-08-npm-install-time-security-and-gat-bypass2fa-deprecation), but Claude Code’s machine still has npm 10.

## What could go wrong

- **Our release system is hijacked.** [TanStack](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem), May: 84 bad versions, [validly signed](https://snyk.io/blog/tanstack-npm-packages-compromised/), after a stranger’s pull request poisoned a build cache. No caches, or a person’s approval, would have stopped it.
- **A token leaks.** [Cline](https://cline.bot/blog/post-mortem-unauthorized-cline-cli-npm), February: a GitHub issue could trick its AI helper into running commands. Keep no tokens, and give no AI that reads strangers’ text a shell.
- **Our repo is taken over.** [Trivy](https://www.stepsecurity.io/blog/hackerbot-claw-github-actions-exploitation), March: years of releases were deleted. Its maker said package manager users should be fine.
- **Someone registers a name models make up.** In one study, models invented [up to 85%](https://arxiv.org/abs/2607.07433) of repo addresses. Whether criminals do this yet is disputed ([yes](https://labs.cloudsecurityalliance.org/research/csa-research-note-slopsquatting-ai-supply-chain-20260419-csa/), [unproven](https://www.legitsecurity.com/aspm-knowledge-base/slopsquatting-how-ai-coding-creates-new-application-security-risks)).

## Break Hound

**Do it once there’s something to break.** Anyone sends in a mess where Hound removes something it shouldn’t. A throwaway GitHub machine tries it, and each success becomes a permanent test. Rust does this with [programs that crash its compiler](https://rustc-dev-guide.rust-lang.org/tests/compiletest.html).

- **Data, never code.** An entry lists files, sizes, links and ages, and marks what must survive.
- **Its own repo,** with no keys, caches or publishing rights. Avoid `pull_request_target`, which GitHub [now blocks](https://github.blog/changelog/2026-12-02-github-actions-will-block-pull-request-target-by-default-in-affected-public-repo/) in affected repos.
- **A machine judges first, and we pay in credit.** curl [ended its bounty](https://daniel.haxx.se/blog/2026/01/26/the-end-of-the-curl-bug-bounty/) when under 5% of reports were real.

For anything dangerous, turn on [private reports](https://docs.github.com/en/code-security/how-tos/report-and-fix-vulnerabilities/configure-vulnerability-reporting/configure-for-a-repository).

## What we couldn’t confirm

- Whether either npm scope is free.
- Which internet setting Codex starts with.
- How Homebrew copes with a full disk.
- Whether npm still [skips platform packages](https://github.com/npm/cli/issues/4828) with some lockfiles (seen in search results only).

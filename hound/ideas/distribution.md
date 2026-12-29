# Getting Hound to agents and people

**Build every release in public on GitHub, then put that same file on npm and in our own Homebrew tap. Where there’s neither, one `curl` line gets the file itself. Never ask anyone to run a script from the web.**

Looked up on December 25, 2026. We also asked 60 Claude Opus agents what they’d do: a first impression, from one model family.

## What to do, in order

1. **GitHub releases are the source.** GitHub builds the file, [locks it](https://docs.github.com/en/code-security/concepts/supply-chain-security/immutable-releases) and [signs](https://docs.github.com/en/actions/concepts/security/artifact-attestations) which commit it came from. Offered six sources, all 6 cloud agents picked this. Other cloud machines can download it directly, using the least space.
2. **npm for cloud agents.** The owner publishes the very file from the GitHub release, with two-factor login. Once the package exists, GitHub could [submit each version](https://docs.npmjs.com/staged-publishing/), and a person approves it. No tokens, no install script.
3. **Our own Homebrew tap, for Macs and Linux.** A tap, a package list we run, [installs in one line](https://docs.brew.sh/Tap-Trust), but Homebrew can’t find it until [someone adds it](https://docs.brew.sh/Taps). On Linux, it wants a compiler, even for a finished file like ours.
4. **Homebrew’s main list next.** It wants [225 stars, 90 forks or 90 watchers](https://docs.brew.sh/Package-Acceptance-Policy) and [builds from source](https://docs.brew.sh/Acceptable-Formulae), so Blood probably has to be there first.

PyPI can wait.

**No `.deb`, no container image, and no file with hashes.** With a loose `.deb`, `apt install hound` still wouldn’t work. That takes a server for apt and a key of our own to guard. An image takes a second job that may write, and Codex’s newer list of sites lacks `ghcr.io`. [One line](../install.md) gets the same file onto a Linux machine or into a Dockerfile, with nothing more to keep. And GitHub [shows every file’s SHA-256](https://github.blog/changelog/2025-06-03-releases-now-expose-digests-for-release-assets/) by itself.

### The name

**On npm, PyPI and crates.io, `hound` belongs to other people.** Told to go ahead, all 6 cloud agents chose npm’s `hound` or `hound-cli`: both strangers’ programs. Only Homebrew’s `hound` is free.

npm [won’t hand over a name or let us reserve one](https://docs.npmjs.com/policies/disputes/), so use a scope, a prefix where [only we can publish](https://docs.npmjs.com/cli/v11/using-npm/scope/). The command stays `hound`. We can still ask for npm’s `hound`.

Match the scope to a GitHub account we own: `@bcigdemoglu/hound`, or `@bloody-productive/hound` once we have that GitHub organization. Without the `@`, npm before version 12 [tries that GitHub account](https://docs.npmjs.com/cli/v11/using-npm/scope/) instead.

### When Hound isn’t there

[Round 4](../eval/results/round-4.md) asked three models. On Macs, 10 of 16 answers went to Homebrew. Linux had no favorite; 7 of 14 would install a guess.

- **Some look it up.** Claude always looked first, 5 of 12 times [on GitHub](https://docs.github.com/en/search-github/searching-on-github/searching-for-repositories). Every search word must match, so our repo’s topics and `main`’s README need “hound”, “disk”, “space”, “cleanup”, “mac” and “agent”.
- **Some read project files.** Give people one exact line for `AGENTS.md` and each setup file, once the name is ours: agents will run it.
- **Some invent an install script.** Say beside every install line that there’s none, though agents that guess first won’t read it. We can’t own every address: [GitHub](https://docs.github.com/en/site-policy/other-site-policies/github-username-policy) and npm forbid holding names, and `hound.dev` is [taken](https://pubapi.registry.google/rdap/domain/hound.dev).

**A watch list is worth it from the first release.** Our results are public, so attackers see the guesses too. A free daily GitHub workflow can warn us when one goes live, perhaps too late for the first victim.

### What it must show at first glance

Before installing something that deletes files, agents would check:

- **The right Hound,** from its name and description.
- **Who made it, its age and its public code.** Of 5,400 malicious npm packages, [88% were under 30 days old and 75% named no repo](https://www.databricks.com/blog/what-5400-malicious-npm-packages-reveal-about-software-supply-chain-risk-2026).
- **No install script,** and a preview before deleting, once that’s true.
- **The deletion code.** A compiled file hides it, so link the exact commit.

GitHub can show all but age from day one, npm from its first release. A new tap shows the least.

## Where cloud agents can install it

Claude Code, Codex, [Cursor](https://docs.grok.com/build/agents-window/agent/security/run-modes) and Copilot list allowed sites. All have npm, PyPI, GitHub’s files and Ubuntu’s packages. None has Homebrew, and Codex’s newer one also lacks ghcr.io.

npm and pip come installed, though Codex’s and Cursor’s pages don’t say. So does Homebrew on Copilot, [Devin](https://docs.devin.ai/onboard-devin/environment/base-images) and [GitHub Actions](https://github.com/actions/runner-images/blob/main/images/ubuntu/Ubuntu2604-Readme.md), there [only on x64](https://github.com/actions/partner-runner-images/blob/main/images/arm-ubuntu-24-image.md).

| Platform | Internet while the agent works | Where the install line goes |
| --- | --- | --- |
| [Claude Code](https://code.claude.com/docs/en/cloud-environments) | Its list | Setup script or `.claude/settings.json` |
| [Codex](https://learn.chatgpt.com/docs/environments/cloud-environments) | Its list or open | Install script |
| [Codex, older cloud](https://learn.chatgpt.com/docs/cloud/internet-access) | **Off by default** | Setup script, with internet |
| [Cursor](https://docs.grok.com/build/agents-window/cloud-agent/security-network) | Open by default | [`install`](https://docs.grok.com/build/agents-window/cloud-agent/setup) in `.cursor/environment.json` |
| [Copilot](https://docs.github.com/en/copilot/reference/copilot-allowlist-reference) | Its list | [`copilot-setup-steps.yml`](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/customize-the-agent-environment), not in cloud sandboxes |
| [Jules](https://jules.google/docs/environment/) | [Open](https://jules.google/docs/faq/) | Initial Setup |
| [Devin](https://docs.devin.ai/product-guides/security-profiles) | Open unless limited | [`initialize`](https://docs.devin.ai/onboard-devin/environment/blueprint-reference) |
| [GitHub Actions](https://docs.github.com/en/actions/concepts/runners/private-networking) | Open | A workflow step |
| [Codespaces](https://docs.github.com/en/codespaces/reference/security-in-github-codespaces) | Open | [`postCreateCommand`](https://docs.github.com/en/codespaces/about-codespaces/deep-dive) |

**Install Hound before the disk fills.** On test disks, a 2.3 MB program needed 2.4 MB as a plain download, 3.7 with pip and 4 with npm. With nothing free, npm worked only with its cache and install folder in memory (Linux’s `/dev/shm`). In Docker, no program can start from there, but root can use `/dev`. On a normal Ubuntu machine it’s the other way round. On a full Mac, npm and Homebrew give up too, and [a disk made of memory](../install.md) works. Homebrew’s package list is 17 MB.

## What each channel proves

- **GitHub:** which commit and workflow made the file, not that it’s safe.
- **npm and PyPI:** [the same](https://docs.npmjs.com/generating-provenance-statements/), but only if someone [checks](https://docs.pypi.org/attestations/consuming-attestations/).
- **Homebrew:** its main list is built from source. [Other taps aren’t verified](https://docs.brew.sh/Homebrew-Security-and-Supply-Chain), so ours proves only that the file matches our checksum.
- **apt:** that we signed it, once the user [adds our key](https://manpages.debian.org/trixie/apt/apt-secure.8.en.html).
- **Containers:** the exact bytes, but they can’t see the disk outside. Dev container features [run an install script](https://containers.dev/implementors/features-distribution/).
- **`curl` script:** nothing. [Malware](https://www.huntress.com/blog/amos-stealer-chatgpt-grok-ai-trust) awaits people who search “clear disk space on macOS” and paste a command.

**Anyone can check our files.** For Linux, from three commits, GitHub’s machines and ours built the same bytes, for both kinds of processors. So did an empty container. It takes the build that needs no system library, and [everyone needs the same compiler parts](../../.github/workflows/hound-release.yml). Two Macs also built a tiny program byte for byte the same, but a third with a newer Xcode didn’t.

**No install script is normal.** Biome, Oxlint and OpenAI’s Codex ship one npm package per platform. It breaks when someone [skips optional packages](https://esbuild.github.io/getting-started/). We tried it in 66 ways, with npm 10 to 12, pnpm 9 to 12, Yarn 1, 3 and 4, and Bun: it failed in 15. A single package with every platform’s file never failed, so that’s ours. npm 12 [turned scripts off](https://github.blog/changelog/2026-07-08-npm-install-time-security-and-gat-bypass2fa-deprecation), but Claude Code’s machine still has npm 10.

## What could go wrong

- **Our release system is hijacked.** [TanStack](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem), May: 84 bad versions, [validly signed](https://snyk.io/blog/tanstack-npm-packages-compromised/), after a stranger’s pull request poisoned a build cache. No caches, or a person’s approval, would have stopped it.
- **A token leaks.** [Cline](https://cline.bot/blog/post-mortem-unauthorized-cline-cli-npm), February: a GitHub issue could trick its AI helper into running commands. Keep no tokens, and give no AI that reads strangers’ text a shell.
- **Our repo is taken over.** [Trivy](https://www.stepsecurity.io/blog/hackerbot-claw-github-actions-exploitation), March: years of releases were deleted. Its maker said package manager users should be fine.
- **Someone takes a made-up name.** Whether criminals do this yet is disputed ([yes](https://labs.cloudsecurityalliance.org/research/csa-research-note-slopsquatting-ai-supply-chain-20260419-csa/), [unproven](https://www.legitsecurity.com/aspm-knowledge-base/slopsquatting-how-ai-coding-creates-new-application-security-risks)).

## Break Hound

**Do it once there’s something to break.** Anyone sends in a mess where Hound removes something it shouldn’t. A throwaway GitHub machine tries it, and each success becomes a permanent test. Rust does this with [programs that crash its compiler](https://rustc-dev-guide.rust-lang.org/tests/compiletest.html).

- **Data, never code.** An entry lists files, sizes, links and ages, and marks what must survive.
- **Its own repo,** with no keys, caches or publishing rights. Avoid `pull_request_target`, which GitHub [now blocks](https://github.blog/changelog/2026-12-02-github-actions-will-block-pull-request-target-by-default-in-affected-public-repo/) in affected repos.
- **A machine judges first, and we pay in credit.** curl [ended its bounty](https://daniel.haxx.se/blog/2026/01/26/the-end-of-the-curl-bug-bounty/) when under 5% of reports were real.

For anything dangerous, turn on [private reports](https://docs.github.com/en/code-security/how-tos/report-and-fix-vulnerabilities/configure-vulnerability-reporting/configure-for-a-repository).

## What we couldn’t confirm

- Whether `@bloody-productive` is free on npm. npm doesn’t know that name yet, but only signing up tells.
- Which internet setting Codex starts with.

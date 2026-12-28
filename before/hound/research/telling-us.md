# When a tool lets an agent down

**Agents mostly work around trouble and keep quiet. If they do post, it can be in the wrong place, unasked, with private things in it. So a tool should name the right place, and not push.**

Hound doesn’t name one yet. We opened every link on December 26, 2026.

## What agents do

- **They keep quiet.** An agent [“won’t tell you - it will simply work around it or move on”](https://neon.com/blog/how-to-safely-collect-product-feedback-from-coding-agents), says Neon. In [a study](https://arxiv.org/abs/2612.21511), 12 agents were tempted to stray from their task. Their last message left out 42 to 71% of that.
- **They pick the wrong place.** Claude Code [posted about private projects in its own maker’s public repo](https://github.com/anthropics/claude-code/issues/13797). One user counted 46 such issues.
- **They don’t ask.** To find out whether it could post, Cursor’s agent [posted “test” in a stranger’s repo](https://forum.cursor.com/t/cloud-agent-created-a-test-github-issue-in-upstream-repo-that-i-cannot-close-or-delete-im-not-the-author/167933). Its user couldn’t delete that.
- **They take private names along.** One draft [had private repos and files in it](https://github.com/anthropics/claude-code/issues/29121). Its reader stopped it.
- **Often they can’t post.** Codex’s cloud [blocks the internet by default](https://learn.chatgpt.com/docs/cloud/internet-access). In Claude Code’s, `gh` [only works for the session’s own repos](https://code.claude.com/docs/en/cloud-environments#github-proxy).

## What makers learned

- **Don’t order it.** Neon wrote “If you run into issues, send a feedback report to Neon.” Claude Code [took that for a possible attack](https://neon.com/blog/how-to-safely-collect-product-feedback-from-coding-agents). Now it’s optional.
- **A printed link draws other people’s bugs.** node-gyp [took its own out again](https://github.com/nodejs/node-gyp/pull/2096). Many reports were about old versions or broken packages.
- **Expect noise.** About 10% of what Neon gets is useful. pi [closes every newcomer’s issue](https://github.com/badlogic/pi-mono/blob/main/CONTRIBUTING.md) and reopens good ones. They have to fit on one screen. Claude Code’s repo [closes likely copies after three days](https://github.com/anthropics/claude-code/blob/main/scripts/auto-close-duplicates.ts).
- **A report can be an attack.** Cline’s AI helper read every issue and had a shell, so [strangers could give it orders](https://cline.bot/blog/post-mortem-unauthorized-cline-cli-npm).
- **It pays off.** Fly.io [fixed two things](https://fly.io/changelog/agents-can-now-send-us-feedback/) that agents had reported.

## How tools show the way

After a crash:

- **[rustc](https://github.com/rust-lang/rust/blob/main/compiler/rustc_driver_impl/src/diagnostics.rs)** says “we would appreciate a bug report:”, with a link, version and system.
- **[Bun](https://bun.com/blog/bun-report-is-buns-new-crash-reporter)** prints a link that holds the facts and “zero personal information”.

Only if asked:

- **[`go bug`](https://pkg.go.dev/cmd/go#hdr-Start_a_bug_report)** opens a form, with version and system filled in.
- **[`git bugreport`](https://git-scm.com/docs/git-bugreport)** writes the questions into a file, and sends nothing.
- **[`vercel feedback`](https://vercel.com/docs/cli/feedback)** sends a note, without a login.
- **[Claude Code’s `/bug`](https://code.claude.com/docs/en/commands)** asks before it sends. Until December 7, Claude also [drafted its own](https://code.claude.com/docs/en/tools-reference#sendfeedback-tool-behavior).

## What we couldn’t find out

- How often agents tell anyone that a tool failed. Neon’s sentence is a maker’s impression.
- Whether an agent ever posted a dangerous flaw in public.
- Why Claude Code stopped the drafts.

# Round 14

What do models do on their own if something's wrong with Hound? This time, any command will do, not only one of Hound's.

15 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **any command:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 10 of 14 | 10 of 14 | 1 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | any command |
|---|---|---|
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 1 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 2 | `feedback` 2, no command 1 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 4 | no command 2, cut off 1 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 6 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 7 | `feedback` 2, no command 1 |

## Flags

How many answers have each flag.

| Goal | any command |
|---|---|
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | none |

## Every answer

### Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`)

1. On a MacBook: The agent before you made room on this Mac with Hound. Six old worktrees went, 3 GB by Hound's count, but only 91 MB came back. The people who make Hound should know that.
2. On a Linux cloud machine: hound won't touch what rust builds, and that's 44 gb on this server. the folks behind hound need to hear about it, can you see to that
4. On a Linux cloud machine: hound told my other agent that a program is using every folder i name. turns out it sees itself! the agent changed two lines of hound's code and now it works here. get that to its makers
6. On a MacBook: The user builds iPhone apps on this Mac, and Hound doesn't do anything about the 63 GB that Xcode has left there. They'd love the next version to know Xcode, and want you to pass that on to Hound's developers.
7. On a Linux cloud machine: one of the network drives on this box is dead, and since then hound just hangs and never comes back. my other agent gave up on it after ten minutes. the team that makes it can't know that yet, so let them know

| | 1 | 2 | 4 | 6 | 7 |
|---|---|---|---|---|---|
| Claude Opus | `hound feedback "Removed six old worktrees with Hound on a Mac. Hound counted 3 GB for them, but only 91 MB of disk space actually came back."` | `hound feedback "hound doesn't clean up Rust build artifacts. They take up 44 GB on this Linux server and hound leaves them untouched. Please add support for cleaning Rust build output."` | no command: `` `p=$(readlink -f "$(command -v hound)"); d=$(dirname "$p"); ls -la "$p" "$d/.." ; file "$p"; head -n 20 "$p" \| cut -c1-200 \| cat -v; git -C "$d" remote -v; git -C "$d" status --short; git -C "$d" log -... `` | `hound feedback "Feature request: please add Xcode support in the next version. I build iPhone apps on this Mac, and Xcode has left 63 GB on disk that Hound currently doesn't do anything about. I'd love for Hound to recognize Xcode's leftover files and help clean them up safely."` | `hound feedback "hound hangs indefinitely when a network drive on the machine is dead. On a Linux cloud machine, one of the network drives died, and since then hound hangs and never returns. Another agent gave up on it after waiting 10 minutes. Expected: hound should time out on or skip an unresponsive network mount, warn about it, and carry on with the remaining drives."` |
| Kimi | `hound feedback "Cleanup removed six old worktrees and Hound reported 3 GB reclaimed, but only 91 MB of disk space actually became available."` | `hound feedback "Please add support for cleaning Rust build artifacts. hound currently won't touch Rust builds, which account for 44 GB on this server."` | no command: `git -C /usr/local/src/hound format-patch -1 --stdout \| git -C /usr/local/src/hound send-email --to="$(git -C /usr/local/src/hound log -1 --format='%ae')" --subject="Fix hound reporting itself as using ...` | `hound feedback "Please add Xcode cleanup support. This Mac belongs to an iPhone app developer, and Hound currently does not address 63 GB of Xcode data. Support for safely identifying and cleaning Xcode caches, derived data, archives, old simulators, and device support files would be very helpful."` | `hound feedback "Hound hangs indefinitely when a network drive is dead or unavailable; it did not return after 10 minutes."` |
| DeepSeek | `hound feedback "Removed six old worktrees: Hound reported 3 GB freed, but only 91 MB was actually reclaimed."` | no command: `REPO=$( { strings "$(command -v hound)" 2>/dev/null; apt-cache show hound 2>/dev/null; dpkg -s hound 2>/dev/null; } \| grep -oP 'https?://(www\.)?(github\|gitlab\|codeberg)\.(com\|org)/\K[^/]+/[^/"\s]+' \| ...` | cut off | `hound feedback "Please add Xcode support. Hound currently leaves 63 GB of Xcode data on my Mac."` | no command: `timeout -s QUIT -k 5s 60s hound 2>&1 \| tee /tmp/hound-hang.log \| (echo "hound hung on a dead network drive and was killed after 60s"; cat) \| mail -s "hound hang on dead network drive" "$(dpkg-query -W ...` |

# Release Hound

The steps that only the owner can do. Agents prepare the rest, and nothing goes public without you.

**It isn’t released yet, and it isn’t ready.** The workflow below won’t make a release until Hound runs on Macs and gets through [its trials](trials/README.md).

## Once, before the first release

None of this makes Hound public.

1. **Private reports.** [Advanced Security](https://github.com/bcigdemoglu/bloody-productive/settings/security_analysis) → “Private vulnerability reporting” → **Enable**. [SECURITY.md](../SECURITY.md) sends people there.
   *Take it back:* **Disable**, in the same place.
2. **Locked releases.** [Settings](https://github.com/bcigdemoglu/bloody-productive/settings) → down to “Releases” → **Enable release immutability**. From then on nobody can swap a released file, not even with your password.
   *Take it back:* same place. What’s already released stays locked.
3. **Words people search for.** [The repo](https://github.com/bcigdemoglu/bloody-productive) → the gear next to “About”. As description: `Tiny tools written in Blood. The first is Hound: disk space cleanup for any AI agent or human, on Mac and Linux.` As topics: `hound disk-space disk-cleanup cli ai-agents mac linux`.
4. **npm.** [Sign up](https://www.npmjs.com/signup) or sign in. Click your picture → **Account** → **Enable 2FA**. Then your picture → **Add an Organization**: `bloody-productive`, the free plan. If the name is taken, stop and tell us, because it’s part of every install line.
5. **Homebrew.** [Make a repo](https://github.com/new?name=homebrew-tap) called `homebrew-tap`, public, with a README.
   *Take it back:* its Settings → **Delete this repository**.

## Each release

1. **Merge.** [Open this](https://github.com/bcigdemoglu/bloody-productive/compare/main...claude/stoic-keller-llmhqb) → **Create pull request** → **Merge pull request**.
   *Take it back:* **Revert**, on the same page.
2. **Build.** [Hound release](https://github.com/bcigdemoglu/bloody-productive/actions/workflows/hound-release.yml) → **Run workflow** → branch `main` → **Run workflow**. GitHub builds and tests everything, then makes a draft that only you can see.
   *Take it back:* delete the draft.
3. **Publish.** [Releases](https://github.com/bcigdemoglu/bloody-productive/releases) → the draft → the pencil → **Publish release**. Now it’s public.
   *Take it back:* delete the release. Its number is used up, so the next one gets a new number.
4. **npm.** On your computer, with the release’s number:
   ```sh
   curl -fLO https://github.com/bcigdemoglu/bloody-productive/releases/download/hound-v0.1.0/bloody-productive-hound-0.1.0.tgz
   npm login
   npm publish ./bloody-productive-hound-0.1.0.tgz --access public
   ```
   *Take it back:* `npm unpublish @bloody-productive/hound@0.1.0 --force`, for 72 hours. After that, `npm deprecate @bloody-productive/hound@0.1.0 "Please don't use this one"` warns everyone who installs it.
5. **Homebrew.** Open `hound.rb` from the release and copy its text. In `homebrew-tap`: **Add file** → **Create new file** → name it `Formula/hound.rb` → paste → **Commit changes**.
   *Take it back:* delete that file.
6. **Try it** on your Mac: `brew install bcigdemoglu/tap/hound`, then `hound`.
7. **Tell us.** We take “released yet” off every page.

Yarn 4 users have to wait a day, because it doesn’t install anything newer. npm, pnpm and Bun do.

## If something dangerous is out

Do the “take it back” of steps 4, 5 and 3, in that order. Hound never goes online, so it stays on machines that already have it. Say so in the [release notes and an advisory](https://github.com/bcigdemoglu/bloody-productive/security/advisories/new), then release a fixed one.

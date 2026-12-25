# Release Hound

The steps that only the owner can do. Agents prepare the rest, and nothing gets released without you. On GitHub, use the account that this repo belongs to: other accounts don’t see its settings, and the workflow makes no release for them.

**It isn’t released yet, and it isn’t ready.** The workflow below won’t make a release until Hound runs on Macs and gets through [its trials](trials/README.md).

## Once, before the first release

None of this makes Hound public.

1. **Our name on GitHub.** Click your picture → **Settings** → **Organizations** → **New organization**: `bloody-productive`, the free plan. Some people forget the `@` in npm’s line, and older versions of npm then look here.
   *Take it back:* the organization’s **Settings** → **Delete this organization**.
2. **Our name on npm.** [Sign up](https://www.npmjs.com/signup) or sign in. Click your picture → **Account** → **Enable 2FA**. Then your picture → **Add an Organization**: `bloody-productive`, the free plan.
   *Take it back:* your picture → **Account** → the organization → **Billing** → **Delete**.
3. **A place for Homebrew.** [Make this repo](https://github.com/new?owner=bloody-productive&name=homebrew-tap&visibility=public), with a README.
   *Take it back:* its **Settings** → **Delete this repository**.
4. **Private reports.** [Advanced Security](https://github.com/bcigdemoglu/bloody-productive/settings/security_analysis) → “Private vulnerability reporting” → **Enable**. [SECURITY.md](../SECURITY.md) sends people there.
   *Take it back:* **Disable**, in the same place.
5. **Locked releases.** [Settings](https://github.com/bcigdemoglu/bloody-productive/settings) → down to “Releases” → **Enable release immutability**. From then on nobody can swap a released file, not even with your password.
   *Take it back:* same place.
6. **Words people search for.** [The repo](https://github.com/bcigdemoglu/bloody-productive) → the gear next to “About”. As description: `Tiny tools written in Blood. First comes Hound: disk space cleanup for any AI agent or human, on Mac and Linux.` As topics: `hound disk-space disk-cleanup cli ai-agents mac linux`.

If somebody else has one of the two names, stop and tell us, because they’re in every install line.

## Each release

1. **Merge.** [Open this](https://github.com/bcigdemoglu/bloody-productive/compare/main...claude/stoic-keller-llmhqb) → **Create pull request** → **Merge pull request**.
   *Take it back:* **Revert**, on the same page.
2. **Build.** [Hound release](https://github.com/bcigdemoglu/bloody-productive/actions/workflows/hound-release.yml) → **Run workflow** → branch `main` → **Run workflow**. GitHub builds and tests everything, then makes a draft that isn’t public yet. It’s short of Macs and gives up after 15 minutes without one. Then open the run and click **Re-run jobs** → **Re-run failed jobs**.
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
5. **Homebrew.** Download `hound.rb` from the release. In [`homebrew-tap`](https://github.com/bloody-productive/homebrew-tap): **Add file** → **Upload files** → drop it there → **Commit changes**.
   *Take it back:* delete that file.
6. **Try it** on your Mac: `brew install bloody-productive/tap/hound`, then `hound`.
7. **Tell us.** We take “released yet” off every page.

## If something dangerous is out

Do the “take it back” of steps 4, 5 and 3, in that order. Hound never goes online, so machines that already have it keep it. Warn them with [an advisory](https://github.com/bcigdemoglu/bloody-productive/security/advisories/new), then release a fixed one.

# Release Hound

The steps that only the owner can do. Agents prepare the rest, and nothing gets released without you. On GitHub, use the account `bcigdemoglu` for all of it: the workflow makes no release for any other.

**It isn’t released yet.** The workflow below only makes a release if Hound gets through [its trials](trials/README.md).

Each step says how to take it back, and what’s gone for good.

## Once, before the first release

None of this costs anything or makes Hound public. If somebody else has one of the first two names, stop and tell us, because they’re in every install line.

**As of December 29, 2026, steps 1 to 4 and 6 are done.** Agents can’t see whether step 5 is done.

1. **Our name on GitHub.** Click your picture → **Settings** → **Organizations** → **New organization**: `bloody-productive`, the free plan. Some people forget the `@` in npm’s line, and older versions of npm then look here.
   *Take it back:* the organization’s **Settings** → **Delete this organization**.
   *Gone for good:* the name, if you do that after a release. 90 days later, anybody can take it, and our install lines lead to them.
2. **Our name on npm.** [Sign up](https://www.npmjs.com/signup) or sign in. Click your picture → **Account** → **Enable 2FA**. Keep the recovery codes it shows you, and not on the device you confirm with: if you lose that, only they bring you back in. Then your picture → **Add an Organization**: `bloody-productive`, with “Unlimited public packages”, which is the free plan.
   *Take it back:* your picture → **Account** → the organization → **Billing** → **Delete**. Not after a release, because that would take Hound off npm.
3. **A place for Homebrew.** [Make this repo](https://github.com/new?owner=bloody-productive&name=homebrew-tap&visibility=public), with a README. Its owner has to be `bloody-productive`, not you.
   *Take it back:* its **Settings** → **Delete this repository**.
4. **Private reports.** [Settings](https://github.com/bloody-productive/bloody-productive/settings) → **Advanced Security** → “Private vulnerability reporting” → **Enable**. [SECURITY.md](../SECURITY.md) sends people there.
   *Take it back:* **Disable**, same place.
5. **Locked releases.** [Settings](https://github.com/bloody-productive/bloody-productive/settings) → down to “Releases” → **Enable release immutability**. From then on nobody can swap a released file, not even with your password.
   *Take it back:* same place. What was released by then stays locked.
6. **Words people search for.** [The repo](https://github.com/bloody-productive/bloody-productive) → the gear next to “About”. As topics: `hound disk-space disk-cleanup cli ai-agents mac linux`. Your description stays as it is.

## Each release

In this order, because npm and Homebrew need what step 4 makes public. You release what’s on `main`, and we’ve merged everything there.

1. **Read what’s open:** the [issues](https://github.com/bloody-productive/bloody-productive/issues), the [pull requests](https://github.com/bloody-productive/bloody-productive/pulls) and the [private reports](https://github.com/bloody-productive/bloody-productive/security/advisories). If one says that Hound deletes what it shouldn’t, and nobody has answered that it’s fixed, stop and tell us.
2. **Build.** [Hound release](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-release.yml) → **Run workflow** → branch `main` → **Run workflow**. GitHub builds and tests everything in 5 to 40 minutes, because it sometimes has to wait for a Mac, and then makes a draft that isn’t public yet. We couldn’t try that last step, because only you can start it. If it fails, nothing is out, and we mend it. If all went well and there’s no draft, it was another branch or another account. GitHub is short of Macs and gives up after 15 to 30 minutes without one. Then open the run and click **Re-run jobs** → **Re-run failed jobs**. If anything else is red, stop and tell us.
   *Take it back:* delete the draft. Do that before you build again, too, or there are two that look the same.
3. **Try the draft’s file on your own Mac,** if it has an Apple chip and macOS 15 or later. GitHub’s Macs don’t show everything, and so far nobody has run Hound on a person’s own. This only looks. In Terminal, with GitHub’s [`gh`](https://cli.github.com) and the release’s number, after `gh auth login` as `bcigdemoglu`, because strangers don’t see the draft:
   ```sh
   gh release download hound-v0.1.0 --repo bloody-productive/bloody-productive --pattern hound-Darwin-arm64 --clobber
   chmod +x hound-Darwin-arm64
   ./hound-Darwin-arm64
   ```
   Don’t get the file with your browser. macOS marks what comes from there, and then says that Apple could not verify it.
   You should see at once how full the Mac is, within about two minutes what fills it, biggest first, and at the end what to type next. Don’t type that: `hound clean` isn’t part of this.
   **Don’t publish, and tell us what it said,** if one of these happens:
   - It says “Nothing can go, because Hound couldn’t find out which programs are running”.
   - macOS asks something on the screen, even once. Click **Don’t Allow**, and tell us what it wanted to know.
   - It takes longer than five minutes, or a number can’t be right.
4. **Publish.** [Releases](https://github.com/bloody-productive/bloody-productive/releases) → the draft → the pencil. Count its files first, because nobody can add one later. It takes five: `hound-Linux-x86_64`, `hound-Linux-aarch64`, `hound-Darwin-arm64`, `hound.rb`, and one for npm that ends in `.tgz`. Leave the rest as it is → **Publish release**. Now it’s public.
   *Take it back:* delete the release.
   *Gone for good:* its number. The next release gets a new one.
5. **npm.** On your computer, with the release’s number:
   ```sh
   npm login
   npm publish https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.0/bloody-productive-hound-0.1.0.tgz --access public
   ```
   Don’t leave out the address: `npm publish` alone publishes the folder you’re in. GitHub could do this for you [without a password](https://docs.npmjs.com/trusted-publishers), but only from the second version on, because npm wants the package to be there first.
   *Take it back:* `npm unpublish @bloody-productive/hound@0.1.0 --force`, for 72 hours. After that, `npm deprecate @bloody-productive/hound@0.1.0 "Please don't use this one"` warns everyone who installs it.
   *Gone for good:* the number, here too. And if it was the only version, npm takes the next one only 24 hours later.
6. **Homebrew.** Download `hound.rb` from the release. It has to be called exactly that, and not `hound (1).rb`. In [`homebrew-tap`](https://github.com/bloody-productive/homebrew-tap): **Add file** → **Upload files** → drop it there → **Commit changes**.
   *Take it back:* delete that file.
7. **Try what everybody gets,** on your Mac: `npx @bloody-productive/hound`, then `brew install bloody-productive/tap/hound` and `hound`. Hound only looks then, and deletes nothing.
8. **Tell us.** We take “released yet” off every page. The branch `claude/hound-released` does that. Any agent can bring it up to date and merge it.

## If this repo ever moves

Never make another repo under the old address, not even a fork, and keep your GitHub name: anybody could take it, and the address with it. Every released Hound sends people there, and GitHub only leads them on while nothing else is there.

## If something dangerous is out

Do the “take it back” of steps 5, 6 and 4, in that order. Hound never goes online, so machines that already have it keep it. Warn them with [an advisory](https://github.com/bloody-productive/bloody-productive/security/advisories/new), then release a fixed one.

# Release Hound

**A new version number on `main` is a release.** As soon as somebody merges one, GitHub builds Hound, puts it through its tests and [its trials](trials/README.md), and makes the release public if everything is green. Any admin can do that. Agents get everything ready, and only merge it if an admin says so.

npm and Homebrew still take a step by hand.

Each step says how to take it back, and what’s gone for good.

## Before you merge a new number

1. **Read what’s open:** the [issues](https://github.com/bloody-productive/bloody-productive/issues), the [pull requests](https://github.com/bloody-productive/bloody-productive/pulls) and the [private reports](https://github.com/bloody-productive/bloody-productive/security/advisories). If one says that Hound deletes what it shouldn’t, and nobody has answered that it’s fixed, stop.
2. **Change the number** in `hound/package.blood`, and in both places in `hound/main.blood`.
3. **Wait until everything is green on that very commit,** also the [slow checks](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-slow-checks.yml). The release itself only tries Hound on one Mac and two Linux machines.
4. **Try it on a person’s Mac,** if it has an Apple chip and macOS 15 or later. GitHub’s Macs don’t show everything, and so far nobody has run Hound on a person’s own. [Hound release](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-release.yml) → **Run workflow** → your branch. Anywhere but on `main`, that’s a rehearsal and releases nothing. Then in Terminal, with GitHub’s [`gh`](https://cli.github.com), and with the number at the end of the run’s address instead of `RUN`:
   ```sh
   gh run download RUN --repo bloody-productive/bloody-productive --name hound-Darwin-arm64
   chmod +x hound-Darwin-arm64
   ./hound-Darwin-arm64
   ```
   Don’t get the file with your browser. macOS marks what comes from there, and then says that Apple could not verify it.
   This only looks. You should see at once how full the Mac is, within about two minutes what fills it, biggest first, and at the end what to type next. Don’t type that: `hound clean` isn’t part of this.
   **Don’t merge, and tell us what it said,** if one of these happens:
   - It says “Nothing can go, because Hound couldn’t find out which programs are running”.
   - macOS asks something on the screen, even once. Click **Don’t Allow**, and tell us what it wanted to know.
   - It takes longer than five minutes, or a number can’t be right.

## After you’ve merged it

In this order, because npm and Homebrew need what step 1 makes public.

1. **Watch [Hound release](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-release.yml).** It takes 5 to 40 minutes, because it sometimes has to wait for a Mac. GitHub gives up after 15 to 30 minutes without one. Then open the run and click **Re-run jobs** → **Re-run failed jobs**. If anything else is red, nothing is out, and we mend it. The [release](https://github.com/bloody-productive/bloody-productive/releases) has five files: `hound-Linux-x86_64`, `hound-Linux-aarch64`, `hound-Darwin-arm64`, `hound.rb`, and one for npm that ends in `.tgz`.
   *Take it back:* delete the release.
   *Gone for good:* its number. The next release gets a new one.
2. **npm.** Somebody who may publish for `@bloody-productive` types this, with the release’s number:
   ```sh
   npm login
   npm publish https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.0/bloody-productive-hound-0.1.0.tgz --access public
   ```
   Don’t leave out the address: `npm publish` alone publishes the folder you’re in. For each line, npm prints a link, to log in and then to confirm. Only those two links need the person, so an agent can do the rest, and type `npm logout` at the end. It needs a terminal for that, such as one from `script`. Without one, `npm publish` ends with `EOTP` instead of a link.
   Everybody gets the new version a few minutes later. From the next one on, GitHub can publish it [without a password](https://docs.npmjs.com/trusted-publishers).
   *Take it back:* `npm unpublish @bloody-productive/hound@0.1.0 --force`, for 72 hours. After that, `npm deprecate @bloody-productive/hound@0.1.0 "Please don't use this one"` warns everyone who installs it.
   *Gone for good:* the number, here too. And if it was the only version, npm takes the next one only 24 hours later.
3. **Homebrew.** Put `hound.rb` from the release into [`homebrew-tap`](https://github.com/bloody-productive/homebrew-tap), under exactly that name, and not as `hound (1).rb`. Any agent that may write there can do it.
   *Take it back:* delete that file.
4. **Try what everybody gets,** on a Mac: `npx @bloody-productive/hound`, then `brew install bloody-productive/tap/hound` and `hound`. Hound only looks then, and deletes nothing.

## What’s set up

All of it is free, and it’s been there since December 29, 2026.

- **`bloody-productive` on GitHub,** an organization with the free plan. Some people forget the `@` in npm’s line, and older versions of npm then look here.
  *Take it back:* its **Settings** → **Delete this organization**.
  *Gone for good:* the name. 90 days later, anybody can take it, and our install lines lead to them.
- **`bloody-productive` on npm,** an organization with the free plan, “Unlimited public packages”. Whoever publishes there needs 2FA. Keep the recovery codes, and not on the device you confirm with: if you lose that, only they bring you back in.
  *Take it back:* your picture → **Account** → the organization → **Billing** → **Delete**. Not after a release, because that would take Hound off npm.
- **[`homebrew-tap`](https://github.com/bloody-productive/homebrew-tap),** the place where Homebrew looks.
- **Private reports.** [Settings](https://github.com/bloody-productive/bloody-productive/settings) → **Advanced Security** → “Private vulnerability reporting”. [SECURITY.md](../SECURITY.md) sends people there.
- **Locked releases.** [Settings](https://github.com/bloody-productive/bloody-productive/settings) → down to “Releases” → “Enable release immutability”. Nobody can swap a released file, not even an admin.
- **Who may merge into `main`** is who may release. So only give admins the right to write here, or add a [rule](https://github.com/bloody-productive/bloody-productive/settings/rules) for `main` first.

## If this repo moves again

It came from `bcigdemoglu` on December 29, 2026, before the first release. Never make another repo under an old address, not even a fork, and keep the names: anybody could take them, and the address with it. Every released Hound sends people there, and GitHub only leads them on while nothing else is there.

## If something dangerous is out

Do the “take it back” of npm, Homebrew and the release, in that order. Hound never goes online, so machines that already have it keep it. Warn them with [an advisory](https://github.com/bloody-productive/bloody-productive/security/advisories/new), then release a fixed one.

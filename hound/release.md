# Release Hound

**A new version number on `main` is a release.** As soon as somebody merges one, GitHub builds Hound, puts it through its tests and [its trials](trials/README.md), and makes the release public if everything is green. npm gets it right after that, and Homebrew looks for it every hour. Any admin can do that. Agents get everything ready, and only merge it if an admin says so.

Each step says how to take it back, and what’s gone for good.

## Before you merge a new number

1. **Read what’s open:** the [issues](https://github.com/bloody-productive/bloody-productive/issues), the [pull requests](https://github.com/bloody-productive/bloody-productive/pulls) and the [private reports](https://github.com/bloody-productive/bloody-productive/security/advisories). If one says that Hound deletes what it shouldn’t, and nobody has answered that it’s fixed, stop.
2. **Change the number** in `hound/package.blood`, and in `VERSION` at the top of `hound/main.blood`. If they differ, a test is red. And say what people will notice under “What’s new” in [`install.md`](install.md#whats-new), instead of what’s there: that page is also npm’s and the release’s.
3. **Wait until everything is green on that very commit,** also the [slow checks](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-slow-checks.yml). The release itself only tries Hound on one Mac and two Linux machines.
4. **Try it on a person’s Mac,** if it has an Apple chip and macOS 15 or later. GitHub’s Macs don’t show everything, and we hardly know of any person’s own where it has run. [Hound release](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-release.yml) → **Run workflow** → your branch. Anywhere but on `main`, that’s a rehearsal and releases nothing. Then in Terminal, with GitHub’s [`gh`](https://cli.github.com), and with the number at the end of the run’s address instead of `RUN`:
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

1. **Watch [Hound release](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-release.yml).** It takes 5 minutes to an hour, or longer if GitHub has no Mac. GitHub gives up after 15 to 30 minutes then. But [Hound again](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-again.yml) starts only what’s missing again, up to 50 times, also if a download broke off. So only look closer if that one is red, too. It says why: one of our tests is red, a job took too long, or something has been down for more than an hour. What somebody cancelled stays cancelled, and once there’s a newer run, the older one gets no more tries. Until the release is out, merge nothing else, or that comes along without the slow checks. The [release](https://github.com/bloody-productive/bloody-productive/releases) has five files: `hound-Linux-x86_64`, `hound-Linux-aarch64`, `hound-Darwin-arm64`, `hound.rb`, and one for npm that ends in `.tgz`.
   *Take it back:* stop this run and [Hound again](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-again.yml) if they’re still at work, or npm gets it later. Then delete the release.
   *Gone for good:* its number. The next release gets a new one.
2. **npm** gets it from the last part of the same run, [without a password](https://docs.npmjs.com/trusted-publishers), and everybody a few minutes later. If only that part is red, the release is out all the same. Mend it and click **Re-run failed jobs**, or publish by hand, with the release’s number:
   ```sh
   npm login
   npm publish https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.4.0/bloody-productive-hound-0.4.0.tgz --access public
   npm logout
   ```
   For each of the first two lines, npm prints a link. Only those two need a person, so an agent can do the rest. It needs a terminal for that, such as one from `script`. Without one, npm ends with `EOTP` instead of a link.
   Don’t leave out the address: `npm publish` alone publishes the folder you’re in.
   *Take it back:* `npm unpublish @bloody-productive/hound@0.4.0 --force`, for 72 hours. After that, `npm deprecate @bloody-productive/hound@0.4.0 "Please don't use this one"` warns everyone who installs it.
   *Gone for good:* the number, here too. And if it was the only version, npm takes the next one only 24 hours later.
3. **Homebrew** looks for a new version [by itself](https://github.com/bloody-productive/homebrew-tap/actions/workflows/new-version.yml), every hour, and takes it only with our workflow’s signature. GitHub can start that hours late, and **Run workflow** there gets it at once. If that repo stays quiet for 60 days, GitHub stops these looks, so then it’s the only way.
   *Take it back:* delete `hound.rb` there, and click **Disable workflow**, or it’s back within hours.
4. **Try what everybody gets,** on a Mac: `npx @bloody-productive/hound`, then `brew install bloody-productive/tap/hound` and `hound`. Hound only looks then, and deletes nothing.

## What’s set up

All of it is free.

- **`bloody-productive` on GitHub,** an organization with the free plan. Some people forget the `@` in npm’s line, and older versions of npm then look here.
  *Take it back:* its **Settings** → **Delete this organization**.
  *Gone for good:* the name. 90 days later, anybody can take it, and our install lines lead to them.
- **`bloody-productive` on npm,** an organization with the free plan, “Unlimited public packages”. Whoever publishes there needs 2FA. Keep the recovery codes, and not on the device you confirm with: if you lose that, only they bring you back in.
  *Take it back:* your picture → **Account** → the organization → **Billing** → **Delete**. Not after a release, because that would take Hound off npm.
- **npm takes new versions from GitHub,** but only from [this workflow](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-release.yml) in this repo. npm asks GitHub where a version comes from, so nobody has to keep a password.
  *Take it back:* on [Hound’s page there](https://www.npmjs.com/package/@bloody-productive/hound), **Settings** → **Trusted Publisher**. Or `npm login`, `npx npm@11 trust list @bloody-productive/hound`, and then `npx npm@11 trust revoke @bloody-productive/hound --id=ID` with the ID that it shows.
- **[`homebrew-tap`](https://github.com/bloody-productive/homebrew-tap),** the place where Homebrew looks. A workflow there gets new versions, because ours can’t write into another repo without a key.
- **Private reports.** [Settings](https://github.com/bloody-productive/bloody-productive/settings) → **Advanced Security** → “Private vulnerability reporting”. [SECURITY.md](../SECURITY.md) sends people there.
- **Locked releases.** [Settings](https://github.com/bloody-productive/bloody-productive/settings) → down to “Releases” → “Enable release immutability”. Nobody can swap a released file, not even an admin.
- **Who may merge into `main`** is who may release. So only give admins the right to write here, or add a [rule](https://github.com/bloody-productive/bloody-productive/settings/rules) for `main` first.

## If this repo moves again

It came from `bcigdemoglu` on December 29, 2026, before the first release. Never make another repo under an old address, not even a fork, and keep the names: anybody could take them, and the address with it. Every released Hound sends people there, and GitHub only leads them on while nothing else is there. npm only takes new versions from the address that it knows, so give it the new one under **Trusted Publisher**, and use it within two days, or npm forgets it.

## If something dangerous is out

First stop [Hound release](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-release.yml) and [Hound again](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-again.yml) if they’re still at work, or npm can get it later. Then do the “take it back” of npm, Homebrew and the release, in that order. Hound never goes online, so machines that already have it keep it. Warn them with [an advisory](https://github.com/bloody-productive/bloody-productive/security/advisories/new), then release a fixed one.

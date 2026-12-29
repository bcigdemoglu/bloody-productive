# Hound on Intel Macs

**Hound is only for Macs with an Apple chip.** On 25 December 2026 we built it for Intel Macs too, and it passed every test on a real one. It still isn’t in the first release, and this page says why, and what would change that.

## Why it isn’t in

- Everything that Hound proves stands on dates and owners. On Intel Macs, macOS has the functions for those twice, and the old ones answer in another form. Blood 0.0.22 calls the old ones. So we’d have to swap four names ourselves in the middle of the build, or Hound would read wrong dates.
- Blood doesn’t finish the file. It says itself that “Intel macOS is a cross-compilation target only”, and `blood build --target macos-x64` ends with a linker error.
- `blood test` doesn’t run there.
- macOS 26 is the last one for Intel, and GitHub’s last Intel Macs [go in fall 2027](https://github.blog/changelog/2025-09-19-github-actions-macos-13-runner-image-is-closing-down/).

## What it takes

About 40 lines of Blood, on Ubuntu 24.04 with its own clang, llvm and lld 18.1.3. No Mac and nothing from Apple:

1. `blood build --target macos-x64 --emit ir` writes the program in LLVM’s language, in 55 parts, and `llvm-link` makes one of them.
2. In there, `fstat`, `fstatat`, `getfsstat` and `statfs` get `$INODE64` at their end. Those are the new functions.
3. `clang --target=x86_64-apple-macos15.0 -Oz` compiles that.
4. `llvm-nm` lists what the program needs from macOS, and with that list, `ld64.lld` makes the file. It has 945 KB.

The same commit gave the same bytes from two folders on one machine. The file’s name has to be the same too, because the linker mixes it in.

## What was tested

On GitHub’s Intel Mac with macOS 15.8.3, with the code of [2835193](https://github.com/bloody-productive/bloody-productive/commit/2835193):

- all 65 tests, packed into ordinary programs
- real npm projects, which came back with `npm ci` and no internet, with no difference
- 156 times killed while it deleted, 720 strangers who came in at random moments, and 60 times `npm ci` beside it. Nobody lost anything.
- containers with Colima, and the sandboxes of Codex and Claude Code
- looking at the whole Mac, which took 72 seconds, and cleaning it, which took 106

Not tested: macOS 26, somebody’s own Intel Mac, a spinning disk, and Docker Desktop.

## What would change that

- Blood finishes files for Intel Macs by itself, and calls the new functions.
- Every release tries the finished file on a real Intel Mac, with `hound/strange`.
- Somebody with an Intel Mac needs it. If that’s you, [tell us what filled your disk](https://github.com/bloody-productive/bloody-productive/issues).

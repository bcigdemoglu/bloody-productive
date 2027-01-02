# Paused on January 2, 2027, 05:15 UTC, because the owner needs the usage

Nothing runs but GitHub's own machines. Go on only when the owner says so.

1. Pull request 121 (`claude/hound-what-stays`, closes #113) merges itself when it's green. If a reviewer said something, answer first.
2. Then #111: merge `main` into `claude/hound-triage`. Its content has everything of 119, 120 and 121 already, so compare the trees, and only the nine files of #111 may differ from `main`. Open the pull request with `pr-triage.md`.
3. Then #118: the same with `claude/hound-two-apps` and `pr-apps.md`. The big round for everything together is run 53252351318 (`ebd0e55`).
4. Then ask the owner whether 0.5.0 may go out.
5. Then #117 and the older issues, smallest first.

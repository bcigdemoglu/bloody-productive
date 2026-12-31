# Blood 0.0.22, as we met it

Pinned, because 0.0.25 refuses our repo. `blood guide traps` has most of it. This is what it doesn't say, or what we stepped on again and again.

## Commands
- In `hound/`, `hound/strange/`, `hound/trials/`, `hound/race/`, `hound/eval/` and `.github/`: `blood check`, `blood lint *.blood`, `blood test --timeout 90`. One test: `-k "WORDS OF ITS NAME"`. `BLOOD_NO_VERDICT_CACHE=1` runs it again.
- `blood check` also checks Mac code on Linux. Only a Mac can build and run it.
- A quick build with function names: `blood build -o FILE .`. Release builds say `blood trap: … in ? (expr -1)`, code 101. `BLOOD_KEEP_SYMS=1` keeps the names, with the same code.
- Weigh the program after every change. A new generic type costs KBs, the library's `replace` 13 KB, its sorts and its CRC about 10. Hound has its own: `swap` in `show.blood`, `arrange` in `page.blood`.

## Traps
- `u64` below zero is a crash (`integer_overflow`), and so is a slice out of range. With every computed start, ask: what if the name is only `/`, or shorter?
- `$` in a string is `$$`, so bash's `"$@"` is `\"$$@\"`.
- `priv` holds for the whole namespace, tests and Mac files too. So two test files can't have a helper of the same name (`duplicate_definition`). But a `priv` method can't be called from another file.
- A closure is second-class: it can't be kept in a `let`, or stand in a `for` header. `named` is a function in `hound`, so that word where no variable has it gives the same error.
- Something linear, such as an open folder, has to be used up on every way out. So no `?` between making it and using it.
- `[u8]` has no `.contains`, `Bytes` has no `==` in some places (`.view_of()`), a list literal is an array unless its `let` says `Vec<…>`, numbers in tuples need a type (`1u64`).
- Lists compared in a red test don't show their values. Compare joined texts.
- `$name` in a string wants a plain name, `${…}` anything.
- A test that calls `hound("…")` needs `provide { std.sys.Env.Test, std.sys.Stdio.Capture }` inside `provide { std.sys.Host, std.os.Libc, Sys, std.tasks.PoolTasks }`.
- Blood runs only as many threads at once as there are processors, unless the others wait. `std.sync.Semaphore` waits at most 50 ms at a time.

## Hound's helpers in tests
- `make_shop(a, change)`, `quiet_machine(a, hours)` (its clock is only set ahead, so whatever Hound does itself looks old, too), `make_tool(a)` for Cargo, `make_go(a, change)` for Go, `says_about(change, parts)`, `look_in(path)`, `hound(line)`. `hound("clean …")` only ever gets a folder of the test itself.
- To see what Hound's own reading does, set the date of reading ahead: `touch -a -t 203001010000 FILE`.
- In `hound/strange/cases.blood`, `"SHOW ME"` in a machine's `shows` prints its whole page.
- In the trials, a new case that has to go and is a mere copy of `tool` also belongs in the list in `Trials.bring_back`.

## How Hound decides, in one breath
`walk.blood` looks and keeps places. `biggest.blood` picks what the page shows. `check.blood` decides (`Machine.check`; `Case.begin` and `Case.walk` are the seam for a new kind). `clean.blood` moves, looks once more, and deletes. If only a part of a folder goes (`Found.stays`), it's one line on the page and never split. Limits against endless work: 10 s without a step ends a look, 30 s for following links, 60 s for deciding, 100 s for who's running.

# The trials

Hound deletes things on machines where nobody is watching. So before it may be released, it has to get through this: a messy little machine full of traps, real `hound clean` runs, and a close look at what's gone and what's still there.

## Run them

You need Linux and root, with `git`, `npm`, `cargo` and `strace`. Installing the test projects needs the internet, the rest doesn't.

```sh
cd hound/trials
blood build --target x86_64-unknown-linux-musl -o /tmp/hound-trials
sudo env "PATH=$PATH" /tmp/hound-trials /path/to/hound
```

Hound has to be a static file too, because there's nothing else on the machine. Without a path, only the traps themselves are tested.

**Your own files are safe.** `hound clean` looks at the whole machine, so the trials never start it on yours. They build a small disk image, and Hound gets it as its root folder, with programs, mounts and a network of its own. Before every single run, a program inside checks that nothing else can be reached. If it can, nothing starts.

## Add a trap

A trap is a project on the machine whose packages must stay. Add it to the list in [`cases.blood`](cases.blood): a name, one thing that's different from a project that may go, and what would be lost. Everything else stays in order, so that only one check stands between Hound and the loss.

**A trap that can't snap is worthless.** That's why every run starts with cleaners from [`pretend.blood`](pretend.blood) that forget one check each. Your trap has to catch at least one of them, and it must not catch the one that forgets nothing.

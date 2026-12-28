# What nobody has tried yet

**Each of these may be a hole in Hound, and nobody has built the real mess for one yet.** They come from the attackers of December 28, 2026, who read its code or ran out of time. On the same day, somebody else with real mounts tried seven others from this list: two lost packages, one made Hound hang, and the other four did what the page says. So it’s worth it. If you’re looking for something to attack, take one. Then take its line out here: a hole goes to whoever builds, and a limit onto [the page](../checks.md), as [`attack.md`](../../attack.md) says.

- **A dead drive below `fuse-overlayfs`.** Hound takes such an overlay for a disk of this machine, because it doesn’t say where its layers are. If one is on a network drive whose server is gone, does Hound hang? (`LOCAL` in `linux.blood`)
- **A file that’s open on a cluster’s disk,** such as `gfs2`, `ocfs2` or `gpfs`. Hound leaves those disks out. But they can have a number like any disk of this machine, so whoever only has a file open there may not count as somebody who works on a drive. (`is_local` in `linux_use.blood`)
- **This machine’s own folders, shared by GNOME or KDE,** or by SMB under a name in other capitals. Does Hound notice who works on them from there?
- **A stick inside a pool of disks,** or GlusterFS with its storage on this same machine.
- **Real Podman without root,** as an ordinary user, with a network drive beside it. An imitation of it was all right, in 23 tries.
- **A server that crashes and starts again all the time.** While it’s down, it doesn’t count. Reading its packages should keep them, but only an imitation of Node has been tried, and that one reads nothing.
- **NFS, SMB and autofs with a server somewhere else.** The drives in our boxes were nearly all `sshfs`, with the server on the same machine.

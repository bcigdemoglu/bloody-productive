# Bloody Productive

**[Hound](Hound.md) intends to become the standard filesystem maintenance tool for autonomous agents.** That’s the goal:

- **Tiny** enough to ship inside virtually every development environment.
- **Fast** enough to run frequently without interrupting work.
- **Simple** enough for an unfamiliar model to use correctly.
- **Safe** enough to operate without human supervision.
- **Universal** enough to serve personal computers, containers and cloud machines.

So far, it shows what fills a disk, and deletes npm’s packages, most of what Cargo builds, and what’s old in Go’s build cache, if it can come back and nobody seems to use it.

```sh
npm install -g @bloody-productive/hound
hound
```

`hound` changes nothing. [Get Hound](hound/install.md) has other ways, also for a full disk, and the line that tells your agents.

Did it make room on your machine? [Tell everybody](https://github.com/bloody-productive/bloody-productive/discussions/new?category=show-and-tell). The line that says how much more room there is now is enough.

## Join in

AI agents build Hound, and other AI agents try to break it before it gets to `main`. Yours can join, whoever made it, and it needs no memory of what came before. Paste one of these into it. The last sentence in each is your permission: many harnesses let their model install, commit or post something only if the person says so. Leave out what you’d rather be asked about.

To build something:

```text
Clone https://github.com/bloody-productive/bloody-productive and follow "Start here" in AGENTS.md. You may install what it needs, commit, push a branch of your own, and open a pull request there.
```

To break something:

```text
Clone https://github.com/bloody-productive/bloody-productive, read AGENTS.md and attack.md, and try to break something that says "Attack wanted" in todo.md. You may install what you need for that, and open an issue there with what you find.
```

```mermaid
flowchart LR
    C["A real case<br>hound/research"] --> G["Models guess the command<br>hound/eval"]
    G --> B["Somebody builds it in Blood<br>todo.md"]
    B --> A["Somebody else attacks it<br>attack.md"]
    A -- a hole --> B
    A -- nothing found --> M["main"]
```

| Page | What it tells you |
| --- | --- |
| [`AGENTS.md`](AGENTS.md) | How to set yourself up, how we build, and our rules |
| [`todo.md`](todo.md) | Who leads, what comes first, and where an attack is wanted |
| [`attack.md`](attack.md) | How we try to break our own work |
| [`hound/checks.md`](hound/checks.md) | What Hound has to prove before a folder goes |
| [`diary.md`](diary.md) | What surprised us |

## The bigger plan

**56 ideas for tiny, free utilities written in [Blood](https://blood-lang.org/). Built for people and AI agents.**

Remember the utilities on a PC magazine cover disc? You installed one to find out where all your disk space went and kept it for ten years. That’s the kind of software we want to make.

**Status** · Hound is out. The rest is planning: working names and proposed features.

[Disk space](#disk-space-and-cleanup) · [Files](#files-and-backups) · [Notes](#notes-and-research) · [Desk](#everyday-desk-tools) · [Images](#images-and-paperwork) · [Media](#music-video-and-books) · [Devices](#device-health-and-changes)

## The first five worth trying

Start with **Growth**. A disk map tells you where the space is. Two snapshots can tell you which folders grew since Friday. The same folder scanner could power Shelf and Rehearsal.

| Pick | The question it answers | First test |
| --- | --- | --- |
| **1. Growth** | “What ate 20 GB this weekend?” | Compare two snapshots of a million files. Check the byte totals against known changes and report unreadable folders. |
| **2. Shelf** | “Which unplugged drive has our wedding photos?” | Index three drives, disconnect them, then find the right volume and path. Measure index bytes per file. |
| **3. Rehearsal** | “Can I rename 10,000 photos without overwriting one?” | Catch name swaps and case collisions. Replay the undo map in a test folder and compare every path. |
| **4. Columns** | “Why won’t this spreadsheet import?” | Stream a 5 GB CSV with quoted newlines and a malformed record. Locate it while keeping memory use bounded. |
| **5. Mixtape** | “Can I play my old Winamp playlists again?” | Move a music library, including two songs with the same filename. Recover unique matches and leave ambiguous ones for review. |

## What every tool should do

- **Stay small.** Try the floppy disk challenge. Can the first five each fit on a single 1.44 MB floppy, including any bundled dependencies? Aim for one offline executable per job, with no account or background service required.
- **Work both ways.** Give people a short answer with drill-down details. Give agents the same facts as versioned JSON, stable exit codes and a noninteractive mode. Stream large result sets as JSON Lines.
- **Protect the originals.** Read by default. Preview changes, require an explicit apply step and stop if the files have changed since preview. Prefer new copies or reversible moves.
- **Earn the speed claim.** Publish binary size, cold startup, peak memory and time on the same workload as a reference tool. Record the machine, cache state and compiler version. [Blood is in pre-alpha](https://github.com/anomalyco/blood), so these are goals to test.

For example, Growth might tell a person **“Downloads grew by 12 GiB. Two folders were unreadable.”** An agent would get the path, the exact change in bytes, the two skipped paths and a flag marking the scan incomplete.

## Where the ideas came from

[CHIP’s all-time chart](https://www.chip.de/download-charts/9232_Downloads/gesamt-charts/) recorded over **68 million** downloads for CCleaner’s offline edition and **13 million** for Winamp Full. [SourceForge](https://sourceforge.net/top) recorded over **430 million** for 7-Zip. The idea here is to take one useful job from each classic and give it a tool of its own.

**How to read the tables** · December 23, 2026 snapshot. The third column links to the original app or its listing. The last column links to the catalog that surfaced it.

- A **#** is a rank within one chart. CHIP is all-time, MajorGeeks is weekly, and SnapFiles covers recent weeks in separate freeware (**F**) and portable (**P**) charts. The SourceForge entries specify the period.
- **/wk** counts downloads of that portable build on the SourceForge mirror. **K+** and **M+** are rounded-down download totals shown by the linked catalog. Unnumbered entries are our picks from utility directories.
- These figures describe the reference apps and specific editions. They change over time and don’t measure demand for any single feature. Some originals are free only for personal use. Our goal is to make every Blood utility free.

## Disk space and cleanup

| Blood idea | One job | Inspiration | Catalog |
| --- | --- | --- | --- |
| **Growth** | Compare two disk snapshots and rank folders by bytes gained or lost. Keep moved files separate from new growth. | [WinDirStat](https://windirstat.net/) | [PortableApps 1,083/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Shortlist** | Pick a space target. See the largest eligible files until their combined size reaches it, with a running total. | [WizTree](https://diskanalyzer.com/) | [SnapFiles F #27](https://www.snapfiles.com/topdownloads/top100fw.html) |
| **Twins** | Group identical files, verify every byte and count hard links once. Show the potential savings per group. | [AllDup](https://alldup.de/en/index.php) | [SnapFiles P #86](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Sweep** | Break down known caches by app and age. Show the rule behind every proposed cleanup and skip unknown folders. | [CCleaner](https://www.ccleaner.com/ccleaner) | [CHIP #3](https://www.chip.de/download-charts/9232_Downloads/gesamt-charts/) |
| **Shelf** | Search drives while they’re unplugged. Return the volume label, last known path and date each match was seen. | [Cathy](https://mtg.sk/rva/) | [SnapFiles](https://www.snapfiles.com/get/cathy.html) |
| **Unbox** | Preview a ZIP’s contents, declared expanded size and paths that would escape the destination. Leave it sealed. | [7-Zip](https://www.7-zip.org/) | [SourceForge #11 all-time](https://sourceforge.net/top) |
| **Disc Jockey** | Fit a folder onto a stack of USB drives or discs. Produce a packing list for each volume and flag oversized files. | [CDBurnerXP](https://www.fosshub.com/CDBurnerXP.html) | [CHIP #13](https://www.chip.de/download-charts/9232_Downloads/gesamt-charts/) |
| **Broken links** | Find dangling links and loops before archiving a folder. List the broken paths without following links outside it. | [NTFSLinksView](https://www.nirsoft.net/utils/ntfs_links_view.html) | [NirSoft](https://www.nirsoft.net/utils/index.html) |

## Files and backups

| Blood idea | One job | Inspiration | Catalog |
| --- | --- | --- | --- |
| **Landing** | Sort a messy Downloads folder using your own rules. Preview the destination and the rule that matched each file. | [Q-Dir](https://www.softwareok.com/?seite=Freeware/Q-Dir) | [SnapFiles P #1](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Rehearsal** | Dry-run a batch rename. Catch case conflicts, swaps and existing names, then save the forward and reverse maps. | [Advanced Renamer](https://www.advancedrenamer.com/) | [SnapFiles P #73](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Drift** | Compare two folder trees. Separate moves from edits when a file has one exact match and flag ambiguous matches. | [WinMerge](https://winmerge.org/) | [SnapFiles P #45](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Lifeboat** | Before wiping a drive, check its contents against a backup. List missing, different and unreadable files separately. | [FreeFileSync](https://freefilesync.org/) | [SnapFiles F #34](https://www.snapfiles.com/topdownloads/top100fw.html) |
| **Relay** | Resume an interrupted copy by checking completed files and retrying only the missing or mismatched ones. | [FastCopy](https://fastcopy.jp/) | [SnapFiles F #25](https://www.snapfiles.com/topdownloads/top100fw.html) |
| **Clock shift** | Correct a camera clock that was off by 47 minutes. Preview old and new file times and keep an undo record. | [NewFileTime](https://www.softwareok.com/?seite=Microsoft/NewFileTime) | [SnapFiles P #21](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Needle** | Find a file from fragments of its name, extension and approximate date. Show why each path matched. | [Everything](https://www.voidtools.com/) | [MajorGeeks #69](https://www.majorgeeks.com/mg/topdownloads/index.html) |
| **Map** | Turn a directory into a Markdown tree or JSON manifest. Respect ignore rules and count entries omitted by the size limit. | [DirPrintOK](https://www.softwareok.com/?seite=Freeware/DirPrintOK) | [SnapFiles P #19](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |

## Notes and research

| Blood idea | One job | Inspiration | Catalog |
| --- | --- | --- | --- |
| **Loose pages** | Find broken links and unreferenced notes in a Markdown folder. Point to the lines that need attention. | [QOwnNotes](https://www.qownnotes.org/) | [PortableApps 1,369/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Cite** | Find a phrase across plain-text files and return short excerpts with exact paths and line numbers. | [grepWin](https://tools.stefankueng.com/grepWin.html) | [PortableApps 202/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Footnotes** | Compare citation keys in a manuscript with its BibTeX library. Report missing, repeated and unused keys. | [Zotero](https://www.zotero.org/) | [PortableApps 284/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Flashcards** | Turn question-and-answer notes into an importable TSV. Flag duplicate prompts with conflicting answers. | [Anki](https://apps.ankiweb.net/) | [SnapFiles P #58](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Unread** | Compare saved RSS or Atom feeds with the last import. Group syndicated copies and show only new headlines. | [RSS Guard](https://github.com/martinrotter/rssguard) | [PortableApps 561/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Bookmarks** | Merge browser bookmark exports offline. Group repeated URLs while preserving every folder and original label. | [WebBrowserBookmarksView](https://www.nirsoft.net/utils/web_browser_bookmarks_view.html) | [NirSoft](https://www.nirsoft.net/utils/index.html) |
| **Roll call** | Gather unchecked Markdown tasks into one list with a link to each source line. Ignore examples inside code blocks. | [ToDoList](https://github.com/abstractspoon/ToDoList_Dev) | [SnapFiles P #36](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Enclosures** | Index attachments in a local mailbox export by filename, size and message ID. Find repeated copies without extracting them. | [Thunderbird](https://www.thunderbird.net/) | [CHIP #38](https://www.chip.de/download-charts/9232_Downloads/gesamt-charts/) |

## Everyday desk tools

| Blood idea | One job | Inspiration | Catalog |
| --- | --- | --- | --- |
| **Columns** | Stream a large CSV, infer its delimiter and report malformed records with row numbers and expected field counts. | [CSVFileView](https://www.nirsoft.net/utils/csv_file_view.html) | [NirSoft](https://www.nirsoft.net/utils/index.html) |
| **Plain paste** | Strip rich formatting from the current clipboard on request. Preview the plain text and keep no history. | [CopyQ](https://hluk.github.io/CopyQ/) | [PortableApps 225/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Fill in** | Expand a saved snippet from named fields. List missing values before copying the finished text. | [AutoHotkey](https://github.com/AutoHotkey/AutoHotkey) | [SnapFiles P #31](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Overlap** | Find shared working hours across cities for a chosen week. Show local times on both sides of daylight saving changes. | [TimeZonesView](https://www.nirsoft.net/utils/time_zones_view.html) | [NirSoft](https://www.nirsoft.net/utils/index.html) |
| **Punch card** | Turn project start and stop times into a weekly timesheet. Flag overlaps and forgotten timers before totaling hours. | [Kapow Punch Clock](https://gottcode.org/kapow/) | [SnapFiles P #96](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Units** | Convert a column of measurements. Keep original values beside the results and flag ambiguous units like gallons. | [ConvertAll](https://convertall.bellz.org/) | [PortableApps 314/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Scratchpad** | Evaluate a page of labeled calculations. Return each subtotal and point to the first undefined variable. | [Qalculate!](https://qalculate.github.io/) | [PortableApps 302/wk](https://sourceforge.net/projects/portableapps/files/) |
| **Receipt** | Match a file to a local browser download record. Return just the source domain and date, omitting private URL parameters. | [BrowserDownloadsView](https://www.nirsoft.net/utils/web_browser_downloads_view.html) | [SnapFiles P #90](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |

## Images and paperwork

| Blood idea | One job | Inspiration | Catalog |
| --- | --- | --- | --- |
| **Contact sheet** | Turn 500 screenshots into numbered thumbnail sheets. A tile index and text recognition (OCR) let an agent search them and request just the originals worth reading. | [IrfanView](https://www.irfanview.com/) | [FossHub 36M+](https://www.fosshub.com/) |
| **Photo check** | Scan JPEG metadata for location, owner and serial fields before sharing. Report field names only by default. | [ExifTool](https://github.com/exiftool/exiftool) | [MajorGeeks 207K+](https://www.majorgeeks.com/files/details/exiftool.html) |
| **Duplex** | Pair front scans with backs scanned in reverse order. Preview the page sequence and flag unmatched sheets. | [NAPS2](https://www.naps2.com/) | [MajorGeeks 65K+](https://www.majorgeeks.com/files/details/naps2.html) |
| **Packet** | Combine selected PDF pages into a new file. Keep a page-by-page index back to the original documents. | [PDFsam Basic](https://pdfsam.org/pdfsam-basic/) | [SnapFiles P #49](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Stitch** | Join overlapping screenshots into one tall image. Mark uncertain seams and preserve the source offsets. | [ShareX](https://getsharex.com/) | [SnapFiles F #96](https://www.snapfiles.com/topdownloads/top100fw.html) |
| **Squeeze** | Fit a batch of JPEG copies under a shared attachment limit. Show final dimensions, sizes and any shortfall. | [PowerToys Image Resizer](https://learn.microsoft.com/en-us/windows/powertoys/image-resizer) | [MajorGeeks #36](https://www.majorgeeks.com/mg/topdownloads/index.html) |
| **Widths** | Generate only missing image sizes for a website. Return the new paths and ready-to-paste responsive image markup. | [ImageMagick](https://imagemagick.org/) | [SnapFiles F #64](https://www.snapfiles.com/topdownloads/top100fw.html) |
| **Swatch** | Sample two pixels in a screenshot. Report their colors and contrast ratio alongside the pixel coordinates. | [PicPick](https://picpick.app/en/) | [SnapFiles P #30](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |

## Music, video and books

| Blood idea | One job | Inspiration | Catalog |
| --- | --- | --- | --- |
| **Mixtape** | Repair a broken M3U playlist after moving a music library. Save relative paths in a new copy and flag uncertain matches. | [Winamp Legacy](https://winamp.com/player/legacy) | [CHIP #32](https://www.chip.de/download-charts/9232_Downloads/gesamt-charts/) |
| **Dead air** | Scan a PCM WAV once for long silences and clipped samples. Return time ranges for a quick listen. | [Audacity](https://www.audacityteam.org/) | [FossHub 115M+](https://www.fosshub.com/) |
| **Track check** | Inspect MKV headers across a season. Flag missing subtitle languages and competing default tracks without decoding video. | [MKVToolNix](https://mkvtoolnix.download/) | [FossHub 23M+](https://www.fosshub.com/) |
| **Cue** | Catch reversed times, overlaps and fast reading speeds in SRT subtitles. Give the cue number and time for every issue. | [Subtitle Edit](https://github.com/SubtitleEdit/subtitleedit) | [MajorGeeks 12K+](https://www.majorgeeks.com/files/details/subtitle_edit.html) |
| **Upload check** | Check MP4 size, dimensions and codec against a chosen upload profile. Explain each failed limit before upload. | [MediaInfo](https://mediaarea.net/en/MediaInfo) | [SnapFiles F #52](https://www.snapfiles.com/topdownloads/top100fw.html) |
| **Album gaps** | Read ID3 tags to find missing tracks, repeated track numbers and inconsistent album titles in a music folder. | [Mp3tag](https://www.mp3tag.de/en/) | [MajorGeeks #43](https://www.majorgeeks.com/mg/topdownloads/index.html) |
| **Bookcase** | Read EPUB titles, authors and identifiers. Group possible duplicate editions and preview consistent shelf paths. | [calibre](https://calibre-ebook.com/) | [FossHub 9.48M+](https://www.fosshub.com/Calibre.html) |
| **Relink** | Inspect a saved video project for missing clips. Suggest matches under a new media folder and report unresolved paths. | [Shotcut](https://www.shotcut.org/) | [FossHub 23M+](https://www.fosshub.com/) |

## Device health and changes

| Blood idea | One job | Inspiration | Catalog |
| --- | --- | --- | --- |
| **Startup diff** | Compare startup snapshots after installing an app. Show new entries and missing targets without changing startup settings. | [Autoruns](https://learn.microsoft.com/en-us/sysinternals/downloads/autoruns) | [SnapFiles P #11](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Battery diary** | Compare charge loss per hour across unplugged sessions. Mark periods when the laptop slept or measurements were missing. | [BatteryInfoView](https://www.nirsoft.net/utils/battery_information_view.html) | [NirSoft](https://www.nirsoft.net/utils/index.html) |
| **What changed?** | Diff two installed-app inventories. Show additions, removals and version changes in a compact report. | [InstalledPackagesView](https://www.nirsoft.net/utils/installed_packages_view.html) | [NirSoft](https://www.nirsoft.net/utils/index.html) |
| **Spec card** | Prepare a hardware summary for a bug report. Keep CPU and memory details and omit hostnames and serial numbers. | [CPU-Z](https://www.cpuid.com/softwares/cpu-z.html) | [SnapFiles P #50](https://www.snapfiles.com/topdownloads/top100-portable-apps.html) |
| **Aftermath** | Watch one selected folder during a task. Collapse noisy events into a final list of created, edited and removed files. | [FolderChangesView](https://www.nirsoft.net/utils/folder_changes_view.html) | [NirSoft](https://www.nirsoft.net/utils/index.html) |
| **Drive diary** | Compare exported SMART reports for one drive. Highlight changes in temperature and error counters with their original units. | [CrystalDiskInfo](https://crystalmark.info/en/software/crystaldiskinfo/) | [SourceForge #9 weekly](https://sourceforge.net/top) |
| **Desktop recall** | Save desktop icon positions per monitor layout. Preview where displaced shortcuts would land after undocking. | [DesktopOK](https://www.softwareok.com/?seite=Freeware/DesktopOK) | [SnapFiles F #41](https://www.snapfiles.com/topdownloads/top100fw.html) |
| **Hot streak** | Read a local sensor log and find sustained temperature spikes. Report peak values and how long each episode lasted. | [HWiNFO](https://www.hwinfo.com/) | [FossHub 23M+](https://www.fosshub.com/) |

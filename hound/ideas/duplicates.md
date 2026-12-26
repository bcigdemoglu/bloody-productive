# Should Hound find duplicates?

[Hound](../../Hound.md) shows what fills a disk. Duplicates are number 3 under its “Later”, and nothing of this is built.

**Yes, but it should only show them.** `hound duplicates` would be small and quick, and deletes nothing. Most people won’t win much room with it. It’s worth it because guessing goes wrong: what looks like a copy can be a second name for the same file, or the only one there is. `dedupe` stays out. Without deleting, it would only be safe on btrfs and XFS, and which copy can go, only a person knows.

**Numbers with a link are somebody else’s. All others are ours,** from December 26, 2026, on a cloud machine with Linux. We didn’t try Macs, Windows, slow disks, real people’s folders, or what agents do after such a list. Of the apps, we only fetched the files.

## Who has this problem?

| What looked like copies | Room | Were they? |
|---|---|---|
| [Two models, for LM Studio and Ollama](https://homebrewserver.club/lm-studio-vs-ollama.html) | 22.4 GB | Yes, by checksum |
| [A Python environment in each of 33 worktrees](https://github.com/eltmon/overdeck/issues/1674) | 236 GB | Yes, says the report |
| [19,932 pictures that Cursor stored in two hours](https://forum.cursor.com/t/180771) | 93 GB | Yes, says the report |
| [An OpenClaw plugin, in 302 folders in `/tmp`](https://github.com/openclaw/openclaw/issues/152689) | 80 GB | Made by copying. Nobody compared them |
| [ComfyUI’s models in a cache](https://github.com/artokun/comfyui-mcp/issues/1477) | 408 GB | **No.** 355 GB were second names, which free nothing. 51 GB existed only there |
| [ComfyUI’s models in two folders](https://github.com/rpeters1430/modelharbor/pull/13) | 200 GB | **No,** second names again |

So of six cases, only one is about real copies of models. Where agents copy whole folders, it helps more to know what a folder is, as Hound does with `node_modules`. On whole Macs, an app called Hyperspace found little: [3 GB in 900, up to 8 in 700, about 50 in 1,500](https://tidbits.com/2025/03/19/appbits-hyperspace-reclaims-space-used-by-identical-files/).

## Are they really the same bytes?

| What we compared | The same? |
|---|---|
| 30 models in Ollama’s library with 236 files on Hugging Face, where LM Studio gets its, by checksum | Only 2, both the tiny SmolLM2 |
| Qwen2.5 7B and Granite 4.1 8B for both apps, by checksum | **No, though equally long to the byte** |
| SmolLM2 Q4_K_M for both apps, downloaded | **No.** Same length, same first 30% and same end, but 49,339 bytes differ |
| 5 models that Ollama gets from Hugging Face (`hf.co/…`), by checksum | All 5 |
| Two Python environments with the same packages | 229 of their 468 MB are copies, less than half of that in files of 1 MB or more |
| Two versions of OpenClaw, a day apart | 100 of their 741 MB are copies |

So the same model in two apps is mostly two different files. Name, length and beginning don’t give that away. Only comparing every byte does.

## What can be done, and what can go wrong?

1. **Show them.** Only the number can be wrong. Files that share their room free nothing, and on btrfs and XFS, even `cp` makes such files. Our throwaway leaves them out, but counts in full what shares only a part.
2. **Let them share their room, and delete nothing.** On btrfs and XFS, Linux compares the bytes itself (`FIDEDUPERANGE`): 271 MB came back in 0.1 seconds from memory, and none of 13,200 changes made meanwhile got lost. When we compared first and then cloned, 7,825 of 25,150 did. [An open issue](https://github.com/pkolaczk/fclones/issues/293) warns fclones of that gap. ext4 can’t share at all, and files from a container’s image can’t either. On Macs, a clone has to take the file’s place. In that order, tried on Linux, a program that had the file open lost its last 50 changes. Hyperspace does this, and says that “[nothing can prevent it entirely](https://hypercritical.co/hyperspace/)”.
3. **Delete a copy.** In a test, [rmlint’s script](https://bugs.launchpad.net/bugs/1880308) said that a file had changed, and deleted it anyway. [czkawka](https://github.com/qarmin/czkawka/issues/1188) should have put links in place of two copies, and only deleted them. When OpenClaw’s copies above were cleared, its search broke, because they were in use.

## What does it cost?

On 500,040 files, today’s `hound` takes 2.2 seconds from a cold start. With duplicates of 1 MB or more, it took 2.7 to 3.0, and the same 6 MB of memory. Comparing every file, with an earlier throwaway, took 32 seconds and 74 MB. So small ones stay out. It reads files of the same length side by side, 4 KB first, then 64 KB, then 1 MB at a time, up to the first difference. That needs no hash. (Blood’s SHA-256 does 0.95 GB/s on one core and its fast ones 2 to 4, but its docs call `std.crypto` “early pre-alpha and unaudited”.) Real copies take longest: about 45 seconds for two of a 32 GB model, worked out from this disk’s 1.5 GB/s.

## What are the words?

Both already work by [our rule](../eval/README.md#what-becomes-a-command): `duplicates` got 5 of 9 votes and `dedupe` all 9, in three wordings each. To be the one we show, a word has to lead in the first five wordings and with seven makers. `duplicates` leads in 2 of 3 wordings (one was a tie) and with 2 of 3 makers (DeepSeek says `dupes`). `dedupe` leads in all 3, with all 3. No flag comes close.

**The smallest round for `duplicates`** asks the three free models wordings 4 and 5, and ChatGPT Sol, GLM, Grok, Llama and Qwen all five. By what rounds 2 and 13 cost, these 25 paid questions are about 1.8 cents. All five would have to say `duplicates`. If one doesn’t, Gemini can still settle it for 4.5 more. `dedupe` would cost the same again.

## What would it look like?

Our throwaway printed this for a made-up home folder with real files. It rightly left out the SmolLM2 files that differ, and a file with two names.

```text
21 GB usable on /, 49 GB used (71%).

The same files again, 490 MB in files of 1 MB or more, biggest first:
   259 MB  /home/ada/.lmstudio/models/bartowski/SmolLM2-135M-Instruct-GGUF/SmolLM2-135M-Instruct-f16.gguf
           /home/ada/.ollama/models/blobs/sha256-f535f83ec568d040f88ddc04a199fa6da90923bbb41d4dcaed02caa924d6ef57
   139 MB  /home/ada/.lmstudio/models/lmstudio-community/SmolLM2-135M-Instruct-GGUF/SmolLM2-135M-Instruct-Q8_0.gguf
           /home/ada/.ollama/models/blobs/sha256-40f7094960b6ede829145d102ca79451b364b27d9d8694d4406e002024cff357
    93 MB  17 files in /home/ada/code/shop-agent-2
           /home/ada/code/shop

Hound compared every byte. Programs may need each copy where it is. A person decides.
Next: ask a person which of these can go.
```

## What we’d build

- **In:** `hound duplicates`, everywhere or in a folder, for files of 1 MB or more. It names what it couldn’t read, and never opens a file that’s only in the cloud, because that would fetch it. The date of the last reading stays, because Hound takes it for a sign of use.
- **Out:** `dedupe`, sharing, small files, pictures that only look alike, and flags.
- **Work:** the throwaway has 166 lines of Blood on top of Hound’s own walk, and makes Hound 49 KB bigger (838 to 887). It skips files with several names, even if there’s a real copy, too. Done properly and with tests, we’d guess 350 lines.
- **A mistake we found in today’s `hound`:** on XFS, it listed 1.9 GB where 993 MB were in use, because it counts shared files in full. By its code, it does so on btrfs, too.

**Only the owner can decide:**
1. Does it go into Hound, or become “Twins”, a tool of its own in our [README](../../README.md)? We’d say Hound, because models type `hound duplicates`.
2. May the round cost about 2 cents, or 6 with Gemini? We could also build first, because the word already works.
3. May `dedupe` stay out, though all nine answers typed it? Hound then says that it has no such command, and deletes nothing.

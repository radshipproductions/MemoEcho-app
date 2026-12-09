<p align="center"><img src="logo.png" width="128" alt="MemoEcho logo"></p>

<h1 align="center">MemoEcho</h1>

<p align="center"><strong>Tag and explore your voice memos.</strong><br>
Listen and tag at the same time, gather versions into songs and ideas into collections,<br>
and find the old idea that fits the new one.</p>

<p align="center">
  <a href="https://github.com/radshipproductions/MemoEcho-app/releases/latest/download/MemoEcho-Mac-Apple-Silicon.dmg"><strong>Download for Mac (Apple Silicon)</strong></a> ·
  <a href="https://github.com/radshipproductions/MemoEcho-app/releases/latest/download/MemoEcho-Mac-Intel.dmg">Mac (Intel)</a> ·
  <a href="https://github.com/radshipproductions/MemoEcho-app/releases/latest/download/MemoEcho-Windows-Setup.exe"><strong>Download for Windows</strong></a>
</p>

<p align="center">Free · macOS 13 Ventura or later · Windows 10 or 11 (64-bit)</p>

---

## Why I made MemoEcho

I’m a musician, and my phone is full of voice memos: thousands of song ideas, riffs and stray thoughts. For years I tried to keep track of them by renaming each file with its song name, genre, instruments and tempo. It was slow. Later I just tagged a few favourites in Smart Folders on my Mac, which was quicker but didn’t tell me much.

I wanted something that would let me listen and tag at the same time. It had to leave my recordings exactly where they are, on an external drive I unplug when I’m done. And it had to help me find which ideas belong together. Sometimes an idea I have today fits perfectly with one from years ago, if only I remembered both. MemoEcho is how I find those pairs, and how I gather scattered ideas into songs and albums.

## What it does

- **Point it at your folder of recordings.** Voice memos, demos, bounces: m4a (including Apple Lossless), mp3, wav, aiff, flac and caf. MemoEcho keeps its notes in a *library* of its own, next to your recordings.
- **Tag while you listen.** Song title, genre, mood, instruments, tempo (tap along to find it), time signature, effects, lyrics, who you played with. Mostly by keyboard, so a batch goes quickly.
- **Quick sort.** Hear each untagged memo and give it a stage in one key press: Develop, Revisit, Archive or Finished.
- **Songs.** Gather every version of a song in one place, on a timeline, and pick the full demo.
- **Collections.** Put memos and songs together for an album idea, a set list or a project. Or let a *smart collection* fill itself, like "every Develop memo with piano".
- **Find things.** Search and filter by any tag, sort, group, or press **Surprise me** for a random forgotten idea. Related memos show up next to the one you're listening to.
- **GarageBand and Logic projects** (Mac) can sit in your library next to your memos, tagged the same way.

## Your recordings are safe

- **MemoEcho only ever reads your recordings.** It never renames, moves, changes or deletes them.
- **It never goes on the internet.** Everything stays on your computer. Links (like this page) open in your web browser, only when you click them.
- **Your recordings can stay on an external drive.** Unplug it when you're done: your tags and lists are still there, and playing works again when you plug it back in.
- The library is backed up automatically as you work.

## Installing

### Mac

1. Download the right one: **Apple Silicon** for Macs from late 2020 on (M1, M2, M3…), **Intel** for older ones. Not sure? Apple menu → About This Mac: "Chip: Apple M…" means Apple Silicon.
2. Open the downloaded file and drag **MemoEcho** into **Applications**.
3. **The first time you open it,** macOS says it can't check MemoEcho for malicious software. That's because MemoEcho isn't registered with Apple (that costs a yearly fee), not because anything is wrong. Click **Done**, then open **System Settings → Privacy & Security**, scroll down, and click **Open Anyway** next to MemoEcho. You only do this once.

### Windows

1. Download **MemoEcho-Windows-Setup.exe** and open it.
2. If Windows says **"Windows protected your PC"**, click **More info**, then **Run anyway**. It says that about new apps that aren't signed with a paid certificate.
3. Choose where to install it (for your user only, no administrator needed). MemoEcho appears in the Start menu.

### Updating

Download the newest version from this page and install it over the old one (on the Mac, drag it into Applications and replace). Your libraries, tags and settings stay. In the app, **About MemoEcho → Is there a newer version?** brings you here.

Use the same version on every computer you open a library on: a newer version may update the library, and older versions then can't open it until they're updated too.

## Getting started

1. Open MemoEcho and click **New library…**.
2. Choose the folder with your recordings, then where to keep the library (next to that folder is best, so they travel together).
3. Click **Scan audio folder**. Then try **Quick sort** to give your memos a stage, or the **Inbox** to tag them.

The welcome guide in the app walks you through it (Settings → Help → How MemoEcho works…).

## Found a problem? Have an idea?

- **In the app:** Help → **Report a Problem…** (or About MemoEcho → Report a problem…) opens an email with your MemoEcho version filled in.
- **By email:** [radshipproductions@gmail.com](mailto:radshipproductions@gmail.com)
- **On GitHub:** [open an issue](https://github.com/radshipproductions/MemoEcho-app/issues/new/choose) (needs a free GitHub account).

## Support MemoEcho

MemoEcho is free. If it helps your music, you can [leave a tip on Ko-fi](https://ko-fi.com/radshipproductions) ♥. Thank you!

## Licence and credits

MemoEcho is free to download and use. © 2026 Rad Ship Productions. See [TERMS.md](TERMS.md).

MemoEcho includes software by other people, used under their licences, listed in full in the app (About MemoEcho → All licences…):

- **ffmpeg** for reading and converting audio, under the **LGPL 2.1 or later**. MemoEcho uses its own audio-only build; its source code, build settings and build recipe are on each release and in the [ffmpeg](ffmpeg/) folder here.
- **Electron** (with Chromium and Node.js), **React**, **SQLite** (public domain), **better-sqlite3**, **music-metadata** and a few small helpers, under the MIT and BSD licences.

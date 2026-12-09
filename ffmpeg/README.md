# ffmpeg in MemoEcho

MemoEcho uses [ffmpeg](https://ffmpeg.org) to read and convert audio (for example to play Apple Lossless memos and draw their waveforms). It's MemoEcho's own small build:

- **Version:** ffmpeg 9.0.3
- **Licence:** GNU Lesser General Public License (LGPL), version 2.1 or later. The full text is in [COPYING.LGPLv2.1](COPYING.LGPLv2.1) and inside the app (in its `ffmpeg` folder).
- **Audio only:** no GPL or "nonfree" parts, no outside libraries.
- **Source code:** the exact source it was built from is attached to each MemoEcho release (`ffmpeg-9.0.3.tar.xz`), and is also at https://ffmpeg.org/releases/ffmpeg-9.0.3.tar.xz.
- **How it was built:** [build-ffmpeg.sh](build-ffmpeg.sh) (the recipe), with the exact settings for each computer in `BUILD-INFO-mac-arm64.txt`, `BUILD-INFO-mac-x64.txt` and `BUILD-INFO-win-x64.txt` (also inside each app as `ffmpeg/BUILD-INFO.txt`).

ffmpeg runs as its own program next to MemoEcho, so you can replace it with your own build: put your `ffmpeg` (Mac) or `ffmpeg.exe` (Windows) in place of the one in the app's `ffmpeg` folder (on a Mac: right-click MemoEcho in Applications → Show Package Contents → Contents → Resources → ffmpeg).

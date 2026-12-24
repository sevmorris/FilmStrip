# Changelog

All notable changes to FilmStrip are documented here. Every released version has a matching `v*` git tag. The entries start at 1.9.4, the first version with curated release notes; for anything older, read the commits between its tags.

Write a version's entry before releasing it, and put the same prose in `release-notes/v<version>.md`: `release.sh` publishes that file as the release's notes, and stops when it is missing.

## [Unreleased]

**Developer**
- `release.sh` no longer waits for CI. It stops only when the commit's CI run has failed, or a job in an unfinished run has, and warns when CI has no result yet. It still runs the test suite itself before it builds.
- CI's Mac tests run only when they are started by hand, with `gh workflow run ci.yml`. `release.sh` still runs the full suite before it builds.
- The shared-files check compares against Downlord too, the tenth app that carries them.

## [1.12.4] — 2026-12-23

FilmStrip can save to a drive whose free space macOS reports as 0.

**Fixed**
- **Saving to another drive no longer fails for lack of space.** The figure macOS gives for free space can be 0 on a volume other than the startup disk, however much is free, and every extraction to one then failed at the last step. When it is 0, FilmStrip goes by the plain free-space figure.
- **FilmStrip can update itself when it is kept on another drive.** macOS can report 0 free space there however much is free, and the updater then said there wasn't enough disk space to install the new version. It now goes by the plain free-space figure when that happens. This takes effect from the update after this one, because the version you have now installs this one.

**Developer**
- `SelfUpdater.swift`, shared verbatim with the sibling apps, falls back to `volumeAvailableCapacity` when `volumeAvailableCapacityForImportantUsage` is 0. All ten copies changed together.
- CI tests with Xcode 27.3, the version releases are built with, in place of 27.0.
- `release.sh` re-checks that nothing else has moved the clone's `HEAD` before each commit and the push, and commits only the release's own files.

## [1.12.3] — 2026-12-10

FilmStrip's bundled FFmpeg is rebuilt with LAME 4.1. Extracted audio comes out the same.

**Changed**
- **LAME 4.1.** The bundled FFmpeg is rebuilt with LAME 4.1, up from 4.0. FilmStrip writes no MP3, so extracted audio is unchanged: in a comparison of the two builds, every stage came out bit-identical. The build is otherwise the same FFmpeg 9.0.3, now recipe revision r6 (`ffmpeg-deps-9.0.3-audio-arm64-r6`).

**Developer**
- `release.sh` refuses to release a commit unless GitHub's CI run for it finished green; `--allow-red-ci` overrides it.
- **The self-updater's disk image tests skip when hdiutil cannot mount the image**, as they already did when it could not build one. On macOS 27, hdiutil sometimes stalls while it mounts an image, and on GitHub's macOS 27 runner a mount that reached its two-minute deadline failed a test that expects a copy's timeout.
- `check-shared.sh`, shared verbatim with the sibling apps, no longer compares Barkeep, which Dipstick 0.17 took in as its Homebrew window.

## [1.12.2] — 2026-11-30

FilmStrip now bundles FFmpeg 9.0.3, and updating works while a sheet is open.

**Changed**
- **FFmpeg 9.0.3.** The bundled FFmpeg moves up from 9.0.2 to the newest bug-fix release on its branch. Extracted audio is unchanged: in a comparison of the two builds over three test videos, every stage came out bit-identical.

**Fixed**
- **An update finishes even with a sheet open.** If a sheet, alert or save panel was open when an update was ready to restart FilmStrip, macOS refused to quit the old copy: the new version was already in place, but the old one kept running and never restarted. The update now quits and restarts FilmStrip whatever is open. This takes effect from the update after this one, since the version you have now installs this one.

**Developer**
- `SelfUpdater.swift`, shared verbatim with the sibling apps, asks AppKit to quit for the relaunch and, when an open sheet is what refused, finishes the quit itself. A refusal from the app's own delegate still stands.
- **`release.sh` cleans up when a step inside a function fails.** It sets `POSIX_TRAPS` before its trap, so a failure there no longer leaves the version bump behind.

## [1.12.1] — 2026-11-13

Updating is sturdier. Most of this takes effect from the update after this one, because the version you have now installs this one.

**Changed**
- **Cancel stops an update at once.** While FilmStrip was checking a download, Cancel waited for the check to finish.
- **A download that stalls is given up.** An update stops waiting when the download makes no progress for 30 seconds, or runs past 15 minutes, and offers the download instead. A slow connection could leave it waiting indefinitely.
- **An update stops early when the disk can't hold it.** It checks the free space as the download starts and again before the new version is unpacked, rather than failing partway.
- **A copy that can't update itself where it is says so up front.** On a drive that can't swap an app in one step, such as an exFAT or network drive, the prompt explains and offers **Download**. It used to download everything first and then fail.
- **The update prompt at launch no longer lands on work you've just started.** If you start an extraction while the check at launch is still getting ready, it says nothing, and the next launch offers the update again.

**Developer**
- `SelfUpdater.swift`, shared verbatim with the sibling apps, runs hdiutil and ditto with a deadline and real cancellation, and limits downloads by stall time, size and free space. All ten copies changed together.
- `release.sh` prunes no release pages unless the list of releases it must keep proves itself, and the shared-files check compares against Transcoder, the newest sibling app.

## [1.12.0] — 2026-11-01

**Added**
- **FilmStrip updates itself.** The update prompt now offers **Update and Relaunch**. FilmStrip downloads the new version, checks that it's a signed release, replaces itself and reopens, with no disk image to open or app to drag. This starts with the update after this one: to get this version, download it as usual.
- **An update never interrupts an extraction.** If you start an update while FilmStrip is working, it waits for the work to finish, then asks before relaunching, since a relaunch clears the results on screen.

**Changed**
- **If FilmStrip can't update itself, it says why.** A copy running from the disk image, or one you don't have permission to change, still offers **Download**, with the reason. So does any update that fails, and the installed app is left as it was.

**Developer**
- `SelfUpdater.swift` is shared verbatim with the sibling apps and needs no update feed or new key: it relies on the Developer ID signature that release DMGs and apps already carry.

## [1.11.0] — 2026-10-04

**Changed**
- **FilmStrip now requires macOS 15 (Sequoia) or later.** It ran on macOS 14 until now. GitHub no longer offers macOS 14 to test on, so nothing could check FilmStrip there any more. On an older Mac, keep 1.10.2: from that version on, the update check sees that this release needs macOS 15 and doesn't offer it.

**Developer**
- The deployment target is 15.0 in every configuration, and the README and manual say macOS 15 (Sequoia) or later.

## [1.10.2] — 2026-10-03

**Changed**
- **Check for Updates won't offer a version this Mac can't run.** From this release on, every FilmStrip release says which macOS it needs, and the update check reads it. When a newer version needs a newer macOS than this Mac has, Check for Updates… says which macOS that is instead of offering the download, and the check at launch says nothing. This is in place before any release needs macOS 15: without it, an older Mac would be offered that release, and dragging the app into Applications would replace the working copy with one that does not open.

**Developer**
- `release.sh` reads the minimum macOS from the built app's `LSMinimumSystemVersion` and ends every release's notes with it: a "Requires macOS" line, and a `<!-- minimum-macos: … -->` marker that the update check reads and GitHub does not show.
- `release.sh` releases only from `main`, checks for `curl` in preflight, lists every tool it checks in its header, and keeps the live deployment when it prunes Pages deployments.
- CI also builds and tests on GitHub's `xcode-27` runner, macOS 27 with Xcode 27.0, which is the toolchain releases are built with. FilmStrip's FFmpeg pipeline, which the unit tests never run, now runs on every CI leg; it ran only on `macos-14`, which GitHub retires on 2026-11-02.
- A fresh clone's first build bundles FFmpeg. Before, the build planned its files before the fetch script had run, so the first build left it out.
- Barkeep is now one of the sibling repos `scripts/check-shared.sh` compares.

## [1.10.1] — 2026-09-24

Nothing changes in how FilmStrip works. This release is for anyone who builds it.

**Developer**
- **Running the tests no longer launches the app.** The tests run inside FilmStrip, so a test run started all of it: the settings were read, the saved output folder was re-saved, or dropped if it no longer resolved, the app checked for updates, and the window's position was recorded. Now a test run starts the app with no window, and a test's settings go to a scratch store in the temporary folder, so no test can reach your own. Until now only the sandbox kept test runs away from them, and by accident: the Debug build the tests run in is sandboxed, and the released app is not.
- `scripts/check-shared.sh` looks for the sibling repos beside the main checkout, so a release made from a worktree compares the shared files. Before, it compared none and still reported them in sync.

## [1.10.0] — 2026-09-24

**Changed**
- **The bundled FFmpeg is 9.0.2**, the newest line, up from 8.0.3. FFmpeg's 8.0 line has had no release since June, while 8.1 and 9.0 have had theirs in September, so the pin moves to the maintained newest line. FilmStrip opens video files from anywhere through FFmpeg's file readers, so staying on a maintained line matters. Output changes slightly. FFmpeg now trims the AAC encoder delay at the start of a Matroska (MKV) track, so a 5.1 MKV's level riding shifts a little: loudness is unchanged, and true peak can move by up to 0.3 dB. FFmpeg's AAC encoder has also changed, so M4A exports differ from 1.9.5's at the same loudness. Other WAV output differs by −138 dBFS at most, and a 59-minute film with AC-3 audio came out bit-identical. (45 of 59 parity checks pass; the rest are these changes.) The source verified against FFmpeg's release signing key, the licence files are unchanged, and the build is still this project's own reproducible, LGPL, audio-only recipe, now revision r5 (`ffmpeg-deps-9.0.2-audio-arm64-r5`).

**Developer**
- `release.sh` now says when a locked screen, not a missing profile, stops notarization: the notary credentials sit in a keychain that locks with the screen.

## [1.9.5] — 2026-09-24

**Fixed**
- **Surround tracks keep every channel with Dialog Guard off.** The stereo downmix was chosen by channel count, so every six-channel track got the 5.1 matrix, which names back surrounds. Many AC-3, E-AC-3 and DTS tracks are 5.1(side), with side surrounds instead, and those were silently dropped, as were the extra channels of the wide 7.1 layouts, 6.0, hexagonal and octagonal. The matrix is now chosen by the track's layout, and each one weights every channel as Dialog Guard already did, so switching Dialog Guard off no longer changes the balance. With Dialog Guard on, the default, these tracks are unchanged.
- **Dialog in a 5.0 mix sits where it does in a 5.1 mix.** Layouts with a center channel other than 5.1 and 7.1, such as 3.0, 4.0, 5.0, 6.1 and 7.0, used FFmpeg's default downmix, which puts the center 3 dB below the fronts where FilmStrip's own puts it 3 dB above. A film's 5.0 mix came out with its dialog 6 dB lower against the music than its 5.1 mix. They now get FilmStrip's balance: the center at unity, fronts and surrounds at 0.707.
- **Every export is 44.1 kHz stereo, even with loudness normalization off.** With the high-pass filter and Stereo Dialog Assist on, the defaults, stereo and mono tracks skipped the first pass's resample, as did 3-, 4-, 5- and 7-channel tracks with level riding on. Normalization's second pass hid it. Without it, a 48 kHz mono track exported as 48 kHz mono, and a 5.0 track as a five-channel file.

**Changed**
- **Stereo and mono output changes slightly at the default settings.** Level riding now runs on the 44.1 kHz stereo signal, as the pipeline was designed to, rather than at the track's own rate and channel count. Measured on speech at the defaults, loudness is unchanged (−17.8 LUFS before and after) and true peak moves by at most 0.1 dB. 5.1 output at the defaults is bit-identical to 1.9.4's.

**Developer**
- CI builds and tests on macOS 15 and 26 and runs the bundled FFmpeg on macOS 14, the deployment target. `release.sh` runs the tests before it bumps the version.
- `scripts/parity-corpus-gen.sh` and `scripts/parity-check.sh` check a new FFmpeg build against the current one, through FilmStrip's own pipeline, before it ships.

## [1.9.4] — 2026-09-23

**Changed**
- **The bundled FFmpeg is 8.0.3**, the third point release on the 8.0 branch, up from 8.0. It carries about 500 fixes, many of them hardening the readers every video FilmStrip opens goes through — MOV/MP4, Matroska and the audio decoders inside them — against overflows, out-of-bounds reads and use-after-frees on malformed files. Extraction is unchanged: FilmStrip's own pipeline at its default settings — the level-riding and dialog graphs, two-pass loudnorm and AAC — produces bit-identical output with the new build on stereo, 5.1 and mono sources, and the track list reads the same. The source verified against FFmpeg's release signing key, the licence files are unchanged, and the build is still FilmStrip's own reproducible, LGPL, audio-only recipe (`ffmpeg-deps-8.0.3-audio-arm64-r4`).

**Fixed**
- **The app keeps its notarization once it is out of the disk image.** Only the DMG was stapled, so the copy dragged into Applications carried no ticket of its own, and Gatekeeper had to ask Apple about it on first launch, which needs a working network. The app is now notarized and stapled by itself before the image is built around it.
- **The disk image is signed.** Only the app inside it was, so `spctl` reported the download itself as having "no usable signature" even with a valid ticket stapled to it.

**Developer**
- `release.sh` refuses to publish without curated notes like these, and an interrupted release no longer leaves its version bump in the working tree.

# GDGameSpineJavaLibraryM

This optional Java adapter maps a GDevelop animation name to one timeline in an already populated AllBinary Spine skeleton. Construct `GDSpineAnimation` with the skeleton, select a name using `setAnimation`, and call `advanceMillis` from the game tick. The caller owns rendering. Read the posed bones and slots through `getSkeleton()`.

The single-argument selector loops. The two-argument form accepts a loop flag. A missing name leaves the old pose intact. Selecting the same clip and loop mode preserves playback time. Use `restart()` to replay it explicitly.

The adapter uses the existing AllBinary Java Spine runtime. It does not load Spine 4.2 exports, implement the complete GDevelop extension, or supply an atlas renderer. It does not handle mixing, multiple tracks or event replay across multiple skipped loops. Check [Spine runtime licensing](https://esotericsoftware.com/spine-runtimes-license) before distribution.

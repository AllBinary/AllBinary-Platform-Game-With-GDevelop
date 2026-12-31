# Common Lisp desktop SWT game

This project builds a Windows SBCL image for the generated Mini Space Invaders scene. It requires the shared Lisp platform projects, the private J2SE runtime, the converted JBox2D library, SWT 4430 and the GDGamesP desktop assets. The default SBCL executable is `C:/SteelBankCommonLisp/sbcl.exe`.

## Build and launch

The `prepare-package` phase resolves `desktop-sources.txt` and records the selected files in `lisp/owners.tsv`. The source selector rejects missing paths, duplicate classes and invalid Lisp inputs. The package phase loads those files unchanged and writes `lisp/GDGame.core`. The desktop entry point is `NativeBareMain`.

For a silent build, set `$output` to a fresh absolute output directory and `$silentWavs` to the folder containing the nine matching zero-amplitude PCM clips. From this project directory use the same profile and directories for both commands.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
~~~

## Current limits

Packaging checks for the queue constructor before saving the image. The game uses the shared queue in `worklisp/j2me/J2SEForLispLibraryLispM/src/main/java/java/util/concurrent/ConcurrentLinkedQueue.lisp`. The December 30 desktop build selected 3,960 providers from the installed projects.

The desktop manifest covers the local game assets. It excludes optional HTTP, rich text and screenshot implementations. Direct generation has been compared with the Java conversion route for the current scene only.

The build finalizes class metadata before saving the image. It leaves classes with missing optional parents deferred. No game constructors run during this preparation.

In three paired 1280×720 trials of the final image, the median active rate was 8.74 visible changes per second against 8.99 for J2SE. Median time to first ship was 21.58 seconds against 3.34 seconds. Movement, firing, scoring and restart from the title screen passed with silent assets. Ship loss shortened two Lisp samples and one Java sample. Concurrent builds affected timing, so these measurements describe the test environment.

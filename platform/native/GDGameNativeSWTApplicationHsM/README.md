# Haskell game with native SWT

Run `org.allbinary.gdevelop.loader.GDGenerator -language=Hs` from GDToolJavaLibraryM after changing the game JSON or stylesheets. The Haskell templates read the GDevelop data directly. This backend currently covers the two non-tiled layouts and event structure in the checked-out project. Changes to the object or event structure may require additional templates.

The Windows x64 build uses GHC 9.14.1, the Haskell platform libraries, SWT 4.4.2 and the sibling private project `workhaskell/j2me/GDGameDesktopCompatibilityHsM`. The first provider in `desktop-sources.txt` wins when two source roots contain modules with the same name. The launcher registers the desktop MIDlet and uses the same 1280 by 720 display as J2SE.

Run `mvn "-Dhaskell.compiler.heap=6200m" package` in this directory. The compiler ran out of memory on the optimized SWT OS module with the default 3500m heap. The heap property controls compilation only. The default output directory is `target/application`. Set `-Ddesktop.build=<absolute scratch path>` to isolate a build. The `haskell.optimization` property defaults to `-O1`. The `desktop.manifest` property accepts an alternate source manifest, and `game.wavs` selects the directory of WAV resources.

For a muted comparison use an isolated package with a manifest that selects silent playback and disables SWT message sounds. Verify the WAV resources are silent before starting the game. The regular package includes audio.

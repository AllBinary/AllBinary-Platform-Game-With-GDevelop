# GDGames desktop SWT for Haxe

Run GDGenerator from GDToolJavaLibraryM with `-language=Hx` for the current
Mini Space invaders event graph. Each generated Haxe type goes in its own
module. Compare the generated modules with a fresh Java conversion before
using a different graph.

The desktop manifest selects shared Haxe modules and the game's own
generated sources. The Maven build stages them without changing their
contents. It uses Haxe, hxcpp, the Windows x64 C++ toolchain, the existing
AllBinary SWT bridge, CMake and Strawberry's native Windows FFI headers.

For a muted test, set `$output` to a fresh absolute scratch directory and
`$silentWavs` to the directory containing the nine verified silent clips.
Run both commands from this project directory.

~~~powershell
mvn.cmd -o "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd -o "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
~~~

The executable is `silent-application/native-game/GDGameDesktop.exe`.
The launch goal sets `SWT_LIBRARY_PATH` to the native DLL directory
and runs the executable in the resources directory.

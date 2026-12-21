# Native C++ SWT desktop

Generate the C++ modules for the current Mini Space invaders game in GDGamesP before packaging. The application uses the twelve module paths in desktop-sources.txt. Game code comes from those C++ sources. Platform dispatch and SWT bindings use the sibling JavaParser XML indexes and the installed Java converter.

## Requirements

- Windows x64, a JDK supporting Java source-file launch, and Cygwin GCC with C++17, C23, GNU Make and zlib.
- The AllBinary platform checkouts, installed C++ archives and source JARs, JavaAsXmlToLanguageLibrary, and LLMToolsJavaLibraryM.
- The private workcpp/j2me/GDGameDesktopCompatibilityCppM project supplies the entry point, C++ adapters and link rules.
- The desktop-source-roots argument files use the G:/mnt/bc/mydev checkout layout. Update those paths for a different layout.

## Packaging

From this directory, set $output to a fresh absolute build directory. Use a separate directory for each game or provider selection.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" package
~~~

The executable is application/GDGame.exe under $output. Run it from application/resources with application/native and the Cygwin bin directory on PATH. The Maven run goal sets those paths for the selected application.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" exec:exec@run-swt-application
~~~

The ordinary application includes the game audio. To test silently, set $silentWavs to a directory with verified silent PCM replacements for all nine game WAV files. Preserve their filenames and durations. The silent profile writes silent-application/GDGame.exe and uses a separate resources directory. Check the staged clips before launching.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
~~~

The two profiles can share compiled objects. The assembly stage defaults to $output/objects. Use desktop.stage to specify a different intermediate directory, game.sources to select another complete generated checkout, and cygwin.home to override the default G:/cygwin64 toolchain. NATIVE_COMPILE_JOBS controls Make parallelism and defaults to at most six.

For a previously generated desktop stage with matching platform classes, archives, JNI bindings and XML inputs, rerun these goals to restage resources and compile or link changed game files.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" "-Ddesktop.stage=$stage" resources:copy-resources@desktop-resources resources:copy-resources@desktop-swt-libraries exec:exec@link-cpp-application
~~~

Add -Psilent-test and the silent.wavs property for a muted incremental build. Use a fresh desktop stage after changing platform inputs, providers, game structure or toolchain. The packaging step caches PNG pixels and transparency in resources/swt-images. The C++ launcher registers the image formats used by this game. JPEG decoding is unavailable in this build.

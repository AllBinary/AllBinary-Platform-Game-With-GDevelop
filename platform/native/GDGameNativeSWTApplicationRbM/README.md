# Ruby desktop SWT game

The shared JBox2D physics sources are loaded from `working_thirdpartyruby/physics/jbox2d/jbox2d-libraryRb`. The package includes the upstream license at `licenses/jbox2d/LICENSE`.

Run GDGenerator with `-language=Rb` from GDToolJavaLibraryM when changing Mini Space invaders. The direct templates target the current two layouts and event structure. The other game modules come from the Ruby converter.

Use Windows x64 with RubyInstaller 4.0 and Devkit, the platform's ffi gem compiled for x64-mingw-ucrt, a JDK with Java source-file launch, the sibling shared Ruby platform checkouts, installed Ruby platform artifacts and existing GDGamesP SWT resources. The default Ruby installation is C:/Ruby40-x64. Supply `-Druby.home` for another location. Set `$gems` to the directory containing the native ffi gem and `$output` to a fresh absolute scratch directory. Run in this project.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" package
mvn.cmd "-Ddesktop.build=$output" "-Druby.gems=$gems" exec:exec@run-swt-application
~~~

For silent tests, set `$silentWavs` to a directory with the nine matching PCM WAV files containing zero-amplitude samples.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" "-Druby.gems=$gems" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
~~~

RubySwtPackage collects shared runtime, game and platform modules, SWT and platform DLLs, and resources. Use a fresh output directory after code changes to avoid stale Ruby instruction caches.

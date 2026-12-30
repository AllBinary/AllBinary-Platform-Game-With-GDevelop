# Python desktop SWT game

The shared JBox2D physics sources are loaded from `working_thirdpartypython/physics/jbox2d/jbox2d-libraryPy`. The package includes the upstream license at `licenses/jbox2d/LICENSE`.

Run GDGenerator with `-language=Py` from GDToolJavaLibraryM after changing the Mini Space invaders game. The direct templates target the current two layouts and event structure. The other game modules come from the Python converter.

Use Windows x64, CPython 3.14, a JDK with Java source-file launch, the sibling shared Python platform checkouts, installed Python platform artifacts and existing GDGamesP SWT resources. Set `$output` to a fresh absolute scratch directory and run in this project.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" package
mvn.cmd "-Ddesktop.build=$output" exec:exec@run-swt-application
~~~

For a silent test set `$silentWavs` to an absolute directory with the nine matching PCM WAV files containing zero-amplitude samples. Supply the same properties for both goals.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
~~~

The application directory contains the shared runtime, selected game and platform modules, SWT and platform DLLs, and resources. PythonSwtPackage records the origin of each module in module-origins.tsv. The package includes one provider per module and leaves source files unchanged.

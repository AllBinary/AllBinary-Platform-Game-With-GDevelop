# Native SWT application for Dart

Run `org.allbinary.gdevelop.loader.GDGenerator -language=Dart` from GDToolJavaLibraryM with the game JSON and resources in place. The desktop generator reads GDevelop data directly through Dart XSL. The converted platform support classes are separate inputs.

The Windows x64 build needs the sibling Dart platform projects, the private `workdart/j2me/GDGameDesktopCompatibilityDartM` module, the Java staging tools, Maven, a JDK with source-file launch, and the Dart SDK. Use `-Ddart.compiler=...` to override the compiler path. Maven compiles the selected sources into a native executable with `dart compile exe`.

## Muted test build

From this directory, set `$output` to an absolute scratch directory and `$silentWavs` to a directory with silent PCM versions of the game's WAV files. Keep both properties and the profile on the launch command.

```powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
```

The test profile uses `silent-application/GDGame.exe` under the output directory. A normal package without the profile uses the original audio and writes `application/GDGame.exe`. The run goal selects the resources working directory and SWT library path.

The source lists and reflection registry select desktop providers. Keep Dart-only runtime adaptations in the private project. Regenerate before packaging after a game or XSL change.


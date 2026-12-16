# Native D game with SWT

Run `org.allbinary.gdevelop.loader.GDGenerator -language=D` from GDToolJavaLibraryM with the game JSON and resources available. The D stylesheets generate game sources directly. The handwritten support classes come from the D converter. Regenerate before packaging after changing the game or its templates.

The Windows x64 desktop project uses LDC, the converted D platform and MicroEmulator modules, the Java staging tools, and the private `workd/j2me/GDGameDesktopCompatibilityDM` project. Use `-Dldc=...` to select another location for the compiler.

## Muted test build

From this directory, set `$output` to an absolute scratch directory and `$silentWavs` to a directory with silent PCM versions of the game's WAV files. Keep the same profile and properties when launching.

```powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
```

The silent profile produces `silent-application/d/GDGameMIDlet.exe` under the build directory and checks the audio resources and native playback bindings. A normal build without this profile uses the original audio in `application`. The run goal selects the resources directory and SWT library path.

The source list selects desktop implementations. Keep D-only compatibility files outside GDGamesP in the private project.


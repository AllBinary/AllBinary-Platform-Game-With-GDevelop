# Julia game with native SWT

Run `org.allbinary.gdevelop.loader.GDGenerator -language=Julia` from GDToolJavaLibraryM with the game JSON and resources in place. The Julia stylesheets generate game code directly from GDevelop data. The converted platform and game support sources are separate inputs. Regenerate the game before packaging after changes to the JSON or templates.

The Windows x64 application uses the Julia runtime and native SWT. It requires the sibling Julia platform projects, the private `workjulia/j2me/GDGameDesktopCompatibilityJuliaM` project, the Java staging tools, a JDK with source launch, and Maven. Use `-Djulia=...` to specify a different Julia executable.

## Muted test build

Set `$output` to an absolute scratch directory and `$silentWavs` to a directory containing silent PCM versions of the game's WAV files. Run both commands in this directory with the same profile and properties.

```powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
```

The test profile stages the game in `silent-application` and verifies disabled audio providers and silent WAVs. The normal profile uses the original audio under `application`. Maven stages the Julia sources and native libraries, then precompiles the AllBinary package. The launch goal sets the working directory and SWT library path. Keep the staged files together and rebuild after source changes so the package cache matches the game.

Only the Windows desktop path for Mini Space invaders is covered by this application. Keep Julia-specific compatibility code in the private project.


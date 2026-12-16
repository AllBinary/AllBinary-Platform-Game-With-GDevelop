# Desktop Scala game with native SWT

Run `org.allbinary.gdevelop.loader.GDGenerator -language=Scala` from GDToolJavaLibraryM with the game JSON and resources in place. The Scala XSL reads GDevelop data directly. Converted support classes remain separate inputs. After changing the JSON or templates, regenerate before packaging.

This Windows x64 build runs Scala 3 on the JVM with native SWT. It uses the converted Scala platform and MicroEmulator projects, the private `workscala/j2me/GDGameDesktopCompatibilityScalaM` project, and the Scala staging code in LLMToolsJavaLibraryM. The tested toolchain uses JDK 26, Maven and Scala 3.10.1. Override `scala.home` if the SDK is outside `C:/scala`.

## Muted test build

From this directory, set `$output` to an absolute scratch directory and `$silentWavs` to a directory containing silent PCM versions of the game's WAV files. Apply the same profile and properties to both commands.

```powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
```

The silent profile verifies the audio files and the test-only NullClip provider. The result under `silent-application` contains Scala class files, native libraries and `runtime.args`. The launch goal supplies the native library path and calls `org.microemu.app.NativeBareMain`. A normal build without the test profile uses the original audio under `application`.

The source list selects desktop providers in order. Keep Scala-only compatibility code in the private project.


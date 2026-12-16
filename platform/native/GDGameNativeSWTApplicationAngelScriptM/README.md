# Native SWT application for AngelScript

Generate the game from the GDGamesP checkout with `org.allbinary.gdevelop.loader.GDGenerator -language=AngelScript` in GDToolJavaLibraryM. Use the full language name because `As` selects ActionScript. The desktop templates read the GDevelop game data directly. Keep the converted platform and game support files alongside the generated game sources.

The Windows x64 application runs AngelScript bytecode in the native SWT host. It needs the sibling AllBinary platform checkouts, the private `workangelscript/j2me/GDGameDesktopCompatibilityAngelScriptM` project, the Java staging tools, Maven, a JDK with source-file launch, CMake, Ninja and MinGW. The AngelScript 2.39 SDK must include the AllBinary host sources. The POM exposes `angelscript.sdk` and `angelscript.mingw` for local overrides.

## Build and launch

From this directory, set `$output` to an absolute scratch directory. To test without sound, set `$silentWavs` to the directory containing the matching silent PCM WAV files. Use the same profile for both commands.

```powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
```

The silent profile builds into `silent-application`. A normal package without the profile uses the game audio and writes to `application`. Each directory contains the host in `native`, the module and source list in `angelscript` and the working directory in `resources`. Repackage after changing sources or templates. The host may recompile bytecode if the program or its location changes.

The tested game is Mini Space invaders, with Phase1 and Title at 1280 × 720. The desktop source list and class aliases select the SWT dependencies. Keep AngelScript-only compatibility changes in the private project.


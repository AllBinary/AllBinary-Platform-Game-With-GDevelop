# F# native SWT application

Run the GDTool generator with `-language=FSharp` before packaging. The desktop application consumes the generated F# sources in GDGamesP and the corresponding platform sources.

Build with the .NET 8 SDK, Maven and the JDK used for GDTool. The local desktop platform assembly set must be built first. Set `-Ddesktop.platform=<directory>` to use a different platform bundle with `managed` and `desktop-variants` directories. The default is the existing desktop bundle from the SantasWorldWar build. The private manifest selects the platform assemblies only. The game code and resources come from GDGamesP.

From this folder, `mvn -o package` builds `target/application/bin/GDGameSWT.exe`. The `run-swt-application` execution runs from the resource directory. To isolate a build, copy this project to a scratch directory and set `-Dgame.checkout=<GDGamesP>` and `-Ddesktop.build=<scratch-output>`.

The `silent-test` profile uses `-Dsilent.wavs=<directory>`. It checks for silent signed 16-bit PCM, disables sampled playback and suppresses Windows alerts in the isolated test assemblies. Only the package in `silent-application` is suitable for muted testing.
